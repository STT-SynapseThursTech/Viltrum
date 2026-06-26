class GlassCalculatorInput {
  const GlassCalculatorInput({
    required this.includePanel,
    required this.includeFrame,
    required this.glassType,
    required this.heightMm,
    required this.widthMm,
    required this.thicknessMm,
    required this.quantity,
    required this.materialType,
    required this.profileType,
    required this.perimeterTotalMm,
    required this.finishColor,
  });

  final bool includePanel;
  final bool includeFrame;
  final String glassType;
  final double heightMm;
  final double widthMm;
  final double thicknessMm;
  final int quantity;
  final String materialType;
  final String profileType;
  final double perimeterTotalMm;
  final String finishColor;
}
