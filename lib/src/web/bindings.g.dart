// AUTO-GENERATED — do not edit.
// Regenerate with: dart tool/generate_web.dart
// ignore_for_file: type=lint, camel_case_types, non_constant_identifier_names, unused_field

/// The web's bindings: what lib/src/native/bindings.g.dart declares, over
/// the WebAssembly library and its memory.
library;

import 'dart:js_interop';

import 'library.dart';
import 'memory.dart';

/// The library's exports. A name starting with `jjw_` takes and returns its
/// 64-bit integers as doubles (src/web/jj_web.g.cpp).
extension type _Library(JSObject _) implements JSObject {
  external int JPH_PhysicsSystem_GetBodyInterface(int system);
  external int JPH_PhysicsSystem_GetBodyInterfaceNoLock(int system);
  external void JPH_ShapeSettings_Destroy(int settings);
  external void JPH_Shape_Destroy(int shape);
  external int JPH_Shape_GetType(int shape);
  external int JPH_Shape_GetSubType(int shape);
  external double jjw_JPH_Shape_GetUserData(int shape);
  external void jjw_JPH_Shape_SetUserData(int shape, double userData);
  external int JPH_Shape_MustBeStatic(int shape);
  external void JPH_Shape_GetCenterOfMass(int shape, int result);
  external void JPH_Shape_GetLocalBounds(int shape, int result);
  external int JPH_Shape_GetSubShapeIDBitsRecursive(int shape);
  external void JPH_Shape_GetWorldSpaceBounds(
    int shape,
    int centerOfMassTransform,
    int scale,
    int result,
  );
  external double JPH_Shape_GetInnerRadius(int shape);
  external void JPH_Shape_GetMassProperties(int shape, int result);
  external int JPH_Shape_GetLeafShape(int shape, int subShapeID, int remainder);
  external int JPH_Shape_GetMaterial(int shape, int subShapeID);
  external void JPH_Shape_GetSurfaceNormal(
    int shape,
    int subShapeID,
    int localPosition,
    int normal,
  );
  external void JPH_Shape_GetSupportingFace(
    int shape,
    int subShapeID,
    int direction,
    int scale,
    int centerOfMassTransform,
    int outVertices,
  );
  external double JPH_Shape_GetVolume(int shape);
  external int JPH_Shape_IsValidScale(int shape, int scale);
  external void JPH_Shape_MakeScaleValid(int shape, int scale, int result);
  external int JPH_Shape_ScaleShape(int shape, int scale);
  external int JPH_Shape_CastRay(int shape, int origin, int direction, int hit);
  external int JPH_Shape_CollidePoint(int shape, int point, int shapeFilter);
  external int JPH_BoxShapeSettings_Create(int halfExtent, double convexRadius);
  external int JPH_BoxShapeSettings_CreateShape(int settings);
  external int JPH_BoxShape_Create(int halfExtent, double convexRadius);
  external void JPH_BoxShape_GetHalfExtent(int shape, int halfExtent);
  external double JPH_BoxShape_GetConvexRadius(int shape);
  external int JPH_SphereShapeSettings_Create(double radius);
  external int JPH_SphereShapeSettings_CreateShape(int settings);
  external double JPH_SphereShapeSettings_GetRadius(int settings);
  external void JPH_SphereShapeSettings_SetRadius(int settings, double radius);
  external int JPH_SphereShape_Create(double radius);
  external double JPH_SphereShape_GetRadius(int shape);
  external int JPH_CapsuleShapeSettings_Create(
    double halfHeightOfCylinder,
    double radius,
  );
  external int JPH_CapsuleShapeSettings_CreateShape(int settings);
  external int JPH_CapsuleShape_Create(
    double halfHeightOfCylinder,
    double radius,
  );
  external double JPH_CapsuleShape_GetRadius(int shape);
  external double JPH_CapsuleShape_GetHalfHeightOfCylinder(int shape);
  external int JPH_CylinderShapeSettings_Create(
    double halfHeight,
    double radius,
    double convexRadius,
  );
  external int JPH_CylinderShapeSettings_CreateShape(int settings);
  external int JPH_CylinderShape_Create(double halfHeight, double radius);
  external double JPH_CylinderShape_GetRadius(int shape);
  external double JPH_CylinderShape_GetHalfHeight(int shape);
  external int JPH_ConvexHullShapeSettings_Create(
    int points,
    int pointsCount,
    double maxConvexRadius,
  );
  external int JPH_ConvexHullShapeSettings_CreateShape(int settings);
  external int JPH_ConvexHullShape_GetNumPoints(int shape);
  external void JPH_ConvexHullShape_GetPoint(int shape, int index, int result);
  external int JPH_ConvexHullShape_GetNumFaces(int shape);
  external int JPH_ConvexHullShape_GetNumVerticesInFace(
    int shape,
    int faceIndex,
  );
  external int JPH_ConvexHullShape_GetFaceVertices(
    int shape,
    int faceIndex,
    int maxVertices,
    int vertices,
  );
  external int JPH_MeshShapeSettings_Create(int triangles, int triangleCount);
  external int JPH_MeshShapeSettings_Create2(
    int vertices,
    int verticesCount,
    int triangles,
    int triangleCount,
  );
  external int JPH_MeshShapeSettings_GetMaxTrianglesPerLeaf(int settings);
  external void JPH_MeshShapeSettings_SetMaxTrianglesPerLeaf(
    int settings,
    int value,
  );
  external double JPH_MeshShapeSettings_GetActiveEdgeCosThresholdAngle(
    int settings,
  );
  external void JPH_MeshShapeSettings_SetActiveEdgeCosThresholdAngle(
    int settings,
    double value,
  );
  external int JPH_MeshShapeSettings_GetPerTriangleUserData(int settings);
  external void JPH_MeshShapeSettings_SetPerTriangleUserData(
    int settings,
    int value,
  );
  external int JPH_MeshShapeSettings_GetBuildQuality(int settings);
  external void JPH_MeshShapeSettings_SetBuildQuality(int settings, int value);
  external void JPH_MeshShapeSettings_Sanitize(int settings);
  external int JPH_MeshShapeSettings_CreateShape(int settings);
  external int JPH_MeshShape_GetTriangleUserData(int shape, int id);
  external int JPH_HeightFieldShapeSettings_Create(
    int samples,
    int offset,
    int scale,
    int sampleCount,
    int materialIndices,
  );
  external void JPH_HeightFieldShapeSettings_DetermineMinAndMaxSample(
    int settings,
    int pOutMinValue,
    int pOutMaxValue,
    int pOutQuantizationScale,
  );
  external int JPH_HeightFieldShapeSettings_CalculateBitsPerSampleForError(
    int settings,
    double maxError,
  );
  external void JPH_HeightFieldShapeSettings_GetOffset(int shape, int result);
  external void JPH_HeightFieldShapeSettings_SetOffset(int settings, int value);
  external void JPH_HeightFieldShapeSettings_GetScale(int shape, int result);
  external void JPH_HeightFieldShapeSettings_SetScale(int settings, int value);
  external int JPH_HeightFieldShapeSettings_GetSampleCount(int settings);
  external void JPH_HeightFieldShapeSettings_SetSampleCount(
    int settings,
    int value,
  );
  external double JPH_HeightFieldShapeSettings_GetMinHeightValue(int settings);
  external void JPH_HeightFieldShapeSettings_SetMinHeightValue(
    int settings,
    double value,
  );
  external double JPH_HeightFieldShapeSettings_GetMaxHeightValue(int settings);
  external void JPH_HeightFieldShapeSettings_SetMaxHeightValue(
    int settings,
    double value,
  );
  external int JPH_HeightFieldShapeSettings_GetBlockSize(int settings);
  external void JPH_HeightFieldShapeSettings_SetBlockSize(
    int settings,
    int value,
  );
  external int JPH_HeightFieldShapeSettings_GetBitsPerSample(int settings);
  external void JPH_HeightFieldShapeSettings_SetBitsPerSample(
    int settings,
    int value,
  );
  external double JPH_HeightFieldShapeSettings_GetActiveEdgeCosThresholdAngle(
    int settings,
  );
  external void JPH_HeightFieldShapeSettings_SetActiveEdgeCosThresholdAngle(
    int settings,
    double value,
  );
  external int JPH_HeightFieldShapeSettings_CreateShape(int settings);
  external int JPH_HeightFieldShape_GetSampleCount(int shape);
  external int JPH_HeightFieldShape_GetBlockSize(int shape);
  external int JPH_HeightFieldShape_GetMaterial(int shape, int x, int y);
  external void JPH_HeightFieldShape_GetPosition(
    int shape,
    int x,
    int y,
    int result,
  );
  external int JPH_HeightFieldShape_IsNoCollision(int shape, int x, int y);
  external int JPH_HeightFieldShape_ProjectOntoSurface(
    int shape,
    int localPosition,
    int outSurfacePosition,
    int outSubShapeID,
  );
  external double JPH_HeightFieldShape_GetMinHeightValue(int shape);
  external double JPH_HeightFieldShape_GetMaxHeightValue(int shape);
  external void JPH_CompoundShapeSettings_AddShape2(
    int settings,
    int position,
    int rotation,
    int shape,
    int userData,
  );
  external int JPH_StaticCompoundShapeSettings_Create();
  external int JPH_StaticCompoundShape_Create(int settings);
  external int JPH_RotatedTranslatedShapeSettings_Create(
    int position,
    int rotation,
    int shapeSettings,
  );
  external int JPH_RotatedTranslatedShapeSettings_Create2(
    int position,
    int rotation,
    int shape,
  );
  external int JPH_RotatedTranslatedShapeSettings_CreateShape(int settings);
  external int JPH_RotatedTranslatedShape_Create(
    int position,
    int rotation,
    int shape,
  );
  external void JPH_RotatedTranslatedShape_GetPosition(int shape, int position);
  external void JPH_RotatedTranslatedShape_GetRotation(int shape, int rotation);
  external int JPH_ScaledShapeSettings_Create(int shapeSettings, int scale);
  external int JPH_ScaledShapeSettings_Create2(int shape, int scale);
  external int JPH_ScaledShapeSettings_CreateShape(int settings);
  external int JPH_ScaledShape_Create(int shape, int scale);
  external void JPH_ScaledShape_GetScale(int shape, int result);
  external int JPH_OffsetCenterOfMassShapeSettings_Create(
    int offset,
    int shapeSettings,
  );
  external int JPH_OffsetCenterOfMassShapeSettings_Create2(
    int offset,
    int shape,
  );
  external int JPH_OffsetCenterOfMassShapeSettings_CreateShape(int settings);
  external int JPH_OffsetCenterOfMassShape_Create(int offset, int shape);
  external void JPH_OffsetCenterOfMassShape_GetOffset(int shape, int result);
  external int JPH_EmptyShapeSettings_Create(int centerOfMass);
  external int JPH_EmptyShapeSettings_CreateShape(int settings);
  external void JPH_BodyInterface_DestroyBody(int bodyInterface, int bodyID);
  external int JPH_BodyInterface_CreateAndAddBody(
    int bodyInterface,
    int settings,
    int activationMode,
  );
  external int JPH_BodyInterface_CreateBody(int bodyInterface, int settings);
  external int JPH_BodyInterface_CreateBodyWithID(
    int bodyInterface,
    int bodyID,
    int settings,
  );
  external int JPH_BodyInterface_CreateBodyWithoutID(
    int bodyInterface,
    int settings,
  );
  external void JPH_BodyInterface_DestroyBodyWithoutID(
    int bodyInterface,
    int body,
  );
  external int JPH_BodyInterface_AssignBodyID(int bodyInterface, int body);
  external int JPH_BodyInterface_AssignBodyID2(
    int bodyInterface,
    int body,
    int bodyID,
  );
  external int JPH_BodyInterface_UnassignBodyID(int bodyInterface, int bodyID);
  external void JPH_BodyInterface_AddBody(
    int bodyInterface,
    int bodyID,
    int activationMode,
  );
  external void JPH_BodyInterface_RemoveBody(int bodyInterface, int bodyID);
  external void JPH_BodyInterface_RemoveAndDestroyBody(
    int bodyInterface,
    int bodyID,
  );
  external int JPH_BodyInterface_IsAdded(int bodyInterface, int bodyID);
  external int JPH_BodyInterface_GetBodyType(int bodyInterface, int bodyID);
  external void JPH_BodyInterface_SetLinearVelocity(
    int bodyInterface,
    int bodyID,
    int velocity,
  );
  external void JPH_BodyInterface_GetLinearVelocity(
    int bodyInterface,
    int bodyID,
    int velocity,
  );
  external void JPH_BodyInterface_GetCenterOfMassPosition(
    int bodyInterface,
    int bodyID,
    int position,
  );
  external int JPH_BodyInterface_GetMotionType(int bodyInterface, int bodyID);
  external void JPH_BodyInterface_SetMotionType(
    int bodyInterface,
    int bodyID,
    int motionType,
    int activationMode,
  );
  external double JPH_BodyInterface_GetRestitution(
    int bodyInterface,
    int bodyID,
  );
  external void JPH_BodyInterface_SetRestitution(
    int bodyInterface,
    int bodyID,
    double restitution,
  );
  external double JPH_BodyInterface_GetFriction(int bodyInterface, int bodyID);
  external void JPH_BodyInterface_SetFriction(
    int bodyInterface,
    int bodyID,
    double friction,
  );
  external void JPH_BodyInterface_SetPosition(
    int bodyInterface,
    int bodyId,
    int position,
    int activationMode,
  );
  external void JPH_BodyInterface_GetPosition(
    int bodyInterface,
    int bodyId,
    int result,
  );
  external void JPH_BodyInterface_SetRotation(
    int bodyInterface,
    int bodyId,
    int rotation,
    int activationMode,
  );
  external void JPH_BodyInterface_GetRotation(
    int bodyInterface,
    int bodyId,
    int result,
  );
  external void JPH_BodyInterface_SetPositionAndRotation(
    int bodyInterface,
    int bodyId,
    int position,
    int rotation,
    int activationMode,
  );
  external void JPH_BodyInterface_SetPositionAndRotationWhenChanged(
    int bodyInterface,
    int bodyId,
    int position,
    int rotation,
    int activationMode,
  );
  external void JPH_BodyInterface_GetPositionAndRotation(
    int bodyInterface,
    int bodyId,
    int position,
    int rotation,
  );
  external void JPH_BodyInterface_SetPositionRotationAndVelocity(
    int bodyInterface,
    int bodyId,
    int position,
    int rotation,
    int linearVelocity,
    int angularVelocity,
  );
  external void JPH_BodyInterface_GetCollisionGroup(
    int bodyInterface,
    int bodyId,
    int result,
  );
  external void JPH_BodyInterface_SetCollisionGroup(
    int bodyInterface,
    int bodyId,
    int group,
  );
  external int JPH_BodyInterface_GetShape(int bodyInterface, int bodyId);
  external void JPH_BodyInterface_SetShape(
    int bodyInterface,
    int bodyId,
    int shape,
    int updateMassProperties,
    int activationMode,
  );
  external void JPH_BodyInterface_NotifyShapeChanged(
    int bodyInterface,
    int bodyId,
    int previousCenterOfMass,
    int updateMassProperties,
    int activationMode,
  );
  external void JPH_BodyInterface_ActivateBody(int bodyInterface, int bodyId);
  external void JPH_BodyInterface_ActivateBodies(
    int bodyInterface,
    int bodyIDs,
    int count,
  );
  external void JPH_BodyInterface_ActivateBodiesInAABox(
    int bodyInterface,
    int box,
    int broadPhaseLayerFilter,
    int objectLayerFilter,
  );
  external void JPH_BodyInterface_DeactivateBody(int bodyInterface, int bodyId);
  external void JPH_BodyInterface_DeactivateBodies(
    int bodyInterface,
    int bodyIDs,
    int count,
  );
  external int JPH_BodyInterface_IsActive(int bodyInterface, int bodyID);
  external void JPH_BodyInterface_ResetSleepTimer(
    int bodyInterface,
    int bodyID,
  );
  external int JPH_BodyInterface_GetObjectLayer(int bodyInterface, int bodyId);
  external void JPH_BodyInterface_SetObjectLayer(
    int bodyInterface,
    int bodyId,
    int layer,
  );
  external void JPH_BodyInterface_GetWorldTransform(
    int bodyInterface,
    int bodyId,
    int result,
  );
  external void JPH_BodyInterface_GetCenterOfMassTransform(
    int bodyInterface,
    int bodyId,
    int result,
  );
  external void JPH_BodyInterface_MoveKinematic(
    int bodyInterface,
    int bodyId,
    int targetPosition,
    int targetRotation,
    double deltaTime,
  );
  external int JPH_BodyInterface_ApplyBuoyancyImpulse(
    int bodyInterface,
    int bodyId,
    int surfacePosition,
    int surfaceNormal,
    double buoyancy,
    double linearDrag,
    double angularDrag,
    int fluidVelocity,
    int gravity,
    double deltaTime,
  );
  external void JPH_BodyInterface_SetLinearAndAngularVelocity(
    int bodyInterface,
    int bodyId,
    int linearVelocity,
    int angularVelocity,
  );
  external void JPH_BodyInterface_GetLinearAndAngularVelocity(
    int bodyInterface,
    int bodyId,
    int linearVelocity,
    int angularVelocity,
  );
  external void JPH_BodyInterface_AddLinearVelocity(
    int bodyInterface,
    int bodyId,
    int linearVelocity,
  );
  external void JPH_BodyInterface_AddLinearAndAngularVelocity(
    int bodyInterface,
    int bodyId,
    int linearVelocity,
    int angularVelocity,
  );
  external void JPH_BodyInterface_SetAngularVelocity(
    int bodyInterface,
    int bodyId,
    int angularVelocity,
  );
  external void JPH_BodyInterface_GetAngularVelocity(
    int bodyInterface,
    int bodyId,
    int angularVelocity,
  );
  external void JPH_BodyInterface_GetPointVelocity(
    int bodyInterface,
    int bodyId,
    int point,
    int velocity,
  );
  external void JPH_BodyInterface_AddForce(
    int bodyInterface,
    int bodyId,
    int force,
  );
  external void JPH_BodyInterface_AddForce2(
    int bodyInterface,
    int bodyId,
    int force,
    int point,
  );
  external void JPH_BodyInterface_AddTorque(
    int bodyInterface,
    int bodyId,
    int torque,
  );
  external void JPH_BodyInterface_AddForceAndTorque(
    int bodyInterface,
    int bodyId,
    int force,
    int torque,
  );
  external void JPH_BodyInterface_AddImpulse(
    int bodyInterface,
    int bodyId,
    int impulse,
  );
  external void JPH_BodyInterface_AddImpulse2(
    int bodyInterface,
    int bodyId,
    int impulse,
    int point,
  );
  external void JPH_BodyInterface_AddAngularImpulse(
    int bodyInterface,
    int bodyId,
    int angularImpulse,
  );
  external void JPH_BodyInterface_SetMotionQuality(
    int bodyInterface,
    int bodyId,
    int quality,
  );
  external int JPH_BodyInterface_GetMotionQuality(
    int bodyInterface,
    int bodyId,
  );
  external void JPH_BodyInterface_GetInverseInertia(
    int bodyInterface,
    int bodyId,
    int result,
  );
  external void JPH_BodyInterface_SetGravityFactor(
    int bodyInterface,
    int bodyId,
    double value,
  );
  external double JPH_BodyInterface_GetGravityFactor(
    int bodyInterface,
    int bodyId,
  );
  external void JPH_BodyInterface_SetUseManifoldReduction(
    int bodyInterface,
    int bodyId,
    int value,
  );
  external int JPH_BodyInterface_GetUseManifoldReduction(
    int bodyInterface,
    int bodyId,
  );
  external void jjw_JPH_BodyInterface_SetUserData(
    int bodyInterface,
    int bodyId,
    double inUserData,
  );
  external double jjw_JPH_BodyInterface_GetUserData(
    int bodyInterface,
    int bodyId,
  );
  external void JPH_BodyInterface_SetIsSensor(
    int bodyInterface,
    int bodyId,
    int value,
  );
  external int JPH_BodyInterface_IsSensor(int bodyInterface, int bodyId);
  external int JPH_BodyInterface_GetMaterial(
    int bodyInterface,
    int bodyId,
    int subShapeID,
  );
  external void JPH_BodyInterface_InvalidateContactCache(
    int bodyInterface,
    int bodyId,
  );
  external int jj_version();
  external int jj_init(int workerThreads);
  external int jj_has_debug_renderer();
  external void jj_destroy_all();
  external int jj_live_worlds();
  external void jj_shape_release(int shape);
  external double jjw_jj_world_create(int settings);
  external void jjw_jj_world_destroy(double world);
  external int jjw_jj_world_valid(double world);
  external int jjw_jj_world_handle_tag(double world);
  external int jjw_jj_world_joltc(double world);
  external int jjw_jj_world_step(double world, double dt, int collisionSteps);
  external void jjw_jj_world_set_gravity(double world, int gravity);
  external void jjw_jj_world_optimize(double world);
  external void jjw_jj_world_set_collision_grid(double world, int collides);
  external int jjw_jj_world_body_count(double world);
  external double jjw_jj_body_create(double world, int shape, int settings);
  external void jjw_jj_body_destroy(double body);
  external int jjw_jj_body_valid(double body);
  external void jjw_jj_body_set_layer(double body, int layer);
  external int jjw_jj_get_transforms(
    double world,
    int bodies,
    int count,
    int out,
  );
  external int jjw_jj_get_active_transforms(
    double world,
    int outBodies,
    int out,
    int capacity,
  );
  external int jjw_jj_drain_events(double world, int out, int capacity);
  external int jjw_jj_pending_events(double world);
  external int jjw_jj_raycast(
    double world,
    int origin,
    int direction,
    int layerMask,
    double ignoreBody,
    int flags,
    int out,
    int capacity,
  );
  external int jjw_jj_shape_cast(
    double world,
    int shape,
    int pose,
    int direction,
    int layerMask,
    double ignoreBody,
    int flags,
    int out,
    int capacity,
  );
  external int jjw_jj_overlap(
    double world,
    int shape,
    int pose,
    int layerMask,
    double ignoreBody,
    int flags,
    int out,
    int capacity,
  );
  external double jjw_jj_joint_create(
    double world,
    double bodyA,
    double bodyB,
    int settings,
  );
  external void jjw_jj_joint_destroy(double joint);
  external int jjw_jj_joint_valid(double joint);
  external void jjw_jj_joint_set_enabled(double joint, int enabled);
  external void jjw_jj_joint_set_motor(double joint, int state, double target);
  external double jjw_jj_joint_value(double joint);
  external double jjw_jj_ragdoll_create(
    double world,
    int parts,
    int count,
    int settings,
  );
  external void jjw_jj_ragdoll_destroy(double ragdoll);
  external int jjw_jj_ragdoll_valid(double ragdoll);
  external int jjw_jj_ragdoll_part_count(double ragdoll);
  external double jjw_jj_ragdoll_body(double ragdoll, int part1);
  external void jjw_jj_ragdoll_set_pose(
    double ragdoll,
    int transforms,
    int velocities,
  );
  external int jjw_jj_ragdoll_read_pose(double ragdoll, int out, int capacity);
  external void jjw_jj_ragdoll_drive(double ragdoll, int transforms, double dt);
  external void jjw_jj_ragdoll_add_impulse(
    double ragdoll,
    int part1,
    int impulse,
  );
  external int jjw_jj_world_ragdoll_count(double world);
  external double jjw_jj_vehicle_create(double body, int settings);
  external void jjw_jj_vehicle_destroy(double vehicle);
  external int jjw_jj_vehicle_valid(double vehicle);
  external double jjw_jj_vehicle_body(double vehicle);
  external int jjw_jj_vehicle_wheel_count(double vehicle);
  external void jjw_jj_vehicle_set_input(
    double vehicle,
    double forward,
    double right,
    double brake,
    double handBrake,
  );
  external int jjw_jj_vehicle_state(
    double vehicle,
    int out,
    int wheels,
    int capacity,
  );
  external int jjw_jj_vehicle_wheel_transforms(
    double vehicle,
    int out,
    int capacity,
  );
  external void jjw_jj_vehicle_reset(double vehicle);
  external int jjw_jj_world_vehicle_count(double world);
  external double jjw_jj_character_create(
    double world,
    int settings,
    int position,
  );
  external void jjw_jj_character_destroy(double character);
  external int jjw_jj_character_valid(double character);
  external double jjw_jj_character_inner_body(double character);
  external void jjw_jj_character_step(
    double character,
    double dt,
    int velocity,
    int gravity,
    int stepDown,
    int stepUp,
    int out,
  );
  external void jjw_jj_character_state(double character, int out);
  external void jjw_jj_character_set_position(double character, int position);
  external int jjw_jj_character_contacts(
    double character,
    int out,
    int capacity,
  );
  external int jjw_jj_debug_lines(
    double world,
    int flags,
    int out,
    int capacity,
  );
}

