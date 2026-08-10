class GlassCalculatorEstimate {
  const GlassCalculatorEstimate({
    required this.squareFeetPerUnit,
    required this.totalSquareFeet,
    required this.pricePerSquareFoot,
    required this.saleOnlyTotal,
    required this.hasConfiguredProductPrice,
    required this.hasValidProductDimensions,
    required this.installationBasePrice,
    required this.installationFinalPrice,
  });

  final double squareFeetPerUnit;
  final double totalSquareFeet;
  final double? pricePerSquareFoot;
  final double? saleOnlyTotal;
  final bool hasConfiguredProductPrice;
  final bool hasValidProductDimensions;
  final double? installationBasePrice;
  final double? installationFinalPrice;
}
