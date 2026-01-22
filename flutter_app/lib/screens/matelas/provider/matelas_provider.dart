import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../../order/model/models.dart';
import '../../order/data/order_constants.dart';

/// MatelasProvider - Local state management for Matelas module
class MatelasProvider extends ChangeNotifier {
  // Form values
  double _length = MatelasDefaults.length;
  double _width = MatelasDefaults.width;
  Density _density = MatelasDefaults.density;
  MatelasQuality _quality = MatelasQuality.mousse;
  MatelasColor _color = MatelasColor.white;

  // Getters
  double get length => _length;
  double get width => _width;
  Density get density => _density;
  MatelasQuality get quality => _quality;
  MatelasColor get color => _color;

  // Setters
  void setLength(double value) {
    _length = value;
    notifyListeners();
  }

  void setWidth(double value) {
    _width = value;
    notifyListeners();
  }

  void setDensity(Density value) {
    _density = value;
    notifyListeners();
  }

  void setQuality(MatelasQuality value) {
    _quality = value;
    notifyListeners();
  }

  void setColor(MatelasColor value) {
    _color = value;
    notifyListeners();
  }

  /// Create a Matelas from current state
  Matelas createMatelas() {
    return Matelas(
      id: const Uuid().v4(),
      length: _length,
      width: _width,
      density: _density,
      quality: _quality,
      matelasColor: _color,
    );
  }

  /// Reset form to defaults
  void resetForm() {
    _length = MatelasDefaults.length;
    _width = MatelasDefaults.width;
    _density = MatelasDefaults.density;
    _quality = MatelasQuality.mousse;
    _color = MatelasColor.white;
    notifyListeners();
  }
}
