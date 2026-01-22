import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../order/model/models.dart';
import '../../order/data/order_constants.dart';

/// SedariProvider - Local state management for Sedari module
/// Handles temporary piece management before adding to main order
class SedariProvider extends ChangeNotifier {
  // Form values
  double _width = SedariDefaults.width;
  double _thickness = SedariDefaults.thickness;
  Density _density = SedariDefaults.density;
  final List<AddOn> _options = [];

  // Pending pieces before confirmation
  final List<SedariPiece> _currentPieces = [];

  // Input fields
  String _pendingLength = '';
  String _pendingQty = '1';

  // Getters
  double get width => _width;
  double get thickness => _thickness;
  Density get density => _density;
  List<AddOn> get options => List.unmodifiable(_options);
  List<SedariPiece> get currentPieces => List.unmodifiable(_currentPieces);
  String get pendingLength => _pendingLength;
  String get pendingQty => _pendingQty;
  bool get hasCurrentPieces => _currentPieces.isNotEmpty;

  // Setters
  void setWidth(double value) {
    _width = value;
    notifyListeners();
  }

  void setThickness(double value) {
    _thickness = value;
    notifyListeners();
  }

  void setDensity(Density value) {
    _density = value;
    notifyListeners();
  }

  void setPendingLength(String value) {
    _pendingLength = value;
    notifyListeners();
  }

  void setPendingQty(String value) {
    _pendingQty = value;
    notifyListeners();
  }

  /// Toggle an add-on option
  void toggleOption(AddOn option) {
    if (_options.contains(option)) {
      _options.remove(option);
    } else {
      _options.add(option);
    }
    notifyListeners();
  }

  /// Check if an option is selected
  bool isOptionSelected(AddOn option) {
    return _options.contains(option);
  }

  /// Add a piece to the current list
  bool addPiece() {
    final length = double.tryParse(_pendingLength);
    if (length == null || length <= 0) return false;

    final qty = int.tryParse(_pendingQty) ?? 1;

    _currentPieces.add(SedariPiece(
      id: const Uuid().v4(),
      length: length,
      qty: qty,
    ));

    _pendingLength = '';
    notifyListeners();
    return true;
  }

  /// Remove a piece by ID
  void removePiece(String id) {
    _currentPieces.removeWhere((p) => p.id == id);
    notifyListeners();
  }

  /// Create a SedariGroup from current state
  SedariGroup? createGroup() {
    if (_currentPieces.isEmpty) return null;

    return SedariGroup(
      id: const Uuid().v4(),
      width: _width,
      thickness: _thickness,
      density: _density,
      options: List.from(_options),
      pieces: List.from(_currentPieces),
    );
  }

  /// Clear current pieces after successful add
  void clearCurrentPieces() {
    _currentPieces.clear();
    notifyListeners();
  }

  /// Reset all form values to defaults
  void resetForm() {
    _width = SedariDefaults.width;
    _thickness = SedariDefaults.thickness;
    _density = SedariDefaults.density;
    _options.clear();
    _currentPieces.clear();
    _pendingLength = '';
    _pendingQty = '1';
    notifyListeners();
  }
}
