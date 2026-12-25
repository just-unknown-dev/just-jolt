// AUTO-GENERATED - do not edit.
// Regenerate with: dart tool/generate_web.dart
//
// Only in the web's library (tool/build_web.dart).
//
// JavaScript passes a 64-bit integer to WebAssembly as a BigInt. Here every
// handle fits the 53 bits a double holds exactly (jj_capi.cpp, "Handles"),
// so each function with one gets a twin that takes and returns doubles.

#include <cstddef>
#include <cstdint>

#include "jj.h"

namespace {

/// A pointer parameter, as whatever pointer the function takes.
struct Any {
  void* p;
  template <typename T>
  operator T*() const { return static_cast<T*>(p); }
};

}  // namespace

extern "C" {

double jjw_JPH_Shape_GetUserData(void* shape) { return double(int64_t(JPH_Shape_GetUserData(Any{shape}))); }
void jjw_JPH_Shape_SetUserData(void* shape, double userData) { JPH_Shape_SetUserData(Any{shape}, uint64_t(int64_t(userData))); }
void jjw_JPH_BodyInterface_SetUserData(void* bodyInterface, uint32_t bodyId, double inUserData) { JPH_BodyInterface_SetUserData(Any{bodyInterface}, bodyId, uint64_t(int64_t(inUserData))); }
double jjw_JPH_BodyInterface_GetUserData(void* bodyInterface, uint32_t bodyId) { return double(int64_t(JPH_BodyInterface_GetUserData(Any{bodyInterface}, bodyId))); }
double jjw_jj_world_create(void* settings) { return double(int64_t(jj_world_create(Any{settings}))); }
void jjw_jj_world_destroy(double world) { jj_world_destroy(int64_t(world)); }
bool jjw_jj_world_valid(double world) { return jj_world_valid(int64_t(world)); }
uint32_t jjw_jj_world_handle_tag(double world) { return jj_world_handle_tag(int64_t(world)); }
void* jjw_jj_world_joltc(double world) { return (void*)jj_world_joltc(int64_t(world)); }
int32_t jjw_jj_world_step(double world, float dt, int32_t collisionSteps) { return jj_world_step(int64_t(world), dt, collisionSteps); }
void jjw_jj_world_set_gravity(double world, void* gravity) { jj_world_set_gravity(int64_t(world), Any{gravity}); }
void jjw_jj_world_optimize(double world) { jj_world_optimize(int64_t(world)); }
void jjw_jj_world_set_collision_grid(double world, void* collides) { jj_world_set_collision_grid(int64_t(world), Any{collides}); }
int32_t jjw_jj_world_body_count(double world) { return jj_world_body_count(int64_t(world)); }
double jjw_jj_body_create(double world, void* shape, void* settings) { return double(int64_t(jj_body_create(int64_t(world), Any{shape}, Any{settings}))); }
void jjw_jj_body_destroy(double body) { jj_body_destroy(int64_t(body)); }
bool jjw_jj_body_valid(double body) { return jj_body_valid(int64_t(body)); }
void jjw_jj_body_set_layer(double body, int32_t layer) { jj_body_set_layer(int64_t(body), layer); }
int32_t jjw_jj_get_transforms(double world, void* bodies, int32_t count, void* out) { return jj_get_transforms(int64_t(world), Any{bodies}, count, Any{out}); }
int32_t jjw_jj_get_active_transforms(double world, void* outBodies, void* out, int32_t capacity) { return jj_get_active_transforms(int64_t(world), Any{outBodies}, Any{out}, capacity); }
int32_t jjw_jj_drain_events(double world, void* out, int32_t capacity) { return jj_drain_events(int64_t(world), Any{out}, capacity); }
int32_t jjw_jj_pending_events(double world) { return jj_pending_events(int64_t(world)); }
int32_t jjw_jj_raycast(double world, void* origin, void* direction, uint32_t layerMask, double ignoreBody, uint32_t flags, void* out, int32_t capacity) { return jj_raycast(int64_t(world), Any{origin}, Any{direction}, layerMask, int64_t(ignoreBody), flags, Any{out}, capacity); }
int32_t jjw_jj_shape_cast(double world, void* shape, void* pose, void* direction, uint32_t layerMask, double ignoreBody, uint32_t flags, void* out, int32_t capacity) { return jj_shape_cast(int64_t(world), Any{shape}, Any{pose}, Any{direction}, layerMask, int64_t(ignoreBody), flags, Any{out}, capacity); }
int32_t jjw_jj_overlap(double world, void* shape, void* pose, uint32_t layerMask, double ignoreBody, uint32_t flags, void* out, int32_t capacity) { return jj_overlap(int64_t(world), Any{shape}, Any{pose}, layerMask, int64_t(ignoreBody), flags, Any{out}, capacity); }
double jjw_jj_joint_create(double world, double bodyA, double bodyB, void* settings) { return double(int64_t(jj_joint_create(int64_t(world), int64_t(bodyA), int64_t(bodyB), Any{settings}))); }
void jjw_jj_joint_destroy(double joint) { jj_joint_destroy(int64_t(joint)); }
bool jjw_jj_joint_valid(double joint) { return jj_joint_valid(int64_t(joint)); }
void jjw_jj_joint_set_enabled(double joint, bool enabled) { jj_joint_set_enabled(int64_t(joint), enabled); }
void jjw_jj_joint_set_motor(double joint, int32_t state, float target) { jj_joint_set_motor(int64_t(joint), state, target); }
float jjw_jj_joint_value(double joint) { return jj_joint_value(int64_t(joint)); }
double jjw_jj_ragdoll_create(double world, void* parts, int32_t count, void* settings) { return double(int64_t(jj_ragdoll_create(int64_t(world), Any{parts}, count, Any{settings}))); }
void jjw_jj_ragdoll_destroy(double ragdoll) { jj_ragdoll_destroy(int64_t(ragdoll)); }
bool jjw_jj_ragdoll_valid(double ragdoll) { return jj_ragdoll_valid(int64_t(ragdoll)); }
int32_t jjw_jj_ragdoll_part_count(double ragdoll) { return jj_ragdoll_part_count(int64_t(ragdoll)); }
double jjw_jj_ragdoll_body(double ragdoll, int32_t part1) { return double(int64_t(jj_ragdoll_body(int64_t(ragdoll), part1))); }
void jjw_jj_ragdoll_set_pose(double ragdoll, void* transforms, void* velocities) { jj_ragdoll_set_pose(int64_t(ragdoll), Any{transforms}, Any{velocities}); }
int32_t jjw_jj_ragdoll_read_pose(double ragdoll, void* out, int32_t capacity) { return jj_ragdoll_read_pose(int64_t(ragdoll), Any{out}, capacity); }
void jjw_jj_ragdoll_drive(double ragdoll, void* transforms, float dt) { jj_ragdoll_drive(int64_t(ragdoll), Any{transforms}, dt); }
void jjw_jj_ragdoll_add_impulse(double ragdoll, int32_t part1, void* impulse) { jj_ragdoll_add_impulse(int64_t(ragdoll), part1, Any{impulse}); }
int32_t jjw_jj_world_ragdoll_count(double world) { return jj_world_ragdoll_count(int64_t(world)); }
double jjw_jj_vehicle_create(double body, void* settings) { return double(int64_t(jj_vehicle_create(int64_t(body), Any{settings}))); }
void jjw_jj_vehicle_destroy(double vehicle) { jj_vehicle_destroy(int64_t(vehicle)); }
bool jjw_jj_vehicle_valid(double vehicle) { return jj_vehicle_valid(int64_t(vehicle)); }
double jjw_jj_vehicle_body(double vehicle) { return double(int64_t(jj_vehicle_body(int64_t(vehicle)))); }
int32_t jjw_jj_vehicle_wheel_count(double vehicle) { return jj_vehicle_wheel_count(int64_t(vehicle)); }
void jjw_jj_vehicle_set_input(double vehicle, float forward, float right, float brake, float handBrake) { jj_vehicle_set_input(int64_t(vehicle), forward, right, brake, handBrake); }
int32_t jjw_jj_vehicle_state(double vehicle, void* out, void* wheels, int32_t capacity) { return jj_vehicle_state(int64_t(vehicle), Any{out}, Any{wheels}, capacity); }
int32_t jjw_jj_vehicle_wheel_transforms(double vehicle, void* out, int32_t capacity) { return jj_vehicle_wheel_transforms(int64_t(vehicle), Any{out}, capacity); }
void jjw_jj_vehicle_reset(double vehicle) { jj_vehicle_reset(int64_t(vehicle)); }
int32_t jjw_jj_world_vehicle_count(double world) { return jj_world_vehicle_count(int64_t(world)); }
double jjw_jj_character_create(double world, void* settings, void* position) { return double(int64_t(jj_character_create(int64_t(world), Any{settings}, Any{position}))); }
void jjw_jj_character_destroy(double character) { jj_character_destroy(int64_t(character)); }
bool jjw_jj_character_valid(double character) { return jj_character_valid(int64_t(character)); }
double jjw_jj_character_inner_body(double character) { return double(int64_t(jj_character_inner_body(int64_t(character)))); }
void jjw_jj_character_step(double character, float dt, void* velocity, void* gravity, void* stepDown, void* stepUp, void* out) { jj_character_step(int64_t(character), dt, Any{velocity}, Any{gravity}, Any{stepDown}, Any{stepUp}, Any{out}); }
void jjw_jj_character_state(double character, void* out) { jj_character_state(int64_t(character), Any{out}); }
void jjw_jj_character_set_position(double character, void* position) { jj_character_set_position(int64_t(character), Any{position}); }
int32_t jjw_jj_character_contacts(double character, void* out, int32_t capacity) { return jj_character_contacts(int64_t(character), Any{out}, capacity); }
int32_t jjw_jj_debug_lines(double world, uint32_t flags, void* out, int32_t capacity) { return jj_debug_lines(int64_t(world), flags, Any{out}, capacity); }

}  // extern "C"

