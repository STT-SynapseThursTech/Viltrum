import 'package:viltrum/features/calculator/domain/entities/calculator_selection_options.dart';
import 'package:viltrum/features/calculator/domain/entities/glass_calculator_input.dart';

class CalculatorDefaultsDataSource {
  const CalculatorDefaultsDataSource();

  List<GlassCategory> get glassCategories => const [
    GlassCategory(family: GlassFamily.frame, label: 'Marco'),
    GlassCategory(family: GlassFamily.glass, label: 'Vidrio'),
    GlassCategory(family: GlassFamily.mirror, label: 'Espejo'),
  ];

  List<GlassOption> get glassOptions => const [
    GlassOption(
      id: 'glass-frame-2-normal',
      family: GlassFamily.frame,
      thicknessMm: 2,
      finish: 'normal',
      label: 'Vidrio para marco 2 mm Normal',
    ),
    GlassOption(
      id: 'glass-frame-2-matte',
      family: GlassFamily.frame,
      thicknessMm: 2,
      finish: 'mate_difuso',
      label: 'Vidrio para marco 2 mm Mate / Difuso',
    ),
    GlassOption(
      id: 'glass-4',
      family: GlassFamily.glass,
      thicknessMm: 4,
      label: 'Vidrio 4 mm',
    ),
    GlassOption(
      id: 'glass-5-reflective',
      family: GlassFamily.glass,
      thicknessMm: 5,
      finish: 'reflejante',
      label: 'Vidrio 5 mm Reflejante',
    ),
    GlassOption(
      id: 'glass-6',
      family: GlassFamily.glass,
      thicknessMm: 6,
      label: 'Vidrio 6 mm',
    ),
    GlassOption(
      id: 'glass-8',
      family: GlassFamily.glass,
      thicknessMm: 8,
      label: 'Vidrio 8 mm',
    ),
    GlassOption(
      id: 'glass-10',
      family: GlassFamily.glass,
      thicknessMm: 10,
      label: 'Vidrio 10 mm',
    ),
    GlassOption(
      id: 'mirror-2',
      family: GlassFamily.mirror,
      thicknessMm: 2,
      label: 'Espejo 2 mm',
    ),
    GlassOption(
      id: 'mirror-3',
      family: GlassFamily.mirror,
      thicknessMm: 3,
      label: 'Espejo 3 mm',
    ),
    GlassOption(
      id: 'mirror-4-flat',
      family: GlassFamily.mirror,
      thicknessMm: 4,
      finish: 'llano',
      label: 'Espejo 4 mm Llano',
    ),
    GlassOption(
      id: 'mirror-4-beveled',
      family: GlassFamily.mirror,
      thicknessMm: 4,
      finish: 'biselado',
      label: 'Espejo 4 mm Biselado',
    ),
    GlassOption(
      id: 'mirror-6-flat',
      family: GlassFamily.mirror,
      thicknessMm: 6,
      finish: 'llano',
      label: 'Espejo 6 mm Llano',
    ),
    GlassOption(
      id: 'mirror-6-beveled',
      family: GlassFamily.mirror,
      thicknessMm: 6,
      finish: 'biselado',
      label: 'Espejo 6 mm Biselado',
    ),
  ];

  List<FrameMaterialCategory> get frameMaterialCategories => const [
    FrameMaterialCategory(
      origin: FrameMaterialOrigin.national,
      label: 'Nacional',
    ),
  ];

  List<FrameMaterialOption> get frameMaterialOptions => const [
    FrameMaterialOption(
      id: 'frame-national-half-inch',
      origin: FrameMaterialOrigin.national,
      measurement: 0.5,
      unit: 'in',
      label: 'Marco Nacional 1/2"',
    ),
    FrameMaterialOption(
      id: 'frame-national-three-quarter-inch',
      origin: FrameMaterialOrigin.national,
      measurement: 0.75,
      unit: 'in',
      label: 'Marco Nacional 3/4"',
    ),
    FrameMaterialOption(
      id: 'frame-national-one-inch',
      origin: FrameMaterialOrigin.national,
      measurement: 1,
      unit: 'in',
      label: 'Marco Nacional 1"',
    ),
    FrameMaterialOption(
      id: 'frame-national-3-cm',
      origin: FrameMaterialOrigin.national,
      measurement: 3,
      unit: 'cm',
      label: 'Marco Nacional 3 cm',
    ),
    FrameMaterialOption(
      id: 'frame-national-4-cm',
      origin: FrameMaterialOrigin.national,
      measurement: 4,
      unit: 'cm',
      label: 'Marco Nacional 4 cm',
    ),
    FrameMaterialOption(
      id: 'frame-national-5-cm',
      origin: FrameMaterialOrigin.national,
      measurement: 5,
      unit: 'cm',
      label: 'Marco Nacional 5 cm',
    ),
    FrameMaterialOption(
      id: 'frame-national-7-cm',
      origin: FrameMaterialOrigin.national,
      measurement: 7,
      unit: 'cm',
      label: 'Marco Nacional 7 cm',
    ),
  ];

  List<String> get profileTypes => const [
    'Serie 20 (Economica)',
    'Serie 25 (Estandar)',
    'Serie 30 (Premium)',
  ];

  List<String> get finishColors => const [
    'Natural Anodizado',
    'Negro Mate',
    'Blanco Brillante',
    'Bronce',
  ];

  GlassCalculatorInput get initialInput => GlassCalculatorInput(
    includePanel: true,
    includeFrame: false,
    glassOption: glassOptions.firstWhere((option) => option.id == 'glass-6'),
    panelHeightCm: 120,
    panelWidthCm: 80,
    quantity: 4,
    frameMaterialOption: frameMaterialOptions.firstWhere(
      (option) => option.id == 'frame-national-4-cm',
    ),
    profileType: profileTypes.first,
    frameHeightCm: 120,
    frameWidthCm: 80,
    frameQuantity: 1,
    finishColor: finishColors.first,
  );
}
