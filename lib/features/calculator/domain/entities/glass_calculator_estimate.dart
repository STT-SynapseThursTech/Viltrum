class GlassCalculatorEstimate {
  const GlassCalculatorEstimate({
    required this.areaPerUnitM2,
    required this.totalAreaM2,
    required this.estimatedWeightKg,
    required this.glassSubtotal,
    required this.frameSubtotal,
    required this.taxRate,
    required this.total,
  });

  final double areaPerUnitM2;
  final double totalAreaM2;
  final double estimatedWeightKg;
  final double glassSubtotal;
  final double frameSubtotal;
  final double taxRate;
  final double total;
}
