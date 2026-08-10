import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/domain/entities/calculator_selection_options.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

Future<GlassOption?> showGlassOptionSelector({
  required BuildContext context,
  required List<GlassCategory> categories,
  required List<GlassOption> options,
  required GlassOption selectedOption,
}) {
  return showModalBottomSheet<GlassOption>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => _GlassSelectorSheet(
      categories: categories,
      options: options,
      selectedOption: selectedOption,
    ),
  );
}

Future<FrameMaterialOption?> showFrameMaterialSelector({
  required BuildContext context,
  required List<FrameMaterialCategory> categories,
  required List<FrameMaterialOption> options,
  required FrameMaterialOption selectedOption,
}) {
  return showModalBottomSheet<FrameMaterialOption>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => _FrameMaterialSelectorSheet(
      categories: categories,
      options: options,
      selectedOption: selectedOption,
    ),
  );
}

class _GlassSelectorSheet extends StatefulWidget {
  const _GlassSelectorSheet({
    required this.categories,
    required this.options,
    required this.selectedOption,
  });

  final List<GlassCategory> categories;
  final List<GlassOption> options;
  final GlassOption selectedOption;

  @override
  State<_GlassSelectorSheet> createState() => _GlassSelectorSheetState();
}

class _GlassSelectorSheetState extends State<_GlassSelectorSheet> {
  GlassFamily? _family;
  double? _mirrorThickness;

  @override
  Widget build(BuildContext context) {
    final title = switch ((_family, _mirrorThickness)) {
      (null, _) => 'Tipo de vidrio',
      (GlassFamily.mirror, double thickness) =>
        'Espejo ${_format(thickness)} mm',
      (GlassFamily.frame, _) => 'Marco',
      (GlassFamily.glass, _) => 'Vidrio',
      (GlassFamily.mirror, _) => 'Espejo',
    };

    return _SelectorSheet(
      title: title,
      canGoBack: _family != null,
      onBack: _goBack,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    if (_family == null) {
      return _OptionGrid(
        key: const ValueKey('glass-categories'),
        children: [
          for (final category in widget.categories)
            _SelectorTile(
              icon: _iconForFamily(category.family),
              label: category.label,
              selected: category.family == widget.selectedOption.family,
              onTap: () => setState(() => _family = category.family),
            ),
        ],
      );
    }

    if (_family == GlassFamily.mirror && _mirrorThickness == null) {
      return _OptionGrid(
        key: const ValueKey('mirror-thicknesses'),
        children: [
          _SelectorTile(
            icon: Icons.looks_two_rounded,
            label: '2 mm',
            selected: widget.selectedOption.id == 'mirror-2',
            onTap: () => _selectGlass('mirror-2'),
          ),
          _SelectorTile(
            icon: Icons.looks_3_rounded,
            label: '3 mm',
            selected: widget.selectedOption.id == 'mirror-3',
            onTap: () => _selectGlass('mirror-3'),
          ),
          _SelectorTile(
            icon: Icons.filter_4_rounded,
            label: '4 mm',
            selected:
                widget.selectedOption.family == GlassFamily.mirror &&
                widget.selectedOption.thicknessMm == 4,
            onTap: () => setState(() => _mirrorThickness = 4),
          ),
          _SelectorTile(
            icon: Icons.filter_6_rounded,
            label: '6 mm',
            selected:
                widget.selectedOption.family == GlassFamily.mirror &&
                widget.selectedOption.thicknessMm == 6,
            onTap: () => setState(() => _mirrorThickness = 6),
          ),
        ],
      );
    }

    final visibleOptions = widget.options.where((option) {
      if (option.family != _family) {
        return false;
      }

      if (_family == GlassFamily.mirror && _mirrorThickness != null) {
        return option.thicknessMm == _mirrorThickness;
      }

      return true;
    }).toList();

    return _OptionGrid(
      key: ValueKey('glass-options-${_family?.name}-$_mirrorThickness'),
      children: [
        for (final option in visibleOptions)
          _SelectorTile(
            icon: _iconForGlass(option),
            label: _shortGlassLabel(option),
            subtitle: _glassSubtitle(option),
            selected: option.id == widget.selectedOption.id,
            onTap: () => Navigator.of(context).pop(option),
          ),
      ],
    );
  }

  void _selectGlass(String id) {
    Navigator.of(
      context,
    ).pop(widget.options.firstWhere((option) => option.id == id));
  }

  void _goBack() {
    if (_mirrorThickness != null) {
      setState(() => _mirrorThickness = null);
      return;
    }

    setState(() => _family = null);
  }

  IconData _iconForGlass(GlassOption option) {
    return _iconForFamily(option.family);
  }

  String _shortGlassLabel(GlassOption option) {
    if (option.family == GlassFamily.frame) {
      return option.finish == 'normal' ? '2 mm Normal' : '2 mm Mate / Difuso';
    }

    if (option.family == GlassFamily.glass) {
      return option.label.replaceFirst('Vidrio ', '');
    }

    if (_mirrorThickness != null) {
      return option.finish == 'llano' ? 'Llano' : 'Biselado';
    }

    return option.label.replaceFirst('Espejo ', '');
  }

  String _glassSubtitle(GlassOption option) {
    final price = option.pricePerSquareFoot;
    if (price == null) {
      return 'Precio no configurado';
    }

    return 'S/ ${price.toStringAsFixed(2)} por pie2';
  }
}

class _FrameMaterialSelectorSheet extends StatefulWidget {
  const _FrameMaterialSelectorSheet({
    required this.categories,
    required this.options,
    required this.selectedOption,
  });

