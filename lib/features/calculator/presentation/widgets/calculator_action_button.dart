import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class CalculatorActionButton extends StatelessWidget {
  const CalculatorActionButton.primary({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
  }) : isPrimary = true;

  const CalculatorActionButton.secondary({
    super.key,
    required this.label,
    required this.icon,
    this.onPressed,
  }) : isPrimary = false;

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isPrimary;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(5);
    final foregroundColor = isPrimary
        ? Colors.white
        : CalculatorColors.darkBlue;

    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              letterSpacing: 0,
            ),
          ),
        ),
      ],
    );

    if (isPrimary) {
      return SizedBox(
        width: double.infinity,
        height: 42,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: CalculatorColors.primaryRed,
            foregroundColor: foregroundColor,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: borderRadius),
          ),
          child: child,
        ),
      );
    }

    return SizedBox(
      width: double.infinity,
      height: 42,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: foregroundColor,
          side: const BorderSide(color: CalculatorColors.darkBlue),
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
        ),
        child: child,
      ),
    );
  }
}
