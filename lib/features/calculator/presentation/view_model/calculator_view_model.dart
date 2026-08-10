import 'package:flutter/foundation.dart';
import 'package:viltrum/features/calculator/data/datasources/calculator_defaults_data_source.dart';
import 'package:viltrum/features/calculator/domain/entities/calculator_selection_options.dart';
import 'package:viltrum/features/calculator/domain/entities/calculator_service_type.dart';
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
    _serviceType = initialInput.serviceType;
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
    _installationDetails = initialInput.installationDetails;
    _estimate = _calculateGlassEstimate(_buildInput());
  }

  final CalculatorDefaultsDataSource _defaultsDataSource;
  final CalculateGlassEstimate _calculateGlassEstimate;

  CalculatorQuoteSection _selectedSection = CalculatorQuoteSection.panel;

  late CalculatorServiceType _serviceType;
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
  late InstallationDetails _installationDetails;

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
  CalculatorServiceType get serviceType => _serviceType;

  bool get isSaleOnly => _serviceType == CalculatorServiceType.saleOnly;
  bool get isHomeInstallation =>
      _serviceType == CalculatorServiceType.homeInstallation;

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

  InstallationDetails get installationDetails => _installationDetails;
  String get installationAddressText => _installationDetails.address;

  GlassCalculatorEstimate get estimate => _estimate;

  String get squareFeetPerUnitText =>
      '${_estimate.squareFeetPerUnit.toStringAsFixed(2)} pie2';

  String get totalSquareFeetText =>
      '${_estimate.totalSquareFeet.toStringAsFixed(2)} pie2';

  String get totalAreaLabel => 'Area total (${_quantityForLabel()} unid.)';

  String get pricePerSquareFootText {
    final price = _estimate.pricePerSquareFoot;
    if (price == null) {
      return 'Precio no configurado';
    }

    return '${formatCurrency(price)} / pie2';
  }

  String get saleOnlyTotalText {
    final total = _estimate.saleOnlyTotal;
    if (!_estimate.hasValidProductDimensions) {
      return 'Ingresa ancho, alto y cantidad';
    }

    if (!_estimate.hasConfiguredProductPrice || total == null) {
      return 'Precio no configurado';
    }

    return formatCurrency(total);
  }

  String get installationBasePriceText {
    final price = _estimate.installationBasePrice;
    if (price == null) {
      return saleOnlyTotalText;
    }

    return formatCurrency(price);
  }

  String get installationFinalPriceText => 'Pendiente de calculo';

  String get pendingText => 'Pendiente';

  String get productSummaryText =>
      '$glassType - ${widthText.isEmpty ? '0' : widthText} x '
      '${heightText.isEmpty ? '0' : heightText} cm';

  void setSelectedSection(CalculatorQuoteSection section) {
    if (section == _selectedSection) {
      return;
    }

    _selectedSection = section;
    notifyListeners();
  }

  void setServiceType(CalculatorServiceType serviceType) {
    if (serviceType == _serviceType) {
      return;
    }

    _serviceType = serviceType;
    _recalculate();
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

  void setInstallationAddress(String value) {
    _installationDetails = _installationDetails.copyWith(address: value);
    _recalculate();
  }

  void _recalculate() {
    _estimate = _calculateGlassEstimate(_buildInput());
    notifyListeners();
  }

  GlassCalculatorInput _buildInput() {
    return GlassCalculatorInput(
      serviceType: _serviceType,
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
      installationDetails: _installationDetails,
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

  static String formatCurrency(double value) =>
      'S/ ${value.toStringAsFixed(2)}';

  static String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toStringAsFixed(0);
    }

    return value.toString();
  }
}
