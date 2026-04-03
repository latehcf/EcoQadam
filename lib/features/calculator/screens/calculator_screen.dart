import 'package:flutter/material.dart';
import '../../../core/theme/colors.dart';
import '../../../core/constants/app_constants.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  int _selectedTab = 0;

  // Transport
  String _transportType = 'private';
  String _vehicleType = 'petrol';
  double _monthlyDistance = 0;
  String _flightFrequency = 'never';

  // Energy
  double _electricityBill = 0;
  String _heatingType = 'gas';
  double _heatingUsage = 0;

  // Waste
  double _wasteKgPerWeek = 5;
  double _recyclePercent = 30;

  // Water
  double _showerMinutes = 8;
  int _showersPerDay = 1;
  bool _hasLowFlow = false;

  // Food
  String _dietType = 'mixed';
  double _localFoodPercent = 30;

  // History
  final List<_CalcHistoryEntry> _history = [];
  double _todayTotal = 0;

  static const _tabs = [
    (Icons.directions_car_outlined, 'Transport'),
    (Icons.bolt_outlined, 'Energy'),
    (Icons.delete_outline, 'Waste'),
    (Icons.water_drop_outlined, 'Water'),
    (Icons.restaurant_outlined, 'Food'),
  ];

  double _calculateTransport() {
    double co2 = 0;
    final distanceFactor = switch (_vehicleType) {
      'petrol' => 0.21,
      'diesel' => 0.17,
      'hybrid' => 0.11,
      'electric' => 0.05,
      _ => 0.21,
    };
    if (_transportType == 'private') {
      co2 += _monthlyDistance * distanceFactor;
    } else {
      co2 += _monthlyDistance * 0.06;
    }
    co2 += switch (_flightFrequency) {
      'rarely' => 50.0,
      'monthly' => 150.0,
      'weekly' => 600.0,
      _ => 0.0,
    };
    return co2;
  }

  double _calculateEnergy() {
    double co2 = _electricityBill * 0.5;
    co2 += switch (_heatingType) {
      'gas' => _heatingUsage * 2.0,
      'electric' => _heatingUsage * 1.5,
      'wood' => _heatingUsage * 1.8,
      _ => 0.0,
    };
    return co2;
  }

  double _calculateWaste() {
    final recycleReduction = _recyclePercent / 100 * 0.5;
    return _wasteKgPerWeek * 4 * 0.5 * (1 - recycleReduction);
  }

  double _calculateWater() {
    final litersPerShower = _showerMinutes * (_hasLowFlow ? 6 : 10);
    final monthlyLiters = litersPerShower * _showersPerDay * 30;
    return monthlyLiters * 0.001;
  }

  double _calculateFood() {
    final dietBase = switch (_dietType) {
      'vegan' => 50.0,
      'vegetarian' => 80.0,
      'mixed' => 150.0,
      'meat_heavy' => 250.0,
      _ => 150.0,
    };
    final localReduction = _localFoodPercent / 100 * 0.2;
    return dietBase * (1 - localReduction);
  }

  double get _currentTabCO2 => switch (_selectedTab) {
        0 => _calculateTransport(),
        1 => _calculateEnergy(),
        2 => _calculateWaste(),
        3 => _calculateWater(),
        4 => _calculateFood(),
        _ => 0,
      };

  void _saveCalculation() {
    final co2 = _currentTabCO2;
    final category = _tabs[_selectedTab].$2;
    setState(() {
      _history.insert(
        0,
        _CalcHistoryEntry(
          date: DateTime.now(),
          category: category,
          co2kg: co2,
        ),
      );
      _todayTotal = _history
          .where((e) =>
              e.date.day == DateTime.now().day &&
              e.date.month == DateTime.now().month)
          .fold(0.0, (sum, e) => sum + e.co2kg);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$category: ${co2.toStringAsFixed(1)} kg CO\u2082 saved',
        ),
        backgroundColor: AppColors.primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Carbon Calculator'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Today's total
            _TodayCard(total: _todayTotal),
            const SizedBox(height: 20),

            // Category tabs
            _CategoryTabs(
              tabs: _tabs,
              selected: _selectedTab,
              onChanged: (i) => setState(() => _selectedTab = i),
            ),
            const SizedBox(height: 20),

            // Form card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _tabs[_selectedTab].$2,
                    style: theme.textTheme.titleLarge,
                  ),
                  const SizedBox(height: 20),
                  _buildCurrentForm(theme),
                  const SizedBox(height: 24),

                  // CO2 preview
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.primaryLighter.withValues(alpha: 0.3),
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusMd),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.eco, color: AppColors.primary, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          '${_currentTabCO2.toStringAsFixed(1)} kg CO\u2082 / month',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Save button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveCalculation,
                      child: const Text('Save'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tip
            _TipCard(tabIndex: _selectedTab),
            const SizedBox(height: 20),

            // History
            if (_history.isNotEmpty) ...[
              Row(
                children: [
                  const Text('📊', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Text('History', style: theme.textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: 12),
              ..._history.take(10).map((e) => _HistoryRow(entry: e)),
            ],
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentForm(ThemeData theme) {
    return switch (_selectedTab) {
      0 => _buildTransportForm(theme),
      1 => _buildEnergyForm(theme),
      2 => _buildWasteForm(theme),
      3 => _buildWaterForm(theme),
      4 => _buildFoodForm(theme),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _buildTransportForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DropdownField(
          label: 'Transport type',
          value: _transportType,
          items: const {'private': 'Private car', 'public': 'Public transport'},
          onChanged: (v) => setState(() => _transportType = v),
        ),
        const SizedBox(height: 16),
        if (_transportType == 'private') ...[
          _DropdownField(
            label: 'Vehicle type',
            value: _vehicleType,
            items: const {
              'petrol': 'Petrol',
              'diesel': 'Diesel',
              'hybrid': 'Hybrid',
              'electric': 'Electric',
            },
            onChanged: (v) => setState(() => _vehicleType = v),
          ),
          const SizedBox(height: 16),
        ],
        _SliderField(
          label: 'Monthly distance (km)',
          value: _monthlyDistance,
          min: 0,
          max: 5000,
          divisions: 100,
          suffix: 'km',
          onChanged: (v) => setState(() => _monthlyDistance = v),
        ),
        const SizedBox(height: 16),
        _DropdownField(
          label: 'How often do you fly?',
          value: _flightFrequency,
          items: const {
            'never': 'Never',
            'rarely': 'Rarely (1-2/year)',
            'monthly': 'Monthly',
            'weekly': 'Weekly',
          },
          onChanged: (v) => setState(() => _flightFrequency = v),
        ),
      ],
    );
  }

  Widget _buildEnergyForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SliderField(
          label: 'Monthly electricity bill (\$)',
          value: _electricityBill,
          min: 0,
          max: 500,
          divisions: 100,
          suffix: '\$',
          onChanged: (v) => setState(() => _electricityBill = v),
        ),
        const SizedBox(height: 16),
        _DropdownField(
          label: 'Heating type',
          value: _heatingType,
          items: const {
            'gas': 'Natural gas',
            'electric': 'Electric',
            'wood': 'Wood/pellets',
          },
          onChanged: (v) => setState(() => _heatingType = v),
        ),
        const SizedBox(height: 16),
        _SliderField(
          label: 'Heating usage (hours/day)',
          value: _heatingUsage,
          min: 0,
          max: 24,
          divisions: 24,
          suffix: 'h',
          onChanged: (v) => setState(() => _heatingUsage = v),
        ),
      ],
    );
  }

  Widget _buildWasteForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SliderField(
          label: 'Waste per week (kg)',
          value: _wasteKgPerWeek,
          min: 0,
          max: 30,
          divisions: 30,
          suffix: 'kg',
          onChanged: (v) => setState(() => _wasteKgPerWeek = v),
        ),
        const SizedBox(height: 16),
        _SliderField(
          label: 'Recycling (%)',
          value: _recyclePercent,
          min: 0,
          max: 100,
          divisions: 20,
          suffix: '%',
          onChanged: (v) => setState(() => _recyclePercent = v),
        ),
      ],
    );
  }

  Widget _buildWaterForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SliderField(
          label: 'Shower duration (min)',
          value: _showerMinutes,
          min: 1,
          max: 30,
          divisions: 29,
          suffix: 'min',
          onChanged: (v) => setState(() => _showerMinutes = v),
        ),
        const SizedBox(height: 16),
        _DropdownField(
          label: 'Showers per day',
          value: _showersPerDay.toString(),
          items: const {'1': '1', '2': '2', '3': '3'},
          onChanged: (v) => setState(() => _showersPerDay = int.parse(v)),
        ),
        const SizedBox(height: 16),
        SwitchListTile(
          title: Text('Low-flow showerhead', style: theme.textTheme.bodyLarge),
          value: _hasLowFlow,
          onChanged: (v) => setState(() => _hasLowFlow = v),
          activeThumbColor: AppColors.primary,
          contentPadding: EdgeInsets.zero,
        ),
      ],
    );
  }

  Widget _buildFoodForm(ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DropdownField(
          label: 'Diet type',
          value: _dietType,
          items: const {
            'vegan': 'Vegan',
            'vegetarian': 'Vegetarian',
            'mixed': 'Mixed',
            'meat_heavy': 'Meat-heavy',
          },
          onChanged: (v) => setState(() => _dietType = v),
        ),
        const SizedBox(height: 16),
        _SliderField(
          label: 'Local food (%)',
          value: _localFoodPercent,
          min: 0,
          max: 100,
          divisions: 20,
          suffix: '%',
          onChanged: (v) => setState(() => _localFoodPercent = v),
        ),
      ],
    );
  }
}

