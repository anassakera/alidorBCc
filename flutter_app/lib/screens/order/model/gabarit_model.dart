part of 'order_model.dart';

/// GabaritSides - Dimensions for corner pieces
class GabaritSides {
  final double a;
  final double b;
  final double c;
  final double d;
  final double? e;
  final double? f;

  GabaritSides({
    required this.a,
    required this.b,
    required this.c,
    required this.d,
    this.e,
    this.f,
  });

  factory GabaritSides.fromJson(Map<String, dynamic> json) {
    return GabaritSides(
      a: (json['a'] as num).toDouble(),
      b: (json['b'] as num).toDouble(),
      c: (json['c'] as num).toDouble(),
      d: (json['d'] as num).toDouble(),
      e: (json['e'] as num?)?.toDouble(),
      f: (json['f'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'a': a,
      'b': b,
      'c': c,
      'd': d,
      if (e != null) 'e': e,
      if (f != null) 'f': f,
    };
  }

  /// Get all non-null side values with their labels
  Map<String, double> getActiveSides() {
    final Map<String, double> sides = {'A': a, 'B': b, 'C': c, 'D': d};
    if (e != null && e! > 0) sides['E'] = e!;
    if (f != null && f! > 0) sides['F'] = f!;
    return sides;
  }
}

/// GabaritShapeType - Shape type for corner pieces
enum GabaritShapeType {
  lShape('L-shape', 'Forme L'),
  pentagonCut('Pentagon-cut', 'Pentagone / Biseauté');

  final String value;
  final String displayName;
  const GabaritShapeType(this.value, this.displayName);

  static GabaritShapeType fromString(String value) {
    return GabaritShapeType.values.firstWhere(
      (s) => s.value == value,
      orElse: () => GabaritShapeType.lShape,
    );
  }
}

/// GabaritCorner - Corner/angle foam piece with custom shape
class GabaritCorner extends OrderItem {
  final GabaritShapeType shapeType;
  final GabaritSides sides;
  final double thickness;
  final Density density;

  GabaritCorner({
    required super.id,
    required this.shapeType,
    required this.sides,
    required this.thickness,
    required this.density,
  }) : super(type: 'gabarit_corner');

  factory GabaritCorner.fromJson(Map<String, dynamic> json) {
    return GabaritCorner(
      id: json['id'] as String,
      shapeType: GabaritShapeType.fromString(json['shapeType'] as String),
      sides: GabaritSides.fromJson(json['sides'] as Map<String, dynamic>),
      thickness: (json['thickness'] as num).toDouble(),
      density: Density.fromString(json['density'] as String),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'shapeType': shapeType.value,
      'sides': sides.toJson(),
      'thickness': thickness,
      'density': density.value,
    };
  }
}
