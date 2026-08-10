import 'package:viltrum/features/calculator/domain/entities/calculator_selection_options.dart';
import 'package:viltrum/features/calculator/domain/entities/calculator_service_type.dart';

class GlassCalculatorInput {
  const GlassCalculatorInput({
    required this.serviceType,
    required this.includePanel,
    required this.includeFrame,
    required this.glassOption,
    required this.panelHeightCm,
    required this.panelWidthCm,
    required this.quantity,
    required this.frameMaterialOption,
    required this.profileType,
    required this.frameHeightCm,
    required this.frameWidthCm,
    required this.frameQuantity,
    required this.finishColor,
    required this.installationDetails,
  });

  final CalculatorServiceType serviceType;
  final bool includePanel;
  final bool includeFrame;
  final GlassOption glassOption;
  final double panelHeightCm;
  final double panelWidthCm;
  final int quantity;
  final FrameMaterialOption frameMaterialOption;
  final String profileType;
  final double frameHeightCm;
  final double frameWidthCm;
  final int frameQuantity;
  final String finishColor;
  final InstallationDetails installationDetails;
}