// The layouts lib/src/web/bindings.g.dart reads and writes.
static_assert(sizeof(JPH_Vec3) == 12, "JPH_Vec3");
static_assert(offsetof(JPH_Vec3, x) == 0, "JPH_Vec3.x");
static_assert(offsetof(JPH_Vec3, y) == 4, "JPH_Vec3.y");
static_assert(offsetof(JPH_Vec3, z) == 8, "JPH_Vec3.z");
static_assert(sizeof(JPH_Quat) == 16, "JPH_Quat");
static_assert(offsetof(JPH_Quat, x) == 0, "JPH_Quat.x");
static_assert(offsetof(JPH_Quat, y) == 4, "JPH_Quat.y");
static_assert(offsetof(JPH_Quat, z) == 8, "JPH_Quat.z");
static_assert(offsetof(JPH_Quat, w) == 12, "JPH_Quat.w");
static_assert(sizeof(JPH_AABox) == 24, "JPH_AABox");
static_assert(offsetof(JPH_AABox, min) == 0, "JPH_AABox.min");
static_assert(offsetof(JPH_AABox, max) == 12, "JPH_AABox.max");
static_assert(sizeof(JPH_IndexedTriangle) == 20, "JPH_IndexedTriangle");
static_assert(offsetof(JPH_IndexedTriangle, i1) == 0, "JPH_IndexedTriangle.i1");
static_assert(offsetof(JPH_IndexedTriangle, i2) == 4, "JPH_IndexedTriangle.i2");
static_assert(offsetof(JPH_IndexedTriangle, i3) == 8, "JPH_IndexedTriangle.i3");
static_assert(offsetof(JPH_IndexedTriangle, materialIndex) == 12, "JPH_IndexedTriangle.materialIndex");
static_assert(offsetof(JPH_IndexedTriangle, userData) == 16, "JPH_IndexedTriangle.userData");
static_assert(sizeof(JPH_Mat4) == 64, "JPH_Mat4");
static_assert(offsetof(JPH_Mat4, column) == 0, "JPH_Mat4.column");
static_assert(sizeof(JPH_Vec4) == 16, "JPH_Vec4");
static_assert(offsetof(JPH_Vec4, x) == 0, "JPH_Vec4.x");
static_assert(offsetof(JPH_Vec4, y) == 4, "JPH_Vec4.y");
static_assert(offsetof(JPH_Vec4, z) == 8, "JPH_Vec4.z");
static_assert(offsetof(JPH_Vec4, w) == 12, "JPH_Vec4.w");
static_assert(sizeof(JPH_MassProperties) == 68, "JPH_MassProperties");
static_assert(offsetof(JPH_MassProperties, mass) == 0, "JPH_MassProperties.mass");
static_assert(offsetof(JPH_MassProperties, inertia) == 4, "JPH_MassProperties.inertia");
static_assert(sizeof(JPH_SupportingFace) == 388, "JPH_SupportingFace");
static_assert(offsetof(JPH_SupportingFace, count) == 0, "JPH_SupportingFace.count");
static_assert(offsetof(JPH_SupportingFace, vertices) == 4, "JPH_SupportingFace.vertices");
static_assert(sizeof(JPH_RayCastResult) == 12, "JPH_RayCastResult");
static_assert(offsetof(JPH_RayCastResult, bodyID) == 0, "JPH_RayCastResult.bodyID");
static_assert(offsetof(JPH_RayCastResult, fraction) == 4, "JPH_RayCastResult.fraction");
static_assert(offsetof(JPH_RayCastResult, subShapeID2) == 8, "JPH_RayCastResult.subShapeID2");
static_assert(sizeof(JPH_RayCastSettings) == 12, "JPH_RayCastSettings");
static_assert(offsetof(JPH_RayCastSettings, backFaceModeTriangles) == 0, "JPH_RayCastSettings.backFaceModeTriangles");
static_assert(offsetof(JPH_RayCastSettings, backFaceModeConvex) == 4, "JPH_RayCastSettings.backFaceModeConvex");
static_assert(offsetof(JPH_RayCastSettings, treatConvexAsSolid) == 8, "JPH_RayCastSettings.treatConvexAsSolid");
static_assert(sizeof(JPH_CollidePointResult) == 8, "JPH_CollidePointResult");
static_assert(offsetof(JPH_CollidePointResult, bodyID) == 0, "JPH_CollidePointResult.bodyID");
static_assert(offsetof(JPH_CollidePointResult, subShapeID2) == 4, "JPH_CollidePointResult.subShapeID2");
static_assert(sizeof(JPH_Triangle) == 40, "JPH_Triangle");
static_assert(offsetof(JPH_Triangle, v1) == 0, "JPH_Triangle.v1");
static_assert(offsetof(JPH_Triangle, v2) == 12, "JPH_Triangle.v2");
static_assert(offsetof(JPH_Triangle, v3) == 24, "JPH_Triangle.v3");
static_assert(offsetof(JPH_Triangle, materialIndex) == 36, "JPH_Triangle.materialIndex");
static_assert(sizeof(JPH_CollisionGroup) == 12, "JPH_CollisionGroup");
static_assert(offsetof(JPH_CollisionGroup, groupFilter) == 0, "JPH_CollisionGroup.groupFilter");
static_assert(offsetof(JPH_CollisionGroup, groupID) == 4, "JPH_CollisionGroup.groupID");
static_assert(offsetof(JPH_CollisionGroup, subGroupID) == 8, "JPH_CollisionGroup.subGroupID");
static_assert(sizeof(JJ_WorldSettings) == 100, "JJ_WorldSettings");
static_assert(offsetof(JJ_WorldSettings, gravity) == 0, "JJ_WorldSettings.gravity");
static_assert(offsetof(JJ_WorldSettings, collides) == 12, "JJ_WorldSettings.collides");
static_assert(offsetof(JJ_WorldSettings, maxBodies) == 76, "JJ_WorldSettings.maxBodies");
static_assert(offsetof(JJ_WorldSettings, maxBodyPairs) == 80, "JJ_WorldSettings.maxBodyPairs");
static_assert(offsetof(JJ_WorldSettings, maxContactConstraints) == 84, "JJ_WorldSettings.maxContactConstraints");
static_assert(offsetof(JJ_WorldSettings, tempAllocatorBytes) == 88, "JJ_WorldSettings.tempAllocatorBytes");
static_assert(offsetof(JJ_WorldSettings, reportContactStay) == 92, "JJ_WorldSettings.reportContactStay");
static_assert(offsetof(JJ_WorldSettings, reportActivation) == 93, "JJ_WorldSettings.reportActivation");
static_assert(offsetof(JJ_WorldSettings, restitutionCombine) == 96, "JJ_WorldSettings.restitutionCombine");
static_assert(sizeof(JJ_BodySettings) == 104, "JJ_BodySettings");
static_assert(offsetof(JJ_BodySettings, position) == 0, "JJ_BodySettings.position");
static_assert(offsetof(JJ_BodySettings, rotation) == 12, "JJ_BodySettings.rotation");
static_assert(offsetof(JJ_BodySettings, linearVelocity) == 28, "JJ_BodySettings.linearVelocity");
static_assert(offsetof(JJ_BodySettings, angularVelocity) == 40, "JJ_BodySettings.angularVelocity");
static_assert(offsetof(JJ_BodySettings, motionType) == 52, "JJ_BodySettings.motionType");
static_assert(offsetof(JJ_BodySettings, motionQuality) == 56, "JJ_BodySettings.motionQuality");
static_assert(offsetof(JJ_BodySettings, layer) == 60, "JJ_BodySettings.layer");
static_assert(offsetof(JJ_BodySettings, allowedDofs) == 64, "JJ_BodySettings.allowedDofs");
static_assert(offsetof(JJ_BodySettings, friction) == 68, "JJ_BodySettings.friction");
static_assert(offsetof(JJ_BodySettings, restitution) == 72, "JJ_BodySettings.restitution");
static_assert(offsetof(JJ_BodySettings, linearDamping) == 76, "JJ_BodySettings.linearDamping");
static_assert(offsetof(JJ_BodySettings, angularDamping) == 80, "JJ_BodySettings.angularDamping");
static_assert(offsetof(JJ_BodySettings, gravityFactor) == 84, "JJ_BodySettings.gravityFactor");
static_assert(offsetof(JJ_BodySettings, mass) == 88, "JJ_BodySettings.mass");
static_assert(offsetof(JJ_BodySettings, isSensor) == 92, "JJ_BodySettings.isSensor");
static_assert(offsetof(JJ_BodySettings, allowSleeping) == 93, "JJ_BodySettings.allowSleeping");
static_assert(offsetof(JJ_BodySettings, enhancedInternalEdgeRemoval) == 94, "JJ_BodySettings.enhancedInternalEdgeRemoval");
static_assert(offsetof(JJ_BodySettings, userData) == 96, "JJ_BodySettings.userData");
static_assert(sizeof(JJ_Event) == 56, "JJ_Event");
static_assert(offsetof(JJ_Event, type) == 0, "JJ_Event.type");
static_assert(offsetof(JJ_Event, bodyA) == 8, "JJ_Event.bodyA");
static_assert(offsetof(JJ_Event, bodyB) == 16, "JJ_Event.bodyB");
static_assert(offsetof(JJ_Event, point) == 24, "JJ_Event.point");
static_assert(offsetof(JJ_Event, normal) == 36, "JJ_Event.normal");
static_assert(offsetof(JJ_Event, depth) == 48, "JJ_Event.depth");
static_assert(sizeof(JJ_Hit) == 40, "JJ_Hit");
static_assert(offsetof(JJ_Hit, body) == 0, "JJ_Hit.body");
static_assert(offsetof(JJ_Hit, fraction) == 8, "JJ_Hit.fraction");
static_assert(offsetof(JJ_Hit, point) == 12, "JJ_Hit.point");
static_assert(offsetof(JJ_Hit, normal) == 24, "JJ_Hit.normal");
static_assert(offsetof(JJ_Hit, depth) == 36, "JJ_Hit.depth");
static_assert(sizeof(JJ_JointSettings) == 144, "JJ_JointSettings");
static_assert(offsetof(JJ_JointSettings, kind) == 0, "JJ_JointSettings.kind");
static_assert(offsetof(JJ_JointSettings, pointA) == 4, "JJ_JointSettings.pointA");
static_assert(offsetof(JJ_JointSettings, pointB) == 16, "JJ_JointSettings.pointB");
static_assert(offsetof(JJ_JointSettings, axis) == 28, "JJ_JointSettings.axis");
static_assert(offsetof(JJ_JointSettings, normal) == 40, "JJ_JointSettings.normal");
static_assert(offsetof(JJ_JointSettings, hasLimits) == 52, "JJ_JointSettings.hasLimits");
static_assert(offsetof(JJ_JointSettings, limitMin) == 56, "JJ_JointSettings.limitMin");
static_assert(offsetof(JJ_JointSettings, limitMax) == 60, "JJ_JointSettings.limitMax");
static_assert(offsetof(JJ_JointSettings, springFrequency) == 64, "JJ_JointSettings.springFrequency");
static_assert(offsetof(JJ_JointSettings, springDamping) == 68, "JJ_JointSettings.springDamping");
static_assert(offsetof(JJ_JointSettings, maxFriction) == 72, "JJ_JointSettings.maxFriction");
static_assert(offsetof(JJ_JointSettings, motorState) == 76, "JJ_JointSettings.motorState");
static_assert(offsetof(JJ_JointSettings, motorTarget) == 80, "JJ_JointSettings.motorTarget");
static_assert(offsetof(JJ_JointSettings, motorMaxForce) == 84, "JJ_JointSettings.motorMaxForce");
static_assert(offsetof(JJ_JointSettings, sixDofFree) == 88, "JJ_JointSettings.sixDofFree");
static_assert(offsetof(JJ_JointSettings, sixDofFixed) == 92, "JJ_JointSettings.sixDofFixed");
static_assert(offsetof(JJ_JointSettings, sixDofMin) == 96, "JJ_JointSettings.sixDofMin");
static_assert(offsetof(JJ_JointSettings, sixDofMax) == 120, "JJ_JointSettings.sixDofMax");
static_assert(sizeof(JJ_CharacterSettings) == 64, "JJ_CharacterSettings");
static_assert(offsetof(JJ_CharacterSettings, radius) == 0, "JJ_CharacterSettings.radius");
static_assert(offsetof(JJ_CharacterSettings, halfHeight) == 4, "JJ_CharacterSettings.halfHeight");
static_assert(offsetof(JJ_CharacterSettings, up) == 8, "JJ_CharacterSettings.up");
static_assert(offsetof(JJ_CharacterSettings, maxSlopeAngle) == 20, "JJ_CharacterSettings.maxSlopeAngle");
static_assert(offsetof(JJ_CharacterSettings, mass) == 24, "JJ_CharacterSettings.mass");
static_assert(offsetof(JJ_CharacterSettings, maxStrength) == 28, "JJ_CharacterSettings.maxStrength");
static_assert(offsetof(JJ_CharacterSettings, padding) == 32, "JJ_CharacterSettings.padding");
static_assert(offsetof(JJ_CharacterSettings, predictiveContactDistance) == 36, "JJ_CharacterSettings.predictiveContactDistance");
static_assert(offsetof(JJ_CharacterSettings, penetrationRecoverySpeed) == 40, "JJ_CharacterSettings.penetrationRecoverySpeed");
static_assert(offsetof(JJ_CharacterSettings, layer) == 44, "JJ_CharacterSettings.layer");
static_assert(offsetof(JJ_CharacterSettings, innerBody) == 48, "JJ_CharacterSettings.innerBody");
static_assert(offsetof(JJ_CharacterSettings, enhancedInternalEdgeRemoval) == 49, "JJ_CharacterSettings.enhancedInternalEdgeRemoval");
static_assert(offsetof(JJ_CharacterSettings, userData) == 56, "JJ_CharacterSettings.userData");
static_assert(sizeof(JJ_CharacterState) == 80, "JJ_CharacterState");
static_assert(offsetof(JJ_CharacterState, position) == 0, "JJ_CharacterState.position");
static_assert(offsetof(JJ_CharacterState, velocity) == 12, "JJ_CharacterState.velocity");
static_assert(offsetof(JJ_CharacterState, groundState) == 24, "JJ_CharacterState.groundState");
static_assert(offsetof(JJ_CharacterState, groundNormal) == 28, "JJ_CharacterState.groundNormal");
static_assert(offsetof(JJ_CharacterState, groundVelocity) == 40, "JJ_CharacterState.groundVelocity");
static_assert(offsetof(JJ_CharacterState, groundPosition) == 52, "JJ_CharacterState.groundPosition");
static_assert(offsetof(JJ_CharacterState, groundBody) == 64, "JJ_CharacterState.groundBody");
static_assert(offsetof(JJ_CharacterState, contactCount) == 72, "JJ_CharacterState.contactCount");
static_assert(sizeof(JJ_CharacterContact) == 64, "JJ_CharacterContact");
static_assert(offsetof(JJ_CharacterContact, body) == 0, "JJ_CharacterContact.body");
static_assert(offsetof(JJ_CharacterContact, character) == 8, "JJ_CharacterContact.character");
static_assert(offsetof(JJ_CharacterContact, position) == 16, "JJ_CharacterContact.position");
static_assert(offsetof(JJ_CharacterContact, normal) == 28, "JJ_CharacterContact.normal");
static_assert(offsetof(JJ_CharacterContact, velocity) == 40, "JJ_CharacterContact.velocity");
static_assert(offsetof(JJ_CharacterContact, distance) == 52, "JJ_CharacterContact.distance");
static_assert(offsetof(JJ_CharacterContact, isSensor) == 56, "JJ_CharacterContact.isSensor");
static_assert(offsetof(JJ_CharacterContact, hadCollision) == 57, "JJ_CharacterContact.hadCollision");
static_assert(sizeof(JJ_RagdollPart) == 96, "JJ_RagdollPart");
static_assert(offsetof(JJ_RagdollPart, parent) == 0, "JJ_RagdollPart.parent");
static_assert(offsetof(JJ_RagdollPart, shape) == 4, "JJ_RagdollPart.shape");
static_assert(offsetof(JJ_RagdollPart, position) == 8, "JJ_RagdollPart.position");
static_assert(offsetof(JJ_RagdollPart, rotation) == 20, "JJ_RagdollPart.rotation");
static_assert(offsetof(JJ_RagdollPart, mass) == 36, "JJ_RagdollPart.mass");
static_assert(offsetof(JJ_RagdollPart, pivot) == 40, "JJ_RagdollPart.pivot");
static_assert(offsetof(JJ_RagdollPart, twistAxis) == 52, "JJ_RagdollPart.twistAxis");
static_assert(offsetof(JJ_RagdollPart, planeAxis) == 64, "JJ_RagdollPart.planeAxis");
static_assert(offsetof(JJ_RagdollPart, normalHalfCone) == 76, "JJ_RagdollPart.normalHalfCone");
static_assert(offsetof(JJ_RagdollPart, planeHalfCone) == 80, "JJ_RagdollPart.planeHalfCone");
static_assert(offsetof(JJ_RagdollPart, twistMin) == 84, "JJ_RagdollPart.twistMin");
static_assert(offsetof(JJ_RagdollPart, twistMax) == 88, "JJ_RagdollPart.twistMax");
static_assert(offsetof(JJ_RagdollPart, maxFrictionTorque) == 92, "JJ_RagdollPart.maxFrictionTorque");
static_assert(sizeof(JJ_RagdollSettings) == 40, "JJ_RagdollSettings");
static_assert(offsetof(JJ_RagdollSettings, layer) == 0, "JJ_RagdollSettings.layer");
static_assert(offsetof(JJ_RagdollSettings, friction) == 4, "JJ_RagdollSettings.friction");
static_assert(offsetof(JJ_RagdollSettings, restitution) == 8, "JJ_RagdollSettings.restitution");
static_assert(offsetof(JJ_RagdollSettings, linearDamping) == 12, "JJ_RagdollSettings.linearDamping");
static_assert(offsetof(JJ_RagdollSettings, angularDamping) == 16, "JJ_RagdollSettings.angularDamping");
static_assert(offsetof(JJ_RagdollSettings, gravityFactor) == 20, "JJ_RagdollSettings.gravityFactor");
static_assert(offsetof(JJ_RagdollSettings, motionQuality) == 24, "JJ_RagdollSettings.motionQuality");
static_assert(offsetof(JJ_RagdollSettings, userData) == 32, "JJ_RagdollSettings.userData");
static_assert(sizeof(JJ_VehicleWheel) == 72, "JJ_VehicleWheel");
static_assert(offsetof(JJ_VehicleWheel, position) == 0, "JJ_VehicleWheel.position");
static_assert(offsetof(JJ_VehicleWheel, suspensionMinLength) == 12, "JJ_VehicleWheel.suspensionMinLength");
static_assert(offsetof(JJ_VehicleWheel, suspensionMaxLength) == 16, "JJ_VehicleWheel.suspensionMaxLength");
static_assert(offsetof(JJ_VehicleWheel, suspensionPreload) == 20, "JJ_VehicleWheel.suspensionPreload");
static_assert(offsetof(JJ_VehicleWheel, suspensionFrequency) == 24, "JJ_VehicleWheel.suspensionFrequency");
static_assert(offsetof(JJ_VehicleWheel, suspensionDamping) == 28, "JJ_VehicleWheel.suspensionDamping");
static_assert(offsetof(JJ_VehicleWheel, radius) == 32, "JJ_VehicleWheel.radius");
static_assert(offsetof(JJ_VehicleWheel, width) == 36, "JJ_VehicleWheel.width");
static_assert(offsetof(JJ_VehicleWheel, maxSteerAngle) == 40, "JJ_VehicleWheel.maxSteerAngle");
static_assert(offsetof(JJ_VehicleWheel, driven) == 44, "JJ_VehicleWheel.driven");
static_assert(offsetof(JJ_VehicleWheel, maxBrakeTorque) == 48, "JJ_VehicleWheel.maxBrakeTorque");
static_assert(offsetof(JJ_VehicleWheel, maxHandBrakeTorque) == 52, "JJ_VehicleWheel.maxHandBrakeTorque");
static_assert(offsetof(JJ_VehicleWheel, longitudinalGrip) == 56, "JJ_VehicleWheel.longitudinalGrip");
static_assert(offsetof(JJ_VehicleWheel, lateralGrip) == 60, "JJ_VehicleWheel.lateralGrip");
static_assert(offsetof(JJ_VehicleWheel, inertia) == 64, "JJ_VehicleWheel.inertia");
static_assert(offsetof(JJ_VehicleWheel, angularDamping) == 68, "JJ_VehicleWheel.angularDamping");
static_assert(sizeof(JJ_VehicleSettings) == 712, "JJ_VehicleSettings");
static_assert(offsetof(JJ_VehicleSettings, up) == 0, "JJ_VehicleSettings.up");
static_assert(offsetof(JJ_VehicleSettings, forward) == 12, "JJ_VehicleSettings.forward");
static_assert(offsetof(JJ_VehicleSettings, maxPitchRollAngle) == 24, "JJ_VehicleSettings.maxPitchRollAngle");
static_assert(offsetof(JJ_VehicleSettings, centerOfMassOffset) == 28, "JJ_VehicleSettings.centerOfMassOffset");
static_assert(offsetof(JJ_VehicleSettings, maxSlopeAngle) == 40, "JJ_VehicleSettings.maxSlopeAngle");
static_assert(offsetof(JJ_VehicleSettings, engineMaxTorque) == 44, "JJ_VehicleSettings.engineMaxTorque");
static_assert(offsetof(JJ_VehicleSettings, engineMinRpm) == 48, "JJ_VehicleSettings.engineMinRpm");
static_assert(offsetof(JJ_VehicleSettings, engineMaxRpm) == 52, "JJ_VehicleSettings.engineMaxRpm");
static_assert(offsetof(JJ_VehicleSettings, engineInertia) == 56, "JJ_VehicleSettings.engineInertia");
static_assert(offsetof(JJ_VehicleSettings, engineAngularDamping) == 60, "JJ_VehicleSettings.engineAngularDamping");
static_assert(offsetof(JJ_VehicleSettings, gearCount) == 64, "JJ_VehicleSettings.gearCount");
static_assert(offsetof(JJ_VehicleSettings, gearRatios) == 68, "JJ_VehicleSettings.gearRatios");
static_assert(offsetof(JJ_VehicleSettings, reverseGearRatio) == 100, "JJ_VehicleSettings.reverseGearRatio");
static_assert(offsetof(JJ_VehicleSettings, shiftUpRpm) == 104, "JJ_VehicleSettings.shiftUpRpm");
static_assert(offsetof(JJ_VehicleSettings, shiftDownRpm) == 108, "JJ_VehicleSettings.shiftDownRpm");
static_assert(offsetof(JJ_VehicleSettings, switchTime) == 112, "JJ_VehicleSettings.switchTime");
static_assert(offsetof(JJ_VehicleSettings, clutchStrength) == 116, "JJ_VehicleSettings.clutchStrength");
static_assert(offsetof(JJ_VehicleSettings, differentialRatio) == 120, "JJ_VehicleSettings.differentialRatio");
static_assert(offsetof(JJ_VehicleSettings, limitedSlipRatio) == 124, "JJ_VehicleSettings.limitedSlipRatio");
static_assert(offsetof(JJ_VehicleSettings, antiRollStiffness) == 128, "JJ_VehicleSettings.antiRollStiffness");
static_assert(offsetof(JJ_VehicleSettings, wheelCount) == 132, "JJ_VehicleSettings.wheelCount");
static_assert(offsetof(JJ_VehicleSettings, wheels) == 136, "JJ_VehicleSettings.wheels");
static_assert(sizeof(JJ_VehicleState) == 24, "JJ_VehicleState");
static_assert(offsetof(JJ_VehicleState, forwardSpeed) == 0, "JJ_VehicleState.forwardSpeed");
static_assert(offsetof(JJ_VehicleState, rpm) == 4, "JJ_VehicleState.rpm");
static_assert(offsetof(JJ_VehicleState, gear) == 8, "JJ_VehicleState.gear");
static_assert(offsetof(JJ_VehicleState, clutch) == 12, "JJ_VehicleState.clutch");
static_assert(offsetof(JJ_VehicleState, wheelsOnGround) == 16, "JJ_VehicleState.wheelsOnGround");
static_assert(offsetof(JJ_VehicleState, awake) == 20, "JJ_VehicleState.awake");
static_assert(sizeof(JJ_WheelState) == 64, "JJ_WheelState");
static_assert(offsetof(JJ_WheelState, hasContact) == 0, "JJ_WheelState.hasContact");
static_assert(offsetof(JJ_WheelState, contactBody) == 8, "JJ_WheelState.contactBody");
static_assert(offsetof(JJ_WheelState, contactPoint) == 16, "JJ_WheelState.contactPoint");
static_assert(offsetof(JJ_WheelState, contactNormal) == 28, "JJ_WheelState.contactNormal");
static_assert(offsetof(JJ_WheelState, suspensionLength) == 40, "JJ_WheelState.suspensionLength");
static_assert(offsetof(JJ_WheelState, angularVelocity) == 44, "JJ_WheelState.angularVelocity");
static_assert(offsetof(JJ_WheelState, rotationAngle) == 48, "JJ_WheelState.rotationAngle");
static_assert(offsetof(JJ_WheelState, steerAngle) == 52, "JJ_WheelState.steerAngle");
static_assert(offsetof(JJ_WheelState, longitudinalSlip) == 56, "JJ_WheelState.longitudinalSlip");
static_assert(offsetof(JJ_WheelState, lateralSlip) == 60, "JJ_WheelState.lateralSlip");
