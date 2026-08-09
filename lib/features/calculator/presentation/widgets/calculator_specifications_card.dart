import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/view_model/calculator_view_model.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_card.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_form_fields.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_info_box.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_tabs.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_visual_selector.dart';

class CalculatorSpecificationsCard extends StatelessWidget {
  const CalculatorSpecificationsCard({
    super.key,
    required this.viewModel,
    required this.heightController,
    required this.widthController,
    required this.quantityController,
    required this.frameHeightController,
    required this.frameWidthController,
    required this.frameQuantityController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController heightController;
  final TextEditingController widthController;
  final TextEditingController quantityController;
  final TextEditingController frameHeightController;
  final TextEditingController frameWidthController;
  final TextEditingController frameQuantityController;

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
                    quantityController: quantityController,
                  )
                : _FrameInputs(
                    key: const ValueKey('frame-inputs'),
                    viewModel: viewModel,
                    frameHeightController: frameHeightController,
                    frameWidthController: frameWidthController,
                    frameQuantityController: frameQuantityController,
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
    required this.quantityController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController heightController;
  final TextEditingController widthController;
  final TextEditingController quantityController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalculatorSelectionField(
          label: 'Tipo de vidrio',
          value: viewModel.glassType,
          onTap: () async {
            final selected = await showGlassOptionSelector(
              context: context,
              categories: viewModel.glassCategories,
              options: viewModel.glassOptions,
              selectedOption: viewModel.glassOption,
            );

            if (selected != null) {
              viewModel.setGlassOption(selected);
            }
          },
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Ancho (cm)',
          controller: widthController,
          onChanged: viewModel.setWidth,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Alto (cm)',
          controller: heightController,
          onChanged: viewModel.setHeight,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Cantidad',
          controller: quantityController,
          textInputAction: TextInputAction.done,
          onChanged: viewModel.setQuantity,
        ),
        const SizedBox(height: 19),
        const CalculatorInfoBox(
          text:
              'Las dimensiones deben ser exactas. El grosor se toma del tipo de vidrio seleccionado.',
        ),
      ],
    );
  }
}

class _FrameInputs extends StatelessWidget {
  const _FrameInputs({
    super.key,
    required this.viewModel,
    required this.frameHeightController,
    required this.frameWidthController,
    required this.frameQuantityController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController frameHeightController;
  final TextEditingController frameWidthController;
  final TextEditingController frameQuantityController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CalculatorSelectionField(
          label: 'Tipo de Material',
          value: viewModel.materialType,
          onTap: () async {
            final selected = await showFrameMaterialSelector(
              context: context,
              categories: viewModel.frameMaterialCategories,
              options: viewModel.frameMaterialOptions,
              selectedOption: viewModel.frameMaterialOption,
            );

            if (selected != null) {
              viewModel.setFrameMaterialOption(selected);
            }
          },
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
          label: 'Ancho (cm)',
          controller: frameWidthController,
          onChanged: viewModel.setFrameWidth,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Alto (cm)',
          controller: frameHeightController,
          onChanged: viewModel.setFrameHeight,
        ),
        const SizedBox(height: 14),
        CalculatorTextInput(
          label: 'Cantidad',
          controller: frameQuantityController,
          textInputAction: TextInputAction.done,
          onChanged: viewModel.setFrameQuantity,
        ),
      ],
    );
  }
}