_Library get _lib => _Library(joltExports);

Pointer<JPH_BodyInterface> JPH_PhysicsSystem_GetBodyInterface(
  Pointer<JPH_PhysicsSystem> system,
) => Pointer.fromAddress(
  _lib.JPH_PhysicsSystem_GetBodyInterface(system.address),
);

Pointer<JPH_BodyInterface> JPH_PhysicsSystem_GetBodyInterfaceNoLock(
  Pointer<JPH_PhysicsSystem> system,
) => Pointer.fromAddress(
  _lib.JPH_PhysicsSystem_GetBodyInterfaceNoLock(system.address),
);

/// ShapeSettings
void JPH_ShapeSettings_Destroy(Pointer<JPH_ShapeSettings> settings) =>
    _lib.JPH_ShapeSettings_Destroy(settings.address);

void JPH_Shape_Destroy(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_Destroy(shape.address);

int JPH_Shape_GetType(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_GetType(shape.address);

int JPH_Shape_GetSubType(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_GetSubType(shape.address);

int JPH_Shape_GetUserData(Pointer<JPH_Shape> shape) =>
    _lib.jjw_JPH_Shape_GetUserData(shape.address).toInt();

void JPH_Shape_SetUserData(Pointer<JPH_Shape> shape, int userData) =>
    _lib.jjw_JPH_Shape_SetUserData(shape.address, userData.toDouble());

bool JPH_Shape_MustBeStatic(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_MustBeStatic(shape.address) != 0;

void JPH_Shape_GetCenterOfMass(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_Shape_GetCenterOfMass(shape.address, result.address);

void JPH_Shape_GetLocalBounds(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_AABox> result,
) => _lib.JPH_Shape_GetLocalBounds(shape.address, result.address);

int JPH_Shape_GetSubShapeIDBitsRecursive(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_GetSubShapeIDBitsRecursive(shape.address) & 0xFFFFFFFF;

void JPH_Shape_GetWorldSpaceBounds(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_RMat4> centerOfMassTransform,
  Pointer<JPH_Vec3> scale,
  Pointer<JPH_AABox> result,
) => _lib.JPH_Shape_GetWorldSpaceBounds(
  shape.address,
  centerOfMassTransform.address,
  scale.address,
  result.address,
);

double JPH_Shape_GetInnerRadius(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_GetInnerRadius(shape.address);

void JPH_Shape_GetMassProperties(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_MassProperties> result,
) => _lib.JPH_Shape_GetMassProperties(shape.address, result.address);

Pointer<JPH_Shape> JPH_Shape_GetLeafShape(
  Pointer<JPH_Shape> shape,
  int subShapeID,
  Pointer<JPH_SubShapeID> remainder,
) => Pointer.fromAddress(
  _lib.JPH_Shape_GetLeafShape(shape.address, subShapeID, remainder.address),
);

Pointer<JPH_PhysicsMaterial> JPH_Shape_GetMaterial(
  Pointer<JPH_Shape> shape,
  int subShapeID,
) => Pointer.fromAddress(_lib.JPH_Shape_GetMaterial(shape.address, subShapeID));

void JPH_Shape_GetSurfaceNormal(
  Pointer<JPH_Shape> shape,
  int subShapeID,
  Pointer<JPH_Vec3> localPosition,
  Pointer<JPH_Vec3> normal,
) => _lib.JPH_Shape_GetSurfaceNormal(
  shape.address,
  subShapeID,
  localPosition.address,
  normal.address,
);

void JPH_Shape_GetSupportingFace(
  Pointer<JPH_Shape> shape,
  int subShapeID,
  Pointer<JPH_Vec3> direction,
  Pointer<JPH_Vec3> scale,
  Pointer<JPH_Mat4> centerOfMassTransform,
  Pointer<JPH_SupportingFace> outVertices,
) => _lib.JPH_Shape_GetSupportingFace(
  shape.address,
  subShapeID,
  direction.address,
  scale.address,
  centerOfMassTransform.address,
  outVertices.address,
);

double JPH_Shape_GetVolume(Pointer<JPH_Shape> shape) =>
    _lib.JPH_Shape_GetVolume(shape.address);

bool JPH_Shape_IsValidScale(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> scale,
) => _lib.JPH_Shape_IsValidScale(shape.address, scale.address) != 0;

void JPH_Shape_MakeScaleValid(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> scale,
  Pointer<JPH_Vec3> result,
) =>
    _lib.JPH_Shape_MakeScaleValid(shape.address, scale.address, result.address);

Pointer<JPH_Shape> JPH_Shape_ScaleShape(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> scale,
) => Pointer.fromAddress(
  _lib.JPH_Shape_ScaleShape(shape.address, scale.address),
);

bool JPH_Shape_CastRay(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> origin,
  Pointer<JPH_Vec3> direction,
  Pointer<JPH_RayCastResult> hit,
) =>
    _lib.JPH_Shape_CastRay(
      shape.address,
      origin.address,
      direction.address,
      hit.address,
    ) !=
    0;

bool JPH_Shape_CollidePoint(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> point,
  Pointer<JPH_ShapeFilter> shapeFilter,
) =>
    _lib.JPH_Shape_CollidePoint(
      shape.address,
      point.address,
      shapeFilter.address,
    ) !=
    0;

/// BoxShape
Pointer<JPH_BoxShapeSettings> JPH_BoxShapeSettings_Create(
  Pointer<JPH_Vec3> halfExtent,
  double convexRadius,
) => Pointer.fromAddress(
  _lib.JPH_BoxShapeSettings_Create(halfExtent.address, convexRadius),
);

Pointer<JPH_BoxShape> JPH_BoxShapeSettings_CreateShape(
  Pointer<JPH_BoxShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_BoxShapeSettings_CreateShape(settings.address),
);

Pointer<JPH_BoxShape> JPH_BoxShape_Create(
  Pointer<JPH_Vec3> halfExtent,
  double convexRadius,
) => Pointer.fromAddress(
  _lib.JPH_BoxShape_Create(halfExtent.address, convexRadius),
);

void JPH_BoxShape_GetHalfExtent(
  Pointer<JPH_BoxShape> shape,
  Pointer<JPH_Vec3> halfExtent,
) => _lib.JPH_BoxShape_GetHalfExtent(shape.address, halfExtent.address);

double JPH_BoxShape_GetConvexRadius(Pointer<JPH_BoxShape> shape) =>
    _lib.JPH_BoxShape_GetConvexRadius(shape.address);

/// SphereShape
Pointer<JPH_SphereShapeSettings> JPH_SphereShapeSettings_Create(
  double radius,
) => Pointer.fromAddress(_lib.JPH_SphereShapeSettings_Create(radius));

Pointer<JPH_SphereShape> JPH_SphereShapeSettings_CreateShape(
  Pointer<JPH_SphereShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_SphereShapeSettings_CreateShape(settings.address),
);

double JPH_SphereShapeSettings_GetRadius(
  Pointer<JPH_SphereShapeSettings> settings,
) => _lib.JPH_SphereShapeSettings_GetRadius(settings.address);

void JPH_SphereShapeSettings_SetRadius(
  Pointer<JPH_SphereShapeSettings> settings,
  double radius,
) => _lib.JPH_SphereShapeSettings_SetRadius(settings.address, radius);

Pointer<JPH_SphereShape> JPH_SphereShape_Create(double radius) =>
    Pointer.fromAddress(_lib.JPH_SphereShape_Create(radius));

double JPH_SphereShape_GetRadius(Pointer<JPH_SphereShape> shape) =>
    _lib.JPH_SphereShape_GetRadius(shape.address);

/// CapsuleShape
Pointer<JPH_CapsuleShapeSettings> JPH_CapsuleShapeSettings_Create(
  double halfHeightOfCylinder,
  double radius,
) => Pointer.fromAddress(
  _lib.JPH_CapsuleShapeSettings_Create(halfHeightOfCylinder, radius),
);

Pointer<JPH_CapsuleShape> JPH_CapsuleShapeSettings_CreateShape(
  Pointer<JPH_CapsuleShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_CapsuleShapeSettings_CreateShape(settings.address),
);

Pointer<JPH_CapsuleShape> JPH_CapsuleShape_Create(
  double halfHeightOfCylinder,
  double radius,
) => Pointer.fromAddress(
  _lib.JPH_CapsuleShape_Create(halfHeightOfCylinder, radius),
);

double JPH_CapsuleShape_GetRadius(Pointer<JPH_CapsuleShape> shape) =>
    _lib.JPH_CapsuleShape_GetRadius(shape.address);

double JPH_CapsuleShape_GetHalfHeightOfCylinder(
  Pointer<JPH_CapsuleShape> shape,
) => _lib.JPH_CapsuleShape_GetHalfHeightOfCylinder(shape.address);

/// CylinderShape
Pointer<JPH_CylinderShapeSettings> JPH_CylinderShapeSettings_Create(
  double halfHeight,
  double radius,
  double convexRadius,
) => Pointer.fromAddress(
  _lib.JPH_CylinderShapeSettings_Create(halfHeight, radius, convexRadius),
);

Pointer<JPH_CylinderShape> JPH_CylinderShapeSettings_CreateShape(
  Pointer<JPH_CylinderShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_CylinderShapeSettings_CreateShape(settings.address),
);

Pointer<JPH_CylinderShape> JPH_CylinderShape_Create(
  double halfHeight,
  double radius,
) => Pointer.fromAddress(_lib.JPH_CylinderShape_Create(halfHeight, radius));

double JPH_CylinderShape_GetRadius(Pointer<JPH_CylinderShape> shape) =>
    _lib.JPH_CylinderShape_GetRadius(shape.address);

double JPH_CylinderShape_GetHalfHeight(Pointer<JPH_CylinderShape> shape) =>
    _lib.JPH_CylinderShape_GetHalfHeight(shape.address);

/// ConvexHullShape
Pointer<JPH_ConvexHullShapeSettings> JPH_ConvexHullShapeSettings_Create(
  Pointer<JPH_Vec3> points,
  int pointsCount,
  double maxConvexRadius,
) => Pointer.fromAddress(
  _lib.JPH_ConvexHullShapeSettings_Create(
    points.address,
    pointsCount,
    maxConvexRadius,
  ),
);

Pointer<JPH_ConvexHullShape> JPH_ConvexHullShapeSettings_CreateShape(
  Pointer<JPH_ConvexHullShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_ConvexHullShapeSettings_CreateShape(settings.address),
);

int JPH_ConvexHullShape_GetNumPoints(Pointer<JPH_ConvexHullShape> shape) =>
    _lib.JPH_ConvexHullShape_GetNumPoints(shape.address) & 0xFFFFFFFF;

void JPH_ConvexHullShape_GetPoint(
  Pointer<JPH_ConvexHullShape> shape,
  int index,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_ConvexHullShape_GetPoint(shape.address, index, result.address);

int JPH_ConvexHullShape_GetNumFaces(Pointer<JPH_ConvexHullShape> shape) =>
    _lib.JPH_ConvexHullShape_GetNumFaces(shape.address) & 0xFFFFFFFF;

int JPH_ConvexHullShape_GetNumVerticesInFace(
  Pointer<JPH_ConvexHullShape> shape,
  int faceIndex,
) =>
    _lib.JPH_ConvexHullShape_GetNumVerticesInFace(shape.address, faceIndex) &
    0xFFFFFFFF;

int JPH_ConvexHullShape_GetFaceVertices(
  Pointer<JPH_ConvexHullShape> shape,
  int faceIndex,
  int maxVertices,
  Pointer<Uint32> vertices,
) =>
    _lib.JPH_ConvexHullShape_GetFaceVertices(
      shape.address,
      faceIndex,
      maxVertices,
      vertices.address,
    ) &
    0xFFFFFFFF;

/// MeshShape
Pointer<JPH_MeshShapeSettings> JPH_MeshShapeSettings_Create(
  Pointer<JPH_Triangle> triangles,
  int triangleCount,
) => Pointer.fromAddress(
  _lib.JPH_MeshShapeSettings_Create(triangles.address, triangleCount),
);

Pointer<JPH_MeshShapeSettings> JPH_MeshShapeSettings_Create2(
  Pointer<JPH_Vec3> vertices,
  int verticesCount,
  Pointer<JPH_IndexedTriangle> triangles,
  int triangleCount,
) => Pointer.fromAddress(
  _lib.JPH_MeshShapeSettings_Create2(
    vertices.address,
    verticesCount,
    triangles.address,
    triangleCount,
  ),
);

int JPH_MeshShapeSettings_GetMaxTrianglesPerLeaf(
  Pointer<JPH_MeshShapeSettings> settings,
) =>
    _lib.JPH_MeshShapeSettings_GetMaxTrianglesPerLeaf(settings.address) &
    0xFFFFFFFF;

void JPH_MeshShapeSettings_SetMaxTrianglesPerLeaf(
  Pointer<JPH_MeshShapeSettings> settings,
  int value,
) => _lib.JPH_MeshShapeSettings_SetMaxTrianglesPerLeaf(settings.address, value);

double JPH_MeshShapeSettings_GetActiveEdgeCosThresholdAngle(
  Pointer<JPH_MeshShapeSettings> settings,
) =>
    _lib.JPH_MeshShapeSettings_GetActiveEdgeCosThresholdAngle(settings.address);

void JPH_MeshShapeSettings_SetActiveEdgeCosThresholdAngle(
  Pointer<JPH_MeshShapeSettings> settings,
  double value,
) => _lib.JPH_MeshShapeSettings_SetActiveEdgeCosThresholdAngle(
  settings.address,
  value,
);

bool JPH_MeshShapeSettings_GetPerTriangleUserData(
  Pointer<JPH_MeshShapeSettings> settings,
) => _lib.JPH_MeshShapeSettings_GetPerTriangleUserData(settings.address) != 0;

void JPH_MeshShapeSettings_SetPerTriangleUserData(
  Pointer<JPH_MeshShapeSettings> settings,
  bool value,
) => _lib.JPH_MeshShapeSettings_SetPerTriangleUserData(
  settings.address,
  value ? 1 : 0,
);

int JPH_MeshShapeSettings_GetBuildQuality(
  Pointer<JPH_MeshShapeSettings> settings,
) => _lib.JPH_MeshShapeSettings_GetBuildQuality(settings.address);

void JPH_MeshShapeSettings_SetBuildQuality(
  Pointer<JPH_MeshShapeSettings> settings,
  int value,
) => _lib.JPH_MeshShapeSettings_SetBuildQuality(settings.address, value);

void JPH_MeshShapeSettings_Sanitize(Pointer<JPH_MeshShapeSettings> settings) =>
    _lib.JPH_MeshShapeSettings_Sanitize(settings.address);

Pointer<JPH_MeshShape> JPH_MeshShapeSettings_CreateShape(
  Pointer<JPH_MeshShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_MeshShapeSettings_CreateShape(settings.address),
);

int JPH_MeshShape_GetTriangleUserData(Pointer<JPH_MeshShape> shape, int id) =>
    _lib.JPH_MeshShape_GetTriangleUserData(shape.address, id) & 0xFFFFFFFF;

/// HeightFieldShape
Pointer<JPH_HeightFieldShapeSettings> JPH_HeightFieldShapeSettings_Create(
  Pointer<Float> samples,
  Pointer<JPH_Vec3> offset,
  Pointer<JPH_Vec3> scale,
  int sampleCount,
  Pointer<Uint8> materialIndices,
) => Pointer.fromAddress(
  _lib.JPH_HeightFieldShapeSettings_Create(
    samples.address,
    offset.address,
    scale.address,
    sampleCount,
    materialIndices.address,
  ),
);

void JPH_HeightFieldShapeSettings_DetermineMinAndMaxSample(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  Pointer<Float> pOutMinValue,
  Pointer<Float> pOutMaxValue,
  Pointer<Float> pOutQuantizationScale,
) => _lib.JPH_HeightFieldShapeSettings_DetermineMinAndMaxSample(
  settings.address,
  pOutMinValue.address,
  pOutMaxValue.address,
  pOutQuantizationScale.address,
);

int JPH_HeightFieldShapeSettings_CalculateBitsPerSampleForError(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  double maxError,
) =>
    _lib.JPH_HeightFieldShapeSettings_CalculateBitsPerSampleForError(
      settings.address,
      maxError,
    ) &
    0xFFFFFFFF;

void JPH_HeightFieldShapeSettings_GetOffset(
  Pointer<JPH_HeightFieldShapeSettings> shape,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_HeightFieldShapeSettings_GetOffset(shape.address, result.address);

void JPH_HeightFieldShapeSettings_SetOffset(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  Pointer<JPH_Vec3> value,
) => _lib.JPH_HeightFieldShapeSettings_SetOffset(
  settings.address,
  value.address,
);

void JPH_HeightFieldShapeSettings_GetScale(
  Pointer<JPH_HeightFieldShapeSettings> shape,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_HeightFieldShapeSettings_GetScale(shape.address, result.address);

void JPH_HeightFieldShapeSettings_SetScale(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  Pointer<JPH_Vec3> value,
) =>
    _lib.JPH_HeightFieldShapeSettings_SetScale(settings.address, value.address);

int JPH_HeightFieldShapeSettings_GetSampleCount(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) =>
    _lib.JPH_HeightFieldShapeSettings_GetSampleCount(settings.address) &
    0xFFFFFFFF;

void JPH_HeightFieldShapeSettings_SetSampleCount(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  int value,
) => _lib.JPH_HeightFieldShapeSettings_SetSampleCount(settings.address, value);

double JPH_HeightFieldShapeSettings_GetMinHeightValue(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) => _lib.JPH_HeightFieldShapeSettings_GetMinHeightValue(settings.address);

void JPH_HeightFieldShapeSettings_SetMinHeightValue(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  double value,
) => _lib.JPH_HeightFieldShapeSettings_SetMinHeightValue(
  settings.address,
  value,
);

double JPH_HeightFieldShapeSettings_GetMaxHeightValue(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) => _lib.JPH_HeightFieldShapeSettings_GetMaxHeightValue(settings.address);

void JPH_HeightFieldShapeSettings_SetMaxHeightValue(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  double value,
) => _lib.JPH_HeightFieldShapeSettings_SetMaxHeightValue(
  settings.address,
  value,
);

int JPH_HeightFieldShapeSettings_GetBlockSize(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) =>
    _lib.JPH_HeightFieldShapeSettings_GetBlockSize(settings.address) &
    0xFFFFFFFF;

void JPH_HeightFieldShapeSettings_SetBlockSize(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  int value,
) => _lib.JPH_HeightFieldShapeSettings_SetBlockSize(settings.address, value);

int JPH_HeightFieldShapeSettings_GetBitsPerSample(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) =>
    _lib.JPH_HeightFieldShapeSettings_GetBitsPerSample(settings.address) &
    0xFFFFFFFF;

void JPH_HeightFieldShapeSettings_SetBitsPerSample(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  int value,
) =>
    _lib.JPH_HeightFieldShapeSettings_SetBitsPerSample(settings.address, value);

double JPH_HeightFieldShapeSettings_GetActiveEdgeCosThresholdAngle(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) => _lib.JPH_HeightFieldShapeSettings_GetActiveEdgeCosThresholdAngle(
  settings.address,
);

void JPH_HeightFieldShapeSettings_SetActiveEdgeCosThresholdAngle(
  Pointer<JPH_HeightFieldShapeSettings> settings,
  double value,
) => _lib.JPH_HeightFieldShapeSettings_SetActiveEdgeCosThresholdAngle(
  settings.address,
  value,
);

Pointer<JPH_HeightFieldShape> JPH_HeightFieldShapeSettings_CreateShape(
  Pointer<JPH_HeightFieldShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_HeightFieldShapeSettings_CreateShape(settings.address),
);

int JPH_HeightFieldShape_GetSampleCount(Pointer<JPH_HeightFieldShape> shape) =>
    _lib.JPH_HeightFieldShape_GetSampleCount(shape.address) & 0xFFFFFFFF;

int JPH_HeightFieldShape_GetBlockSize(Pointer<JPH_HeightFieldShape> shape) =>
    _lib.JPH_HeightFieldShape_GetBlockSize(shape.address) & 0xFFFFFFFF;

Pointer<JPH_PhysicsMaterial> JPH_HeightFieldShape_GetMaterial(
  Pointer<JPH_HeightFieldShape> shape,
  int x,
  int y,
) => Pointer.fromAddress(
  _lib.JPH_HeightFieldShape_GetMaterial(shape.address, x, y),
);

void JPH_HeightFieldShape_GetPosition(
  Pointer<JPH_HeightFieldShape> shape,
  int x,
  int y,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_HeightFieldShape_GetPosition(shape.address, x, y, result.address);

bool JPH_HeightFieldShape_IsNoCollision(
  Pointer<JPH_HeightFieldShape> shape,
  int x,
  int y,
) => _lib.JPH_HeightFieldShape_IsNoCollision(shape.address, x, y) != 0;

bool JPH_HeightFieldShape_ProjectOntoSurface(
  Pointer<JPH_HeightFieldShape> shape,
  Pointer<JPH_Vec3> localPosition,
  Pointer<JPH_Vec3> outSurfacePosition,
  Pointer<JPH_SubShapeID> outSubShapeID,
) =>
    _lib.JPH_HeightFieldShape_ProjectOntoSurface(
      shape.address,
      localPosition.address,
      outSurfacePosition.address,
      outSubShapeID.address,
    ) !=
    0;

double JPH_HeightFieldShape_GetMinHeightValue(
  Pointer<JPH_HeightFieldShape> shape,
) => _lib.JPH_HeightFieldShape_GetMinHeightValue(shape.address);

double JPH_HeightFieldShape_GetMaxHeightValue(
  Pointer<JPH_HeightFieldShape> shape,
) => _lib.JPH_HeightFieldShape_GetMaxHeightValue(shape.address);

void JPH_CompoundShapeSettings_AddShape2(
  Pointer<JPH_CompoundShapeSettings> settings,
  Pointer<JPH_Vec3> position,
  Pointer<JPH_Quat> rotation,
  Pointer<JPH_Shape> shape,
  int userData,
) => _lib.JPH_CompoundShapeSettings_AddShape2(
  settings.address,
  position.address,
  rotation.address,
  shape.address,
  userData,
);

/// StaticCompoundShape
Pointer<JPH_StaticCompoundShapeSettings>
JPH_StaticCompoundShapeSettings_Create() =>
    Pointer.fromAddress(_lib.JPH_StaticCompoundShapeSettings_Create());

Pointer<JPH_StaticCompoundShape> JPH_StaticCompoundShape_Create(
  Pointer<JPH_StaticCompoundShapeSettings> settings,
) => Pointer.fromAddress(_lib.JPH_StaticCompoundShape_Create(settings.address));

/// RotatedTranslatedShape
Pointer<JPH_RotatedTranslatedShapeSettings>
JPH_RotatedTranslatedShapeSettings_Create(
  Pointer<JPH_Vec3> position,
  Pointer<JPH_Quat> rotation,
  Pointer<JPH_ShapeSettings> shapeSettings,
) => Pointer.fromAddress(
  _lib.JPH_RotatedTranslatedShapeSettings_Create(
    position.address,
    rotation.address,
    shapeSettings.address,
  ),
);

Pointer<JPH_RotatedTranslatedShapeSettings>
JPH_RotatedTranslatedShapeSettings_Create2(
  Pointer<JPH_Vec3> position,
  Pointer<JPH_Quat> rotation,
  Pointer<JPH_Shape> shape,
) => Pointer.fromAddress(
  _lib.JPH_RotatedTranslatedShapeSettings_Create2(
    position.address,
    rotation.address,
    shape.address,
  ),
);

Pointer<JPH_RotatedTranslatedShape>
JPH_RotatedTranslatedShapeSettings_CreateShape(
  Pointer<JPH_RotatedTranslatedShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_RotatedTranslatedShapeSettings_CreateShape(settings.address),
);

Pointer<JPH_RotatedTranslatedShape> JPH_RotatedTranslatedShape_Create(
  Pointer<JPH_Vec3> position,
  Pointer<JPH_Quat> rotation,
  Pointer<JPH_Shape> shape,
) => Pointer.fromAddress(
  _lib.JPH_RotatedTranslatedShape_Create(
    position.address,
    rotation.address,
    shape.address,
  ),
);

void JPH_RotatedTranslatedShape_GetPosition(
  Pointer<JPH_RotatedTranslatedShape> shape,
  Pointer<JPH_Vec3> position,
) => _lib.JPH_RotatedTranslatedShape_GetPosition(
  shape.address,
  position.address,
);

void JPH_RotatedTranslatedShape_GetRotation(
  Pointer<JPH_RotatedTranslatedShape> shape,
  Pointer<JPH_Quat> rotation,
) => _lib.JPH_RotatedTranslatedShape_GetRotation(
  shape.address,
  rotation.address,
);

/// ScaledShape
Pointer<JPH_ScaledShapeSettings> JPH_ScaledShapeSettings_Create(
  Pointer<JPH_ShapeSettings> shapeSettings,
  Pointer<JPH_Vec3> scale,
) => Pointer.fromAddress(
  _lib.JPH_ScaledShapeSettings_Create(shapeSettings.address, scale.address),
);

Pointer<JPH_ScaledShapeSettings> JPH_ScaledShapeSettings_Create2(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> scale,
) => Pointer.fromAddress(
  _lib.JPH_ScaledShapeSettings_Create2(shape.address, scale.address),
);

Pointer<JPH_ScaledShape> JPH_ScaledShapeSettings_CreateShape(
  Pointer<JPH_ScaledShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_ScaledShapeSettings_CreateShape(settings.address),
);

Pointer<JPH_ScaledShape> JPH_ScaledShape_Create(
  Pointer<JPH_Shape> shape,
  Pointer<JPH_Vec3> scale,
) => Pointer.fromAddress(
  _lib.JPH_ScaledShape_Create(shape.address, scale.address),
);

void JPH_ScaledShape_GetScale(
  Pointer<JPH_ScaledShape> shape,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_ScaledShape_GetScale(shape.address, result.address);

/// OffsetCenterOfMassShape
Pointer<JPH_OffsetCenterOfMassShapeSettings>
JPH_OffsetCenterOfMassShapeSettings_Create(
  Pointer<JPH_Vec3> offset,
  Pointer<JPH_ShapeSettings> shapeSettings,
) => Pointer.fromAddress(
  _lib.JPH_OffsetCenterOfMassShapeSettings_Create(
    offset.address,
    shapeSettings.address,
  ),
);

Pointer<JPH_OffsetCenterOfMassShapeSettings>
JPH_OffsetCenterOfMassShapeSettings_Create2(
  Pointer<JPH_Vec3> offset,
  Pointer<JPH_Shape> shape,
) => Pointer.fromAddress(
  _lib.JPH_OffsetCenterOfMassShapeSettings_Create2(
    offset.address,
    shape.address,
  ),
);

Pointer<JPH_OffsetCenterOfMassShape>
JPH_OffsetCenterOfMassShapeSettings_CreateShape(
  Pointer<JPH_OffsetCenterOfMassShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_OffsetCenterOfMassShapeSettings_CreateShape(settings.address),
);

Pointer<JPH_OffsetCenterOfMassShape> JPH_OffsetCenterOfMassShape_Create(
  Pointer<JPH_Vec3> offset,
  Pointer<JPH_Shape> shape,
) => Pointer.fromAddress(
  _lib.JPH_OffsetCenterOfMassShape_Create(offset.address, shape.address),
);

void JPH_OffsetCenterOfMassShape_GetOffset(
  Pointer<JPH_OffsetCenterOfMassShape> shape,
  Pointer<JPH_Vec3> result,
) => _lib.JPH_OffsetCenterOfMassShape_GetOffset(shape.address, result.address);

/// EmptyShape
Pointer<JPH_EmptyShapeSettings> JPH_EmptyShapeSettings_Create(
  Pointer<JPH_Vec3> centerOfMass,
) => Pointer.fromAddress(
  _lib.JPH_EmptyShapeSettings_Create(centerOfMass.address),
);

Pointer<JPH_EmptyShape> JPH_EmptyShapeSettings_CreateShape(
  Pointer<JPH_EmptyShapeSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_EmptyShapeSettings_CreateShape(settings.address),
);

/// BodyInterface
void JPH_BodyInterface_DestroyBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_DestroyBody(bodyInterface.address, bodyID);

int JPH_BodyInterface_CreateAndAddBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_BodyCreationSettings> settings,
  int activationMode,
) =>
    _lib.JPH_BodyInterface_CreateAndAddBody(
      bodyInterface.address,
      settings.address,
      activationMode,
    ) &
    0xFFFFFFFF;

Pointer<JPH_Body> JPH_BodyInterface_CreateBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_BodyCreationSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_BodyInterface_CreateBody(bodyInterface.address, settings.address),
);

Pointer<JPH_Body> JPH_BodyInterface_CreateBodyWithID(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  Pointer<JPH_BodyCreationSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_BodyInterface_CreateBodyWithID(
    bodyInterface.address,
    bodyID,
    settings.address,
  ),
);

Pointer<JPH_Body> JPH_BodyInterface_CreateBodyWithoutID(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_BodyCreationSettings> settings,
) => Pointer.fromAddress(
  _lib.JPH_BodyInterface_CreateBodyWithoutID(
    bodyInterface.address,
    settings.address,
  ),
);

void JPH_BodyInterface_DestroyBodyWithoutID(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_Body> body,
) => _lib.JPH_BodyInterface_DestroyBodyWithoutID(
  bodyInterface.address,
  body.address,
);

bool JPH_BodyInterface_AssignBodyID(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_Body> body,
) =>
    _lib.JPH_BodyInterface_AssignBodyID(bodyInterface.address, body.address) !=
    0;

bool JPH_BodyInterface_AssignBodyID2(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_Body> body,
  int bodyID,
) =>
    _lib.JPH_BodyInterface_AssignBodyID2(
      bodyInterface.address,
      body.address,
      bodyID,
    ) !=
    0;

Pointer<JPH_Body> JPH_BodyInterface_UnassignBodyID(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => Pointer.fromAddress(
  _lib.JPH_BodyInterface_UnassignBodyID(bodyInterface.address, bodyID),
);

void JPH_BodyInterface_AddBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  int activationMode,
) => _lib.JPH_BodyInterface_AddBody(
  bodyInterface.address,
  bodyID,
  activationMode,
);

void JPH_BodyInterface_RemoveBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_RemoveBody(bodyInterface.address, bodyID);

void JPH_BodyInterface_RemoveAndDestroyBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_RemoveAndDestroyBody(bodyInterface.address, bodyID);

bool JPH_BodyInterface_IsAdded(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_IsAdded(bodyInterface.address, bodyID) != 0;

int JPH_BodyInterface_GetBodyType(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_GetBodyType(bodyInterface.address, bodyID);

void JPH_BodyInterface_SetLinearVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  Pointer<JPH_Vec3> velocity,
) => _lib.JPH_BodyInterface_SetLinearVelocity(
  bodyInterface.address,
  bodyID,
  velocity.address,
);

void JPH_BodyInterface_GetLinearVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  Pointer<JPH_Vec3> velocity,
) => _lib.JPH_BodyInterface_GetLinearVelocity(
  bodyInterface.address,
  bodyID,
  velocity.address,
);

void JPH_BodyInterface_GetCenterOfMassPosition(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  Pointer<JPH_RVec3> position,
) => _lib.JPH_BodyInterface_GetCenterOfMassPosition(
  bodyInterface.address,
  bodyID,
  position.address,
);

int JPH_BodyInterface_GetMotionType(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_GetMotionType(bodyInterface.address, bodyID);

void JPH_BodyInterface_SetMotionType(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  int motionType,
  int activationMode,
) => _lib.JPH_BodyInterface_SetMotionType(
  bodyInterface.address,
  bodyID,
  motionType,
  activationMode,
);

double JPH_BodyInterface_GetRestitution(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_GetRestitution(bodyInterface.address, bodyID);

void JPH_BodyInterface_SetRestitution(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  double restitution,
) => _lib.JPH_BodyInterface_SetRestitution(
  bodyInterface.address,
  bodyID,
  restitution,
);

double JPH_BodyInterface_GetFriction(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_GetFriction(bodyInterface.address, bodyID);

void JPH_BodyInterface_SetFriction(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
  double friction,
) =>
    _lib.JPH_BodyInterface_SetFriction(bodyInterface.address, bodyID, friction);

void JPH_BodyInterface_SetPosition(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> position,
  int activationMode,
) => _lib.JPH_BodyInterface_SetPosition(
  bodyInterface.address,
  bodyId,
  position.address,
  activationMode,
);

void JPH_BodyInterface_GetPosition(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> result,
) => _lib.JPH_BodyInterface_GetPosition(
  bodyInterface.address,
  bodyId,
  result.address,
);

void JPH_BodyInterface_SetRotation(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Quat> rotation,
  int activationMode,
) => _lib.JPH_BodyInterface_SetRotation(
  bodyInterface.address,
  bodyId,
  rotation.address,
  activationMode,
);

void JPH_BodyInterface_GetRotation(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Quat> result,
) => _lib.JPH_BodyInterface_GetRotation(
  bodyInterface.address,
  bodyId,
  result.address,
);

void JPH_BodyInterface_SetPositionAndRotation(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> position,
  Pointer<JPH_Quat> rotation,
  int activationMode,
) => _lib.JPH_BodyInterface_SetPositionAndRotation(
  bodyInterface.address,
  bodyId,
  position.address,
  rotation.address,
  activationMode,
);

void JPH_BodyInterface_SetPositionAndRotationWhenChanged(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> position,
  Pointer<JPH_Quat> rotation,
  int activationMode,
) => _lib.JPH_BodyInterface_SetPositionAndRotationWhenChanged(
  bodyInterface.address,
  bodyId,
  position.address,
  rotation.address,
  activationMode,
);

void JPH_BodyInterface_GetPositionAndRotation(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> position,
  Pointer<JPH_Quat> rotation,
) => _lib.JPH_BodyInterface_GetPositionAndRotation(
  bodyInterface.address,
  bodyId,
  position.address,
  rotation.address,
);

void JPH_BodyInterface_SetPositionRotationAndVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> position,
  Pointer<JPH_Quat> rotation,
  Pointer<JPH_Vec3> linearVelocity,
  Pointer<JPH_Vec3> angularVelocity,
) => _lib.JPH_BodyInterface_SetPositionRotationAndVelocity(
  bodyInterface.address,
  bodyId,
  position.address,
  rotation.address,
  linearVelocity.address,
  angularVelocity.address,
);

void JPH_BodyInterface_GetCollisionGroup(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_CollisionGroup> result,
) => _lib.JPH_BodyInterface_GetCollisionGroup(
  bodyInterface.address,
  bodyId,
  result.address,
);

void JPH_BodyInterface_SetCollisionGroup(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_CollisionGroup> group,
) => _lib.JPH_BodyInterface_SetCollisionGroup(
  bodyInterface.address,
  bodyId,
  group.address,
);

Pointer<JPH_Shape> JPH_BodyInterface_GetShape(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => Pointer.fromAddress(
  _lib.JPH_BodyInterface_GetShape(bodyInterface.address, bodyId),
);

void JPH_BodyInterface_SetShape(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Shape> shape,
  bool updateMassProperties,
  int activationMode,
) => _lib.JPH_BodyInterface_SetShape(
  bodyInterface.address,
  bodyId,
  shape.address,
  updateMassProperties ? 1 : 0,
  activationMode,
);

void JPH_BodyInterface_NotifyShapeChanged(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> previousCenterOfMass,
  bool updateMassProperties,
  int activationMode,
) => _lib.JPH_BodyInterface_NotifyShapeChanged(
  bodyInterface.address,
  bodyId,
  previousCenterOfMass.address,
  updateMassProperties ? 1 : 0,
  activationMode,
);

void JPH_BodyInterface_ActivateBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib.JPH_BodyInterface_ActivateBody(bodyInterface.address, bodyId);

void JPH_BodyInterface_ActivateBodies(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_BodyID> bodyIDs,
  int count,
) => _lib.JPH_BodyInterface_ActivateBodies(
  bodyInterface.address,
  bodyIDs.address,
  count,
);

void JPH_BodyInterface_ActivateBodiesInAABox(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_AABox> box,
  Pointer<JPH_BroadPhaseLayerFilter> broadPhaseLayerFilter,
  Pointer<JPH_ObjectLayerFilter> objectLayerFilter,
) => _lib.JPH_BodyInterface_ActivateBodiesInAABox(
  bodyInterface.address,
  box.address,
  broadPhaseLayerFilter.address,
  objectLayerFilter.address,
);

void JPH_BodyInterface_DeactivateBody(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib.JPH_BodyInterface_DeactivateBody(bodyInterface.address, bodyId);

void JPH_BodyInterface_DeactivateBodies(
  Pointer<JPH_BodyInterface> bodyInterface,
  Pointer<JPH_BodyID> bodyIDs,
  int count,
) => _lib.JPH_BodyInterface_DeactivateBodies(
  bodyInterface.address,
  bodyIDs.address,
  count,
);

bool JPH_BodyInterface_IsActive(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_IsActive(bodyInterface.address, bodyID) != 0;

void JPH_BodyInterface_ResetSleepTimer(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyID,
) => _lib.JPH_BodyInterface_ResetSleepTimer(bodyInterface.address, bodyID);

int JPH_BodyInterface_GetObjectLayer(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) =>
    _lib.JPH_BodyInterface_GetObjectLayer(bodyInterface.address, bodyId) &
    0xFFFFFFFF;

void JPH_BodyInterface_SetObjectLayer(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  int layer,
) =>
    _lib.JPH_BodyInterface_SetObjectLayer(bodyInterface.address, bodyId, layer);

void JPH_BodyInterface_GetWorldTransform(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RMat4> result,
) => _lib.JPH_BodyInterface_GetWorldTransform(
  bodyInterface.address,
  bodyId,
  result.address,
);

void JPH_BodyInterface_GetCenterOfMassTransform(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RMat4> result,
) => _lib.JPH_BodyInterface_GetCenterOfMassTransform(
  bodyInterface.address,
  bodyId,
  result.address,
);

void JPH_BodyInterface_MoveKinematic(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> targetPosition,
  Pointer<JPH_Quat> targetRotation,
  double deltaTime,
) => _lib.JPH_BodyInterface_MoveKinematic(
  bodyInterface.address,
  bodyId,
  targetPosition.address,
  targetRotation.address,
  deltaTime,
);

bool JPH_BodyInterface_ApplyBuoyancyImpulse(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> surfacePosition,
  Pointer<JPH_Vec3> surfaceNormal,
  double buoyancy,
  double linearDrag,
  double angularDrag,
  Pointer<JPH_Vec3> fluidVelocity,
  Pointer<JPH_Vec3> gravity,
  double deltaTime,
) =>
    _lib.JPH_BodyInterface_ApplyBuoyancyImpulse(
      bodyInterface.address,
      bodyId,
      surfacePosition.address,
      surfaceNormal.address,
      buoyancy,
      linearDrag,
      angularDrag,
      fluidVelocity.address,
      gravity.address,
      deltaTime,
    ) !=
    0;

void JPH_BodyInterface_SetLinearAndAngularVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> linearVelocity,
  Pointer<JPH_Vec3> angularVelocity,
) => _lib.JPH_BodyInterface_SetLinearAndAngularVelocity(
  bodyInterface.address,
  bodyId,
  linearVelocity.address,
  angularVelocity.address,
);

void JPH_BodyInterface_GetLinearAndAngularVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> linearVelocity,
  Pointer<JPH_Vec3> angularVelocity,
) => _lib.JPH_BodyInterface_GetLinearAndAngularVelocity(
  bodyInterface.address,
  bodyId,
  linearVelocity.address,
  angularVelocity.address,
);

void JPH_BodyInterface_AddLinearVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> linearVelocity,
) => _lib.JPH_BodyInterface_AddLinearVelocity(
  bodyInterface.address,
  bodyId,
  linearVelocity.address,
);

void JPH_BodyInterface_AddLinearAndAngularVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> linearVelocity,
  Pointer<JPH_Vec3> angularVelocity,
) => _lib.JPH_BodyInterface_AddLinearAndAngularVelocity(
  bodyInterface.address,
  bodyId,
  linearVelocity.address,
  angularVelocity.address,
);

void JPH_BodyInterface_SetAngularVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> angularVelocity,
) => _lib.JPH_BodyInterface_SetAngularVelocity(
  bodyInterface.address,
  bodyId,
  angularVelocity.address,
);

void JPH_BodyInterface_GetAngularVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> angularVelocity,
) => _lib.JPH_BodyInterface_GetAngularVelocity(
  bodyInterface.address,
  bodyId,
  angularVelocity.address,
);

void JPH_BodyInterface_GetPointVelocity(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_RVec3> point,
  Pointer<JPH_Vec3> velocity,
) => _lib.JPH_BodyInterface_GetPointVelocity(
  bodyInterface.address,
  bodyId,
  point.address,
  velocity.address,
);

void JPH_BodyInterface_AddForce(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> force,
) => _lib.JPH_BodyInterface_AddForce(
  bodyInterface.address,
  bodyId,
  force.address,
);

void JPH_BodyInterface_AddForce2(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> force,
  Pointer<JPH_RVec3> point,
) => _lib.JPH_BodyInterface_AddForce2(
  bodyInterface.address,
  bodyId,
  force.address,
  point.address,
);

void JPH_BodyInterface_AddTorque(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> torque,
) => _lib.JPH_BodyInterface_AddTorque(
  bodyInterface.address,
  bodyId,
  torque.address,
);

void JPH_BodyInterface_AddForceAndTorque(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> force,
  Pointer<JPH_Vec3> torque,
) => _lib.JPH_BodyInterface_AddForceAndTorque(
  bodyInterface.address,
  bodyId,
  force.address,
  torque.address,
);

void JPH_BodyInterface_AddImpulse(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> impulse,
) => _lib.JPH_BodyInterface_AddImpulse(
  bodyInterface.address,
  bodyId,
  impulse.address,
);

void JPH_BodyInterface_AddImpulse2(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> impulse,
  Pointer<JPH_RVec3> point,
) => _lib.JPH_BodyInterface_AddImpulse2(
  bodyInterface.address,
  bodyId,
  impulse.address,
  point.address,
);

void JPH_BodyInterface_AddAngularImpulse(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Vec3> angularImpulse,
) => _lib.JPH_BodyInterface_AddAngularImpulse(
  bodyInterface.address,
  bodyId,
  angularImpulse.address,
);

void JPH_BodyInterface_SetMotionQuality(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  int quality,
) => _lib.JPH_BodyInterface_SetMotionQuality(
  bodyInterface.address,
  bodyId,
  quality,
);

int JPH_BodyInterface_GetMotionQuality(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib.JPH_BodyInterface_GetMotionQuality(bodyInterface.address, bodyId);

void JPH_BodyInterface_GetInverseInertia(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  Pointer<JPH_Mat4> result,
) => _lib.JPH_BodyInterface_GetInverseInertia(
  bodyInterface.address,
  bodyId,
  result.address,
);

void JPH_BodyInterface_SetGravityFactor(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  double value,
) => _lib.JPH_BodyInterface_SetGravityFactor(
  bodyInterface.address,
  bodyId,
  value,
);

double JPH_BodyInterface_GetGravityFactor(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib.JPH_BodyInterface_GetGravityFactor(bodyInterface.address, bodyId);

void JPH_BodyInterface_SetUseManifoldReduction(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  bool value,
) => _lib.JPH_BodyInterface_SetUseManifoldReduction(
  bodyInterface.address,
  bodyId,
  value ? 1 : 0,
);

bool JPH_BodyInterface_GetUseManifoldReduction(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) =>
    _lib.JPH_BodyInterface_GetUseManifoldReduction(
      bodyInterface.address,
      bodyId,
    ) !=
    0;

void JPH_BodyInterface_SetUserData(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  int inUserData,
) => _lib.jjw_JPH_BodyInterface_SetUserData(
  bodyInterface.address,
  bodyId,
  inUserData.toDouble(),
);

int JPH_BodyInterface_GetUserData(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib
    .jjw_JPH_BodyInterface_GetUserData(bodyInterface.address, bodyId)
    .toInt();

void JPH_BodyInterface_SetIsSensor(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  bool value,
) => _lib.JPH_BodyInterface_SetIsSensor(
  bodyInterface.address,
  bodyId,
  value ? 1 : 0,
);

bool JPH_BodyInterface_IsSensor(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib.JPH_BodyInterface_IsSensor(bodyInterface.address, bodyId) != 0;

Pointer<JPH_PhysicsMaterial> JPH_BodyInterface_GetMaterial(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
  int subShapeID,
) => Pointer.fromAddress(
  _lib.JPH_BodyInterface_GetMaterial(bodyInterface.address, bodyId, subShapeID),
);

void JPH_BodyInterface_InvalidateContactCache(
  Pointer<JPH_BodyInterface> bodyInterface,
  int bodyId,
) => _lib.JPH_BodyInterface_InvalidateContactCache(
  bodyInterface.address,
  bodyId,
);

/// Jolt's version as (major << 16) | (minor << 8) | patch.
int jj_version() => _lib.jj_version() & 0xFFFFFFFF;

/// Initialises Jolt and the process-wide job system. Safe to call again;
/// the first call picks the thread count. workerThreads < 0 means "cores
/// minus one".
bool jj_init(int workerThreads) => _lib.jj_init(workerThreads) != 0;

/// Whether the library was built with the debug renderer (dev flavour).
bool jj_has_debug_renderer() => _lib.jj_has_debug_renderer() != 0;

/// Destroys every world, with its bodies, joints and characters. Used on hot
/// restart, when Dart state is gone but the native library stays loaded.
/// Shapes Dart still holds are not touched.
void jj_destroy_all() => _lib.jj_destroy_all();

/// Number of live worlds (for tests and leak checks).
int jj_live_worlds() => _lib.jj_live_worlds();

/// Releases one reference to a joltc shape. Thread-safe: NativeFinalizer
/// calls it from any thread.
void jj_shape_release(Pointer<Void> shape) =>
    _lib.jj_shape_release(shape.address);

/// Makes a world and returns its handle; 0 when jj_init has not run,
/// settings is null, or no more worlds fit.
int jj_world_create(Pointer<JJ_WorldSettings> settings) =>
    _lib.jjw_jj_world_create(settings.address).toInt();

/// Destroys a world with its bodies, joints and characters.
void jj_world_destroy(int world) => _lib.jjw_jj_world_destroy(world.toDouble());

/// Whether world is alive.
bool jj_world_valid(int world) =>
    _lib.jjw_jj_world_valid(world.toDouble()) != 0;

/// The upper 32 bits every body, joint and character handle of this world
/// has; 0 for a dead world.
int jj_world_handle_tag(int world) =>
    _lib.jjw_jj_world_handle_tag(world.toDouble()) & 0xFFFFFFFF;

/// joltc's view of the world, for its plain API (the body interface); null
/// for a dead world.
Pointer<JPH_PhysicsSystem> jj_world_joltc(int world) =>
    Pointer.fromAddress(_lib.jjw_jj_world_joltc(world.toDouble()));

/// Steps the world, then refreshes each character's ground velocity.
/// Returns Jolt's EPhysicsUpdateError bits (0 = fine), or -1 for a dead
/// world.
int jj_world_step(int world, double dt, int collisionSteps) =>
    _lib.jjw_jj_world_step(world.toDouble(), dt, collisionSteps);

/// Sets the world's gravity: three floats, m/s^2.
void jj_world_set_gravity(int world, Pointer<Float> gravity) =>
    _lib.jjw_jj_world_set_gravity(world.toDouble(), gravity.address);

/// Rebuilds the broad phase; worth it after adding many static bodies.
void jj_world_optimize(int world) =>
    _lib.jjw_jj_world_optimize(world.toDouble());

/// Replaces the world's collision grid: collides is JJ_LAYER_COUNT rows, as
/// JJ_WorldSettings.collides (bit j of row i: layer i collides with layer
/// j; a pair collides only when both rows say so; bits past the 16 layers
/// are ignored). The next step judges every pair by it: every body that
/// can move is woken, so pairs at rest are looked at again, and characters
/// take their layer's new row. A grid equal to the current one does
/// nothing. Not during a step.
void jj_world_set_collision_grid(int world, Pointer<Uint32> collides) =>
    _lib.jjw_jj_world_set_collision_grid(world.toDouble(), collides.address);

/// How many bodies the world holds, characters' inner bodies included; 0
/// for a dead world.
int jj_world_body_count(int world) =>
    _lib.jjw_jj_world_body_count(world.toDouble());

/// Makes a body of [shape] (a joltc shape; the body takes its own
/// reference) and adds it to the world. Returns 0 when it cannot be made: a
/// dead world, a full world, a layer out of range, or a shape that must be
/// static (a mesh or height field) on a dynamic body.
int jj_body_create(
  int world,
  Pointer<JPH_Shape> shape,
  Pointer<JJ_BodySettings> settings,
) => _lib
    .jjw_jj_body_create(world.toDouble(), shape.address, settings.address)
    .toInt();

/// Removes and destroys a body, and every joint holding it.
void jj_body_destroy(int body) => _lib.jjw_jj_body_destroy(body.toDouble());

/// Whether body is alive.
bool jj_body_valid(int body) => _lib.jjw_jj_body_valid(body.toDouble()) != 0;

/// Moves a body to another layer.
void jj_body_set_layer(int body, int layer) =>
    _lib.jjw_jj_body_set_layer(body.toDouble(), layer);

/// Writes JJ_TRANSFORM_FLOATS floats per body; dead handles write zeros.
/// Returns count, or 0 for a dead world.
int jj_get_transforms(
  int world,
  Pointer<Int64> bodies,
  int count,
  Pointer<Float> out,
) => _lib.jjw_jj_get_transforms(
  world.toDouble(),
  bodies.address,
  count,
  out.address,
);

/// Writes the bodies that are moving (awake, not static), and those that
/// fell asleep since the last call, JJ_TRANSFORM_FLOATS floats each.
/// Characters' bodies are left out. Returns how many were written; when
/// capacity is too small, writes nothing and returns minus the number
/// needed.
int jj_get_active_transforms(
  int world,
  Pointer<Int64> outBodies,
  Pointer<Float> out,
  int capacity,
) => _lib.jjw_jj_get_active_transforms(
  world.toDouble(),
  outBodies.address,
  out.address,
  capacity,
);

/// Moves up to capacity buffered events into out, oldest first. Returns how
/// many; call again while it equals capacity.
int jj_drain_events(int world, Pointer<JJ_Event> out, int capacity) =>
    _lib.jjw_jj_drain_events(world.toDouble(), out.address, capacity);

/// How many events are buffered, waiting for jj_drain_events.
int jj_pending_events(int world) =>
    _lib.jjw_jj_pending_events(world.toDouble());

/// Casts a ray from origin along direction (whose length is the ray's).
/// Hits bodies on layers in layerMask, except ignoreBody. Writes up to
/// capacity hits, nearest first; returns how many.
int jj_raycast(
  int world,
  Pointer<Float> origin,
  Pointer<Float> direction,
  int layerMask,
  int ignoreBody,
  int flags,
  Pointer<JJ_Hit> out,
  int capacity,
) => _lib.jjw_jj_raycast(
  world.toDouble(),
  origin.address,
  direction.address,
  layerMask,
  ignoreBody.toDouble(),
  flags,
  out.address,
  capacity,
);

/// Sweeps [shape] from pose (px py pz qx qy qz qw) along direction.
int jj_shape_cast(
  int world,
  Pointer<JPH_Shape> shape,
  Pointer<Float> pose,
  Pointer<Float> direction,
  int layerMask,
  int ignoreBody,
  int flags,
  Pointer<JJ_Hit> out,
  int capacity,
) => _lib.jjw_jj_shape_cast(
  world.toDouble(),
  shape.address,
  pose.address,
  direction.address,
  layerMask,
  ignoreBody.toDouble(),
  flags,
  out.address,
  capacity,
);

/// The bodies [shape] at pose overlaps, one hit each (the deepest point).
int jj_overlap(
  int world,
  Pointer<JPH_Shape> shape,
  Pointer<Float> pose,
  int layerMask,
  int ignoreBody,
  int flags,
  Pointer<JJ_Hit> out,
  int capacity,
) => _lib.jjw_jj_overlap(
  world.toDouble(),
  shape.address,
  pose.address,
  layerMask,
  ignoreBody.toDouble(),
  flags,
  out.address,
  capacity,
);

/// Joins bodyA to bodyB, or to the world when bodyB is 0. Returns 0 when
/// either body is dead or they are in different worlds.
int jj_joint_create(
  int world,
  int bodyA,
  int bodyB,
  Pointer<JJ_JointSettings> settings,
) => _lib
    .jjw_jj_joint_create(
      world.toDouble(),
      bodyA.toDouble(),
      bodyB.toDouble(),
      settings.address,
    )
    .toInt();

/// Removes and destroys a joint.
void jj_joint_destroy(int joint) => _lib.jjw_jj_joint_destroy(joint.toDouble());

/// Whether joint is alive.
bool jj_joint_valid(int joint) =>
    _lib.jjw_jj_joint_valid(joint.toDouble()) != 0;

/// Turns a joint off (its bodies move as if it were not there) or back on.
void jj_joint_set_enabled(int joint, bool enabled) =>
    _lib.jjw_jj_joint_set_enabled(joint.toDouble(), enabled ? 1 : 0);

/// Hinge and slider: JJ_MOTOR_* and its target (velocity or position).
void jj_joint_set_motor(int joint, int state, double target) =>
    _lib.jjw_jj_joint_set_motor(joint.toDouble(), state, target);

/// Hinge: angle (radians). Slider: position (metres). Others: 0.
double jj_joint_value(int joint) => _lib.jjw_jj_joint_value(joint.toDouble());

/// Makes a ragdoll of count parts (each after its parent) and adds it to
/// the world, awake. Each part is a body (jj_ragdoll_body) joined to its
/// parent by a swing-twist joint; a part does not collide with its parent,
/// nor with parts it overlaps as made. Returns 0 for a dead world, a part
/// whose parent is not before it, a missing shape or a layer out of range.
int jj_ragdoll_create(
  int world,
  Pointer<JJ_RagdollPart> parts,
  int count,
  Pointer<JJ_RagdollSettings> settings,
) => _lib
    .jjw_jj_ragdoll_create(
      world.toDouble(),
      parts.address,
      count,
      settings.address,
    )
    .toInt();

/// Removes a ragdoll and destroys its bodies and joints.
void jj_ragdoll_destroy(int ragdoll) =>
    _lib.jjw_jj_ragdoll_destroy(ragdoll.toDouble());

/// Whether ragdoll is alive.
bool jj_ragdoll_valid(int ragdoll) =>
    _lib.jjw_jj_ragdoll_valid(ragdoll.toDouble()) != 0;

/// How many parts it has; 0 for a dead handle.
int jj_ragdoll_part_count(int ragdoll) =>
    _lib.jjw_jj_ragdoll_part_count(ragdoll.toDouble());

/// Part part's body (its handle, as jj_body_create's); 0 when out of
/// range. jj_body_destroy leaves a ragdoll's bodies alone.
int jj_ragdoll_body(int ragdoll, int part1) =>
    _lib.jjw_jj_ragdoll_body(ragdoll.toDouble(), part1).toInt();

/// Moves every part at once to transforms (seven floats a part: position,
/// then rotation x y z w), and sets its velocities from velocities (six a
/// part: linear, then angular) or to 0 when velocities is null. Wakes it.
void jj_ragdoll_set_pose(
  int ragdoll,
  Pointer<Float> transforms,
  Pointer<Float> velocities,
) => _lib.jjw_jj_ragdoll_set_pose(
  ragdoll.toDouble(),
  transforms.address,
  velocities.address,
);

/// Every part's position and rotation, seven floats a part, into out.
/// Returns the parts written.
int jj_ragdoll_read_pose(int ragdoll, Pointer<Float> out, int capacity) =>
    _lib.jjw_jj_ragdoll_read_pose(ragdoll.toDouble(), out.address, capacity);

/// Sets each part's velocities so it reaches transforms (seven floats a
/// part) in dt seconds — a ragdoll led by a pose instead of falling.
void jj_ragdoll_drive(int ragdoll, Pointer<Float> transforms, double dt) =>
    _lib.jjw_jj_ragdoll_drive(ragdoll.toDouble(), transforms.address, dt);

/// Pushes part part by impulse (N s, three floats) at its centre of mass.
void jj_ragdoll_add_impulse(int ragdoll, int part1, Pointer<Float> impulse) =>
    _lib.jjw_jj_ragdoll_add_impulse(ragdoll.toDouble(), part1, impulse.address);

/// How many ragdolls a world holds.
int jj_world_ragdoll_count(int world) =>
    _lib.jjw_jj_world_ragdoll_count(world.toDouble());

/// Makes body (a dynamic body) a wheeled vehicle: its wheels ride on
/// suspension, cast as cylinders against what its layer collides with
/// (sensors passed over), and an engine, a gearbox and differentials drive
/// them. Returns 0 for a dead or non-dynamic body, a body that is a vehicle
/// already, or settings out of range (no wheels, too many, no gears).
/// A vehicle goes with its body (jj_body_destroy) and its world.
int jj_vehicle_create(int body, Pointer<JJ_VehicleSettings> settings) =>
    _lib.jjw_jj_vehicle_create(body.toDouble(), settings.address).toInt();

/// Removes a vehicle, leaving its body as it was before (its own centre of
/// mass back).
void jj_vehicle_destroy(int vehicle) =>
    _lib.jjw_jj_vehicle_destroy(vehicle.toDouble());

/// Whether vehicle is alive.
bool jj_vehicle_valid(int vehicle) =>
    _lib.jjw_jj_vehicle_valid(vehicle.toDouble()) != 0;

/// The vehicle's body; 0 for a dead handle.
int jj_vehicle_body(int vehicle) =>
    _lib.jjw_jj_vehicle_body(vehicle.toDouble()).toInt();

/// How many wheels it has; 0 for a dead handle.
int jj_vehicle_wheel_count(int vehicle) =>
    _lib.jjw_jj_vehicle_wheel_count(vehicle.toDouble());

/// The driver's input for the next steps: forward -1 to 1 (below 0 drives
/// backwards; the gearbox picks reverse), right -1 to 1 (steering), brake
/// and handBrake 0 to 1. Any input wakes the body.
void jj_vehicle_set_input(
  int vehicle,
  double forward,
  double right,
  double brake,
  double handBrake,
) => _lib.jjw_jj_vehicle_set_input(
  vehicle.toDouble(),
  forward,
  right,
  brake,
  handBrake,
);

/// Reads the vehicle into out, and up to capacity wheels into wheels (may
/// be null). Returns the wheels written; 0 for a dead handle.
int jj_vehicle_state(
  int vehicle,
  Pointer<JJ_VehicleState> out,
  Pointer<JJ_WheelState> wheels,
  int capacity,
) => _lib.jjw_jj_vehicle_state(
  vehicle.toDouble(),
  out.address,
  wheels.address,
  capacity,
);

/// Each wheel's place in the world, JJ_WHEEL_TRANSFORM_FLOATS floats a
/// wheel (position, then rotation x y z w), for drawing it: a wheel model
/// made in the vehicle body's own axes (its axle along the vehicle's right)
/// lands where the wheel is, turned by its steering and its roll. Returns
/// the wheels written.
int jj_vehicle_wheel_transforms(
  int vehicle,
  Pointer<Float> out,
  int capacity,
) => _lib.jjw_jj_vehicle_wheel_transforms(
  vehicle.toDouble(),
  out.address,
  capacity,
);

/// Stops the engine and the wheels spinning (idle rpm, first gear, no
/// spin, no input): for a vehicle put back on the road.
void jj_vehicle_reset(int vehicle) =>
    _lib.jjw_jj_vehicle_reset(vehicle.toDouble());

/// How many vehicles a world holds.
int jj_world_vehicle_count(int world) =>
    _lib.jjw_jj_world_vehicle_count(world.toDouble());

/// Makes a character with its feet at position (three floats). Returns 0
/// for a dead world, a layer out of range, a radius that is not above 0,
/// or a negative halfHeight.
int jj_character_create(
  int world,
  Pointer<JJ_CharacterSettings> settings,
  Pointer<Float> position,
) => _lib
    .jjw_jj_character_create(
      world.toDouble(),
      settings.address,
      position.address,
    )
    .toInt();

/// Destroys a character and its inner body.
void jj_character_destroy(int character) =>
    _lib.jjw_jj_character_destroy(character.toDouble());

/// Whether character is alive.
bool jj_character_valid(int character) =>
    _lib.jjw_jj_character_valid(character.toDouble()) != 0;

/// The character's body (see JJ_CharacterSettings.innerBody), or 0.
int jj_character_inner_body(int character) =>
    _lib.jjw_jj_character_inner_body(character.toDouble()).toInt();

/// Sets the character's velocity, then moves it by one update:
/// CharacterVirtual::ExtendedUpdate, which slides along walls, sticks to the
/// floor (stepDown, pointing down) and climbs stairs (stepUp, pointing up).
/// A zero stepDown or stepUp turns that part off.
void jj_character_step(
  int character,
  double dt,
  Pointer<Float> velocity,
  Pointer<Float> gravity,
  Pointer<Float> stepDown,
  Pointer<Float> stepUp,
  Pointer<JJ_CharacterState> out,
) => _lib.jjw_jj_character_step(
  character.toDouble(),
  dt,
  velocity.address,
  gravity.address,
  stepDown.address,
  stepUp.address,
  out.address,
);

/// The character's state without moving it.
void jj_character_state(int character, Pointer<JJ_CharacterState> out) =>
    _lib.jjw_jj_character_state(character.toDouble(), out.address);

/// Teleports the character; its velocity is kept.
void jj_character_set_position(int character, Pointer<Float> position) =>
    _lib.jjw_jj_character_set_position(character.toDouble(), position.address);

/// Writes up to capacity of the character's contacts from its last update;
/// returns how many.
int jj_character_contacts(
  int character,
  Pointer<JJ_CharacterContact> out,
  int capacity,
) =>
    _lib.jjw_jj_character_contacts(character.toDouble(), out.address, capacity);

/// Draws the world's bodies (and joints when flags & 1) as lines, writing
/// up to capacity of them, JJ_DEBUG_LINE_FLOATS floats each. Returns how
/// many there are in all (more than capacity: call again with more room),
/// or -1 when the library has no debug renderer.
int jj_debug_lines(int world, int flags, Pointer<Float> out, int capacity) =>
    _lib.jjw_jj_debug_lines(world.toDouble(), flags, out.address, capacity);

/// The world a finalizer's token names goes. (Not one of the library's: its
/// tokens are pointers, too small for a handle here.)
void jj_world_finalize(Pointer<Void> token) => jj_world_destroy(token.address);

const addresses = _SymbolAddresses();

/// Stand-ins for the native functions' addresses, which only a
/// [NativeFinalizer] understands.
class _SymbolAddresses {
  const _SymbolAddresses();
  Pointer<NativeFunction<Void Function(Pointer<Void>)>> get jj_shape_release =>
      const Pointer.fromAddress(shapeReleaseCallback);
  Pointer<NativeFunction<Void Function(Pointer<Void>)>> get jj_world_finalize =>
      const Pointer.fromAddress(worldFinalizeCallback);
}

/// Every struct's size in the library's memory.
const structSizes = <Type, int>{
  JPH_Vec3: 12,
  JPH_Quat: 16,
  JPH_AABox: 24,
  JPH_IndexedTriangle: 20,
  JPH_Mat4: 64,
  JPH_Vec4: 16,
  JPH_MassProperties: 68,
  JPH_SupportingFace: 388,
  JPH_RayCastResult: 12,
  JPH_RayCastSettings: 12,
  JPH_CollidePointResult: 8,
  JPH_Triangle: 40,
  JPH_CollisionGroup: 12,
  JJ_WorldSettings: 100,
  JJ_BodySettings: 104,
  JJ_Event: 56,
  JJ_Hit: 40,
  JJ_JointSettings: 144,
  JJ_CharacterSettings: 64,
  JJ_CharacterState: 80,
  JJ_CharacterContact: 64,
  JJ_RagdollPart: 96,
  JJ_RagdollSettings: 40,
  JJ_VehicleWheel: 72,
  JJ_VehicleSettings: 712,
  JJ_VehicleState: 24,
  JJ_WheelState: 64,
};

final class JPH_Vec3 extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_Vec3.at(super.address);

  double get x => loadFloat(address);
  set x(double value) => storeFloat(address, value);

  double get y => loadFloat(address + 4);
  set y(double value) => storeFloat(address + 4, value);

  double get z => loadFloat(address + 8);
  set z(double value) => storeFloat(address + 8, value);
}

extension JPH_Vec3Pointer on Pointer<JPH_Vec3> {
  JPH_Vec3 get ref => JPH_Vec3.at(address);
  JPH_Vec3 operator [](int index) => JPH_Vec3.at(address + index * 12);
  Pointer<JPH_Vec3> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 12);
}

extension JPH_Vec3Array on Array<JPH_Vec3> {
  JPH_Vec3 operator [](int index) => JPH_Vec3.at(address + index * 12);
}

final class JPH_Quat extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_Quat.at(super.address);

  double get x => loadFloat(address);
  set x(double value) => storeFloat(address, value);

  double get y => loadFloat(address + 4);
  set y(double value) => storeFloat(address + 4, value);

  double get z => loadFloat(address + 8);
  set z(double value) => storeFloat(address + 8, value);

  double get w => loadFloat(address + 12);
  set w(double value) => storeFloat(address + 12, value);
}

extension JPH_QuatPointer on Pointer<JPH_Quat> {
  JPH_Quat get ref => JPH_Quat.at(address);
  JPH_Quat operator [](int index) => JPH_Quat.at(address + index * 16);
  Pointer<JPH_Quat> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 16);
}

extension JPH_QuatArray on Array<JPH_Quat> {
  JPH_Quat operator [](int index) => JPH_Quat.at(address + index * 16);
}

final class JPH_AABox extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_AABox.at(super.address);

  JPH_Vec3 get min => JPH_Vec3.at(address);

  JPH_Vec3 get max => JPH_Vec3.at(address + 12);
}

extension JPH_AABoxPointer on Pointer<JPH_AABox> {
  JPH_AABox get ref => JPH_AABox.at(address);
  JPH_AABox operator [](int index) => JPH_AABox.at(address + index * 24);
  Pointer<JPH_AABox> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 24);
}

extension JPH_AABoxArray on Array<JPH_AABox> {
  JPH_AABox operator [](int index) => JPH_AABox.at(address + index * 24);
}

final class JPH_IndexedTriangle extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_IndexedTriangle.at(super.address);

  int get i1 => loadUint32(address);
  set i1(int value) => storeUint32(address, value);

  int get i2 => loadUint32(address + 4);
  set i2(int value) => storeUint32(address + 4, value);

  int get i3 => loadUint32(address + 8);
  set i3(int value) => storeUint32(address + 8, value);

  int get materialIndex => loadUint32(address + 12);
  set materialIndex(int value) => storeUint32(address + 12, value);

  int get userData => loadUint32(address + 16);
  set userData(int value) => storeUint32(address + 16, value);
}

extension JPH_IndexedTrianglePointer on Pointer<JPH_IndexedTriangle> {
  JPH_IndexedTriangle get ref => JPH_IndexedTriangle.at(address);
  JPH_IndexedTriangle operator [](int index) =>
      JPH_IndexedTriangle.at(address + index * 20);
  Pointer<JPH_IndexedTriangle> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 20);
}

extension JPH_IndexedTriangleArray on Array<JPH_IndexedTriangle> {
  JPH_IndexedTriangle operator [](int index) =>
      JPH_IndexedTriangle.at(address + index * 20);
}

final class JPH_Mat4 extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_Mat4.at(super.address);

  Array<JPH_Vec4> get column => Array.at(address);
}

extension JPH_Mat4Pointer on Pointer<JPH_Mat4> {
  JPH_Mat4 get ref => JPH_Mat4.at(address);
  JPH_Mat4 operator [](int index) => JPH_Mat4.at(address + index * 64);
  Pointer<JPH_Mat4> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 64);
}

extension JPH_Mat4Array on Array<JPH_Mat4> {
  JPH_Mat4 operator [](int index) => JPH_Mat4.at(address + index * 64);
}

final class JPH_Vec4 extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_Vec4.at(super.address);

  double get x => loadFloat(address);
  set x(double value) => storeFloat(address, value);

  double get y => loadFloat(address + 4);
  set y(double value) => storeFloat(address + 4, value);

  double get z => loadFloat(address + 8);
  set z(double value) => storeFloat(address + 8, value);

  double get w => loadFloat(address + 12);
  set w(double value) => storeFloat(address + 12, value);
}

extension JPH_Vec4Pointer on Pointer<JPH_Vec4> {
  JPH_Vec4 get ref => JPH_Vec4.at(address);
  JPH_Vec4 operator [](int index) => JPH_Vec4.at(address + index * 16);
  Pointer<JPH_Vec4> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 16);
}

extension JPH_Vec4Array on Array<JPH_Vec4> {
  JPH_Vec4 operator [](int index) => JPH_Vec4.at(address + index * 16);
}

final class JPH_MassProperties extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_MassProperties.at(super.address);

  double get mass => loadFloat(address);
  set mass(double value) => storeFloat(address, value);

  JPH_Mat4 get inertia => JPH_Mat4.at(address + 4);
}

