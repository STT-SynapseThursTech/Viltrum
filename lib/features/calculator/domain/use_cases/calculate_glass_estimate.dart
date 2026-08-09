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
        ? _toSquareMeters(input.panelHeightCm, input.panelWidthCm)
        : 0.0;
    final totalArea = areaPerUnit * input.quantity;
    final weight =
        totalArea *
        (input.glassOption.thicknessMm / 1000) *
        _glassDensityKgPerM3;
    final glassSubtotal = input.includePanel
        ? totalArea * _glassPricePerSquareMeter
        : 0.0;
    final frameSubtotal = input.includeFrame
        ? _toLinearMeters(input.frameHeightCm, input.frameWidthCm) *
              input.frameQuantity *
              _framePricePerMeter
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

  double _toSquareMeters(double heightCm, double widthCm) {
    if (heightCm <= 0 || widthCm <= 0) {
      return 0;
    }

    return (heightCm * widthCm) / 10000;
  }

  double _toLinearMeters(double heightCm, double widthCm) {
    if (heightCm <= 0 || widthCm <= 0) {
      return 0;
    }

    return ((heightCm + widthCm) * 2) / 100;
  }
}
