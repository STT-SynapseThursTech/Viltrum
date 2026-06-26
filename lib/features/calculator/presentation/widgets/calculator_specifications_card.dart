import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/view_model/calculator_view_model.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_card.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_form_fields.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_info_box.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_tabs.dart';

class CalculatorSpecificationsCard extends StatelessWidget {
  const CalculatorSpecificationsCard({
    super.key,
    required this.viewModel,
    required this.heightController,
    required this.widthController,
    required this.thicknessController,
    required this.quantityController,
    required this.perimeterController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController heightController;
  final TextEditingController widthController;
  final TextEditingController thicknessController;
  final TextEditingController quantityController;
  final TextEditingController perimeterController;

  @override
  Widget build(BuildContext context) {
    final selectedSection = viewModel.selectedSection;

    return CalculatorCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CalculatorTabs(
            selectedSection: selectedSection,
            onSectionSelected: viewModel.setSelectedSection,
          ),
          const SizedBox(height: 16),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 180),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: selectedSection == CalculatorQuoteSection.panel
                ? _PanelInputs(
                    key: const ValueKey('panel-inputs'),
                    viewModel: viewModel,
                    heightController: heightController,
                    widthController: widthController,
                    thicknessController: thicknessController,
                    quantityController: quantityController,
                  )
                : _FrameInputs(
                    key: const ValueKey('frame-inputs'),
                    viewModel: viewModel,
                    perimeterController: perimeterController,
                  ),
          ),
        ],
      ),
    );
  }
}

class _PanelInputs extends StatelessWidget {
  const _PanelInputs({
    super.key,
    required this.viewModel,
    required this.heightController,
    required this.widthController,
    required this.thicknessController,
    required this.quantityController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController heightController;
  final TextEditingController widthController;
  final TextEditingController thicknessController;
  final TextEditingController quantityController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalculatorDropdownField(
          label: 'Glass Type',
          value: viewModel.glassType,
          items: viewModel.glassTypes,
          onChanged: viewModel.setGlassType,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Height (mm)',
          controller: heightController,
          onChanged: viewModel.setHeight,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Width (mm)',
          controller: widthController,
          onChanged: viewModel.setWidth,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Thickness (mm)',
          controller: thicknessController,
          suffixText: 'mm',
          onChanged: viewModel.setThickness,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Quantity',
          controller: quantityController,
          textInputAction: TextInputAction.done,
          onChanged: viewModel.setQuantity,
        ),
        const SizedBox(height: 19),
        const CalculatorInfoBox(
          text:
              'Dimensions must be exact. Tolerance is ±1mm. Edging and drilling options will add to the final processing time.',
        ),
      ],
    );
  }
}

class _FrameInputs extends StatelessWidget {
  const _FrameInputs({
    super.key,
    required this.viewModel,
    required this.perimeterController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController perimeterController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalculatorDropdownField(
          label: 'Tipo de Material',
          value: viewModel.materialType,
          items: viewModel.materialTypes,
          onChanged: viewModel.setMaterialType,
        ),
        const SizedBox(height: 14),
        CalculatorDropdownField(
          label: 'Tipo de Perfil',
          value: viewModel.profileType,
          items: viewModel.profileTypes,
          onChanged: viewModel.setProfileType,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Perímetro Total (mm)',
          controller: perimeterController,
          hintText: 'e.g. 4000',
          onChanged: viewModel.setPerimeter,
        ),
        const SizedBox(height: 14),
        CalculatorDropdownField(
          label: 'Acabado / Color',
          value: viewModel.finishColor,
          items: viewModel.finishColors,
          onChanged: viewModel.setFinishColor,
        ),
      ],
    );
  }
}
