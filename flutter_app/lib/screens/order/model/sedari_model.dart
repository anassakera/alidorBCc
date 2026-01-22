part of 'order_model.dart';

/// Density Enum - Foam density options
enum Density {
  d33('D33'),
  d30('D30'),
  d20('D20'),
  ph7('PH7'),
  hr35('HR35');

  final String value;
  const Density(this.value);

  static Density fromString(String value) {
    return Density.values.firstWhere(
      (d) => d.value == value,
      orElse: () => Density.d33,
    );
  }
}

/// AddOn Enum - Optional foam add-ons
enum AddOn {
  abs('ABS'),
  ouate('Ouate'),
  piquage('Piquage'),
  plastique('Plastique');

  final String value;
  const AddOn(this.value);

  static AddOn fromString(String value) {
    return AddOn.values.firstWhere(
      (a) => a.value == value,
      orElse: () => AddOn.abs,
    );
  }
}

/// SedariPiece - Individual foam piece with length and quantity
class SedariPiece {
  final String id;
  final double length;
  final int qty;

  SedariPiece({required this.id, required this.length, this.qty = 1});

  factory SedariPiece.fromJson(Map<String, dynamic> json) {
    return SedariPiece(
      id: json['id'] as String,
      length: (json['length'] as num).toDouble(),
      qty: json['qty'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'length': length, 'qty': qty};
  }
}

/// SedariGroup - A group of sedari pieces with shared specifications
class SedariGroup extends OrderItem {
  final double width;
  final double thickness;
  final Density density;
  final List<AddOn> options;
  final List<SedariPiece> pieces;

  SedariGroup({
    required super.id,
    required this.width,
    required this.thickness,
    required this.density,
    List<AddOn>? options,
    List<SedariPiece>? pieces,
  })  : options = options ?? [],
        pieces = pieces ?? [],
        super(type: 'sedari_group');

  factory SedariGroup.fromJson(Map<String, dynamic> json) {
    return SedariGroup(
      id: json['id'] as String,
      width: (json['width'] as num).toDouble(),
      thickness: (json['thickness'] as num).toDouble(),
      density: Density.fromString(json['density'] as String),
      options: (json['options'] as List<dynamic>?)
              ?.map((o) => AddOn.fromString(o as String))
              .toList() ??
          [],
      pieces: (json['pieces'] as List<dynamic>?)
              ?.map((p) => SedariPiece.fromJson(p as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'width': width,
      'thickness': thickness,
      'density': density.value,
      'options': options.map((o) => o.value).toList(),
      'pieces': pieces.map((p) => p.toJson()).toList(),
    };
  }
}
