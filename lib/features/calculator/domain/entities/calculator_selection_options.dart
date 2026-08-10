enum GlassFamily { frame, glass, mirror }

enum FrameMaterialOrigin { national }

class GlassOption {
  const GlassOption({
    required this.id,
    required this.family,
    required this.thicknessMm,
    required this.label,
    this.finish,
    this.pricePerSquareFoot,
  });

  final String id;
  final GlassFamily family;
  final double thicknessMm;
  final String label;
  final String? finish;
  final double? pricePerSquareFoot;
}

class GlassCategory {
  const GlassCategory({required this.family, required this.label});

  final GlassFamily family;
  final String label;
}

class FrameMaterialOption {
  const FrameMaterialOption({
    required this.id,
    required this.origin,
    required this.measurement,
    required this.unit,
    required this.label,
  });

  final String id;
  final FrameMaterialOrigin origin;
  final double measurement;
  final String unit;
  final String label;
}

class FrameMaterialCategory {
  const FrameMaterialCategory({required this.origin, required this.label});

  final FrameMaterialOrigin origin;
  final String label;
}