extension JPH_MassPropertiesPointer on Pointer<JPH_MassProperties> {
  JPH_MassProperties get ref => JPH_MassProperties.at(address);
  JPH_MassProperties operator [](int index) =>
      JPH_MassProperties.at(address + index * 68);
  Pointer<JPH_MassProperties> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 68);
}

extension JPH_MassPropertiesArray on Array<JPH_MassProperties> {
  JPH_MassProperties operator [](int index) =>
      JPH_MassProperties.at(address + index * 68);
}

final class JPH_SupportingFace extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_SupportingFace.at(super.address);

  int get count => loadUint32(address);
  set count(int value) => storeUint32(address, value);

  Array<JPH_Vec3> get vertices => Array.at(address + 4);
}

extension JPH_SupportingFacePointer on Pointer<JPH_SupportingFace> {
  JPH_SupportingFace get ref => JPH_SupportingFace.at(address);
  JPH_SupportingFace operator [](int index) =>
      JPH_SupportingFace.at(address + index * 388);
  Pointer<JPH_SupportingFace> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 388);
}

extension JPH_SupportingFaceArray on Array<JPH_SupportingFace> {
  JPH_SupportingFace operator [](int index) =>
      JPH_SupportingFace.at(address + index * 388);
}

final class JPH_RayCastResult extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_RayCastResult.at(super.address);

  int get bodyID => loadUint32(address);
  set bodyID(int value) => storeUint32(address, value);

  double get fraction => loadFloat(address + 4);
  set fraction(double value) => storeFloat(address + 4, value);

  int get subShapeID2 => loadUint32(address + 8);
  set subShapeID2(int value) => storeUint32(address + 8, value);
}

