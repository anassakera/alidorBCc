part of 'order_model.dart';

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
