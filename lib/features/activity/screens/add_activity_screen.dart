import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/models/activity_model.dart';
import '../../../core/theme/colors.dart';
import '../../../shared/widgets/section_header.dart';
import '../widgets/activity_category_grid.dart';

class AddActivityScreen extends StatefulWidget {
  const AddActivityScreen({super.key});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  ActivityCategory? _selectedCategory;

  static const Map<ActivityCategory, int> _categoryPoints = {
    ActivityCategory.transport: 50,
    ActivityCategory.food: 30,
    ActivityCategory.energy: 40,
    ActivityCategory.waste: 35,
    ActivityCategory.water: 25,
    ActivityCategory.shopping: 20,
  };

  int get _previewPoints =>
      _selectedCategory != null ? (_categoryPoints[_selectedCategory] ?? 20) : 0;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _save() {
    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a category')),
      );
      return;
    }
    if (_formKey.currentState?.validate() ?? false) {
      context.pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Activity logged! +$_previewPoints pts 🌱'),
          backgroundColor: AppColors.primary,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => context.pop(),
        ),
        title: const Text('Log Activity'),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save'),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionHeader(title: 'Choose Category'),
                      const SizedBox(height: 12),
                      ActivityCategoryGrid(
                        selected: _selectedCategory,
                        onSelected: (cat) =>
                            setState(() => _selectedCategory = cat),
                      ),
                      const SizedBox(height: 24),
                      const SectionHeader(title: 'Activity Details'),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _titleController,
                        decoration: const InputDecoration(
                          labelText: 'Activity Name',
                          hintText: 'e.g. Biked to work',
                          prefixIcon: Icon(Icons.edit_outlined),
                        ),
                        textCapitalization: TextCapitalization.sentences,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) {
                            return 'Activity name is required';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _descController,
                        decoration: const InputDecoration(
                          labelText: 'Description (optional)',
                          hintText: 'Add any notes...',
                          prefixIcon: Icon(Icons.notes),
                          alignLabelWithHint: true,
                        ),
                        maxLines: 3,
                        textCapitalization: TextCapitalization.sentences,
                      ),
                      const SizedBox(height: 24),
                      if (_selectedCategory != null)
                        _PointsPreviewCard(
                          category: _selectedCategory!,
                          points: _previewPoints,
                        ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _save,
                  child: Text(
                    _selectedCategory != null
                        ? 'Log Activity (+$_previewPoints pts)'
                        : 'Log Activity',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PointsPreviewCard extends StatelessWidget {
  const _PointsPreviewCard({
    required this.category,
    required this.points,
  });

  final ActivityCategory category;
  final int points;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primaryLighter.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primaryLighter),
      ),
      child: Row(
        children: [
          Text(category.emoji, style: const TextStyle(fontSize: 32)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${category.label} Activity',
                  style: theme.textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'You\'ll earn points for this action',
                  style: theme.textTheme.bodySmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '+$points',
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                'pts',
                style: theme.textTheme.labelSmall?.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
