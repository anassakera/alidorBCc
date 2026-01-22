import 'package:flutter/material.dart';

// ========== ENUMS ==========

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

/// MatelasQuality - Mattress quality type
enum MatelasQuality {
  ressort('Ressort', 'Ressort (Spring)'),
  mousse('Mousse', 'Mousse (Foam)');

  final String value;
  final String displayName;
  const MatelasQuality(this.value, this.displayName);

  static MatelasQuality fromString(String value) {
    return MatelasQuality.values.firstWhere(
      (q) => q.value == value,
      orElse: () => MatelasQuality.mousse,
    );
  }
}

/// MatelasColor - Mattress fabric color
enum MatelasColor {
  white('White', 'Blanc (White)'),
  beige('Beige', 'Beige'),
  gray('Gray', 'Gris');

  final String value;
  final String displayName;
  const MatelasColor(this.value, this.displayName);

  static MatelasColor fromString(String value) {
    return MatelasColor.values.firstWhere(
      (c) => c.value == value,
      orElse: () => MatelasColor.white,
    );
  }

  /// Get the actual Color object for display
  Color get color {
    switch (this) {
      case MatelasColor.white:
        return const Color(0xFFFFFFFF);
      case MatelasColor.beige:
        return const Color(0xFFF5F5DC);
      case MatelasColor.gray:
        return const Color(0xFF9E9E9E);
    }
  }
}

// ========== ORDER ITEM (SEALED) ==========

/// Order Item - Union type for Sedari, Gabarit, and Matelas
/// Sealed class pattern in Dart for type-safe polymorphism
sealed class OrderItem {
  final String id;
  final String type;

  OrderItem({required this.id, required this.type});

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    switch (json['type']) {
      case 'sedari_group':
        return SedariGroup.fromJson(json);
      case 'gabarit_corner':
        return GabaritCorner.fromJson(json);
      case 'matelas':
        return Matelas.fromJson(json);
      default:
        throw Exception('Unknown order item type: ${json['type']}');
    }
  }

  Map<String, dynamic> toJson();
}

// ========== SEDARI MODELS ==========

/// SedariPiece - Individual foam piece with length and quantity
class SedariPiece {
  final String id;
  final double length;
  final int qty;

  SedariPiece({
    required this.id,
    required this.length,
    this.qty = 1,
  });

  factory SedariPiece.fromJson(Map<String, dynamic> json) {
    return SedariPiece(
      id: json['id'] as String,
      length: (json['length'] as num).toDouble(),
      qty: json['qty'] as int? ?? 1,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'length': length,
      'qty': qty,
    };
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

// ========== GABARIT MODELS ==========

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
    final Map<String, double> sides = {
      'A': a,
      'B': b,
      'C': c,
      'D': d,
    };
    if (e != null && e! > 0) sides['E'] = e!;
    if (f != null && f! > 0) sides['F'] = f!;
    return sides;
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

// ========== MATELAS MODELS ==========

/// Matelas - Standard mattress model
class Matelas extends OrderItem {
  final double length;
  final double width;
  final Density density;
  final MatelasQuality quality;
  final MatelasColor matelasColor;

  Matelas({
    required super.id,
    required this.length,
    required this.width,
    required this.density,
    required this.quality,
    required this.matelasColor,
  }) : super(type: 'matelas');

  factory Matelas.fromJson(Map<String, dynamic> json) {
    return Matelas(
      id: json['id'] as String,
      length: (json['length'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      density: Density.fromString(json['density'] as String),
      quality: MatelasQuality.fromString(json['quality'] as String),
      matelasColor: MatelasColor.fromString(json['color'] as String),
    );
  }

  @override
  Map<String, dynamic> toJson() {
    return {
      'type': type,
      'id': id,
      'length': length,
      'width': width,
      'density': density.value,
      'quality': quality.value,
      'color': matelasColor.value,
    };
  }
}

// ========== ORDER MODEL ==========

/// Order Model - Main order containing client info and items
class Order {
  final String id;
  String clientName;
  String date;
  bool isUrgent;
  String notes;
  List<OrderItem> items;

  Order({
    required this.id,
    this.clientName = '',
    required this.date,
    this.isUrgent = false,
    this.notes = '',
    List<OrderItem>? items,
  }) : items = items ?? [];

  /// Factory constructor for creating new order with auto-generated ID
  factory Order.create() {
    final now = DateTime.now();
    return Order(
      id: 'CMD-${now.year}-${now.millisecondsSinceEpoch % 10000}',
      date:
          '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}',
    );
  }

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      clientName: json['clientName'] as String? ?? '',
      date: json['date'] as String,
      isUrgent: json['isUrgent'] as bool? ?? false,
      notes: json['notes'] as String? ?? '',
      items: (json['items'] as List<dynamic>?)
              ?.map((item) => OrderItem.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientName': clientName,
      'date': date,
      'isUrgent': isUrgent,
      'notes': notes,
      'items': items.map((item) => item.toJson()).toList(),
    };
  }

  Order copyWith({
    String? id,
    String? clientName,
    String? date,
    bool? isUrgent,
    String? notes,
    List<OrderItem>? items,
  }) {
    return Order(
      id: id ?? this.id,
      clientName: clientName ?? this.clientName,
      date: date ?? this.date,
      isUrgent: isUrgent ?? this.isUrgent,
      notes: notes ?? this.notes,
      items: items ?? this.items,
    );
  }
}
