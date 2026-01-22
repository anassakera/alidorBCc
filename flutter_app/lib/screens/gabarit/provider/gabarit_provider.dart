import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../order/model/models.dart';
import '../../order/data/order_constants.dart';

/// GabaritProvider - Local state management for Gabarit module
class GabaritProvider extends ChangeNotifier {
  // Form values
  GabaritShapeType _shape = GabaritShapeType.lShape;
  double _thickness = GabaritDefaults.thickness;
  Density _density = GabaritDefaults.density;
  Map<String, double> _sides = Map.from(GabaritDefaults.sides);

  // Getters
  GabaritShapeType get shape => _shape;
  double get thickness => _thickness;
  Density get density => _density;
  Map<String, double> get sides => Map.from(_sides);

  // Setters
  void setShape(GabaritShapeType value) {
    _shape = value;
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

  void updateSide(String key, double value) {
    _sides[key] = value;
    notifyListeners();
  }

  double getSide(String key) {
    return _sides[key] ?? 0;
  }

  /// Create a GabaritCorner from current state
  GabaritCorner createCorner() {
    return GabaritCorner(
      id: const Uuid().v4(),
      shapeType: _shape,
      sides: GabaritSides(
        a: _sides['a'] ?? 70,
        b: _sides['b'] ?? 70,
        c: _sides['c'] ?? 35,
        d: _sides['d'] ?? 35,
        e: _sides['e'],
        f: _sides['f'],
      ),
      thickness: _thickness,
      density: _density,
    );
  }

  /// Reset form to defaults
  void resetForm() {
    _shape = GabaritShapeType.lShape;
    _thickness = GabaritDefaults.thickness;
    _density = GabaritDefaults.density;
    _sides = Map.from(GabaritDefaults.sides);
    notifyListeners();
  }
}
