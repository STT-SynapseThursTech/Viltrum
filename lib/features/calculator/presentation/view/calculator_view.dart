import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/view_model/calculator_view_model.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_specifications_card.dart';
import 'package:viltrum/features/calculator/presentation/widgets/estimate_card.dart';
import 'package:viltrum/features/calculator/presentation/widgets/include_segments.dart';
import 'package:viltrum/features/calculator/presentation/widgets/installation_details_card.dart';
import 'package:viltrum/features/calculator/presentation/widgets/service_type_selector.dart';
import 'package:viltrum/shared/widgets/vitrum_app_bar.dart';
import 'package:viltrum/shared/widgets/vitrum_bottom_navigation_bar.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key, this.viewModel});

  final CalculatorViewModel? viewModel;

  @override
  State<CalculatorView> createState() => _CalculatorViewState();
}

class _CalculatorViewState extends State<CalculatorView> {
  late final CalculatorViewModel _viewModel;
  late final bool _ownsViewModel;

  late final TextEditingController _heightController;
  late final TextEditingController _widthController;
  late final TextEditingController _quantityController;
  late final TextEditingController _frameHeightController;
  late final TextEditingController _frameWidthController;
  late final TextEditingController _frameQuantityController;
  late final TextEditingController _installationAddressController;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.viewModel ?? CalculatorViewModel();
    _ownsViewModel = widget.viewModel == null;

    _heightController = TextEditingController(text: _viewModel.heightText);
    _widthController = TextEditingController(text: _viewModel.widthText);
    _quantityController = TextEditingController(text: _viewModel.quantityText);
    _frameHeightController = TextEditingController(
      text: _viewModel.frameHeightText,
    );
    _frameWidthController = TextEditingController(
      text: _viewModel.frameWidthText,
    );
    _frameQuantityController = TextEditingController(
      text: _viewModel.frameQuantityText,
    );
    _installationAddressController = TextEditingController(
      text: _viewModel.installationAddressText,
    );
  }

  @override
  void dispose() {
    _heightController.dispose();
    _widthController.dispose();
    _quantityController.dispose();
    _frameHeightController.dispose();
    _frameWidthController.dispose();
    _frameQuantityController.dispose();
    _installationAddressController.dispose();

    if (_ownsViewModel) {
      _viewModel.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CalculatorColors.background,
      appBar: const VitrumAppBar(),
      bottomNavigationBar: const VitrumBottomNavigationBar(currentIndex: 1),
      body: SafeArea(
        child: AnimatedBuilder(
          animation: _viewModel,
          builder: (context, _) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 14, 12, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 520),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Glass Calculator',
                        style: Theme.of(context).textTheme.headlineSmall
                            ?.copyWith(
                              color: CalculatorColors.textDark,
                              fontWeight: FontWeight.w800,
                              height: 1.1,
                              letterSpacing: 0,
                            ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Precise dimension and cost estimation for glass panels.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: CalculatorColors.textMuted,
                          height: 1.25,
                          letterSpacing: 0,
                        ),
                      ),
                      const SizedBox(height: 20),
                      ServiceTypeSelector(
                        value: _viewModel.serviceType,
                        onChanged: _viewModel.setServiceType,
                      ),
                      const SizedBox(height: 16),
                      IncludeSegments(
                        panelSelected: _viewModel.includePanel,
                        frameSelected: _viewModel.includeFrame,
                        onPanelPressed: _viewModel.toggleIncludePanel,
                        onFramePressed: _viewModel.toggleIncludeFrame,
                      ),
                      const SizedBox(height: 14),
                      CalculatorSpecificationsCard(
                        viewModel: _viewModel,
                        heightController: _heightController,
                        widthController: _widthController,
                        quantityController: _quantityController,
                        frameHeightController: _frameHeightController,
                        frameWidthController: _frameWidthController,
                        frameQuantityController: _frameQuantityController,
                      ),
                      if (_viewModel.isHomeInstallation) ...[
                        const SizedBox(height: 14),
                        InstallationDetailsCard(
                          viewModel: _viewModel,
                          addressController: _installationAddressController,
                        ),
                      ],
                      const SizedBox(height: 20),
                      EstimateCard(viewModel: _viewModel),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
