import 'package:viltrum/features/calculator/domain/entities/glass_calculator_estimate.dart';
import 'package:viltrum/features/calculator/domain/entities/glass_calculator_input.dart';
import 'package:viltrum/features/calculator/domain/use_cases/calculate_sale_price.dart';

class CalculateGlassEstimate {
  const CalculateGlassEstimate({
    CalculateSalePrice calculateSalePrice = const CalculateSalePrice(),
  }) : _calculateSalePrice = calculateSalePrice;

  final CalculateSalePrice _calculateSalePrice;

  GlassCalculatorEstimate call(GlassCalculatorInput input) {
    final salePrice = input.includePanel
        ? _calculateSalePrice(
            widthCm: input.panelWidthCm,
            heightCm: input.panelHeightCm,
            quantity: input.quantity,
            pricePerSquareFoot: input.glassOption.pricePerSquareFoot,
          )
        : null;

    return GlassCalculatorEstimate(
      squareFeetPerUnit: _calculateSalePrice.calculateSquareFeet(
        input.panelWidthCm,
        input.panelHeightCm,
      ),
      totalSquareFeet:
          _calculateSalePrice.calculateSquareFeet(
            input.panelWidthCm,
            input.panelHeightCm,
          ) *
          input.quantity,
      pricePerSquareFoot: input.glassOption.pricePerSquareFoot,
      saleOnlyTotal: salePrice?.price,
      hasConfiguredProductPrice: input.glassOption.pricePerSquareFoot != null,
      hasValidProductDimensions:
          input.panelWidthCm > 0 &&
          input.panelHeightCm > 0 &&
          input.quantity > 0,
      installationBasePrice: salePrice?.price,
      installationFinalPrice: input.installationDetails.finalPrice,
    );
  }
}
