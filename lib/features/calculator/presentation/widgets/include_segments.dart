import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class IncludeSegments extends StatelessWidget {
  const IncludeSegments({
    super.key,
    required this.panelSelected,
    required this.frameSelected,
    required this.onPanelPressed,
    required this.onFramePressed,
  });

  final bool panelSelected;
  final bool frameSelected;
  final VoidCallback onPanelPressed;
  final VoidCallback onFramePressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: CalculatorColors.border),
        boxShadow: [
          if (panelSelected || frameSelected)
            const BoxShadow(
              color: Color(0x22D32F2F),
              blurRadius: 18,
              offset: Offset(0, 8),
            ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _IncludeSegment(
              label: 'Panel',
              selected: panelSelected,
              onPressed: onPanelPressed,
              radius: const BorderRadius.horizontal(
                left: Radius.circular(999),
                right: Radius.circular(18),
              ),
            ),
          ),
          Container(width: 1, height: 26, color: CalculatorColors.border),
          Expanded(
            child: _IncludeSegment(
              label: 'Marco',
              selected: frameSelected,
              onPressed: onFramePressed,
              radius: const BorderRadius.horizontal(
                left: Radius.circular(18),
                right: Radius.circular(999),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IncludeSegment extends StatelessWidget {
  const _IncludeSegment({
    required this.label,
    required this.selected,
    required this.onPressed,
    required this.radius,
  });

  final String label;
  final bool selected;
  final VoidCallback onPressed;
  final BorderRadius radius;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: InkWell(
          borderRadius: radius,
          onTap: onPressed,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOut,
            height: 42,
            decoration: BoxDecoration(
              color: selected ? CalculatorColors.primaryRed : Colors.white,
              borderRadius: radius,
              boxShadow: selected
                  ? const [
                      BoxShadow(
                        color: Color(0x44D32F2F),
                        blurRadius: 14,
                        offset: Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 140),
                  child: selected
                      ? const Icon(
                          Icons.check_circle_rounded,
                          key: ValueKey('active'),
                          size: 17,
                          color: Colors.white,
                        )
                      : const SizedBox(
                          key: ValueKey('inactive'),
                          width: 17,
                          height: 17,
                        ),
                ),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : CalculatorColors.textDark,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
