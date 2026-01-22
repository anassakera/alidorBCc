import 'package:flutter/material.dart';
part 'sedari_model.dart';
part 'gabarit_model.dart';
part 'matelas_model.dart';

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
