// just_jolt's own C layer over Jolt Physics.
//
// joltc (src/joltc/) exposes most of Jolt as a plain C API, and Dart uses it
// for shapes and per-body settings. This layer adds what joltc lacks or what
// cannot cross into Dart:
//   - worlds whose collision layers come from a 16x16 grid, each with its own
//     temporary allocator, all sharing one job system;
//   - contact, sensor and activation events, buffered here because Jolt calls
//     its listeners on worker threads in the middle of a step; Dart drains
//     them after the step;
//   - transforms read in batches (all moving bodies in one call);
//   - queries and the character controller, writing into caller-owned
//     buffers;
//   - joints, ragdolls, wheeled vehicles, and safe teardown in any order.
//
// Handles are int64 and never reused. A world handle packs a slot and a
// generation; a body, joint or character handle also carries its world's
// slot and generation, so a handle from a destroyed world never resolves to
// a new one. Every function accepts dead handles and does nothing with them.
//
// Units are metres, seconds and radians. The layer assumes no axis: a world
// takes its gravity and a character its up. (A game whose +Y points down
// passes gravity (0, +9.81, 0) and up (0, -1, 0).)
#ifndef JJ_H_
#define JJ_H_

#include <stdbool.h>
#include <stdint.h>

#include "joltc.h"

#if defined(JJ_BUILD)
#  if defined(_MSC_VER)
#    define JJ_API __declspec(dllexport)
#  else
#    define JJ_API __attribute__((visibility("default")))
#  endif
#else
#  define JJ_API
#endif

