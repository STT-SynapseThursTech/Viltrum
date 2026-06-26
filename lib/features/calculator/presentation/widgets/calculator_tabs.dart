import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/view_model/calculator_view_model.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class CalculatorTabs extends StatelessWidget {
  const CalculatorTabs({
    super.key,
    required this.selectedSection,
    required this.onSectionSelected,
  });

  final CalculatorQuoteSection selectedSection;
  final ValueChanged<CalculatorQuoteSection> onSectionSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: CalculatorColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: _CalculatorTabItem(
              label: 'Panel (Vidrio)',
              selected: selectedSection == CalculatorQuoteSection.panel,
              onTap: () => onSectionSelected(CalculatorQuoteSection.panel),
            ),
          ),
          Expanded(
            child: _CalculatorTabItem(
              label: 'Marco (Aluminio/PVC)',
              selected: selectedSection == CalculatorQuoteSection.frame,
              onTap: () => onSectionSelected(CalculatorQuoteSection.frame),
            ),
          ),
        ],
      ),
    );
  }
}

class _CalculatorTabItem extends StatelessWidget {
  const _CalculatorTabItem({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            onTap: onTap,
            child: SizedBox(
              height: 40,
              child: Center(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected
                        ? CalculatorColors.primaryRed
                        : CalculatorColors.textDark,
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                    letterSpacing: 0,
                  ),
                ),
              ),
            ),
          ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            width: double.infinity,
            height: 2,
            color: selected ? CalculatorColors.primaryRed : Colors.transparent,
          ),
        ],
      ),
    );
  }
}
