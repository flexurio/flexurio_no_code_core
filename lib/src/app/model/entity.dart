import 'package:flexurio_no_code_core/src/app/model/entity_field.dart';

class Entity {
  final String id;
  final String label;
  final String description;
  final List<EntityField> fields;

  Entity({
    required this.id,
    required this.label,
    required this.description,
    required this.fields,
  });

  EntityField? getField(String reference) {
    final field = fields.where((e) => e.reference == reference);
    if (field.isEmpty) return null;
    return field.first;
  }
}
