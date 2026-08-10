import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/view_model/calculator_view_model.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_action_button.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_estimate_row.dart';

class EstimateCard extends StatelessWidget {
  const EstimateCard({super.key, required this.viewModel});

  final CalculatorViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: CalculatorColors.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: const BoxDecoration(
              color: CalculatorColors.darkBlue,
              borderRadius: BorderRadius.vertical(top: Radius.circular(7)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.receipt_long_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    viewModel.isSaleOnly
                        ? 'Estimacion Solo Venta'
                        : 'Estimacion Instalacion',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(13),
            child: Column(
              children: [
                CalculatorEstimateRow(
                  label: 'Pies2 por unidad',
                  value: viewModel.squareFeetPerUnitText,
                ),
                const Divider(height: 1, color: CalculatorColors.border),
                CalculatorEstimateRow(
                  label: viewModel.totalAreaLabel,
                  value: viewModel.totalSquareFeetText,
                ),
                const Divider(height: 1, color: CalculatorColors.border),
                CalculatorEstimateRow(
                  label: 'Precio por pie2',
                  value: viewModel.pricePerSquareFootText,
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.fromLTRB(7, 8, 7, 8),
                  decoration: BoxDecoration(
                    color: CalculatorColors.estimateSoft,
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: Column(
                    children: [
                      CalculatorEstimateRow(
                        label: 'PRECIO BASE PRODUCTO',
                        value: viewModel.saleOnlyTotalText,
                        compact: true,
                      ),
                      if (viewModel.isHomeInstallation)
                        CalculatorEstimateRow(
                          label: 'PRECIO FINAL INSTALACION',
                          value: viewModel.installationFinalPriceText,
                          compact: true,
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _TotalPanel(viewModel: viewModel),
                const SizedBox(height: 26),
                CalculatorActionButton.primary(
                  label: 'Generar propuesta',
                  icon: Icons.add_shopping_cart_rounded,
                  onPressed: () {},
                ),
                const SizedBox(height: 8),
                CalculatorActionButton.secondary(
                  label: 'Guardar cotizacion',
                  icon: Icons.save_outlined,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TotalPanel extends StatelessWidget {
  const _TotalPanel({required this.viewModel});

  final CalculatorViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    final value = viewModel.isSaleOnly
        ? viewModel.saleOnlyTotalText
        : viewModel.installationFinalPriceText;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 13, 12, 13),
      decoration: BoxDecoration(
        color: CalculatorColors.totalSoftRed,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: CalculatorColors.totalBorderRed),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              viewModel.isSaleOnly
                  ? 'Precio final'
                  : 'Precio final de instalacion',
              style: const TextStyle(
                color: CalculatorColors.primaryRed,
                fontSize: 15,
                fontWeight: FontWeight.w800,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: CalculatorColors.primaryRed,
                fontSize: viewModel.isSaleOnly ? 31 : 18,
                fontWeight: FontWeight.w800,
                height: 1.1,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
