import 'package:flutter/material.dart';

class VitrumBottomNavigationBar extends StatelessWidget {
  const VitrumBottomNavigationBar({
    super.key,
    required this.currentIndex,
    this.onDestinationSelected,
  });

  final int currentIndex;
  final ValueChanged<int>? onDestinationSelected;

  static const _borderColor = Color(0xFFE5E7EB);
  static const _activeColor = Color(0xFFB7C0FF);
  static const _activeTextColor = Color(0xFF26358C);
  static const _inactiveTextColor = Color(0xFF1F2937);

  static const _items = [
    _VitrumNavDestination(icon: Icons.home_outlined, label: 'Home'),
    _VitrumNavDestination(icon: Icons.calculate_outlined, label: 'Calculator'),
    _VitrumNavDestination(
      icon: Icons.calendar_month_outlined,
      label: 'Calendar',
    ),
    _VitrumNavDestination(icon: Icons.verified_outlined, label: 'Certificates'),
    _VitrumNavDestination(icon: Icons.inventory_2_outlined, label: 'Stock'),
    _VitrumNavDestination(icon: Icons.person_outline_rounded, label: 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: _borderColor)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 7, 6, 8),
          child: Row(
            children: [
              for (var index = 0; index < _items.length; index++)
                Expanded(
                  child: _VitrumNavigationItem(
                    destination: _items[index],
                    selected: index == currentIndex,
                    onTap: () => onDestinationSelected?.call(index),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VitrumNavDestination {
  const _VitrumNavDestination({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

class _VitrumNavigationItem extends StatelessWidget {
  const _VitrumNavigationItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final _VitrumNavDestination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      label: destination.label,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 1),
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 160),
            curve: Curves.easeOut,
            constraints: const BoxConstraints(minHeight: 52),
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
            decoration: selected
                ? BoxDecoration(
                    color: VitrumBottomNavigationBar._activeColor,
                    borderRadius: BorderRadius.circular(24),
                  )
                : null,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  destination.icon,
                  size: 19,
                  color: selected
                      ? VitrumBottomNavigationBar._activeTextColor
                      : VitrumBottomNavigationBar._inactiveTextColor,
                ),
                const SizedBox(height: 4),
                Text(
                  destination.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected
                        ? VitrumBottomNavigationBar._activeTextColor
                        : VitrumBottomNavigationBar._inactiveTextColor,
                    fontSize: selected ? 9.5 : 9,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                    letterSpacing: 0,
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