extension JPH_RayCastResultPointer on Pointer<JPH_RayCastResult> {
  JPH_RayCastResult get ref => JPH_RayCastResult.at(address);
  JPH_RayCastResult operator [](int index) =>
      JPH_RayCastResult.at(address + index * 12);
  Pointer<JPH_RayCastResult> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 12);
}

extension JPH_RayCastResultArray on Array<JPH_RayCastResult> {
  JPH_RayCastResult operator [](int index) =>
      JPH_RayCastResult.at(address + index * 12);
}

final class JPH_RayCastSettings extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_RayCastSettings.at(super.address);

  /// = JPH_BackFaceMode_IgnoreBackFaces
  int get backFaceModeTriangles => loadInt32(address);
  set backFaceModeTriangles(int value) => storeInt32(address, value);

  /// = JPH_BackFaceMode_IgnoreBackFaces
  int get backFaceModeConvex => loadInt32(address + 4);
  set backFaceModeConvex(int value) => storeInt32(address + 4, value);

  /// = true
  bool get treatConvexAsSolid => loadBool(address + 8);
  set treatConvexAsSolid(bool value) => storeBool(address + 8, value);
}

extension JPH_RayCastSettingsPointer on Pointer<JPH_RayCastSettings> {
  JPH_RayCastSettings get ref => JPH_RayCastSettings.at(address);
  JPH_RayCastSettings operator [](int index) =>
      JPH_RayCastSettings.at(address + index * 12);
  Pointer<JPH_RayCastSettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 12);
}