#ifdef __cplusplus
extern "C" {
#endif

/* ---- Constants ---------------------------------------------------------- */

/// Collision layers per world; a layer mask has one bit per layer.
#define JJ_LAYER_COUNT 16

/// Floats per body in jj_get_transforms and jj_get_active_transforms:
/// px py pz, qx qy qz qw, vx vy vz, wx wy wz, awake (0 or 1).
#define JJ_TRANSFORM_FLOATS 14

/// Floats per line in jj_debug_lines: x1 y1 z1 x2 y2 z2, colour (0xAARRGGBB
/// stored in the float's bits).
#define JJ_DEBUG_LINE_FLOATS 7

/// Motion types.
#define JJ_MOTION_STATIC 0
#define JJ_MOTION_KINEMATIC 1
#define JJ_MOTION_DYNAMIC 2

/// Event types (JJ_Event.type).
#define JJ_EVENT_CONTACT_BEGIN 1
#define JJ_EVENT_CONTACT_END 2
#define JJ_EVENT_SENSOR_BEGIN 3
#define JJ_EVENT_SENSOR_END 4
#define JJ_EVENT_CONTACT_STAY 5
#define JJ_EVENT_BODY_ACTIVATED 6
#define JJ_EVENT_BODY_DEACTIVATED 7

/// Query flags.
#define JJ_QUERY_ALL_HITS 1u      // every hit, nearest first; else the closest
#define JJ_QUERY_SENSORS 2u       // sensors can be hit too
#define JJ_QUERY_NO_CHARACTERS 4u // characters' bodies are passed over

/// Joint kinds (JJ_JointSettings.kind).
#define JJ_JOINT_FIXED 0
#define JJ_JOINT_POINT 1
#define JJ_JOINT_HINGE 2
#define JJ_JOINT_SLIDER 3
#define JJ_JOINT_DISTANCE 4
#define JJ_JOINT_SIX_DOF 5

/// Motor states (hinge and slider).
#define JJ_MOTOR_OFF 0
#define JJ_MOTOR_VELOCITY 1
#define JJ_MOTOR_POSITION 2

/// Character ground states (JJ_CharacterState.groundState), as Jolt's.
#define JJ_GROUND_ON_GROUND 0
#define JJ_GROUND_ON_STEEP_GROUND 1
#define JJ_GROUND_NOT_SUPPORTED 2
#define JJ_GROUND_IN_AIR 3

/// The most wheels a vehicle has (JJ_VehicleSettings.wheels).
#define JJ_VEHICLE_MAX_WHEELS 8

/// The most forward gears a vehicle's gearbox has.
#define JJ_VEHICLE_MAX_GEARS 8

/// Floats per wheel in jj_vehicle_wheel_transforms: px py pz, qx qy qz qw.
#define JJ_WHEEL_TRANSFORM_FLOATS 7

/// How two bodies' values mix into a contact's (JJ_WorldSettings).
#define JJ_COMBINE_DEFAULT 0 // Jolt's own rule
#define JJ_COMBINE_MIN 1     // the smaller of the two
#define JJ_COMBINE_MAX 2     // the larger of the two
#define JJ_COMBINE_AVERAGE 3 // halfway between

/* ---- Structs ------------------------------------------------------------ */

/// How a world is made.
typedef struct JJ_WorldSettings {
  /// Gravity in m/s^2.
  float gravity[3];
  /// The collision grid: bit j of `collides[i]` is set when layer i
  /// collides with layer j. A pair collides only when both rows say so.
  uint32_t collides[JJ_LAYER_COUNT];
  /// The most bodies the world holds; 0 picks 10240.
  int32_t maxBodies;
  /// The most body pairs the broad phase may find in a step; 0 picks
  /// 65536.
  int32_t maxBodyPairs;
  /// The most contact constraints in a step; 0 picks 10240.
  int32_t maxContactConstraints;
  /// Bytes of the world's temporary allocator; 0 picks 8 MB.
  int32_t tempAllocatorBytes;
  /// Whether touching pairs report JJ_EVENT_CONTACT_STAY after every step.
  bool reportContactStay;
  /// Whether bodies report JJ_EVENT_BODY_ACTIVATED / _DEACTIVATED.
  bool reportActivation;
  /// How two bodies' restitutions mix into a contact's: JJ_COMBINE_*.
  /// 0 (JJ_COMBINE_DEFAULT) keeps Jolt's own rule, the bouncier of the two.
  int32_t restitutionCombine;
} JJ_WorldSettings;

/// How a body is made.
typedef struct JJ_BodySettings {
  /// Where it starts, in metres.
  float position[3];
  /// Unit quaternion x y z w.
  float rotation[4];
  /// Starting velocity, m/s.
  float linearVelocity[3];
  /// Starting angular velocity, rad/s.
  float angularVelocity[3];
  /// JJ_MOTION_*.
  int32_t motionType;
  /// 0 discrete, 1 linear cast (continuous collision for fast bodies).
  int32_t motionQuality;
  /// Collision layer, 0-15.
  int32_t layer;
  /// Jolt's EAllowedDOFs bits; 0 means all six.
  int32_t allowedDofs;
  /// Friction coefficient. A contact mixes its two bodies' by Jolt's rule,
  /// the geometric mean.
  float friction;
  /// Bounciness, 0-1. A contact mixes its two bodies' as
  /// JJ_WorldSettings.restitutionCombine says.
  float restitution;
  /// How fast its motion dies away by itself.
  float linearDamping;
  /// How fast its spin dies away by itself.
  float angularDamping;
  /// How much of the world's gravity pulls it: 1 all, 0 none. Settings
  /// filled with zeros leave it at 0, so set it.
  float gravityFactor;
  /// Mass in kg; 0 or less computes it from the shape (density 1000).
  float mass;
  /// A sensor reports bodies that enter and leave it
  /// (JJ_EVENT_SENSOR_BEGIN / _END) and collides with nothing.
  bool isSensor;
  /// Whether it may fall asleep when it comes to rest.
  bool allowSleeping;
  /// Jolt's enhanced internal edge removal: smoother sliding over the
  /// inner edges of meshes and compound shapes, at some cost.
  bool enhancedInternalEdgeRemoval;
  /// Kept on the Jolt body as its user data.
  uint64_t userData;
} JJ_BodySettings;

/// A buffered event.
typedef struct JJ_Event {
  /// JJ_EVENT_*.
  int32_t type;
  /// The body the event is about, or the first of the two.
  int64_t bodyA;
  /// The second body; 0 for activation events.
  int64_t bodyB;
  /// Begin and stay events: a contact point.
  float point[3];
  /// Begin and stay events: the contact normal, from A to B. Zero on a
  /// sensor event.
  float normal[3];
  /// Begin and stay events: how deep the bodies overlap.
  float depth;
} JJ_Event;

/// A query hit.
typedef struct JJ_Hit {
  /// The body hit.
  int64_t body;
  /// Raycast and shape cast: how far along the cast, 0-1. Overlap: 0.
  float fraction;
  /// Where it was hit, in world space.
  float point[3];
  /// Surface normal at the hit, facing the query.
  float normal[3];
  /// Shape cast and overlap: penetration depth.
  float depth;
} JJ_Hit;

/// A joint between two bodies (body B may be the world). Anchors and axes
/// are in world space, as the bodies are when the joint is made.
typedef struct JJ_JointSettings {
  /// JJ_JOINT_*.
  int32_t kind;
  /// Anchor on body A.
  float pointA[3];
  /// Anchor on body B, or in the world when B is the world.
  float pointB[3];
  /// Hinge: the axis it turns about. Slider: the axis it slides along.
  /// Six-DOF: the twist (X) axis.
  float axis[3];
  /// Perpendicular to axis: where a hinge's angle is 0, and a six-DOF
  /// joint's Y axis.
  float normal[3];
  /// Whether a hinge, slider or distance joint keeps between limitMin and
  /// limitMax.
  bool hasLimits;
  /// The lower limit: radians for a hinge, metres for a slider or a
  /// distance joint.
  float limitMin;
  /// The upper limit, in the same units as limitMin.
  float limitMax;
  /// Makes a limit soft (on a distance joint, a spring): frequency in Hz,
  /// 0 for a rigid limit.
  float springFrequency;
  /// The soft limit's damping ratio.
  float springDamping;
  /// Hinge and slider: friction torque or force when no motor drives it.
  float maxFriction;
  /// Hinge and slider motor: JJ_MOTOR_*.
  int32_t motorState;
  /// The motor's target: a velocity (rad/s or m/s) or a position (radians
  /// or metres), as motorState says.
  float motorTarget;
  /// The most torque (hinge) or force (slider) the motor may use; 0 for no
  /// limit.
  float motorMaxForce;
  /// Six-DOF: the axes that move freely, bits 0-5 (translation X Y Z,
  /// rotation X Y Z). An axis neither free nor fixed is limited to
  /// sixDofMin..sixDofMax.
  uint32_t sixDofFree;
  /// Six-DOF: the axes that cannot move, bits as in sixDofFree. Fixed
  /// wins over free.
  uint32_t sixDofFixed;
  /// Six-DOF: the lower limit of each limited axis, metres or radians.
  float sixDofMin[6];
  /// Six-DOF: the upper limit of each limited axis, metres or radians.
  float sixDofMax[6];
} JJ_JointSettings;

/// How a character (Jolt's CharacterVirtual) is made. Its capsule stands on
/// its position: the bottom of the capsule is at the position.
typedef struct JJ_CharacterSettings {
  /// The capsule's radius, metres; above 0.
  float radius;
  /// Half the height of the capsule's cylinder part.
  float halfHeight;
  /// The world's up, normalised; zero means +Y, Jolt's own.
  float up[3];
  /// Steepest walkable slope, radians.
  float maxSlopeAngle;
  /// Mass in kg; 0 or less picks 70.
  float mass;
  /// The most force (N) it pushes bodies with; below 0 picks 100.
  float maxStrength;
  /// How far it keeps from geometry; 0 or less keeps Jolt's default.
  float padding;
  /// How far ahead it looks for contacts; 0 or less keeps Jolt's default.
  float predictiveContactDistance;
  /// 0-1: how much of a penetration is resolved per update.
  float penetrationRecoverySpeed;
  /// Collision layer, 0-15.
  int32_t layer;
  /// Whether it gets a kinematic body the rest of the world can see: sensors
  /// then detect it, and raycasts hit it.
  bool innerBody;
  /// As JJ_BodySettings.enhancedInternalEdgeRemoval.
  bool enhancedInternalEdgeRemoval;
  /// Kept on Jolt's CharacterVirtual as its user data.
  uint64_t userData;
} JJ_CharacterSettings;

/// What a character is doing after a step.
typedef struct JJ_CharacterState {
  /// Where its feet are.
  float position[3];
  /// Its velocity, m/s.
  float velocity[3];
  /// JJ_GROUND_*.
  int32_t groundState;
  /// The ground's normal where it touches, pointing away from the ground.
  float groundNormal[3];
  /// Velocity of the ground under it (a moving platform's).
  float groundVelocity[3];
  /// Where it touches the ground.
  float groundPosition[3];
  /// The body it stands on, or 0.
  int64_t groundBody;
  /// How many contacts jj_character_contacts would return.
  int32_t contactCount;
} JJ_CharacterState;

/// A character's contact.
typedef struct JJ_CharacterContact {
  /// The body touched, or 0 for another character.
  int64_t body;
  /// Another character touched, or 0.
  int64_t character;
  /// Where they touch.
  float position[3];
  /// Pointing towards the character.
  float normal[3];
  /// Velocity of the contact point.
  float velocity[3];
  /// Negative or zero when touching; positive is a predicted contact.
  float distance;
  /// Whether the body touched is a sensor.
  bool isSensor;
  /// Whether it actually collided (false for a predicted contact).
  bool hadCollision;
} JJ_CharacterContact;

/// One part of a ragdoll: a body, and how it hangs from its parent part.
/// Places, pivots and axes are in world space, as the ragdoll is made.
typedef struct JJ_RagdollPart {
  /// The part it hangs from, by index (lower than its own); -1 for the
  /// root.
  int32_t parent;
  /// Its shape (joltc's), kept by the part.
  const JPH_Shape* shape;
  /// Where it starts, in metres.
  float position[3];
  /// Unit quaternion x y z w.
  float rotation[4];
  /// Mass in kg; 0 or less computes it from the shape.
  float mass;
  /// Where it is joined to its parent.
  float pivot[3];
  /// The joint's twist axis: along the part, away from its parent.
  float twistAxis[3];
  /// Square to twistAxis: the axis the plane cone opens about.
  float planeAxis[3];
  /// How far it swings about planeAxis' normal, radians (half the cone).
  float normalHalfCone;
  /// How far it swings about planeAxis, radians (half the cone).
  float planeHalfCone;
  /// How far it twists about twistAxis, radians, each way (min below 0).
  float twistMin;
  float twistMax;
  /// Friction torque in the joint, N m: how stiffly it hangs.
  float maxFrictionTorque;
} JJ_RagdollPart;

/// How every part of a ragdoll is made.
typedef struct JJ_RagdollSettings {
  /// Collision layer, 0-15.
  int32_t layer;
  /// As a body's (JJ_BodySettings).
  float friction;
  float restitution;
  float linearDamping;
  float angularDamping;
  float gravityFactor;
  /// 0 discrete, 1 linear cast.
  int32_t motionQuality;
  /// Kept on every part's body as its user data.
  uint64_t userData;
} JJ_RagdollSettings;

/// One wheel of a vehicle. Places and directions are in the vehicle body's
/// own space.
typedef struct JJ_VehicleWheel {
  /// Where its suspension is attached.
  float position[3];
  /// How far the suspension reaches below position when pushed all the way
  /// up, and when hanging all the way down (metres, along the vehicle's
  /// down).
  float suspensionMinLength;
  float suspensionMaxLength;
  /// Extra length on the spring's rest length, pressing the wheel down.
  float suspensionPreload;
  /// The spring's frequency (Hz; 1.5 is a soft car) and damping ratio.
  float suspensionFrequency;
  float suspensionDamping;
  /// Its radius and width, metres.
  float radius;
  float width;
  /// How far it steers each way, radians; 0 for a wheel that does not.
  float maxSteerAngle;
  /// Whether the engine drives it. A differential joins each pair of wheels
  /// (0 and 1, 2 and 3, ...) that has a driven wheel.
  bool driven;
  /// The most torque its brake and its hand brake put on it, N m.
  float maxBrakeTorque;
  float maxHandBrakeTorque;
  /// Scales the tyre's grip along its rolling direction (traction and
  /// braking) and across it (cornering); 1 is Jolt's own curve.
  float longitudinalGrip;
  float lateralGrip;
  /// Its moment of inertia (kg m^2; 0 picks 0.9) and how fast its spin
  /// dies away by itself.
  float inertia;
  float angularDamping;
} JJ_VehicleWheel;

/// How a wheeled vehicle (Jolt's VehicleConstraint with a
/// WheeledVehicleController) is made on a dynamic body.
typedef struct JJ_VehicleSettings {
  /// The vehicle's up and forward, in its body's own space; normalised by
  /// the layer. Its right is forward x up.
  float up[3];
  float forward[3];
  /// How far it may pitch or roll from the world's up before a constraint
  /// holds it, radians; pi or more leaves it free.
  float maxPitchRollAngle;
  /// Moves the body's centre of mass by this much (body space) while it is
  /// a vehicle: lower is steadier. Its mass stays what it was.
  float centerOfMassOffset[3];
  /// The steepest ground a wheel stands on, radians from the world's up
  /// (against gravity); steeper is a wall, which the wheels pass over. 0
  /// picks 55 degrees.
  float maxSlopeAngle;
  /// The engine: the most torque it makes (N m), its idle and redline
  /// (rpm), its inertia (kg m^2) and how fast its spin dies away.
  float engineMaxTorque;
  float engineMinRpm;
  float engineMaxRpm;
  float engineInertia;
  float engineAngularDamping;
  /// The gearbox, shifting by itself: gearCount forward ratios (1 to
  /// JJ_VEHICLE_MAX_GEARS, first gear first), one reverse ratio (below 0),
  /// and the rpm it shifts up and down at.
  int32_t gearCount;
  float gearRatios[JJ_VEHICLE_MAX_GEARS];
  float reverseGearRatio;
  float shiftUpRpm;
  float shiftDownRpm;
  /// Seconds a shift takes, and the clutch's strength.
  float switchTime;
  float clutchStrength;
  /// The differentials' ratio, and how far one wheel of a pair may outspin
  /// the other (max / min wheel speed) before torque goes to the slower.
  float differentialRatio;
  float limitedSlipRatio;
  /// Each anti-roll bar's stiffness, one per pair of wheels; 0 for none. Not
  /// a force: Jolt adds it to the springs as a speed (1/s^2: how fast it
  /// rights a lean), so one number holds back any weight. A bar moves no more
  /// than the lighter wheel carries, so none lifts the vehicle.
  float antiRollStiffness;
  /// How many wheels (1 to JJ_VEHICLE_MAX_WHEELS), in left-right pairs:
  /// 0 left and 1 right, 2 left and 3 right, ...
  int32_t wheelCount;
  JJ_VehicleWheel wheels[JJ_VEHICLE_MAX_WHEELS];
} JJ_VehicleSettings;

/// What a vehicle is doing after a step.
typedef struct JJ_VehicleState {
  /// Its speed along its own forward, m/s (below 0 when reversing).
  float forwardSpeed;
  /// The engine's rpm, the gear (0 neutral, below 0 reverse) and the
  /// clutch's grip (0-1).
  float rpm;
  int32_t gear;
  float clutch;
  /// How many wheels touch the ground.
  int32_t wheelsOnGround;
  /// Whether its body is awake.
  bool awake;
} JJ_VehicleState;

/// One wheel after a step.
typedef struct JJ_WheelState {
  /// Whether it touches something, what (a body handle, or 0) and where.
  bool hasContact;
  int64_t contactBody;
  float contactPoint[3];
  /// The ground's normal there, pointing away from the ground.
  float contactNormal[3];
  /// How long its suspension is, metres.
  float suspensionLength;
  /// Its spin (rad/s, above 0 rolling forward), its turn about its axle
  /// (radians) and how far it is steered (radians, above 0 to the left of
  /// the vehicle's forward about its up).
  float angularVelocity;
  float rotationAngle;
  float steerAngle;
  /// How much it slips: along its rolling direction (the ground's and the
  /// tyre's speeds apart, relative to the ground's) and across it
  /// (radians).
  float longitudinalSlip;
  float lateralSlip;
} JJ_WheelState;

/* ---- Library ------------------------------------------------------------ */

/// Jolt's version as (major << 16) | (minor << 8) | patch.
JJ_API uint32_t jj_version(void);

/// Initialises Jolt and the process-wide job system. Safe to call again;
/// the first call picks the thread count. workerThreads < 0 means "cores
/// minus one".
JJ_API bool jj_init(int32_t workerThreads);

/// Whether the library was built with the debug renderer (dev flavour).
JJ_API bool jj_has_debug_renderer(void);

/// Destroys every world, with its bodies, joints and characters. Used on hot
/// restart, when Dart state is gone but the native library stays loaded.
/// Shapes Dart still holds are not touched.
JJ_API void jj_destroy_all(void);

/// Number of live worlds (for tests and leak checks).
JJ_API int32_t jj_live_worlds(void);

/// Releases one reference to a joltc shape. Thread-safe: NativeFinalizer
/// calls it from any thread.
JJ_API void jj_shape_release(void* shape);

/* ---- Worlds ------------------------------------------------------------- */

/// Makes a world and returns its handle; 0 when jj_init has not run,
/// settings is null, or no more worlds fit.
JJ_API int64_t jj_world_create(const JJ_WorldSettings* settings);

/// Destroys a world with its bodies, joints and characters.
JJ_API void jj_world_destroy(int64_t world);

/// NativeFinalizer callback: the token is the world handle.
JJ_API void jj_world_finalize(void* token);

/// Whether world is alive.
JJ_API bool jj_world_valid(int64_t world);

/// The upper 32 bits every body, joint and character handle of this world
/// has; 0 for a dead world.
JJ_API uint32_t jj_world_handle_tag(int64_t world);

/// joltc's view of the world, for its plain API (the body interface); null
/// for a dead world.
JJ_API JPH_PhysicsSystem* jj_world_joltc(int64_t world);

/// Steps the world, then refreshes each character's ground velocity.
/// Returns Jolt's EPhysicsUpdateError bits (0 = fine), or -1 for a dead
/// world.
JJ_API int32_t jj_world_step(int64_t world, float dt, int32_t collisionSteps);

/// Sets the world's gravity: three floats, m/s^2.
JJ_API void jj_world_set_gravity(int64_t world, const float* gravity);

/// Rebuilds the broad phase; worth it after adding many static bodies.
JJ_API void jj_world_optimize(int64_t world);

/// Replaces the world's collision grid: collides is JJ_LAYER_COUNT rows, as
/// JJ_WorldSettings.collides (bit j of row i: layer i collides with layer
/// j; a pair collides only when both rows say so; bits past the 16 layers
/// are ignored). The next step judges every pair by it: every body that
/// can move is woken, so pairs at rest are looked at again, and characters
/// take their layer's new row. A grid equal to the current one does
/// nothing. Not during a step.
JJ_API void jj_world_set_collision_grid(int64_t world, const uint32_t* collides);

/// How many bodies the world holds, characters' inner bodies included; 0
/// for a dead world.
JJ_API int32_t jj_world_body_count(int64_t world);

/* ---- Bodies ------------------------------------------------------------- */

/// Makes a body of [shape] (a joltc shape; the body takes its own
/// reference) and adds it to the world. Returns 0 when it cannot be made: a
/// dead world, a full world, a layer out of range, or a shape that must be
/// static (a mesh or height field) on a dynamic body.
JJ_API int64_t jj_body_create(int64_t world, const JPH_Shape* shape,
                              const JJ_BodySettings* settings);

/// Removes and destroys a body, and every joint holding it.
JJ_API void jj_body_destroy(int64_t body);

/// Whether body is alive.
JJ_API bool jj_body_valid(int64_t body);

/// Moves a body to another layer.
JJ_API void jj_body_set_layer(int64_t body, int32_t layer);

/// Writes JJ_TRANSFORM_FLOATS floats per body; dead handles write zeros.
/// Returns count, or 0 for a dead world.
JJ_API int32_t jj_get_transforms(int64_t world, const int64_t* bodies,
                                 int32_t count, float* out);

/// Writes the bodies that are moving (awake, not static), and those that
/// fell asleep since the last call, JJ_TRANSFORM_FLOATS floats each.
/// Characters' bodies are left out. Returns how many were written; when
/// capacity is too small, writes nothing and returns minus the number
/// needed.
JJ_API int32_t jj_get_active_transforms(int64_t world, int64_t* outBodies,
                                        float* out, int32_t capacity);

/* ---- Events ------------------------------------------------------------- */

/// Moves up to capacity buffered events into out, oldest first. Returns how
/// many; call again while it equals capacity.
JJ_API int32_t jj_drain_events(int64_t world, JJ_Event* out, int32_t capacity);

/// How many events are buffered, waiting for jj_drain_events.
JJ_API int32_t jj_pending_events(int64_t world);

/* ---- Queries ------------------------------------------------------------ */

/// Casts a ray from origin along direction (whose length is the ray's).
/// Hits bodies on layers in layerMask, except ignoreBody. Writes up to
/// capacity hits, nearest first; returns how many.
JJ_API int32_t jj_raycast(int64_t world, const float* origin,
                          const float* direction, uint32_t layerMask,
                          int64_t ignoreBody, uint32_t flags, JJ_Hit* out,
                          int32_t capacity);

/// Sweeps [shape] from pose (px py pz qx qy qz qw) along direction.
JJ_API int32_t jj_shape_cast(int64_t world, const JPH_Shape* shape,
                             const float* pose, const float* direction,
                             uint32_t layerMask, int64_t ignoreBody,
                             uint32_t flags, JJ_Hit* out, int32_t capacity);

/// The bodies [shape] at pose overlaps, one hit each (the deepest point).
JJ_API int32_t jj_overlap(int64_t world, const JPH_Shape* shape,
                          const float* pose, uint32_t layerMask,
                          int64_t ignoreBody, uint32_t flags, JJ_Hit* out,
                          int32_t capacity);

/* ---- Joints ------------------------------------------------------------- */

/// Joins bodyA to bodyB, or to the world when bodyB is 0. Returns 0 when
/// either body is dead or they are in different worlds.
JJ_API int64_t jj_joint_create(int64_t world, int64_t bodyA, int64_t bodyB,
                               const JJ_JointSettings* settings);

/// Removes and destroys a joint.
JJ_API void jj_joint_destroy(int64_t joint);

/// Whether joint is alive.
JJ_API bool jj_joint_valid(int64_t joint);

/// Turns a joint off (its bodies move as if it were not there) or back on.
JJ_API void jj_joint_set_enabled(int64_t joint, bool enabled);

/// Hinge and slider: JJ_MOTOR_* and its target (velocity or position).
JJ_API void jj_joint_set_motor(int64_t joint, int32_t state, float target);

/// Hinge: angle (radians). Slider: position (metres). Others: 0.
JJ_API float jj_joint_value(int64_t joint);

/* ---- Ragdolls ----------------------------------------------------------- */

/// Makes a ragdoll of count parts (each after its parent) and adds it to
/// the world, awake. Each part is a body (jj_ragdoll_body) joined to its
/// parent by a swing-twist joint; a part does not collide with its parent,
/// nor with parts it overlaps as made. Returns 0 for a dead world, a part
/// whose parent is not before it, a missing shape or a layer out of range.
JJ_API int64_t jj_ragdoll_create(int64_t world, const JJ_RagdollPart* parts,
                                 int32_t count,
                                 const JJ_RagdollSettings* settings);

/// Removes a ragdoll and destroys its bodies and joints.
JJ_API void jj_ragdoll_destroy(int64_t ragdoll);

/// Whether ragdoll is alive.
JJ_API bool jj_ragdoll_valid(int64_t ragdoll);

/// How many parts it has; 0 for a dead handle.
JJ_API int32_t jj_ragdoll_part_count(int64_t ragdoll);

/// Part part's body (its handle, as jj_body_create's); 0 when out of
/// range. jj_body_destroy leaves a ragdoll's bodies alone.
JJ_API int64_t jj_ragdoll_body(int64_t ragdoll, int32_t part);

/// Moves every part at once to transforms (seven floats a part: position,
/// then rotation x y z w), and sets its velocities from velocities (six a
/// part: linear, then angular) or to 0 when velocities is null. Wakes it.
JJ_API void jj_ragdoll_set_pose(int64_t ragdoll, const float* transforms,
                                const float* velocities);

/// Every part's position and rotation, seven floats a part, into out.
/// Returns the parts written.
JJ_API int32_t jj_ragdoll_read_pose(int64_t ragdoll, float* out,
                                    int32_t capacity);

/// Sets each part's velocities so it reaches transforms (seven floats a
/// part) in dt seconds — a ragdoll led by a pose instead of falling.
JJ_API void jj_ragdoll_drive(int64_t ragdoll, const float* transforms,
                             float dt);

/// Pushes part part by impulse (N s, three floats) at its centre of mass.
JJ_API void jj_ragdoll_add_impulse(int64_t ragdoll, int32_t part,
                                   const float* impulse);

/// How many ragdolls a world holds.
JJ_API int32_t jj_world_ragdoll_count(int64_t world);

/* ---- Vehicles (Jolt VehicleConstraint, wheeled) ------------------------- */

/// Makes body (a dynamic body) a wheeled vehicle: its wheels ride on
/// suspension, cast as cylinders against what its layer collides with
/// (sensors passed over), and an engine, a gearbox and differentials drive
/// them. Returns 0 for a dead or non-dynamic body, a body that is a vehicle
/// already, or settings out of range (no wheels, too many, no gears).
/// A vehicle goes with its body (jj_body_destroy) and its world.
JJ_API int64_t jj_vehicle_create(int64_t body, const JJ_VehicleSettings* settings);

/// Removes a vehicle, leaving its body as it was before (its own centre of
/// mass back).
JJ_API void jj_vehicle_destroy(int64_t vehicle);

/// Whether vehicle is alive.
JJ_API bool jj_vehicle_valid(int64_t vehicle);

/// The vehicle's body; 0 for a dead handle.
JJ_API int64_t jj_vehicle_body(int64_t vehicle);

/// How many wheels it has; 0 for a dead handle.
JJ_API int32_t jj_vehicle_wheel_count(int64_t vehicle);

/// The driver's input for the next steps: forward -1 to 1 (below 0 drives
/// backwards; the gearbox picks reverse), right -1 to 1 (steering), brake
/// and handBrake 0 to 1. Any input wakes the body.
JJ_API void jj_vehicle_set_input(int64_t vehicle, float forward, float right,
                                 float brake, float handBrake);

/// Reads the vehicle into out, and up to capacity wheels into wheels (may
/// be null). Returns the wheels written; 0 for a dead handle.
JJ_API int32_t jj_vehicle_state(int64_t vehicle, JJ_VehicleState* out,
                                JJ_WheelState* wheels, int32_t capacity);

/// Each wheel's place in the world, JJ_WHEEL_TRANSFORM_FLOATS floats a
/// wheel (position, then rotation x y z w), for drawing it: a wheel model
/// made in the vehicle body's own axes (its axle along the vehicle's right)
/// lands where the wheel is, turned by its steering and its roll. Returns
/// the wheels written.
JJ_API int32_t jj_vehicle_wheel_transforms(int64_t vehicle, float* out,
                                           int32_t capacity);

/// Stops the engine and the wheels spinning (idle rpm, first gear, no
/// spin, no input): for a vehicle put back on the road.
JJ_API void jj_vehicle_reset(int64_t vehicle);

/// How many vehicles a world holds.
JJ_API int32_t jj_world_vehicle_count(int64_t world);

/* ---- Characters (Jolt CharacterVirtual) --------------------------------- */

/// Makes a character with its feet at position (three floats). Returns 0
/// for a dead world, a layer out of range, a radius that is not above 0,
/// or a negative halfHeight.
JJ_API int64_t jj_character_create(int64_t world,
                                   const JJ_CharacterSettings* settings,
                                   const float* position);

/// Destroys a character and its inner body.
JJ_API void jj_character_destroy(int64_t character);

/// Whether character is alive.
JJ_API bool jj_character_valid(int64_t character);

/// The character's body (see JJ_CharacterSettings.innerBody), or 0.
JJ_API int64_t jj_character_inner_body(int64_t character);

/// Sets the character's velocity, then moves it by one update:
/// CharacterVirtual::ExtendedUpdate, which slides along walls, sticks to the
/// floor (stepDown, pointing down) and climbs stairs (stepUp, pointing up).
/// A zero stepDown or stepUp turns that part off.
JJ_API void jj_character_step(int64_t character, float dt,
                              const float* velocity, const float* gravity,
                              const float* stepDown, const float* stepUp,
                              JJ_CharacterState* out);

/// The character's state without moving it.
JJ_API void jj_character_state(int64_t character, JJ_CharacterState* out);

/// Teleports the character; its velocity is kept.
JJ_API void jj_character_set_position(int64_t character, const float* position);

/// Writes up to capacity of the character's contacts from its last update;
/// returns how many.
JJ_API int32_t jj_character_contacts(int64_t character,
                                     JJ_CharacterContact* out,
                                     int32_t capacity);

/* ---- Debug lines (dev flavour) ------------------------------------------ */

/// Draws the world's bodies (and joints when flags & 1) as lines, writing
/// up to capacity of them, JJ_DEBUG_LINE_FLOATS floats each. Returns how
/// many there are in all (more than capacity: call again with more room),
/// or -1 when the library has no debug renderer.
JJ_API int32_t jj_debug_lines(int64_t world, uint32_t flags, float* out,
                              int32_t capacity);

#ifdef __cplusplus
}
#endif

#endif  // JJ_H_
