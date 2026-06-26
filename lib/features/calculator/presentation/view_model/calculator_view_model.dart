import 'package:flutter/foundation.dart';
import 'package:viltrum/features/calculator/data/datasources/calculator_defaults_data_source.dart';
import 'package:viltrum/features/calculator/domain/entities/glass_calculator_estimate.dart';
import 'package:viltrum/features/calculator/domain/entities/glass_calculator_input.dart';
import 'package:viltrum/features/calculator/domain/use_cases/calculate_glass_estimate.dart';

enum CalculatorQuoteSection { panel, frame }

class CalculatorViewModel extends ChangeNotifier {
  CalculatorViewModel({
    CalculatorDefaultsDataSource? defaultsDataSource,
    CalculateGlassEstimate? calculateGlassEstimate,
  }) : _defaultsDataSource =
           defaultsDataSource ?? const CalculatorDefaultsDataSource(),
       _calculateGlassEstimate =
           calculateGlassEstimate ?? const CalculateGlassEstimate() {
    final initialInput = _defaultsDataSource.initialInput;
    _includePanel = initialInput.includePanel;
    _includeFrame = initialInput.includeFrame;
    _glassType = initialInput.glassType;
    _heightText = _formatNumber(initialInput.heightMm);
    _widthText = _formatNumber(initialInput.widthMm);
    _thicknessText = _formatNumber(initialInput.thicknessMm);
    _quantityText = initialInput.quantity.toString();
    _materialType = initialInput.materialType;
    _profileType = initialInput.profileType;
    _perimeterText = initialInput.perimeterTotalMm > 0
        ? _formatNumber(initialInput.perimeterTotalMm)
        : '';
    _finishColor = initialInput.finishColor;
    _estimate = _calculateGlassEstimate(_buildInput());
  }

  final CalculatorDefaultsDataSource _defaultsDataSource;
  final CalculateGlassEstimate _calculateGlassEstimate;

  CalculatorQuoteSection _selectedSection = CalculatorQuoteSection.panel;

  late bool _includePanel;
  late bool _includeFrame;

  late String _glassType;
  late String _heightText;
  late String _widthText;
  late String _thicknessText;
  late String _quantityText;

  late String _materialType;
  late String _profileType;
  late String _perimeterText;
  late String _finishColor;

  late GlassCalculatorEstimate _estimate;

  List<String> get glassTypes => _defaultsDataSource.glassTypes;
  List<String> get materialTypes => _defaultsDataSource.materialTypes;
  List<String> get profileTypes => _defaultsDataSource.profileTypes;
  List<String> get finishColors => _defaultsDataSource.finishColors;

  CalculatorQuoteSection get selectedSection => _selectedSection;

  bool get includePanel => _includePanel;
  bool get includeFrame => _includeFrame;

  String get glassType => _glassType;
  String get heightText => _heightText;
  String get widthText => _widthText;
  String get thicknessText => _thicknessText;
  String get quantityText => _quantityText;

  String get materialType => _materialType;
  String get profileType => _profileType;
  String get perimeterText => _perimeterText;
  String get finishColor => _finishColor;

  GlassCalculatorEstimate get estimate => _estimate;

  String get areaPerUnitText =>
      '${_estimate.areaPerUnitM2.toStringAsFixed(2)} m²';

  String get totalAreaText => '${_estimate.totalAreaM2.toStringAsFixed(2)} m²';

  String get totalAreaLabel => 'Área total (${_quantityForLabel()} unid.)';

  String get estimatedWeightText =>
      '${_estimate.estimatedWeightKg.toStringAsFixed(1)} kg';

  String get glassSubtotalText => _formatCurrency(_estimate.glassSubtotal);

  String get frameSubtotalText => _formatCurrency(_estimate.frameSubtotal);

  String get totalText => _formatCurrency(_estimate.total);

  String get taxText => 'Inc. ${(_estimate.taxRate * 100).round()}% IVA';

  void setSelectedSection(CalculatorQuoteSection section) {
    if (section == _selectedSection) {
      return;
    }

    _selectedSection = section;
    notifyListeners();
  }

  void toggleIncludePanel() => setIncludePanel(!_includePanel);

  void toggleIncludeFrame() => setIncludeFrame(!_includeFrame);

  void setIncludePanel(bool? value) {
    _includePanel = value ?? false;
    _recalculate();
  }

  void setIncludeFrame(bool? value) {
    _includeFrame = value ?? false;
    _recalculate();
  }

  void setGlassType(String? value) {
    if (value == null || value == _glassType) {
      return;
    }

    _glassType = value;
    notifyListeners();
  }

  void setHeight(String value) {
    _heightText = value;
    _recalculate();
  }

  void setWidth(String value) {
    _widthText = value;
    _recalculate();
  }

  void setThickness(String value) {
    _thicknessText = value;
    _recalculate();
  }

  void setQuantity(String value) {
    _quantityText = value;
    _recalculate();
  }

  void setMaterialType(String? value) {
    if (value == null || value == _materialType) {
      return;
    }

    _materialType = value;
    notifyListeners();
  }

  void setProfileType(String? value) {
    if (value == null || value == _profileType) {
      return;
    }

    _profileType = value;
    notifyListeners();
  }

  void setPerimeter(String value) {
    _perimeterText = value;
    _recalculate();
  }

  void setFinishColor(String? value) {
    if (value == null || value == _finishColor) {
      return;
    }

    _finishColor = value;
    notifyListeners();
  }

  void _recalculate() {
    _estimate = _calculateGlassEstimate(_buildInput());
    notifyListeners();
  }

  GlassCalculatorInput _buildInput() {
    return GlassCalculatorInput(
      includePanel: _includePanel,
      includeFrame: _includeFrame,
      glassType: _glassType,
      heightMm: _parseDouble(_heightText),
      widthMm: _parseDouble(_widthText),
      thicknessMm: _parseDouble(_thicknessText),
      quantity: _parseInt(_quantityText),
      materialType: _materialType,
      profileType: _profileType,
      perimeterTotalMm: _parseDouble(_perimeterText),
      finishColor: _finishColor,
    );
  }

  double _parseDouble(String value) {
    final sanitized = value.replaceAll(',', '.').trim();
    final parsed = double.tryParse(sanitized);

    if (parsed == null || parsed.isNegative) {
      return 0;
    }

    return parsed;
  }

  int _parseInt(String value) {
    final parsed = int.tryParse(value.trim());

    if (parsed == null || parsed.isNegative) {
      return 0;
    }

    return parsed;
  }

  int _quantityForLabel() => _parseInt(_quantityText);

  String _formatCurrency(double value) => '\$${value.toStringAsFixed(2)}';

  static String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }

    return value.toString();
  }
}
