import 'package:flutter/material.dart';
import 'package:viltrum/features/calculator/presentation/widgets/calculator_colors.dart';

class CalculatorTextInput extends StatelessWidget {
  const CalculatorTextInput({
    super.key,
    required this.label,
    required this.controller,
    this.onChanged,
    this.hintText,
    this.suffixText,
    this.textInputAction = TextInputAction.next,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final String? suffixText;
  final TextInputAction textInputAction;

  @override
  Widget build(BuildContext context) {
    return _CalculatorFieldShell(
      label: label,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        textInputAction: textInputAction,
        textAlign: TextAlign.right,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
          letterSpacing: 0,
        ),
        decoration: _fieldDecoration(
          hintText: hintText,
          suffixText: suffixText,
        ),
      ),
    );
  }
}

class CalculatorTextArea extends StatelessWidget {
  const CalculatorTextArea({
    super.key,
    required this.label,
    required this.controller,
    this.onChanged,
    this.hintText,
  });

  final String label;
  final TextEditingController controller;
  final ValueChanged<String>? onChanged;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return _CalculatorFieldShell(
      label: label,
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        keyboardType: TextInputType.streetAddress,
        textInputAction: TextInputAction.done,
        minLines: 2,
        maxLines: 3,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
          letterSpacing: 0,
        ),
        decoration: _fieldDecoration(hintText: hintText),
      ),
    );
  }
}

class CalculatorDropdownField extends StatelessWidget {
  const CalculatorDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return _CalculatorFieldShell(
      label: label,
      child: DropdownButtonFormField<String>(
        initialValue: value,
        items: items
            .map(
              (item) => DropdownMenuItem<String>(
                value: item,
                child: Text(item, overflow: TextOverflow.ellipsis),
              ),
            )
            .toList(),
        onChanged: onChanged,
        isExpanded: true,
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: CalculatorColors.textMuted,
          size: 20,
        ),
        dropdownColor: Colors.white,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 14,
          letterSpacing: 0,
        ),
        decoration: _fieldDecoration(),
      ),
    );
  }
}

class CalculatorSelectionField extends StatelessWidget {
  const CalculatorSelectionField({
    super.key,
    required this.label,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return _CalculatorFieldShell(
      label: label,
      child: Semantics(
        button: true,
        label: label,
        value: value,
        child: InkWell(
          borderRadius: BorderRadius.circular(6),
          onTap: onTap,
          child: InputDecorator(
            decoration: _fieldDecoration(),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 14,
                      letterSpacing: 0,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: CalculatorColors.textMuted,
                  size: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CalculatorFieldShell extends StatelessWidget {
  const _CalculatorFieldShell({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            color: CalculatorColors.textDark,
            fontSize: 10,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.7,
          ),
        ),
        const SizedBox(height: 6),
        ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 41),
          child: child,
        ),
      ],
    );
  }
}

InputDecoration _fieldDecoration({String? hintText, String? suffixText}) {
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    hintText: hintText,
    suffixText: suffixText,
    hintStyle: const TextStyle(
      color: Color(0xFF6B7280),
      fontSize: 14,
      letterSpacing: 0,
    ),
    suffixStyle: const TextStyle(
      color: Colors.black,
      fontSize: 14,
      letterSpacing: 0,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 11, vertical: 10),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: CalculatorColors.border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: CalculatorColors.darkBlue),
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(6),
      borderSide: const BorderSide(color: CalculatorColors.border),
    ),
  );
}
