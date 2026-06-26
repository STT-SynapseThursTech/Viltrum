import 'package:viltrum/features/calculator/domain/entities/glass_calculator_input.dart';

class CalculatorDefaultsDataSource {
  const CalculatorDefaultsDataSource();

  List<String> get glassTypes => const [
    'Clear Float Glass',
    'Tempered Glass',
    'Laminated Glass',
    'Low-E Glass',
  ];

  List<String> get materialTypes => const [
    'Aluminio',
    'PVC',
    'Acero inoxidable',
  ];

  List<String> get profileTypes => const [
    'Serie 20 (Económica)',
    'Serie 25 (Estándar)',
    'Serie 30 (Premium)',
  ];

  List<String> get finishColors => const [
    'Natural Anodizado',
    'Negro Mate',
    'Blanco Brillante',
    'Bronce',
  ];

  GlassCalculatorInput get initialInput => const GlassCalculatorInput(
    includePanel: true,
    includeFrame: false,
    glassType: 'Clear Float Glass',
    heightMm: 1200,
    widthMm: 800,
    thicknessMm: 6,
    quantity: 4,
    materialType: 'Aluminio',
    profileType: 'Serie 20 (Económica)',
    perimeterTotalMm: 0,
    finishColor: 'Natural Anodizado',
  );
}
