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
            child: const Row(
              children: [
                Icon(
                  Icons.receipt_long_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                SizedBox(width: 9),
                Text(
                  'Estimación',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0,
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
                  label: 'Área por unidad',
                  value: viewModel.areaPerUnitText,
                ),
                const Divider(height: 1, color: CalculatorColors.border),
                CalculatorEstimateRow(
                  label: viewModel.totalAreaLabel,
                  value: viewModel.totalAreaText,
                ),
                const Divider(height: 1, color: CalculatorColors.border),
                CalculatorEstimateRow(
                  label: 'Peso estimado',
                  value: viewModel.estimatedWeightText,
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
                        label: 'SUBTOTAL VIDRIO',
                        value: viewModel.glassSubtotalText,
                        compact: true,
                      ),
                      CalculatorEstimateRow(
                        label: 'SUBTOTAL MARCO',
                        value: viewModel.frameSubtotalText,
                        compact: true,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(12, 13, 12, 13),
                  decoration: BoxDecoration(
                    color: CalculatorColors.totalSoftRed,
                    borderRadius: BorderRadius.circular(5),
                    border: Border.all(color: CalculatorColors.totalBorderRed),
                  ),
                  child: Row(
                    children: [
                      const Expanded(
                        child: Text(
                          'Total final',
                          style: TextStyle(
                            color: CalculatorColors.primaryRed,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            viewModel.totalText,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: CalculatorColors.primaryRed,
                              fontSize: 31,
                              fontWeight: FontWeight.w800,
                              height: 1,
                              letterSpacing: 0,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            viewModel.taxText,
                            textAlign: TextAlign.right,
                            style: const TextStyle(
                              color: CalculatorColors.textMuted,
                              fontSize: 11,
                              letterSpacing: 0,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                CalculatorActionButton.primary(
                  label: 'Generar propuesta',
                  icon: Icons.add_shopping_cart_rounded,
                  onPressed: () {},
                ),
                const SizedBox(height: 8),
                CalculatorActionButton.secondary(
                  label: 'Guardar cotización',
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