extension JPH_RayCastSettingsArray on Array<JPH_RayCastSettings> {
  JPH_RayCastSettings operator [](int index) =>
      JPH_RayCastSettings.at(address + index * 12);
}

final class JPH_CollidePointResult extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_CollidePointResult.at(super.address);

  int get bodyID => loadUint32(address);
  set bodyID(int value) => storeUint32(address, value);

  int get subShapeID2 => loadUint32(address + 4);
  set subShapeID2(int value) => storeUint32(address + 4, value);
}

extension JPH_CollidePointResultPointer on Pointer<JPH_CollidePointResult> {
  JPH_CollidePointResult get ref => JPH_CollidePointResult.at(address);
  JPH_CollidePointResult operator [](int index) =>
      JPH_CollidePointResult.at(address + index * 8);
  Pointer<JPH_CollidePointResult> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 8);
}

extension JPH_CollidePointResultArray on Array<JPH_CollidePointResult> {
  JPH_CollidePointResult operator [](int index) =>
      JPH_CollidePointResult.at(address + index * 8);
}

final class JPH_Triangle extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_Triangle.at(super.address);

  JPH_Vec3 get v1 => JPH_Vec3.at(address);

  JPH_Vec3 get v2 => JPH_Vec3.at(address + 12);

  JPH_Vec3 get v3 => JPH_Vec3.at(address + 24);

  int get materialIndex => loadUint32(address + 36);
  set materialIndex(int value) => storeUint32(address + 36, value);
}

