import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class CalculatorCheckboxLabel extends StatelessWidget {
  const CalculatorCheckboxLabel({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.icon,
    this.dense = false,
  });

  final String label;
  final bool value;
  final ValueChanged<bool?> onChanged;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    final textStyle = TextStyle(
      color: CalculatorColors.textDark,
      fontSize: dense ? 11 : 15,
      fontWeight: dense ? FontWeight.w500 : FontWeight.w700,
      letterSpacing: 0,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final hasBoundedWidth = constraints.hasBoundedWidth;
        final labelText = Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textStyle,
        );

        return InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: () => onChanged(!value),
          child: Row(
            mainAxisSize: hasBoundedWidth ? MainAxisSize.max : MainAxisSize.min,
            children: [
              SizedBox(
                width: dense ? 18 : 21,
                height: dense ? 18 : 21,
                child: Checkbox(
                  value: value,
                  onChanged: onChanged,
                  visualDensity: VisualDensity.compact,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: const BorderSide(color: CalculatorColors.border),
                  fillColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.selected)) {
                      return CalculatorColors.primaryRed;
                    }

                    return Colors.white;
                  }),
                  checkColor: Colors.white,
                ),
              ),
              if (icon != null) ...[
                const SizedBox(width: 6),
                Icon(
                  icon,
                  size: dense ? 13 : 16,
                  color: CalculatorColors.primaryRed,
                ),
              ],
              SizedBox(width: dense ? 4 : 7),
              if (hasBoundedWidth) Expanded(child: labelText) else labelText,
            ],
          ),
        );
      },
    );
  }
}
