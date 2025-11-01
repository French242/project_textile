class Textile {
  final int? id;
  final String code;
  final String name;
  final String type;
  final String color;
  final double width;
  final double weight;
  final String supplier;
  final String notes;

  Textile({
    this.id,
    required this.code,
    required this.name,
    required this.type,
    required this.color,
    required this.width,
    required this.weight,
    required this.supplier,
    required this.notes,
  });

  factory Textile.fromMap(Map<String, dynamic> map) => Textile(
        id: map['id'] != null ? map['id'] as int : null,
        code: map['code'] as String,
        name: map['name'] as String,
        type: map['type'] as String,
        color: map['color'] as String,
        width: (map['width'] as num).toDouble(),
        weight: (map['weight'] as num).toDouble(),
        supplier: map['supplier'] as String,
        notes: map['notes'] != null ? map['notes'] as String : '',
      );

  Map<String, dynamic> toMap() {
    final m = {
      'code': code,
      'name': name,
      'type': type,
      'color': color,
      'width': width,
      'weight': weight,
      'supplier': supplier,
      'notes': notes,
    };
    if (id != null) m['id'] = id as Object;
    return m;
  }
}