extension JPH_TrianglePointer on Pointer<JPH_Triangle> {
  JPH_Triangle get ref => JPH_Triangle.at(address);
  JPH_Triangle operator [](int index) => JPH_Triangle.at(address + index * 40);
  Pointer<JPH_Triangle> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 40);
}

extension JPH_TriangleArray on Array<JPH_Triangle> {
  JPH_Triangle operator [](int index) => JPH_Triangle.at(address + index * 40);
}

final class JPH_CollisionGroup extends Struct {
  /// The one at [address] in the library's memory.
  const JPH_CollisionGroup.at(super.address);

  Pointer<JPH_GroupFilter> get groupFilter =>
      Pointer.fromAddress(loadUint32(address));
  set groupFilter(Pointer<JPH_GroupFilter> value) =>
      storeUint32(address, value.address);

  int get groupID => loadUint32(address + 4);
  set groupID(int value) => storeUint32(address + 4, value);

  int get subGroupID => loadUint32(address + 8);
  set subGroupID(int value) => storeUint32(address + 8, value);
}

extension JPH_CollisionGroupPointer on Pointer<JPH_CollisionGroup> {
  JPH_CollisionGroup get ref => JPH_CollisionGroup.at(address);
  JPH_CollisionGroup operator [](int index) =>
      JPH_CollisionGroup.at(address + index * 12);
  Pointer<JPH_CollisionGroup> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 12);
}

extension JPH_CollisionGroupArray on Array<JPH_CollisionGroup> {
  JPH_CollisionGroup operator [](int index) =>
      JPH_CollisionGroup.at(address + index * 12);
}

/// How a world is made.
final class JJ_WorldSettings extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_WorldSettings.at(super.address);

  /// Gravity in m/s^2.
  Array<Float> get gravity => Array.at(address);

  /// The collision grid: bit j of `collides[i]` is set when layer i
  /// collides with layer j. A pair collides only when both rows say so.
  Array<Uint32> get collides => Array.at(address + 12);

  /// The most bodies the world holds; 0 picks 10240.
  int get maxBodies => loadInt32(address + 76);
  set maxBodies(int value) => storeInt32(address + 76, value);

  /// The most body pairs the broad phase may find in a step; 0 picks
  /// 65536.
  int get maxBodyPairs => loadInt32(address + 80);
  set maxBodyPairs(int value) => storeInt32(address + 80, value);

  /// The most contact constraints in a step; 0 picks 10240.
  int get maxContactConstraints => loadInt32(address + 84);
  set maxContactConstraints(int value) => storeInt32(address + 84, value);

  /// Bytes of the world's temporary allocator; 0 picks 8 MB.
  int get tempAllocatorBytes => loadInt32(address + 88);
  set tempAllocatorBytes(int value) => storeInt32(address + 88, value);

  /// Whether touching pairs report JJ_EVENT_CONTACT_STAY after every step.
  bool get reportContactStay => loadBool(address + 92);
  set reportContactStay(bool value) => storeBool(address + 92, value);

  /// Whether bodies report JJ_EVENT_BODY_ACTIVATED / _DEACTIVATED.
  bool get reportActivation => loadBool(address + 93);
  set reportActivation(bool value) => storeBool(address + 93, value);

  /// How two bodies' restitutions mix into a contact's: JJ_COMBINE_*.
  /// 0 (JJ_COMBINE_DEFAULT) keeps Jolt's own rule, the bouncier of the two.
  int get restitutionCombine => loadInt32(address + 96);
  set restitutionCombine(int value) => storeInt32(address + 96, value);
}

extension JJ_WorldSettingsPointer on Pointer<JJ_WorldSettings> {
  JJ_WorldSettings get ref => JJ_WorldSettings.at(address);
  JJ_WorldSettings operator [](int index) =>
      JJ_WorldSettings.at(address + index * 100);
  Pointer<JJ_WorldSettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 100);
}

extension JJ_WorldSettingsArray on Array<JJ_WorldSettings> {
  JJ_WorldSettings operator [](int index) =>
      JJ_WorldSettings.at(address + index * 100);
}

/// How a body is made.
final class JJ_BodySettings extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_BodySettings.at(super.address);

  /// Where it starts, in metres.
  Array<Float> get position => Array.at(address);

  /// Unit quaternion x y z w.
  Array<Float> get rotation => Array.at(address + 12);

  /// Starting velocity, m/s.
  Array<Float> get linearVelocity => Array.at(address + 28);

  /// Starting angular velocity, rad/s.
  Array<Float> get angularVelocity => Array.at(address + 40);

  /// JJ_MOTION_*.
  int get motionType => loadInt32(address + 52);
  set motionType(int value) => storeInt32(address + 52, value);

  /// 0 discrete, 1 linear cast (continuous collision for fast bodies).
  int get motionQuality => loadInt32(address + 56);
  set motionQuality(int value) => storeInt32(address + 56, value);

  /// Collision layer, 0-15.
  int get layer => loadInt32(address + 60);
  set layer(int value) => storeInt32(address + 60, value);

  /// Jolt's EAllowedDOFs bits; 0 means all six.
  int get allowedDofs => loadInt32(address + 64);
  set allowedDofs(int value) => storeInt32(address + 64, value);

  /// Friction coefficient. A contact mixes its two bodies' by Jolt's rule,
  /// the geometric mean.
  double get friction => loadFloat(address + 68);
  set friction(double value) => storeFloat(address + 68, value);

  /// Bounciness, 0-1. A contact mixes its two bodies' as
  /// JJ_WorldSettings.restitutionCombine says.
  double get restitution => loadFloat(address + 72);
  set restitution(double value) => storeFloat(address + 72, value);

  /// How fast its motion dies away by itself.
  double get linearDamping => loadFloat(address + 76);
  set linearDamping(double value) => storeFloat(address + 76, value);

  /// How fast its spin dies away by itself.
  double get angularDamping => loadFloat(address + 80);
  set angularDamping(double value) => storeFloat(address + 80, value);

  /// How much of the world's gravity pulls it: 1 all, 0 none. Settings
  /// filled with zeros leave it at 0, so set it.
  double get gravityFactor => loadFloat(address + 84);
  set gravityFactor(double value) => storeFloat(address + 84, value);

  /// Mass in kg; 0 or less computes it from the shape (density 1000).
  double get mass => loadFloat(address + 88);
  set mass(double value) => storeFloat(address + 88, value);

  /// A sensor reports bodies that enter and leave it
  /// (JJ_EVENT_SENSOR_BEGIN / _END) and collides with nothing.
  bool get isSensor => loadBool(address + 92);
  set isSensor(bool value) => storeBool(address + 92, value);

  /// Whether it may fall asleep when it comes to rest.
  bool get allowSleeping => loadBool(address + 93);
  set allowSleeping(bool value) => storeBool(address + 93, value);

  /// Jolt's enhanced internal edge removal: smoother sliding over the
  /// inner edges of meshes and compound shapes, at some cost.
  bool get enhancedInternalEdgeRemoval => loadBool(address + 94);
  set enhancedInternalEdgeRemoval(bool value) => storeBool(address + 94, value);

  /// Kept on the Jolt body as its user data.
  int get userData => loadInt64(address + 96);
  set userData(int value) => storeInt64(address + 96, value);
}

extension JJ_BodySettingsPointer on Pointer<JJ_BodySettings> {
  JJ_BodySettings get ref => JJ_BodySettings.at(address);
  JJ_BodySettings operator [](int index) =>
      JJ_BodySettings.at(address + index * 104);
  Pointer<JJ_BodySettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 104);
}

extension JJ_BodySettingsArray on Array<JJ_BodySettings> {
  JJ_BodySettings operator [](int index) =>
      JJ_BodySettings.at(address + index * 104);
}

/// A buffered event.
final class JJ_Event extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_Event.at(super.address);

  /// JJ_EVENT_*.
  int get type => loadInt32(address);
  set type(int value) => storeInt32(address, value);

  /// The body the event is about, or the first of the two.
  int get bodyA => loadInt64(address + 8);
  set bodyA(int value) => storeInt64(address + 8, value);

  /// The second body; 0 for activation events.
  int get bodyB => loadInt64(address + 16);
  set bodyB(int value) => storeInt64(address + 16, value);

  /// Begin and stay events: a contact point.
  Array<Float> get point => Array.at(address + 24);

  /// Begin and stay events: the contact normal, from A to B. Zero on a
  /// sensor event.
  Array<Float> get normal => Array.at(address + 36);

  /// Begin and stay events: how deep the bodies overlap.
  double get depth => loadFloat(address + 48);
  set depth(double value) => storeFloat(address + 48, value);
}

extension JJ_EventPointer on Pointer<JJ_Event> {
  JJ_Event get ref => JJ_Event.at(address);
  JJ_Event operator [](int index) => JJ_Event.at(address + index * 56);
  Pointer<JJ_Event> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 56);
}

extension JJ_EventArray on Array<JJ_Event> {
  JJ_Event operator [](int index) => JJ_Event.at(address + index * 56);
}

/// A query hit.
final class JJ_Hit extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_Hit.at(super.address);

  /// The body hit.
  int get body => loadInt64(address);
  set body(int value) => storeInt64(address, value);

  /// Raycast and shape cast: how far along the cast, 0-1. Overlap: 0.
  double get fraction => loadFloat(address + 8);
  set fraction(double value) => storeFloat(address + 8, value);

  /// Where it was hit, in world space.
  Array<Float> get point => Array.at(address + 12);

  /// Surface normal at the hit, facing the query.
  Array<Float> get normal => Array.at(address + 24);

  /// Shape cast and overlap: penetration depth.
  double get depth => loadFloat(address + 36);
  set depth(double value) => storeFloat(address + 36, value);
}

extension JJ_HitPointer on Pointer<JJ_Hit> {
  JJ_Hit get ref => JJ_Hit.at(address);
  JJ_Hit operator [](int index) => JJ_Hit.at(address + index * 40);
  Pointer<JJ_Hit> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 40);
}

extension JJ_HitArray on Array<JJ_Hit> {
  JJ_Hit operator [](int index) => JJ_Hit.at(address + index * 40);
}

/// A joint between two bodies (body B may be the world). Anchors and axes
/// are in world space, as the bodies are when the joint is made.
final class JJ_JointSettings extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_JointSettings.at(super.address);

  /// JJ_JOINT_*.
  int get kind => loadInt32(address);
  set kind(int value) => storeInt32(address, value);

  /// Anchor on body A.
  Array<Float> get pointA => Array.at(address + 4);

  /// Anchor on body B, or in the world when B is the world.
  Array<Float> get pointB => Array.at(address + 16);

  /// Hinge: the axis it turns about. Slider: the axis it slides along.
  /// Six-DOF: the twist (X) axis.
  Array<Float> get axis => Array.at(address + 28);

  /// Perpendicular to axis: where a hinge's angle is 0, and a six-DOF
  /// joint's Y axis.
  Array<Float> get normal => Array.at(address + 40);

  /// Whether a hinge, slider or distance joint keeps between limitMin and
  /// limitMax.
  bool get hasLimits => loadBool(address + 52);
  set hasLimits(bool value) => storeBool(address + 52, value);

  /// The lower limit: radians for a hinge, metres for a slider or a
  /// distance joint.
  double get limitMin => loadFloat(address + 56);
  set limitMin(double value) => storeFloat(address + 56, value);

  /// The upper limit, in the same units as limitMin.
  double get limitMax => loadFloat(address + 60);
  set limitMax(double value) => storeFloat(address + 60, value);

  /// Makes a limit soft (on a distance joint, a spring): frequency in Hz,
  /// 0 for a rigid limit.
  double get springFrequency => loadFloat(address + 64);
  set springFrequency(double value) => storeFloat(address + 64, value);

  /// The soft limit's damping ratio.
  double get springDamping => loadFloat(address + 68);
  set springDamping(double value) => storeFloat(address + 68, value);

  /// Hinge and slider: friction torque or force when no motor drives it.
  double get maxFriction => loadFloat(address + 72);
  set maxFriction(double value) => storeFloat(address + 72, value);

  /// Hinge and slider motor: JJ_MOTOR_*.
  int get motorState => loadInt32(address + 76);
  set motorState(int value) => storeInt32(address + 76, value);

  /// The motor's target: a velocity (rad/s or m/s) or a position (radians
  /// or metres), as motorState says.
  double get motorTarget => loadFloat(address + 80);
  set motorTarget(double value) => storeFloat(address + 80, value);

  /// The most torque (hinge) or force (slider) the motor may use; 0 for no
  /// limit.
  double get motorMaxForce => loadFloat(address + 84);
  set motorMaxForce(double value) => storeFloat(address + 84, value);

  /// Six-DOF: the axes that move freely, bits 0-5 (translation X Y Z,
  /// rotation X Y Z). An axis neither free nor fixed is limited to
  /// sixDofMin..sixDofMax.
  int get sixDofFree => loadUint32(address + 88);
  set sixDofFree(int value) => storeUint32(address + 88, value);

  /// Six-DOF: the axes that cannot move, bits as in sixDofFree. Fixed
  /// wins over free.
  int get sixDofFixed => loadUint32(address + 92);
  set sixDofFixed(int value) => storeUint32(address + 92, value);

  /// Six-DOF: the lower limit of each limited axis, metres or radians.
  Array<Float> get sixDofMin => Array.at(address + 96);

  /// Six-DOF: the upper limit of each limited axis, metres or radians.
  Array<Float> get sixDofMax => Array.at(address + 120);
}

extension JJ_JointSettingsPointer on Pointer<JJ_JointSettings> {
  JJ_JointSettings get ref => JJ_JointSettings.at(address);
  JJ_JointSettings operator [](int index) =>
      JJ_JointSettings.at(address + index * 144);
  Pointer<JJ_JointSettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 144);
}

extension JJ_JointSettingsArray on Array<JJ_JointSettings> {
  JJ_JointSettings operator [](int index) =>
      JJ_JointSettings.at(address + index * 144);
}

/// How a character (Jolt's CharacterVirtual) is made. Its capsule stands on
/// its position: the bottom of the capsule is at the position.
final class JJ_CharacterSettings extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_CharacterSettings.at(super.address);

  /// The capsule's radius, metres; above 0.
  double get radius => loadFloat(address);
  set radius(double value) => storeFloat(address, value);

  /// Half the height of the capsule's cylinder part.
  double get halfHeight => loadFloat(address + 4);
  set halfHeight(double value) => storeFloat(address + 4, value);

  /// The world's up, normalised; zero means +Y, Jolt's own.
  Array<Float> get up => Array.at(address + 8);

  /// Steepest walkable slope, radians.
  double get maxSlopeAngle => loadFloat(address + 20);
  set maxSlopeAngle(double value) => storeFloat(address + 20, value);

  /// Mass in kg; 0 or less picks 70.
  double get mass => loadFloat(address + 24);
  set mass(double value) => storeFloat(address + 24, value);

  /// The most force (N) it pushes bodies with; below 0 picks 100.
  double get maxStrength => loadFloat(address + 28);
  set maxStrength(double value) => storeFloat(address + 28, value);

  /// How far it keeps from geometry; 0 or less keeps Jolt's default.
  double get padding => loadFloat(address + 32);
  set padding(double value) => storeFloat(address + 32, value);

  /// How far ahead it looks for contacts; 0 or less keeps Jolt's default.
  double get predictiveContactDistance => loadFloat(address + 36);
  set predictiveContactDistance(double value) =>
      storeFloat(address + 36, value);

  /// 0-1: how much of a penetration is resolved per update.
  double get penetrationRecoverySpeed => loadFloat(address + 40);
  set penetrationRecoverySpeed(double value) => storeFloat(address + 40, value);

  /// Collision layer, 0-15.
  int get layer => loadInt32(address + 44);
  set layer(int value) => storeInt32(address + 44, value);

  /// Whether it gets a kinematic body the rest of the world can see: sensors
  /// then detect it, and raycasts hit it.
  bool get innerBody => loadBool(address + 48);
  set innerBody(bool value) => storeBool(address + 48, value);

  /// As JJ_BodySettings.enhancedInternalEdgeRemoval.
  bool get enhancedInternalEdgeRemoval => loadBool(address + 49);
  set enhancedInternalEdgeRemoval(bool value) => storeBool(address + 49, value);

  /// Kept on Jolt's CharacterVirtual as its user data.
  int get userData => loadInt64(address + 56);
  set userData(int value) => storeInt64(address + 56, value);
}

extension JJ_CharacterSettingsPointer on Pointer<JJ_CharacterSettings> {
  JJ_CharacterSettings get ref => JJ_CharacterSettings.at(address);
  JJ_CharacterSettings operator [](int index) =>
      JJ_CharacterSettings.at(address + index * 64);
  Pointer<JJ_CharacterSettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 64);
}