// --- Sub-widgets ---

class _TodayCard extends StatelessWidget {
  const _TodayCard({required this.total});
  final double total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primary, AppColors.primaryLight],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
      child: Column(
        children: [
          Text(
            '🌍  Today: ${total.toStringAsFixed(1)} kg CO\u2082',
            style: theme.textTheme.titleLarge?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Calculation is updated automatically',
            style: theme.textTheme.bodySmall?.copyWith(
              color: Colors.white.withValues(alpha: 0.8),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryTabs extends StatelessWidget {
  const _CategoryTabs({
    required this.tabs,
    required this.selected,
    required this.onChanged,
  });
  final List<(IconData, String)> tabs;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(tabs.length, (i) {
        final isSelected = i == selected;
        return Expanded(
          child: GestureDetector(
            onTap: () => onChanged(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: i < tabs.length - 1 ? 8 : 0),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.cardBorder,
                ),
              ),
              child: Icon(
                tabs[i].$1,
                color: isSelected ? Colors.white : AppColors.textSecondary,
                size: 24,
              ),
            ),
          ),
        );
      }),
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });
  final String label;
  final String value;
  final Map<String, String> items;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.primaryLighter.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              dropdownColor: AppColors.surface,
              items: items.entries
                  .map((e) => DropdownMenuItem(
                        value: e.key,
                        child: Text(e.value),
                      ))
                  .toList(),
              onChanged: (v) {
                if (v != null) onChanged(v);
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _SliderField extends StatelessWidget {
  const _SliderField({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.suffix,
    required this.onChanged,
  });
  final String label;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final String suffix;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.bodyMedium),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              min.toInt().toString(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
            Expanded(
              child: SliderTheme(
                data: SliderThemeData(
                  activeTrackColor: AppColors.primary,
                  inactiveTrackColor: AppColors.primaryLighter.withValues(alpha: 0.4),
                  thumbColor: AppColors.primary,
                  overlayColor: AppColors.primary.withValues(alpha: 0.12),
                  valueIndicatorColor: AppColors.primary,
                  showValueIndicator: ShowValueIndicator.onDrag,
                ),
                child: Slider(
                  value: value,
                  min: min,
                  max: max,
                  divisions: divisions,
                  label: '${value.toInt()} $suffix',
                  onChanged: onChanged,
                ),
              ),
            ),
            Text(
              max.toInt().toString(),
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TipCard extends StatelessWidget {
  const _TipCard({required this.tabIndex});
  final int tabIndex;

  static const _tips = [
    'Taking the subway will reduce emissions by 80%!',
    'Switching to LED bulbs saves up to 75% energy.',
    'Composting reduces landfill waste by up to 30%.',
    'A 5-minute shower uses 40L less water than a bath.',
    'Eating local food cuts transport emissions by 50%.',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.accent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        border: Border.all(color: AppColors.accent.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          const Text('💡', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Tip: "${_tips[tabIndex]}"',
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.textPrimary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HistoryRow extends StatelessWidget {
  const _HistoryRow({required this.entry});
  final _CalcHistoryEntry entry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final dateStr =
        '${entry.date.day} ${months[entry.date.month - 1]}';

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surfaceVariant,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      ),
      child: Row(
        children: [
          Text(dateStr, style: theme.textTheme.bodyMedium),
          const SizedBox(width: 8),
          Text(
            entry.category,
            style: theme.textTheme.bodySmall?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
          const Spacer(),
          Text(
            '${entry.co2kg.toStringAsFixed(1)} kg',
            style: theme.textTheme.titleSmall?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CalcHistoryEntry {
  final DateTime date;
  final String category;
  final double co2kg;

  const _CalcHistoryEntry({
    required this.date,
    required this.category,
    required this.co2kg,
  });
}
