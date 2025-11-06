// import 'dart:ui';

// import 'package:flexurio_no_code_core/src/app/model/entity_field.dart';
// import 'package:hive_ce/hive.dart';

// class Entity extends HiveObject {
//   final String id;
//   final String label;
//   final String description;
//   final List<EntityField> fields;
//   var _position = CanvasPosition.zero();

//   Entity({
//     required this.id,
//     required this.label,
//     this.description = '',
//     required this.fields,
//     CanvasPosition? position,
//   }) : _position = position ?? CanvasPosition.zero();

//   CanvasPosition get position => _position;

//   void setPosition(double x, double y) {
//     _position = CanvasPosition(x: x, y: y);
//   }

//   EntityField? getField(String reference) {
//     final field = fields.where((e) => e.reference == reference);
//     if (field.isEmpty) return null;
//     return field.first;
//   }

//   Entity copyWith({
//     String? label,
//     String? description,
//     List<EntityField>? fields,
//     CanvasPosition? position,
//     String? id,
//   }) {
//     return Entity(
//       id: id ?? this.id,
//       label: label ?? this.label,
//       description: description ?? this.description,
//       fields: fields ?? this.fields,
//       position: position ?? _position,
//     );
//   }

//   Map<String, dynamic> toJson() => {
//     'id': id,
//     'label': label,
//     'description': description,
//     'fields': fields.map((e) => e.toJson()).toList(),
//     'position': position.toJson(),
//   };
// }

// class CanvasPosition extends HiveObject {
//   final double x;
//   final double y;

//   CanvasPosition({required this.x, required this.y});

//   Offset toOffset() => Offset(x, y);

//   factory CanvasPosition.zero() => CanvasPosition(x: 0, y: 0);

//   Map<String, dynamic> toJson() => {'x': x, 'y': y};
// }

// extension EntitiesExtenstion on List<Entity> {
//   Entity? findById(String id) {
//     for (var entity in this) {
//       if (entity.id == id) return entity;
//     }
//     return null;
//   }

//   int findIndexField(String entityId, String reference) {
//     final entity = findById(entityId);
//     if (entity != null) {
//       return entity.fields.findIndex(reference);
//     }
//     return -1;
//   }
// }