extension JJ_CharacterSettingsArray on Array<JJ_CharacterSettings> {
  JJ_CharacterSettings operator [](int index) =>
      JJ_CharacterSettings.at(address + index * 64);
}

/// What a character is doing after a step.
final class JJ_CharacterState extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_CharacterState.at(super.address);

  /// Where its feet are.
  Array<Float> get position => Array.at(address);

  /// Its velocity, m/s.
  Array<Float> get velocity => Array.at(address + 12);

  /// JJ_GROUND_*.
  int get groundState => loadInt32(address + 24);
  set groundState(int value) => storeInt32(address + 24, value);

  /// The ground's normal where it touches, pointing away from the ground.
  Array<Float> get groundNormal => Array.at(address + 28);

  /// Velocity of the ground under it (a moving platform's).
  Array<Float> get groundVelocity => Array.at(address + 40);

  /// Where it touches the ground.
  Array<Float> get groundPosition => Array.at(address + 52);

  /// The body it stands on, or 0.
  int get groundBody => loadInt64(address + 64);
  set groundBody(int value) => storeInt64(address + 64, value);

  /// How many contacts jj_character_contacts would return.
  int get contactCount => loadInt32(address + 72);
  set contactCount(int value) => storeInt32(address + 72, value);
}

extension JJ_CharacterStatePointer on Pointer<JJ_CharacterState> {
  JJ_CharacterState get ref => JJ_CharacterState.at(address);
  JJ_CharacterState operator [](int index) =>
      JJ_CharacterState.at(address + index * 80);
  Pointer<JJ_CharacterState> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 80);
}

extension JJ_CharacterStateArray on Array<JJ_CharacterState> {
  JJ_CharacterState operator [](int index) =>
      JJ_CharacterState.at(address + index * 80);
}

/// A character's contact.
final class JJ_CharacterContact extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_CharacterContact.at(super.address);

  /// The body touched, or 0 for another character.
  int get body => loadInt64(address);
  set body(int value) => storeInt64(address, value);

  /// Another character touched, or 0.
  int get character => loadInt64(address + 8);
  set character(int value) => storeInt64(address + 8, value);

  /// Where they touch.
  Array<Float> get position => Array.at(address + 16);

  /// Pointing towards the character.
  Array<Float> get normal => Array.at(address + 28);

  /// Velocity of the contact point.
  Array<Float> get velocity => Array.at(address + 40);

  /// Negative or zero when touching; positive is a predicted contact.
  double get distance => loadFloat(address + 52);
  set distance(double value) => storeFloat(address + 52, value);

  /// Whether the body touched is a sensor.
  bool get isSensor => loadBool(address + 56);
  set isSensor(bool value) => storeBool(address + 56, value);

  /// Whether it actually collided (false for a predicted contact).
  bool get hadCollision => loadBool(address + 57);
  set hadCollision(bool value) => storeBool(address + 57, value);
}

extension JJ_CharacterContactPointer on Pointer<JJ_CharacterContact> {
  JJ_CharacterContact get ref => JJ_CharacterContact.at(address);
  JJ_CharacterContact operator [](int index) =>
      JJ_CharacterContact.at(address + index * 64);
  Pointer<JJ_CharacterContact> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 64);
}

extension JJ_CharacterContactArray on Array<JJ_CharacterContact> {
  JJ_CharacterContact operator [](int index) =>
      JJ_CharacterContact.at(address + index * 64);
}

/// One part of a ragdoll: a body, and how it hangs from its parent part.
/// Places, pivots and axes are in world space, as the ragdoll is made.
final class JJ_RagdollPart extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_RagdollPart.at(super.address);

  /// The part it hangs from, by index (lower than its own); -1 for the
  /// root.
  int get parent => loadInt32(address);
  set parent(int value) => storeInt32(address, value);

  /// Its shape (joltc's), kept by the part.
  Pointer<JPH_Shape> get shape => Pointer.fromAddress(loadUint32(address + 4));
  set shape(Pointer<JPH_Shape> value) =>
      storeUint32(address + 4, value.address);

  /// Where it starts, in metres.
  Array<Float> get position => Array.at(address + 8);

  /// Unit quaternion x y z w.
  Array<Float> get rotation => Array.at(address + 20);

  /// Mass in kg; 0 or less computes it from the shape.
  double get mass => loadFloat(address + 36);
  set mass(double value) => storeFloat(address + 36, value);

  /// Where it is joined to its parent.
  Array<Float> get pivot => Array.at(address + 40);

  /// The joint's twist axis: along the part, away from its parent.
  Array<Float> get twistAxis => Array.at(address + 52);

  /// Square to twistAxis: the axis the plane cone opens about.
  Array<Float> get planeAxis => Array.at(address + 64);

  /// How far it swings about planeAxis' normal, radians (half the cone).
  double get normalHalfCone => loadFloat(address + 76);
  set normalHalfCone(double value) => storeFloat(address + 76, value);

  /// How far it swings about planeAxis, radians (half the cone).
  double get planeHalfCone => loadFloat(address + 80);
  set planeHalfCone(double value) => storeFloat(address + 80, value);

  /// How far it twists about twistAxis, radians, each way (min below 0).
  double get twistMin => loadFloat(address + 84);
  set twistMin(double value) => storeFloat(address + 84, value);

  double get twistMax => loadFloat(address + 88);
  set twistMax(double value) => storeFloat(address + 88, value);

  /// Friction torque in the joint, N m: how stiffly it hangs.
  double get maxFrictionTorque => loadFloat(address + 92);
  set maxFrictionTorque(double value) => storeFloat(address + 92, value);
}

extension JJ_RagdollPartPointer on Pointer<JJ_RagdollPart> {
  JJ_RagdollPart get ref => JJ_RagdollPart.at(address);
  JJ_RagdollPart operator [](int index) =>
      JJ_RagdollPart.at(address + index * 96);
  Pointer<JJ_RagdollPart> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 96);
}

extension JJ_RagdollPartArray on Array<JJ_RagdollPart> {
  JJ_RagdollPart operator [](int index) =>
      JJ_RagdollPart.at(address + index * 96);
}

/// How every part of a ragdoll is made.
final class JJ_RagdollSettings extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_RagdollSettings.at(super.address);

  /// Collision layer, 0-15.
  int get layer => loadInt32(address);
  set layer(int value) => storeInt32(address, value);

  /// As a body's (JJ_BodySettings).
  double get friction => loadFloat(address + 4);
  set friction(double value) => storeFloat(address + 4, value);

  double get restitution => loadFloat(address + 8);
  set restitution(double value) => storeFloat(address + 8, value);

  double get linearDamping => loadFloat(address + 12);
  set linearDamping(double value) => storeFloat(address + 12, value);

  double get angularDamping => loadFloat(address + 16);
  set angularDamping(double value) => storeFloat(address + 16, value);

  double get gravityFactor => loadFloat(address + 20);
  set gravityFactor(double value) => storeFloat(address + 20, value);

  /// 0 discrete, 1 linear cast.
  int get motionQuality => loadInt32(address + 24);
  set motionQuality(int value) => storeInt32(address + 24, value);

  /// Kept on every part's body as its user data.
  int get userData => loadInt64(address + 32);
  set userData(int value) => storeInt64(address + 32, value);
}

extension JJ_RagdollSettingsPointer on Pointer<JJ_RagdollSettings> {
  JJ_RagdollSettings get ref => JJ_RagdollSettings.at(address);
  JJ_RagdollSettings operator [](int index) =>
      JJ_RagdollSettings.at(address + index * 40);
  Pointer<JJ_RagdollSettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 40);
}

extension JJ_RagdollSettingsArray on Array<JJ_RagdollSettings> {
  JJ_RagdollSettings operator [](int index) =>
      JJ_RagdollSettings.at(address + index * 40);
}

/// One wheel of a vehicle. Places and directions are in the vehicle body's
/// own space.
final class JJ_VehicleWheel extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_VehicleWheel.at(super.address);

  /// Where its suspension is attached.
  Array<Float> get position => Array.at(address);

  /// How far the suspension reaches below position when pushed all the way
  /// up, and when hanging all the way down (metres, along the vehicle's
  /// down).
  double get suspensionMinLength => loadFloat(address + 12);
  set suspensionMinLength(double value) => storeFloat(address + 12, value);

  double get suspensionMaxLength => loadFloat(address + 16);
  set suspensionMaxLength(double value) => storeFloat(address + 16, value);

  /// Extra length on the spring's rest length, pressing the wheel down.
  double get suspensionPreload => loadFloat(address + 20);
  set suspensionPreload(double value) => storeFloat(address + 20, value);

  /// The spring's frequency (Hz; 1.5 is a soft car) and damping ratio.
  double get suspensionFrequency => loadFloat(address + 24);
  set suspensionFrequency(double value) => storeFloat(address + 24, value);

  double get suspensionDamping => loadFloat(address + 28);
  set suspensionDamping(double value) => storeFloat(address + 28, value);

  /// Its radius and width, metres.
  double get radius => loadFloat(address + 32);
  set radius(double value) => storeFloat(address + 32, value);

  double get width => loadFloat(address + 36);
  set width(double value) => storeFloat(address + 36, value);

  /// How far it steers each way, radians; 0 for a wheel that does not.
  double get maxSteerAngle => loadFloat(address + 40);
  set maxSteerAngle(double value) => storeFloat(address + 40, value);

  /// Whether the engine drives it. A differential joins each pair of wheels
  /// (0 and 1, 2 and 3, ...) that has a driven wheel.
  bool get driven => loadBool(address + 44);
  set driven(bool value) => storeBool(address + 44, value);

  /// The most torque its brake and its hand brake put on it, N m.
  double get maxBrakeTorque => loadFloat(address + 48);
  set maxBrakeTorque(double value) => storeFloat(address + 48, value);

  double get maxHandBrakeTorque => loadFloat(address + 52);
  set maxHandBrakeTorque(double value) => storeFloat(address + 52, value);

  /// Scales the tyre's grip along its rolling direction (traction and
  /// braking) and across it (cornering); 1 is Jolt's own curve.
  double get longitudinalGrip => loadFloat(address + 56);
  set longitudinalGrip(double value) => storeFloat(address + 56, value);

  double get lateralGrip => loadFloat(address + 60);
  set lateralGrip(double value) => storeFloat(address + 60, value);

  /// Its moment of inertia (kg m^2; 0 picks 0.9) and how fast its spin
  /// dies away by itself.
  double get inertia => loadFloat(address + 64);
  set inertia(double value) => storeFloat(address + 64, value);

  double get angularDamping => loadFloat(address + 68);
  set angularDamping(double value) => storeFloat(address + 68, value);
}

extension JJ_VehicleWheelPointer on Pointer<JJ_VehicleWheel> {
  JJ_VehicleWheel get ref => JJ_VehicleWheel.at(address);
  JJ_VehicleWheel operator [](int index) =>
      JJ_VehicleWheel.at(address + index * 72);
  Pointer<JJ_VehicleWheel> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 72);
}

extension JJ_VehicleWheelArray on Array<JJ_VehicleWheel> {
  JJ_VehicleWheel operator [](int index) =>
      JJ_VehicleWheel.at(address + index * 72);
}

/// How a wheeled vehicle (Jolt's VehicleConstraint with a
/// WheeledVehicleController) is made on a dynamic body.
final class JJ_VehicleSettings extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_VehicleSettings.at(super.address);

  /// The vehicle's up and forward, in its body's own space; normalised by
  /// the layer. Its right is forward x up.
  Array<Float> get up => Array.at(address);

  Array<Float> get forward => Array.at(address + 12);

  /// How far it may pitch or roll from the world's up before a constraint
  /// holds it, radians; pi or more leaves it free.
  double get maxPitchRollAngle => loadFloat(address + 24);
  set maxPitchRollAngle(double value) => storeFloat(address + 24, value);

  /// Moves the body's centre of mass by this much (body space) while it is
  /// a vehicle: lower is steadier. Its mass stays what it was.
  Array<Float> get centerOfMassOffset => Array.at(address + 28);

  /// The steepest ground a wheel stands on, radians from the world's up
  /// (against gravity); steeper is a wall, which the wheels pass over. 0
  /// picks 55 degrees.
  double get maxSlopeAngle => loadFloat(address + 40);
  set maxSlopeAngle(double value) => storeFloat(address + 40, value);

  /// The engine: the most torque it makes (N m), its idle and redline
  /// (rpm), its inertia (kg m^2) and how fast its spin dies away.
  double get engineMaxTorque => loadFloat(address + 44);
  set engineMaxTorque(double value) => storeFloat(address + 44, value);

  double get engineMinRpm => loadFloat(address + 48);
  set engineMinRpm(double value) => storeFloat(address + 48, value);

  double get engineMaxRpm => loadFloat(address + 52);
  set engineMaxRpm(double value) => storeFloat(address + 52, value);

  double get engineInertia => loadFloat(address + 56);
  set engineInertia(double value) => storeFloat(address + 56, value);

  double get engineAngularDamping => loadFloat(address + 60);
  set engineAngularDamping(double value) => storeFloat(address + 60, value);

  /// The gearbox, shifting by itself: gearCount forward ratios (1 to
  /// JJ_VEHICLE_MAX_GEARS, first gear first), one reverse ratio (below 0),
  /// and the rpm it shifts up and down at.
  int get gearCount => loadInt32(address + 64);
  set gearCount(int value) => storeInt32(address + 64, value);

  Array<Float> get gearRatios => Array.at(address + 68);

  double get reverseGearRatio => loadFloat(address + 100);
  set reverseGearRatio(double value) => storeFloat(address + 100, value);

  double get shiftUpRpm => loadFloat(address + 104);
  set shiftUpRpm(double value) => storeFloat(address + 104, value);

  double get shiftDownRpm => loadFloat(address + 108);
  set shiftDownRpm(double value) => storeFloat(address + 108, value);

  /// Seconds a shift takes, and the clutch's strength.
  double get switchTime => loadFloat(address + 112);
  set switchTime(double value) => storeFloat(address + 112, value);

  double get clutchStrength => loadFloat(address + 116);
  set clutchStrength(double value) => storeFloat(address + 116, value);

  /// The differentials' ratio, and how far one wheel of a pair may outspin
  /// the other (max / min wheel speed) before torque goes to the slower.
  double get differentialRatio => loadFloat(address + 120);
  set differentialRatio(double value) => storeFloat(address + 120, value);

  double get limitedSlipRatio => loadFloat(address + 124);
  set limitedSlipRatio(double value) => storeFloat(address + 124, value);

  /// Each anti-roll bar's stiffness, one per pair of wheels; 0 for none. Not
  /// a force: Jolt adds it to the springs as a speed (1/s^2: how fast it
  /// rights a lean), so one number holds back any weight. A bar moves no more
  /// than the lighter wheel carries, so none lifts the vehicle.
  double get antiRollStiffness => loadFloat(address + 128);
  set antiRollStiffness(double value) => storeFloat(address + 128, value);

  /// How many wheels (1 to JJ_VEHICLE_MAX_WHEELS), in left-right pairs:
  /// 0 left and 1 right, 2 left and 3 right, ...
  int get wheelCount => loadInt32(address + 132);
  set wheelCount(int value) => storeInt32(address + 132, value);

  Array<JJ_VehicleWheel> get wheels => Array.at(address + 136);
}

extension JJ_VehicleSettingsPointer on Pointer<JJ_VehicleSettings> {
  JJ_VehicleSettings get ref => JJ_VehicleSettings.at(address);
  JJ_VehicleSettings operator [](int index) =>
      JJ_VehicleSettings.at(address + index * 712);
  Pointer<JJ_VehicleSettings> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 712);
}

extension JJ_VehicleSettingsArray on Array<JJ_VehicleSettings> {
  JJ_VehicleSettings operator [](int index) =>
      JJ_VehicleSettings.at(address + index * 712);
}

/// What a vehicle is doing after a step.
final class JJ_VehicleState extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_VehicleState.at(super.address);

  /// Its speed along its own forward, m/s (below 0 when reversing).
  double get forwardSpeed => loadFloat(address);
  set forwardSpeed(double value) => storeFloat(address, value);

  /// The engine's rpm, the gear (0 neutral, below 0 reverse) and the
  /// clutch's grip (0-1).
  double get rpm => loadFloat(address + 4);
  set rpm(double value) => storeFloat(address + 4, value);

  int get gear => loadInt32(address + 8);
  set gear(int value) => storeInt32(address + 8, value);

  double get clutch => loadFloat(address + 12);
  set clutch(double value) => storeFloat(address + 12, value);

  /// How many wheels touch the ground.
  int get wheelsOnGround => loadInt32(address + 16);
  set wheelsOnGround(int value) => storeInt32(address + 16, value);

  /// Whether its body is awake.
  bool get awake => loadBool(address + 20);
  set awake(bool value) => storeBool(address + 20, value);
}

extension JJ_VehicleStatePointer on Pointer<JJ_VehicleState> {
  JJ_VehicleState get ref => JJ_VehicleState.at(address);
  JJ_VehicleState operator [](int index) =>
      JJ_VehicleState.at(address + index * 24);
  Pointer<JJ_VehicleState> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 24);
}

extension JJ_VehicleStateArray on Array<JJ_VehicleState> {
  JJ_VehicleState operator [](int index) =>
      JJ_VehicleState.at(address + index * 24);
}

/// One wheel after a step.
final class JJ_WheelState extends Struct {
  /// The one at [address] in the library's memory.
  const JJ_WheelState.at(super.address);

  /// Whether it touches something, what (a body handle, or 0) and where.
  bool get hasContact => loadBool(address);
  set hasContact(bool value) => storeBool(address, value);

  int get contactBody => loadInt64(address + 8);
  set contactBody(int value) => storeInt64(address + 8, value);

  Array<Float> get contactPoint => Array.at(address + 16);

  /// The ground's normal there, pointing away from the ground.
  Array<Float> get contactNormal => Array.at(address + 28);

  /// How long its suspension is, metres.
  double get suspensionLength => loadFloat(address + 40);
  set suspensionLength(double value) => storeFloat(address + 40, value);

  /// Its spin (rad/s, above 0 rolling forward), its turn about its axle
  /// (radians) and how far it is steered (radians, above 0 to the left of
  /// the vehicle's forward about its up).
  double get angularVelocity => loadFloat(address + 44);
  set angularVelocity(double value) => storeFloat(address + 44, value);

  double get rotationAngle => loadFloat(address + 48);
  set rotationAngle(double value) => storeFloat(address + 48, value);

  double get steerAngle => loadFloat(address + 52);
  set steerAngle(double value) => storeFloat(address + 52, value);

  /// How much it slips: along its rolling direction (the ground's and the
  /// tyre's speeds apart, relative to the ground's) and across it
  /// (radians).
  double get longitudinalSlip => loadFloat(address + 56);
  set longitudinalSlip(double value) => storeFloat(address + 56, value);

  double get lateralSlip => loadFloat(address + 60);
  set lateralSlip(double value) => storeFloat(address + 60, value);
}

extension JJ_WheelStatePointer on Pointer<JJ_WheelState> {
  JJ_WheelState get ref => JJ_WheelState.at(address);
  JJ_WheelState operator [](int index) =>
      JJ_WheelState.at(address + index * 64);
  Pointer<JJ_WheelState> operator +(int offset) =>
      Pointer.fromAddress(address + offset * 64);
}

