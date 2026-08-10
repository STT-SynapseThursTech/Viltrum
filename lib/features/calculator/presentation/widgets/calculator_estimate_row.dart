import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class CalculatorEstimateRow extends StatelessWidget {
  const CalculatorEstimateRow({
    super.key,
    required this.label,
    required this.value,
    this.emphasized = false,
    this.compact = false,
  });

  final String label;
  final String value;
  final bool emphasized;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: compact ? 5 : 11),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: compact
                    ? CalculatorColors.textDark
                    : CalculatorColors.textMuted,
                fontSize: compact ? 10 : 13,
                fontWeight: emphasized ? FontWeight.w700 : FontWeight.w400,
                letterSpacing: compact ? 0.9 : 0,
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
                color: CalculatorColors.textDark,
                fontSize: compact ? 16 : 16,
                fontWeight: emphasized ? FontWeight.w800 : FontWeight.w700,
                letterSpacing: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
