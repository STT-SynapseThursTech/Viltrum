import 'package:viltrum/features/calculator/domain/entities/glass_calculator_estimate.dart';
import 'package:viltrum/features/calculator/domain/entities/glass_calculator_input.dart';

class CalculateGlassEstimate {
  const CalculateGlassEstimate();

  static const _glassDensityKgPerM3 = 2500.0;
  static const _glassPricePerSquareMeter = 245.0 / 3.84;
  static const _framePricePerMeter = 18.0;
  static const _taxRate = 0.18;

  GlassCalculatorEstimate call(GlassCalculatorInput input) {
    final areaPerUnit = input.includePanel
        ? _toSquareMeters(input.heightMm, input.widthMm)
        : 0.0;
    final totalArea = areaPerUnit * input.quantity;
    final weight =
        totalArea * (input.thicknessMm / 1000) * _glassDensityKgPerM3;
    final glassSubtotal = input.includePanel
        ? totalArea * _glassPricePerSquareMeter
        : 0.0;
    final frameSubtotal = input.includeFrame
        ? (input.perimeterTotalMm / 1000) * _framePricePerMeter
        : 0.0;
    final subtotal = glassSubtotal + frameSubtotal;

    return GlassCalculatorEstimate(
      areaPerUnitM2: areaPerUnit,
      totalAreaM2: totalArea,
      estimatedWeightKg: weight,
      glassSubtotal: glassSubtotal,
      frameSubtotal: frameSubtotal,
      taxRate: _taxRate,
      total: subtotal * (1 + _taxRate),
    );
  }

  double _toSquareMeters(double heightMm, double widthMm) {
    if (heightMm <= 0 || widthMm <= 0) {
      return 0;
    }

    return (heightMm * widthMm) / 1000000;
  }
}