extension JJ_WheelStateArray on Array<JJ_WheelState> {
  JJ_WheelState operator [](int index) =>
      JJ_WheelState.at(address + index * 64);
}

final class JPH_BodyInterface extends Opaque {}

final class JPH_PhysicsSystem extends Opaque {}

final class JPH_ShapeSettings extends Opaque {}

final class JPH_Shape extends Opaque {}

final class JPH_DebugRenderer extends Opaque {}

final class JPH_PhysicsMaterial extends Opaque {}

final class JPH_ShapeFilter extends Opaque {}

final class JPH_BoxShapeSettings extends Opaque {}

final class JPH_BoxShape extends Opaque {}

final class JPH_SphereShapeSettings extends Opaque {}

final class JPH_SphereShape extends Opaque {}

final class JPH_CapsuleShapeSettings extends Opaque {}

final class JPH_CapsuleShape extends Opaque {}

final class JPH_CylinderShapeSettings extends Opaque {}

final class JPH_CylinderShape extends Opaque {}

final class JPH_ConvexHullShapeSettings extends Opaque {}

final class JPH_ConvexHullShape extends Opaque {}

final class JPH_MeshShapeSettings extends Opaque {}

final class JPH_MeshShape extends Opaque {}

final class JPH_HeightFieldShapeSettings extends Opaque {}

final class JPH_HeightFieldShape extends Opaque {}

final class JPH_CompoundShapeSettings extends Opaque {}

final class JPH_StaticCompoundShapeSettings extends Opaque {}

final class JPH_StaticCompoundShape extends Opaque {}

final class JPH_RotatedTranslatedShapeSettings extends Opaque {}

final class JPH_RotatedTranslatedShape extends Opaque {}

final class JPH_ScaledShapeSettings extends Opaque {}

final class JPH_ScaledShape extends Opaque {}

final class JPH_OffsetCenterOfMassShapeSettings extends Opaque {}

final class JPH_OffsetCenterOfMassShape extends Opaque {}

final class JPH_EmptyShapeSettings extends Opaque {}

final class JPH_EmptyShape extends Opaque {}

final class JPH_BodyCreationSettings extends Opaque {}

final class JPH_Body extends Opaque {}

final class JPH_GroupFilter extends Opaque {}

final class JPH_BroadPhaseLayerFilter extends Opaque {}

final class JPH_ObjectLayerFilter extends Opaque {}

typedef JPH_RMat4 = JPH_Mat4;
typedef JPH_Color = Uint32;
typedef DartJPH_Color = int;
typedef JPH_SubShapeID = Uint32;
typedef DartJPH_SubShapeID = int;
typedef JPH_BodyID = Uint32;
typedef DartJPH_BodyID = int;
typedef JPH_RVec3 = JPH_Vec3;
typedef JPH_CollisionGroupID = Uint32;
typedef DartJPH_CollisionGroupID = int;
typedef JPH_CollisionSubGroupID = Uint32;
typedef DartJPH_CollisionSubGroupID = int;
typedef JPH_ObjectLayer = Uint32;
typedef DartJPH_ObjectLayer = int;

/// Enums
abstract class JPH_PhysicsUpdateError {
  static const int JPH_PhysicsUpdateError_None = 0;
  static const int JPH_PhysicsUpdateError_ManifoldCacheFull = 1;
  static const int JPH_PhysicsUpdateError_BodyPairCacheFull = 2;
  static const int JPH_PhysicsUpdateError_ContactConstraintsFull = 4;
  static const int _JPH_PhysicsUpdateError_Count = 5;
  static const int _JPH_PhysicsUpdateError_Force32 = 2147483647;
}

abstract class JPH_BodyType {
  static const int JPH_BodyType_Rigid = 0;
  static const int JPH_BodyType_Soft = 1;
  static const int _JPH_BodyType_Count = 2;
  static const int _JPH_BodyType_Force32 = 2147483647;
}

abstract class JPH_MotionType {
  static const int JPH_MotionType_Static = 0;
  static const int JPH_MotionType_Kinematic = 1;
  static const int JPH_MotionType_Dynamic = 2;
  static const int _JPH_MotionType_Count = 3;
  static const int _JPH_MotionType_Force32 = 2147483647;
}

abstract class JPH_Activation {
  static const int JPH_Activation_Activate = 0;
  static const int JPH_Activation_DontActivate = 1;
  static const int _JPH_Activation_Count = 2;
  static const int _JPH_Activation_Force32 = 2147483647;
}

abstract class JPH_ValidateResult {
  static const int JPH_ValidateResult_AcceptAllContactsForThisBodyPair = 0;
  static const int JPH_ValidateResult_AcceptContact = 1;
  static const int JPH_ValidateResult_RejectContact = 2;
  static const int JPH_ValidateResult_RejectAllContactsForThisBodyPair = 3;
  static const int _JPH_ValidateResult_Count = 4;
  static const int _JPH_ValidateResult_Force32 = 2147483647;
}

abstract class JPH_ShapeType {
  static const int JPH_ShapeType_Convex = 0;
  static const int JPH_ShapeType_Compound = 1;
  static const int JPH_ShapeType_Decorated = 2;
  static const int JPH_ShapeType_Mesh = 3;
  static const int JPH_ShapeType_HeightField = 4;
  static const int JPH_ShapeType_SoftBody = 5;
  static const int JPH_ShapeType_User1 = 6;
  static const int JPH_ShapeType_User2 = 7;
  static const int JPH_ShapeType_User3 = 8;
  static const int JPH_ShapeType_User4 = 9;
  static const int _JPH_ShapeType_Count = 10;
  static const int _JPH_ShapeType_Force32 = 2147483647;
}

abstract class JPH_ShapeSubType {
  static const int JPH_ShapeSubType_Sphere = 0;
  static const int JPH_ShapeSubType_Box = 1;
  static const int JPH_ShapeSubType_Triangle = 2;
  static const int JPH_ShapeSubType_Capsule = 3;
  static const int JPH_ShapeSubType_TaperedCapsule = 4;
  static const int JPH_ShapeSubType_Cylinder = 5;
  static const int JPH_ShapeSubType_ConvexHull = 6;
  static const int JPH_ShapeSubType_StaticCompound = 7;
  static const int JPH_ShapeSubType_MutableCompound = 8;
  static const int JPH_ShapeSubType_RotatedTranslated = 9;
  static const int JPH_ShapeSubType_Scaled = 10;
  static const int JPH_ShapeSubType_OffsetCenterOfMass = 11;
  static const int JPH_ShapeSubType_Mesh = 12;
  static const int JPH_ShapeSubType_HeightField = 13;
  static const int JPH_ShapeSubType_SoftBody = 14;
  static const int _JPH_ShapeSubType_Count = 15;
  static const int _JPH_ShapeSubType_Force32 = 2147483647;
}

abstract class JPH_ConstraintType {
  static const int JPH_ConstraintType_Constraint = 0;
  static const int JPH_ConstraintType_TwoBodyConstraint = 1;
  static const int _JPH_ConstraintType_Count = 2;
  static const int _JPH_ConstraintType_Force32 = 2147483647;
}

abstract class JPH_ConstraintSubType {
  static const int JPH_ConstraintSubType_Fixed = 0;
  static const int JPH_ConstraintSubType_Point = 1;
  static const int JPH_ConstraintSubType_Hinge = 2;
  static const int JPH_ConstraintSubType_Slider = 3;
  static const int JPH_ConstraintSubType_Distance = 4;
  static const int JPH_ConstraintSubType_Cone = 5;
  static const int JPH_ConstraintSubType_SwingTwist = 6;
  static const int JPH_ConstraintSubType_SixDOF = 7;
  static const int JPH_ConstraintSubType_Path = 8;
  static const int JPH_ConstraintSubType_Vehicle = 9;
  static const int JPH_ConstraintSubType_RackAndPinion = 10;
  static const int JPH_ConstraintSubType_Gear = 11;
  static const int JPH_ConstraintSubType_Pulley = 12;
  static const int JPH_ConstraintSubType_User1 = 13;
  static const int JPH_ConstraintSubType_User2 = 14;
  static const int JPH_ConstraintSubType_User3 = 15;
  static const int JPH_ConstraintSubType_User4 = 16;
  static const int _JPH_ConstraintSubType_Count = 17;
  static const int _JPH_ConstraintSubType_Force32 = 2147483647;
}

abstract class JPH_ConstraintSpace {
  static const int JPH_ConstraintSpace_LocalToBodyCOM = 0;
  static const int JPH_ConstraintSpace_WorldSpace = 1;
  static const int _JPH_ConstraintSpace_Count = 2;
  static const int _JPH_ConstraintSpace_Force32 = 2147483647;
}

abstract class JPH_MotionQuality {
  static const int JPH_MotionQuality_Discrete = 0;
  static const int JPH_MotionQuality_LinearCast = 1;
  static const int _JPH_MotionQuality_Count = 2;
  static const int _JPH_MotionQuality_Force32 = 2147483647;
}

abstract class JPH_OverrideMassProperties {
  static const int JPH_OverrideMassProperties_CalculateMassAndInertia = 0;
  static const int JPH_OverrideMassProperties_CalculateInertia = 1;
  static const int JPH_OverrideMassProperties_MassAndInertiaProvided = 2;
  static const int _JPH_JPH_OverrideMassProperties_Count = 3;
  static const int _JPH_JPH_OverrideMassProperties_Force32 = 2147483647;
}

abstract class JPH_AllowedDOFs {
  static const int JPH_AllowedDOFs_All = 63;
  static const int JPH_AllowedDOFs_TranslationX = 1;
  static const int JPH_AllowedDOFs_TranslationY = 2;
  static const int JPH_AllowedDOFs_TranslationZ = 4;
  static const int JPH_AllowedDOFs_RotationX = 8;
  static const int JPH_AllowedDOFs_RotationY = 16;
  static const int JPH_AllowedDOFs_RotationZ = 32;
  static const int JPH_AllowedDOFs_Plane2D = 35;
  static const int _JPH_AllowedDOFs_Count = 36;
  static const int _JPH_AllowedDOFs_Force32 = 2147483647;
}

abstract class JPH_GroundState {
  static const int JPH_GroundState_OnGround = 0;
  static const int JPH_GroundState_OnSteepGround = 1;
  static const int JPH_GroundState_NotSupported = 2;
  static const int JPH_GroundState_InAir = 3;
  static const int _JPH_GroundState_Count = 4;
  static const int _JPH_GroundState_Force32 = 2147483647;
}

abstract class JPH_BackFaceMode {
  static const int JPH_BackFaceMode_IgnoreBackFaces = 0;
  static const int JPH_BackFaceMode_CollideWithBackFaces = 1;
  static const int _JPH_BackFaceMode_Count = 2;
  static const int _JPH_BackFaceMode_Force32 = 2147483647;
}

abstract class JPH_ActiveEdgeMode {
  static const int JPH_ActiveEdgeMode_CollideOnlyWithActive = 0;
  static const int JPH_ActiveEdgeMode_CollideWithAll = 1;
  static const int _JPH_ActiveEdgeMode_Count = 2;
  static const int _JPH_ActiveEdgeMode_Force32 = 2147483647;
}

abstract class JPH_CollectFacesMode {
  static const int JPH_CollectFacesMode_CollectFaces = 0;
  static const int JPH_CollectFacesMode_NoFaces = 1;
  static const int _JPH_CollectFacesMode_Count = 2;
  static const int _JPH_CollectFacesMode_Force32 = 2147483647;
}

abstract class JPH_MotorState {
  static const int JPH_MotorState_Off = 0;
  static const int JPH_MotorState_Velocity = 1;
  static const int JPH_MotorState_Position = 2;
  static const int _JPH_MotorState_Count = 3;
  static const int _JPH_MotorState_Force32 = 2147483647;
}

abstract class JPH_CollisionCollectorType {
  static const int JPH_CollisionCollectorType_AllHit = 0;
  static const int JPH_CollisionCollectorType_AllHitSorted = 1;
  static const int JPH_CollisionCollectorType_ClosestHit = 2;
  static const int JPH_CollisionCollectorType_AnyHit = 3;
  static const int _JPH_CollisionCollectorType_Count = 4;
  static const int _JPH_CollisionCollectorType_Force32 = 2147483647;
}

abstract class JPH_SwingType {
  static const int JPH_SwingType_Cone = 0;
  static const int JPH_SwingType_Pyramid = 1;
  static const int _JPH_SwingType_Count = 2;
  static const int _JPH_SwingType_Force32 = 2147483647;
}

abstract class JPH_SixDOFConstraintAxis {
  static const int JPH_SixDOFConstraintAxis_TranslationX = 0;
  static const int JPH_SixDOFConstraintAxis_TranslationY = 1;
  static const int JPH_SixDOFConstraintAxis_TranslationZ = 2;
  static const int JPH_SixDOFConstraintAxis_RotationX = 3;
  static const int JPH_SixDOFConstraintAxis_RotationY = 4;
  static const int JPH_SixDOFConstraintAxis_RotationZ = 5;
  static const int _JPH_SixDOFConstraintAxis_Num = 6;
  static const int _JPH_SixDOFConstraintAxis_NumTranslation = 3;
  static const int _JPH_SixDOFConstraintAxis_Force32 = 2147483647;
}

abstract class JPH_SpringMode {
  static const int JPH_SpringMode_FrequencyAndDamping = 0;
  static const int JPH_SpringMode_StiffnessAndDamping = 1;
  static const int _JPH_SpringMode_Count = 2;
  static const int _JPH_SpringMode_Force32 = 2147483647;
}

/// Defines how to color soft body constraints
abstract class JPH_SoftBodyConstraintColor {
  static const int JPH_SoftBodyConstraintColor_ConstraintType = 0;

  /// Draw different types of constraints in different colors
  static const int JPH_SoftBodyConstraintColor_ConstraintGroup = 1;

  /// Draw constraints in the same group in the same color, non-parallel group will be red
  static const int JPH_SoftBodyConstraintColor_ConstraintOrder = 2;

  /// Draw constraints in the same group in the same color, non-parallel group will be red, and order within each group will be indicated with gradient
  static const int _JPH_SoftBodyConstraintColor_Count = 3;
  static const int _JPH_SoftBodyConstraintColor_Force32 = 2147483647;
}

abstract class JPH_SoftBodyBendType {
  static const int JPH_SoftBodyBendType_None = 0;
  static const int JPH_SoftBodyBendType_Distance = 1;
  static const int JPH_SoftBodyBendType_Dihedral = 2;
}

abstract class JPH_BodyManager_ShapeColor {
  /// < Random color per instance
  static const int JPH_BodyManager_ShapeColor_InstanceColor = 0;

  /// < Convex = green, scaled = yellow, compound = orange, mesh = red
  static const int JPH_BodyManager_ShapeColor_ShapeTypeColor = 1;

  /// < Static = grey, keyframed = green, dynamic = random color per instance
  static const int JPH_BodyManager_ShapeColor_MotionTypeColor = 2;

  /// < Static = grey, keyframed = green, dynamic = yellow, sleeping = red
  static const int JPH_BodyManager_ShapeColor_SleepColor = 3;

  /// < Static = grey, active = random color per island, sleeping = light grey
  static const int JPH_BodyManager_ShapeColor_IslandColor = 4;

  /// < Color as defined by the PhysicsMaterial of the shape
  static const int JPH_BodyManager_ShapeColor_MaterialColor = 5;
  static const int _JPH_BodyManager_ShapeColor_Count = 6;
  static const int _JPH_BodyManager_ShapeColor_Force32 = 2147483647;
}

abstract class JPH_DebugRenderer_CastShadow {
  /// < This shape should cast a shadow
  static const int JPH_DebugRenderer_CastShadow_On = 0;

  /// < This shape should not cast a shadow
  static const int JPH_DebugRenderer_CastShadow_Off = 1;
  static const int _JPH_DebugRenderer_CastShadow_Count = 2;
  static const int _JPH_DebugRenderer_CastShadow_Force32 = 2147483647;
}

abstract class JPH_DebugRenderer_DrawMode {
  /// < Draw as a solid shape
  static const int JPH_DebugRenderer_DrawMode_Solid = 0;

  /// < Draw as wireframe
  static const int JPH_DebugRenderer_DrawMode_Wireframe = 1;
  static const int _JPH_DebugRenderer_DrawMode_Count = 2;
  static const int _JPH_DebugRenderer_DrawMode_Force32 = 2147483647;
}

abstract class JPH_Mesh_Shape_BuildQuality {
  static const int JPH_Mesh_Shape_BuildQuality_FavorRuntimePerformance = 0;
  static const int JPH_Mesh_Shape_BuildQuality_FavorBuildSpeed = 1;
  static const int _JPH_Mesh_Shape_BuildQuality_Count = 2;
  static const int _JPH_Mesh_Shape_BuildQuality_Force32 = 2147483647;
}

abstract class JPH_TransmissionMode {
  static const int JPH_TransmissionMode_Auto = 0;
  static const int JPH_TransmissionMode_Manual = 1;
  static const int _JPH_TransmissionMode_Count = 2;
  static const int _JPH_TransmissionMode_Force32 = 2147483647;
}

abstract class JPH_TrackSide {
  static const int JPH_TrackSide_Left = 0;
  static const int JPH_TrackSide_Right = 1;
}

const int JJ_LAYER_COUNT = 16;
const int JJ_TRANSFORM_FLOATS = 14;
const int JJ_DEBUG_LINE_FLOATS = 7;
const int JJ_MOTION_STATIC = 0;
const int JJ_MOTION_KINEMATIC = 1;
const int JJ_MOTION_DYNAMIC = 2;
const int JJ_EVENT_CONTACT_BEGIN = 1;
const int JJ_EVENT_CONTACT_END = 2;
const int JJ_EVENT_SENSOR_BEGIN = 3;
const int JJ_EVENT_SENSOR_END = 4;
const int JJ_EVENT_CONTACT_STAY = 5;
const int JJ_EVENT_BODY_ACTIVATED = 6;
const int JJ_EVENT_BODY_DEACTIVATED = 7;
const int JJ_QUERY_ALL_HITS = 1;
const int JJ_QUERY_SENSORS = 2;
const int JJ_QUERY_NO_CHARACTERS = 4;
const int JJ_JOINT_FIXED = 0;
const int JJ_JOINT_POINT = 1;
const int JJ_JOINT_HINGE = 2;
const int JJ_JOINT_SLIDER = 3;
const int JJ_JOINT_DISTANCE = 4;
const int JJ_JOINT_SIX_DOF = 5;
const int JJ_MOTOR_OFF = 0;
const int JJ_MOTOR_VELOCITY = 1;
const int JJ_MOTOR_POSITION = 2;
const int JJ_GROUND_ON_GROUND = 0;
const int JJ_GROUND_ON_STEEP_GROUND = 1;
const int JJ_GROUND_NOT_SUPPORTED = 2;
const int JJ_GROUND_IN_AIR = 3;
const int JJ_VEHICLE_MAX_WHEELS = 8;
const int JJ_VEHICLE_MAX_GEARS = 8;
const int JJ_WHEEL_TRANSFORM_FLOATS = 7;
const int JJ_COMBINE_DEFAULT = 0;
const int JJ_COMBINE_MIN = 1;
const int JJ_COMBINE_MAX = 2;
const int JJ_COMBINE_AVERAGE = 3;
