import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../utils/unit_converter.dart';

class UnitConverterTab extends StatefulWidget {
  const UnitConverterTab({super.key});

  @override
  State<UnitConverterTab> createState() => _UnitConverterTabState();
}

class _UnitConverterTabState extends State<UnitConverterTab>
    with AutomaticKeepAliveClientMixin {
  final _formKey = GlobalKey<FormState>();
  final _valueController = TextEditingController(text: '1');

  UnitCategory _category = UnitCategory.temperature;
  late ConversionUnit _fromUnit;
  late ConversionUnit _toUnit;
  _ConversionResult? _result;

  // Keeps the typed value and result alive when switching tabs.
  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _fromUnit = _category.units[0];
    _toUnit = _category.units[1];
    _result = _computeResult();
  }

  @override
  void dispose() {
    _valueController.dispose();
    super.dispose();
  }

  String? _validateInput(String? raw) {
    final text = raw?.trim() ?? '';
    if (text.isEmpty) return 'Enter a value to convert';

    final value = double.tryParse(text);
    if (value == null || !value.isFinite) {
      return 'That is not a valid number';
    }

    if (_category != UnitCategory.temperature && value < 0) {
      return '${_category.label} cannot be negative';
    }

    if (_category == UnitCategory.temperature) {
      final celsius = _fromUnit.toBase(value);
      if (celsius < -273.15 - 1e-9) {
        return 'That is below absolute zero';
      }
    }

    return null;
  }

  _ConversionResult? _computeResult() {
    if (_validateInput(_valueController.text) != null) return null;

    final value = double.parse(_valueController.text.trim());
    return _ConversionResult(
      input: value,
      output: convertValue(
        category: _category,
        from: _fromUnit,
        to: _toUnit,
        value: value,
      ),
      from: _fromUnit,
      to: _toUnit,
    );
  }

  void _handleInputChanged(String _) {
    setState(() => _result = _computeResult());
  }

  void _handleConvertPressed() {
    FocusScope.of(context).unfocus();
    final isValid = _formKey.currentState?.validate() ?? false;
    setState(() => _result = isValid ? _computeResult() : null);
  }

  void _handleCategoryChanged(Set<UnitCategory> selection) {
    final next = selection.first;
    if (next == _category) return;

    setState(() {
      _category = next;
      _fromUnit = next.units.first;
      _toUnit = next.units[1];
      _result = null;
    });

    // Start fresh when switching category so old errors/values do not linger.
    _formKey.currentState?.reset();
    _valueController.clear();
  }

  void _handleFromChanged(ConversionUnit? unit) {
    if (unit == null) return;
    setState(() {
      _fromUnit = unit;
      _result = _computeResult();
    });
  }

  void _handleToChanged(ConversionUnit? unit) {
    if (unit == null) return;
    setState(() {
      _toUnit = unit;
      _result = _computeResult();
    });
  }

  void _swapUnits() {
    setState(() {
      final previousFrom = _fromUnit;
      _fromUnit = _toUnit;
      _toUnit = previousFrom;
      _result = _computeResult();
    });
  }

  Future<void> _copyResult(_ConversionResult result) async {
    final text = '${formatNumber(result.output)} ${result.to.symbol}';
    await Clipboard.setData(ClipboardData(text: text));
    if (!mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: const Text(
          'Result copied',
          style: TextStyle(
            color: AppTheme.surface,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: AppTheme.ink,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        elevation: 0,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    final colors = Theme.of(context).colorScheme;
    final labelStyle = TextStyle(
      color: colors.onSurface.withValues(alpha: 0.62),
      fontSize: 12.5,
      fontWeight: FontWeight.w700,
      letterSpacing: 0.1,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: AppTheme.apricotSoft,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.swap_horiz_rounded,
                      color: AppTheme.plum,
                      size: 21,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Convert anything',
                          style: TextStyle(
                            color: colors.onSurface,
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                            height: 1.1,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Pick a category and unit pair',
                          style: TextStyle(
                            color: AppTheme.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SegmentedButton<UnitCategory>(
                key: const Key('categorySelector'),
                segments: [
                  for (final category in UnitCategory.values)
                    ButtonSegment<UnitCategory>(
                      value: category,
                      label: Text(category.label),
                    ),
                ],
                selected: {_category},
                onSelectionChanged: _handleCategoryChanged,
                showSelectedIcon: false,
                style: ButtonStyle(
                  visualDensity: VisualDensity.compact,
                  padding: const WidgetStatePropertyAll(
                    EdgeInsets.symmetric(horizontal: 8, vertical: 14),
                  ),
                  shape: WidgetStatePropertyAll(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  side: WidgetStateProperty.resolveWith(
                    (states) => BorderSide(
                      color: states.contains(WidgetState.selected)
                          ? AppTheme.plum
                          : colors.outlineVariant,
                      width: 1.5,
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? AppTheme.plum
                        : colors.surface,
                  ),
                  foregroundColor: WidgetStateProperty.resolveWith(
                    (states) => states.contains(WidgetState.selected)
                        ? AppTheme.surface
                        : colors.onSurface,
                  ),
                  textStyle: const WidgetStatePropertyAll(
                    TextStyle(
                      fontFamily: 'Archivo',
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.1,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Value', style: labelStyle),
                    const SizedBox(height: 6),
                    TextFormField(
                      key: const Key('converterInput'),
                      controller: _valueController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      textInputAction: TextInputAction.done,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: _validateInput,
                      onChanged: _handleInputChanged,
                      onFieldSubmitted: (_) => _handleConvertPressed(),
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.4,
                      ),
                      decoration: AppTheme.fieldDecoration(
                        context,
                        hint: switch (_category) {
                          UnitCategory.temperature => 'e.g. 100',
                          UnitCategory.length => 'e.g. 12',
                          UnitCategory.weight => 'e.g. 5',
                        },
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: _UnitDropdown(
                            label: 'From',
                            value: _fromUnit,
                            units: _category.units,
                            onChanged: _handleFromChanged,
                            labelStyle: labelStyle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: AppTheme.apricot,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: AppTheme.apricot.withValues(alpha: 0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 6),
                              ),
                            ],
                          ),
                          child: IconButton(
                            key: const Key('swapUnits'),
                            padding: EdgeInsets.zero,
                            onPressed: _swapUnits,
                            tooltip: 'Swap units',
                            icon: const Icon(
                              Icons.swap_horiz_rounded,
                              color: AppTheme.ink,
                              size: 24,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _UnitDropdown(
                            label: 'To',
                            value: _toUnit,
                            units: _category.units,
                            onChanged: _handleToChanged,
                            labelStyle: labelStyle,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: 54,
                      child: FilledButton(
                        key: const Key('convertButton'),
                        onPressed: _handleConvertPressed,
                        style: FilledButton.styleFrom(
                          backgroundColor: AppTheme.plum,
                          foregroundColor: AppTheme.surface,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          textStyle: const TextStyle(
                            fontFamily: 'Archivo',
                            fontSize: 15.5,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.1,
                          ),
                        ),
                        child: const Text('Convert'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                child: _result == null
                    ? const _EmptyResultCard(key: ValueKey('emptyResult'))
                    : _ResultCard(
                        key: const ValueKey('conversionResult'),
                        result: _result!,
                        onCopy: () => _copyResult(_result!),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UnitDropdown extends StatelessWidget {
  const _UnitDropdown({
    required this.label,
    required this.value,
    required this.units,
    required this.onChanged,
    required this.labelStyle,
  });

  final String label;
  final ConversionUnit value;
  final List<ConversionUnit> units;
  final ValueChanged<ConversionUnit?> onChanged;
  final TextStyle labelStyle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        // On narrow phones there is only room for the unit symbol in the
        // closed dropdown, so the full name lives in the menu.
        final showName = constraints.maxWidth >= 170;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(label, style: labelStyle),
            const SizedBox(height: 6),
            Container(
              height: 52,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: colors.surface,
                borderRadius: BorderRadius.circular(AppTheme.inputRadius),
                border: Border.all(color: colors.outlineVariant, width: 1.5),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<ConversionUnit>(
                  value: value,
                  isExpanded: true,
                  isDense: true,
                  borderRadius: BorderRadius.circular(AppTheme.inputRadius),
                  dropdownColor: colors.surface,
                  icon: const Icon(
                    Icons.expand_more_rounded,
                    color: AppTheme.muted,
                  ),
                  items: [
                    for (final unit in units)
                      DropdownMenuItem<ConversionUnit>(
                        value: unit,
                        child: Text(
                          '${unit.name} (${unit.symbol})',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontFamily: 'Archivo',
                            color: AppTheme.ink,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                  ],
                  selectedItemBuilder: (context) => [
                    for (final unit in units)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          showName ? unit.name : unit.symbol,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: colors.onSurface,
                            fontSize: showName ? 16 : 20,
                            fontWeight: FontWeight.w900,
                            letterSpacing: showName ? -0.2 : -0.4,
                          ),
                        ),
                      ),
                  ],
                  onChanged: onChanged,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ConversionResult {
  const _ConversionResult({
    required this.input,
    required this.output,
    required this.from,
    required this.to,
  });

  final double input;
  final double output;
  final ConversionUnit from;
  final ConversionUnit to;
}

class _EmptyResultCard extends StatelessWidget {
  const _EmptyResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: AppTheme.apricotSoft,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.hourglass_empty_rounded,
              size: 18,
              color: AppTheme.plum,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Waiting for a number',
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Enter a value above and press Convert. Valid numbers also '
                  'update as you type.',
                  style: TextStyle(
                    color: colors.onSurface.withValues(alpha: 0.62),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w500,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({super.key, required this.result, required this.onCopy});

  final _ConversionResult result;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final outputText = '${formatNumber(result.output)} ${result.to.symbol}';

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: AppTheme.brandGradient,
        borderRadius: BorderRadius.circular(AppTheme.cardRadius),
        boxShadow: [
          BoxShadow(
            color: AppTheme.plum.withValues(alpha: 0.28),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: AppTheme.apricot,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Result',
                  style: TextStyle(
                    color: AppTheme.surface.withValues(alpha: 0.86),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: AppTheme.surface.withValues(alpha: 0.14),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.surface.withValues(alpha: 0.26),
                  ),
                ),
                child: IconButton(
                  onPressed: onCopy,
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints.tightFor(
                    width: 36,
                    height: 36,
                  ),
                  tooltip: 'Copy result',
                  style: IconButton.styleFrom(
                    shape: const CircleBorder(),
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  icon: const Icon(
                    Icons.copy_rounded,
                    size: 16,
                    color: AppTheme.surface,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Semantics(
            liveRegion: true,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                outputText,
                style: const TextStyle(
                  color: AppTheme.surface,
                  fontSize: 56,
                  fontWeight: FontWeight.w900,
                  height: 0.95,
                  letterSpacing: -2.0,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Container(height: 1, color: AppTheme.surface.withValues(alpha: 0.18)),
          const SizedBox(height: 12),
          Text(
            '${formatNumber(result.input)} ${result.from.symbol}'
            '  →  $outputText',
            style: TextStyle(
              color: AppTheme.surface.withValues(alpha: 0.95),
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${result.from.name} to ${result.to.name}',
            style: TextStyle(
              color: AppTheme.surface.withValues(alpha: 0.7),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
