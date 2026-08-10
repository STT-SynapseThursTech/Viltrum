import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/view_model/calculator_view_model.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_card.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_estimate_row.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_form_fields.dart';

class InstallationDetailsCard extends StatelessWidget {
  const InstallationDetailsCard({
    super.key,
    required this.viewModel,
    required this.addressController,
  });

  final CalculatorViewModel viewModel;
  final TextEditingController addressController;

  @override
  Widget build(BuildContext context) {
    return CalculatorCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.home_repair_service_rounded,
                color: CalculatorColors.darkBlue,
                size: 18,
              ),
              SizedBox(width: 9),
              Expanded(
                child: Text(
                  'Instalacion a Domicilio',
                  style: TextStyle(
                    color: CalculatorColors.textDark,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(11, 10, 11, 10),
            decoration: BoxDecoration(
              color: CalculatorColors.estimateSoft,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              children: [
                CalculatorEstimateRow(
                  label: 'Producto',
                  value: viewModel.glassType,
                  compact: true,
                ),
                CalculatorEstimateRow(
                  label: 'Dimensiones',
                  value: '${viewModel.widthText} x ${viewModel.heightText} cm',
                  compact: true,
                ),
                CalculatorEstimateRow(
                  label: 'Cantidad',
                  value: viewModel.quantityText,
                  compact: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          CalculatorTextArea(
            label: 'Direccion de instalacion',
            controller: addressController,
            hintText: 'Av., calle, distrito o referencia',
            onChanged: viewModel.setInstallationAddress,
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: CalculatorColors.border),
          const SizedBox(height: 8),
          CalculatorEstimateRow(
            label: 'Precio base del producto',
            value: viewModel.installationBasePriceText,
          ),
          CalculatorEstimateRow(
            label: 'Distancia',
            value: viewModel.pendingText,
          ),
          CalculatorEstimateRow(
            label: 'Materiales',
            value: viewModel.pendingText,
          ),
          CalculatorEstimateRow(label: 'Riesgo', value: viewModel.pendingText),
          CalculatorEstimateRow(
            label: 'Otros costos',
            value: viewModel.pendingText,
          ),
        ],
      ),
    );
  }
}
