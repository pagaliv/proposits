import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/core/theme/app_spacing.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_category.dart';
import 'package:proposits/features/goals/domain/goal_providers.dart';
import 'package:proposits/features/goals/domain/goal_tracking_type.dart';
import 'package:proposits/features/goals/presentation/widgets/goal_not_found_view.dart';
import 'package:proposits/features/goals/presentation/widgets/goal_presentation.dart';
import 'package:uuid/uuid.dart';

class GoalFormPage extends ConsumerStatefulWidget {
  const new({this.goalId, this.initialYear, super.key});

  final String? goalId;
  final int? initialYear;

  @override
  ConsumerState<GoalFormPage> createState() => _GoalFormPageState();
}

class _GoalFormPageState extends ConsumerState<GoalFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _motivationController = TextEditingController();
  final _targetController = TextEditingController();

  GoalCategory _category = GoalCategory.health;
  GoalTrackingType _trackingType = GoalTrackingType.habit;
  int _year = DateTime.now().year;
  DateTime? _deadline;
  Goal? _existing;
  bool _loading = false;
  bool _missing = false;
  bool _saving = false;

  bool get _isEditing => widget.goalId != null;

  @override
  void initState() {
    super.initState();
    _year = widget.initialYear ?? _year;
    if (_isEditing) {
      _loading = true;
      unawaited(_loadGoal());
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _motivationController.dispose();
    _targetController.dispose();
    super.dispose();
  }

  Future<void> _loadGoal() async {
    final goal = await ref.read(editableGoalProvider(widget.goalId!).future);
    if (!mounted) return;
    setState(() {
      _loading = false;
      if (goal == null) {
        _missing = true;
        return;
      }
      _existing = goal;
      _titleController.text = goal.title;
      _motivationController.text = goal.motivation ?? '';
      final targetValue = goal.targetValue;
      _targetController.text = targetValue == null
          ? ''
          : GoalFormat.number(context, targetValue);
      _category = goal.category;
      _trackingType = goal.trackingType;
      _year = goal.year;
      _deadline = goal.deadline;
    });
  }

  num? _parseTarget(String raw) =>
      num.tryParse(raw.trim().replaceAll(',', '.'));

  Future<void> _pickDeadline() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _deadline ?? DateTime(now.year, now.month, now.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100, 12, 31),
    );
    if (picked != null) {
      setState(() => _deadline = picked);
    }
  }

  Future<void> _save() async {
    if (_saving) return;
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final l10n = context.l10n;
    final now = DateTime.now();
    final existing = _existing;
    final motivation = _motivationController.text.trim();
    final target = _parseTarget(_targetController.text);

    final goal = Goal(
      id: existing?.id ?? const Uuid().v4(),
      title: _titleController.text.trim(),
      category: _category,
      trackingType: _trackingType,
      year: _year,
      motivation: motivation.isEmpty ? null : motivation,
      deadline: _deadline,
      targetValue: _trackingType == GoalTrackingType.numericTarget
          ? target
          : null,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
      archived: existing?.archived ?? false,
    );

    setState(() => _saving = true);
    try {
      final repository = ref.read(goalRepositoryProvider);
      if (existing == null) {
        await repository.createGoal(goal);
      } else {
        await repository.updateGoal(goal);
      }
      if (!mounted) return;
      context.pop();
    } on Exception {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.formSaveError)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(title: Text(_isEditing ? l10n.editGoal : l10n.newGoal)),
      body: SafeArea(
        top: false,
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _missing
            ? const GoalNotFoundView()
            : Form(
                key: _formKey,
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: ListView(
                  padding: EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.xs,
                    AppSpacing.lg,
                    MediaQuery.paddingOf(context).bottom + AppSpacing.xl,
                  ),
                  children: [
                    Text(
                      l10n.formSectionDetails.toUpperCase(),
                      style: context.textTheme.labelSmall?.copyWith(
                        color: colors.primary,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    TextFormField(
                      controller: _titleController,
                      autofocus: !_isEditing,
                      textCapitalization: TextCapitalization.sentences,
                      textInputAction: TextInputAction.next,
                      decoration: InputDecoration(
                        labelText: l10n.fieldTitleLabel,
                        hintText: l10n.fieldTitleHint,
                      ),
                      validator: (value) {
                        if ((value?.trim() ?? '').isEmpty) {
                          return l10n.fieldTitleRequired;
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _FieldLabel(l10n.fieldCategoryLabel),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final category in GoalCategory.values)
                          _CategoryChip(
                            category: category,
                            selected: _category == category,
                            onSelected: () =>
                                setState(() => _category = category),
                          ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _FieldLabel(l10n.fieldTrackingLabel),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xs,
                      children: [
                        for (final trackingType in GoalTrackingType.values)
                          _TrackingChip(
                            trackingType: trackingType,
                            selected: _trackingType == trackingType,
                            onSelected: () =>
                                setState(() => _trackingType = trackingType),
                          ),
                      ],
                    ),
                    if (_trackingType == GoalTrackingType.numericTarget) ...[
                      const SizedBox(height: AppSpacing.lg),
                      TextFormField(
                        controller: _targetController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputAction: TextInputAction.next,
                        decoration: InputDecoration(
                          labelText: l10n.fieldTargetLabel,
                          hintText: l10n.fieldTargetHint,
                        ),
                        validator: (value) {
                          final parsed = _parseTarget(value ?? '');
                          if (parsed == null || parsed <= 0) {
                            return l10n.fieldTargetInvalid;
                          }
                          return null;
                        },
                      ),
                    ],
                    const SizedBox(height: AppSpacing.lg),
                    _YearField(
                      year: _year,
                      onChanged: (year) => setState(() => _year = year),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    _DeadlineField(
                      deadline: _deadline,
                      onTap: _pickDeadline,
                      onClear: () => setState(() => _deadline = null),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    TextFormField(
                      controller: _motivationController,
                      minLines: 3,
                      maxLines: 5,
                      textCapitalization: TextCapitalization.sentences,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        labelText: l10n.fieldMotivationLabel,
                        hintText: l10n.fieldMotivationHint,
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    FilledButton(
                      onPressed: _saving ? null : _save,
                      child: _saving
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: colors.onPrimary,
                              ),
                            )
                          : Text(l10n.save),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: _saving ? null : () => context.pop(),
                        child: Text(l10n.cancel),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const new(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: context.textTheme.labelLarge?.copyWith(
        color: context.colors.textPrimary,
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const new({
    required this.category,
    required this.selected,
    required this.onSelected,
  });

  final GoalCategory category;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final categoryColor = category.color(colors.categories);
    return ChoiceChip(
      label: Text(category.label(context.l10n)),
      avatar: Icon(
        category.icon,
        size: 18,
        color: selected ? categoryColor : colors.textSecondary,
      ),
      selected: selected,
      showCheckmark: false,
      selectedColor: category.softColor(
        colors.categories,
        isDark: context.isDark,
      ),
      backgroundColor: colors.surface,
      side: BorderSide(color: selected ? categoryColor : colors.border),
      labelStyle: context.textTheme.labelMedium?.copyWith(
        color: selected ? categoryColor : colors.textPrimary,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
      ),
      onSelected: (_) => onSelected(),
    );
  }
}

class _TrackingChip extends StatelessWidget {
  const new({
    required this.trackingType,
    required this.selected,
    required this.onSelected,
  });

  final GoalTrackingType trackingType;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return ChoiceChip(
      label: Text(trackingType.label(context.l10n)),
      avatar: Icon(
        trackingType.icon,
        size: 18,
        color: selected ? colors.primary : colors.textSecondary,
      ),
      selected: selected,
      showCheckmark: false,
      selectedColor: colors.primarySoft,
      backgroundColor: colors.surface,
      side: BorderSide(color: selected ? colors.primary : colors.border),
      labelStyle: context.textTheme.labelMedium?.copyWith(
        color: selected ? colors.primaryInk : colors.textPrimary,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
      ),
      onSelected: (_) => onSelected(),
    );
  }
}

class _YearField extends StatelessWidget {
  const new({required this.year, required this.onChanged});

  static const _minYear = 2000;
  static const _maxYear = 2100;

  final int year;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FieldLabel(l10n.fieldYearLabel),
        const SizedBox(height: AppSpacing.xs),
        Row(
          children: [
            IconButton.outlined(
              onPressed: year > _minYear ? () => onChanged(year - 1) : null,
              icon: const Icon(Icons.chevron_left_rounded),
              tooltip: l10n.yearPrevious,
            ),
            Expanded(
              child: Text(
                '$year',
                textAlign: TextAlign.center,
                style: context.textTheme.titleLarge,
              ),
            ),
            IconButton.outlined(
              onPressed: year < _maxYear ? () => onChanged(year + 1) : null,
              icon: const Icon(Icons.chevron_right_rounded),
              tooltip: l10n.yearNext,
            ),
          ],
        ),
      ],
    );
  }
}

class _DeadlineField extends StatelessWidget {
  const new({
    required this.deadline,
    required this.onTap,
    required this.onClear,
  });

  final DateTime? deadline;
  final VoidCallback onTap;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadii.md),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: l10n.fieldDeadlineLabel,
          prefixIcon: Icon(Icons.event_outlined, color: colors.textSecondary),
          suffixIcon: deadline == null
              ? null
              : IconButton(
                  onPressed: onClear,
                  icon: const Icon(Icons.close_rounded),
                  tooltip: l10n.deadlineClear,
                ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                deadline == null
                    ? l10n.deadlineNone
                    : GoalFormat.date(context, deadline!),
                style: textTheme.bodyLarge?.copyWith(
                  color: deadline == null
                      ? colors.textSecondary
                      : colors.textPrimary,
                ),
              ),
            ),
            Text(
              deadline == null ? l10n.deadlineChoose : l10n.deadlineChange,
              style: textTheme.labelMedium?.copyWith(color: colors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
