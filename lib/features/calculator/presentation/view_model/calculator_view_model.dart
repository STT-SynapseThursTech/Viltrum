import 'package:flutter/foundation.dart';
import 'package:viltrum/features/calculator/data/datasources/calculator_defaults_data_source.dart';
import 'package:viltrum/features/calculator/domain/entities/calculator_selection_options.dart';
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
    _glassOption = initialInput.glassOption;
    _panelHeightText = _formatNumber(initialInput.panelHeightCm);
    _panelWidthText = _formatNumber(initialInput.panelWidthCm);
    _quantityText = initialInput.quantity.toString();
    _frameMaterialOption = initialInput.frameMaterialOption;
    _profileType = initialInput.profileType;
    _frameHeightText = _formatNumber(initialInput.frameHeightCm);
    _frameWidthText = _formatNumber(initialInput.frameWidthCm);
    _frameQuantityText = initialInput.frameQuantity.toString();
    _finishColor = initialInput.finishColor;
    _estimate = _calculateGlassEstimate(_buildInput());
  }

  final CalculatorDefaultsDataSource _defaultsDataSource;
  final CalculateGlassEstimate _calculateGlassEstimate;

  CalculatorQuoteSection _selectedSection = CalculatorQuoteSection.panel;

  late bool _includePanel;
  late bool _includeFrame;

  late GlassOption _glassOption;
  late String _panelHeightText;
  late String _panelWidthText;
  late String _quantityText;

  late FrameMaterialOption _frameMaterialOption;
  late String _profileType;
  late String _frameHeightText;
  late String _frameWidthText;
  late String _frameQuantityText;
  late String _finishColor;

  late GlassCalculatorEstimate _estimate;

  List<GlassCategory> get glassCategories =>
      _defaultsDataSource.glassCategories;
  List<GlassOption> get glassOptions => _defaultsDataSource.glassOptions;
  List<FrameMaterialCategory> get frameMaterialCategories =>
      _defaultsDataSource.frameMaterialCategories;
  List<FrameMaterialOption> get frameMaterialOptions =>
      _defaultsDataSource.frameMaterialOptions;
  List<String> get profileTypes => _defaultsDataSource.profileTypes;
  List<String> get finishColors => _defaultsDataSource.finishColors;

  CalculatorQuoteSection get selectedSection => _selectedSection;

  bool get includePanel => _includePanel;
  bool get includeFrame => _includeFrame;

  GlassOption get glassOption => _glassOption;
  String get glassType => _glassOption.label;
  String get heightText => _panelHeightText;
  String get widthText => _panelWidthText;
  String get quantityText => _quantityText;

  FrameMaterialOption get frameMaterialOption => _frameMaterialOption;
  String get materialType => _frameMaterialOption.label;
  String get profileType => _profileType;
  String get frameHeightText => _frameHeightText;
  String get frameWidthText => _frameWidthText;
  String get frameQuantityText => _frameQuantityText;
  String get finishColor => _finishColor;

  GlassCalculatorEstimate get estimate => _estimate;

  String get areaPerUnitText =>
      '${_estimate.areaPerUnitM2.toStringAsFixed(2)} m2';

  String get totalAreaText => '${_estimate.totalAreaM2.toStringAsFixed(2)} m2';

  String get totalAreaLabel => 'Area total (${_quantityForLabel()} unid.)';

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

  void setGlassOption(GlassOption option) {
    if (option.id == _glassOption.id) {
      return;
    }

    _glassOption = option;
    _recalculate();
  }

  void setHeight(String value) {
    _panelHeightText = value;
    _recalculate();
  }

  void setWidth(String value) {
    _panelWidthText = value;
    _recalculate();
  }

  void setQuantity(String value) {
    _quantityText = value;
    _recalculate();
  }

  void setFrameMaterialOption(FrameMaterialOption option) {
    if (option.id == _frameMaterialOption.id) {
      return;
    }

    _frameMaterialOption = option;
    _recalculate();
  }

  void setProfileType(String? value) {
    if (value == null || value == _profileType) {
      return;
    }

    _profileType = value;
    notifyListeners();
  }

  void setFrameHeight(String value) {
    _frameHeightText = value;
    _recalculate();
  }

  void setFrameWidth(String value) {
    _frameWidthText = value;
    _recalculate();
  }

  void setFrameQuantity(String value) {
    _frameQuantityText = value;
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
      glassOption: _glassOption,
      panelHeightCm: _parseDouble(_panelHeightText),
      panelWidthCm: _parseDouble(_panelWidthText),
      quantity: _parseInt(_quantityText),
      frameMaterialOption: _frameMaterialOption,
      profileType: _profileType,
      frameHeightCm: _parseDouble(_frameHeightText),
      frameWidthCm: _parseDouble(_frameWidthText),
      frameQuantity: _parseInt(_frameQuantityText),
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
