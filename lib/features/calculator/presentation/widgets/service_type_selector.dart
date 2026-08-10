import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/domain/entities/calculator_service_type.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class ServiceTypeSelector extends StatelessWidget {
  const ServiceTypeSelector({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final CalculatorServiceType value;
  final ValueChanged<CalculatorServiceType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Que tipo de servicio necesitas?',
          style: TextStyle(
            color: CalculatorColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w800,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 9),
        LayoutBuilder(
          builder: (context, constraints) {
            final horizontal = constraints.maxWidth >= 430;
            final saleOnlyTile = _ServiceTypeTile(
              icon: Icons.storefront_rounded,
              title: 'Solo Venta',
              subtitle: 'Recojo en tienda',
              selected: value == CalculatorServiceType.saleOnly,
              onTap: () => onChanged(CalculatorServiceType.saleOnly),
            );
            final installationTile = _ServiceTypeTile(
              icon: Icons.home_repair_service_rounded,
              title: 'Instalacion a Domicilio',
              subtitle: 'Cotizacion con instalacion',
              selected: value == CalculatorServiceType.homeInstallation,
              onTap: () => onChanged(CalculatorServiceType.homeInstallation),
            );

            if (horizontal) {
              return Row(
                children: [
                  Expanded(child: saleOnlyTile),
                  const SizedBox(width: 10),
                  Expanded(child: installationTile),
                ],
              );
            }

            return Column(
              children: [
                saleOnlyTile,
                const SizedBox(height: 10),
                installationTile,
              ],
            );
          },
        ),
      ],
    );
  }
}

class _ServiceTypeTile extends StatelessWidget {
  const _ServiceTypeTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          constraints: const BoxConstraints(minHeight: 68),
          padding: const EdgeInsets.fromLTRB(12, 11, 12, 11),
          decoration: BoxDecoration(
            color: selected ? CalculatorColors.totalSoftRed : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected
                  ? CalculatorColors.primaryRed
                  : CalculatorColors.border,
            ),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.check_circle_rounded : icon,
                size: 21,
                color: selected
                    ? CalculatorColors.primaryRed
                    : CalculatorColors.darkBlue,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: selected
                            ? CalculatorColors.primaryRed
                            : CalculatorColors.textDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: CalculatorColors.textMuted,
                        fontSize: 11,
                        letterSpacing: 0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
