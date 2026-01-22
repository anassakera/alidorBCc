import 'package:flutter/foundation.dart';
import '../model/models.dart';

/// OrderProvider - Central state management for the order
/// Handles all business logic, loading states, and data manipulation
class OrderProvider extends ChangeNotifier {
  Order _order = Order.create();
  bool _isLoading = false;

  // Getters
  Order get order => _order;
  bool get isLoading => _isLoading;
  int get itemCount => _order.items.length;
  bool get hasItems => _order.items.isNotEmpty;
  bool get isUrgent => _order.isUrgent;

  /// Update client name
  void setClientName(String name) {
    _order.clientName = name;
    notifyListeners();
  }

  /// Update order date
  void setDate(String date) {
    _order.date = date;
    notifyListeners();
  }

  /// Toggle urgent status
  void toggleUrgent() {
    _order.isUrgent = !_order.isUrgent;
    notifyListeners();
  }

  /// Set urgent status directly
  void setUrgent(bool isUrgent) {
    _order.isUrgent = isUrgent;
    notifyListeners();
  }

  /// Update notes
  void setNotes(String notes) {
    _order.notes = notes;
    notifyListeners();
  }

  /// Add an item to the order
  void addItem(OrderItem item) {
    _order.items.add(item);
    notifyListeners();
  }

  /// Remove an item from the order by ID
  void removeItem(String id) {
    _order.items.removeWhere((item) => item.id == id);
    notifyListeners();
  }

  /// Clear all items from the order
  void clearItems() {
    _order.items.clear();
    notifyListeners();
  }

  /// Reset the entire order
  void resetOrder() {
    _order = Order.create();
    notifyListeners();
  }

  /// Set loading state
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Finalize order (could be extended to save to backend)
  Future<void> finalizeOrder() async {
    if (!hasItems) return;

    setLoading(true);
    try {
      // Simulate API call or print operation
      await Future.delayed(const Duration(milliseconds: 500));
      // In a real app, you would save to backend here
      debugPrint('Order finalized: ${_order.toJson()}');
    } catch (e) {
      debugPrint('Error finalizing order: $e');
      rethrow;
    } finally {
      setLoading(false);
    }
  }

  /// Get order summary statistics
  Map<String, int> getItemCounts() {
    int sedariCount = 0;
    int gabaritCount = 0;
    int matelasCount = 0;

    for (final item in _order.items) {
      switch (item.type) {
        case 'sedari_group':
          sedariCount++;
        case 'gabarit_corner':
          gabaritCount++;
        case 'matelas':
          matelasCount++;
      }
    }

    return {
      'sedari': sedariCount,
      'gabarit': gabaritCount,
      'matelas': matelasCount,
      'total': _order.items.length,
    };
  }
}
