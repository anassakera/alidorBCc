import '../model/models.dart';

/// Static data and constants for the order module
/// Equivalent to React constants.tsx

/// List of all density options
const List<Density> densities = Density.values;

/// List of all add-on options
const List<AddOn> addOns = AddOn.values;

/// Default dimensions for Sedari
class SedariDefaults {
  static const double width = 70;
  static const double thickness = 30;
  static const Density density = Density.d33;
}

/// Default dimensions for Gabarit
class GabaritDefaults {
  static const double thickness = 30;
  static const Density density = Density.d33;
  static const Map<String, double> sides = {
    'a': 70,
    'b': 70,
    'c': 35,
    'd': 35,
    'e': 35,
    'f': 35,
  };
}

/// Default dimensions for Matelas
class MatelasDefaults {
  static const double length = 190;
  static const double width = 140;
  static const Density density = Density.d33;
}