  final List<FrameMaterialCategory> categories;
  final List<FrameMaterialOption> options;
  final FrameMaterialOption selectedOption;

  @override
  State<_FrameMaterialSelectorSheet> createState() =>
      _FrameMaterialSelectorSheetState();
}

class _FrameMaterialSelectorSheetState
    extends State<_FrameMaterialSelectorSheet> {
  FrameMaterialOrigin? _origin;

  @override
  Widget build(BuildContext context) {
    return _SelectorSheet(
      title: _origin == null ? 'Tipo de material' : 'Nacional',
      canGoBack: _origin != null,
      onBack: () => setState(() => _origin = null),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 180),
        child: _origin == null ? _buildCategories() : _buildOptions(),
      ),
    );
  }

  Widget _buildCategories() {
    return _OptionGrid(
      key: const ValueKey('frame-categories'),
      children: [
        for (final category in widget.categories)
          _SelectorTile(
            icon: Icons.flag_rounded,
            label: category.label,
            selected: category.origin == widget.selectedOption.origin,
            onTap: () => setState(() => _origin = category.origin),
          ),
      ],
    );
  }

  Widget _buildOptions() {
    final visibleOptions = widget.options
        .where((option) => option.origin == _origin)
        .toList();

    return _OptionGrid(
      key: const ValueKey('frame-options'),
      children: [
        for (final option in visibleOptions)
          _SelectorTile(
            icon: Icons.straighten_rounded,
            label: option.label.replaceFirst('Marco Nacional ', ''),
            subtitle: option.label,
            selected: option.id == widget.selectedOption.id,
            onTap: () => Navigator.of(context).pop(option),
          ),
      ],
    );
  }
}

class _SelectorSheet extends StatelessWidget {
  const _SelectorSheet({
    required this.title,
    required this.child,
    required this.canGoBack,
    required this.onBack,
  });

  final String title;
  final Widget child;
  final bool canGoBack;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(10, 0, 10, 10 + bottomInset),
        child: Container(
          width: double.infinity,
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.82,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: CalculatorColors.border),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26000000),
                blurRadius: 24,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 6),
                child: Row(
                  children: [
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: canGoBack
                          ? IconButton(
                              tooltip: 'Volver',
                              onPressed: onBack,
                              icon: const Icon(Icons.arrow_back_rounded),
                              color: CalculatorColors.textDark,
                            )
                          : null,
                    ),
                    Expanded(
                      child: Text(
                        title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: CalculatorColors.textDark,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: IconButton(
                        tooltip: 'Cerrar',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                        color: CalculatorColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(14, 8, 14, 16),
                  child: child,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OptionGrid extends StatelessWidget {
  const _OptionGrid({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 420;
        return Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final child in children)
              SizedBox(
                width: wide
                    ? (constraints.maxWidth - 10) / 2
                    : constraints.maxWidth,
                child: child,
              ),
          ],
        );
      },
    );
  }
}

class _SelectorTile extends StatelessWidget {
  const _SelectorTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final String label;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? CalculatorColors.primaryRed
        : CalculatorColors.textDark;

    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOut,
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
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
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: selected
                      ? CalculatorColors.primaryRed
                      : CalculatorColors.softBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  selected ? Icons.check_circle_rounded : icon,
                  size: 19,
                  color: selected ? Colors.white : CalculatorColors.darkBlue,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: color,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      Text(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: CalculatorColors.textMuted,
                          fontSize: 11,
                          letterSpacing: 0,
                        ),
                      ),
                    ],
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

IconData _iconForFamily(GlassFamily family) {
  return switch (family) {
    GlassFamily.frame => Icons.window_rounded,
    GlassFamily.glass => Icons.crop_portrait_rounded,
    GlassFamily.mirror => Icons.auto_awesome_rounded,
  };
}

String _format(double value) {
  if (value == value.roundToDouble()) {
    return value.toStringAsFixed(0);
  }

  return value.toString();
}
