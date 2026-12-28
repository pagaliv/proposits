import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/features/goals/domain/goal.dart';
import 'package:proposits/features/goals/domain/goal_providers.dart';
import 'package:proposits/features/goals/domain/goal_repository.dart';
import 'package:proposits/features/goals/presentation/widgets/archive_goal_dialog.dart';
import 'package:proposits/l10n/generated/app_localizations.dart';

Future<bool> archiveGoalWithFeedback(
  BuildContext context,
  WidgetRef ref,
  Goal goal,
) async {
  final confirmed = await showArchiveGoalDialog(context);
  if (confirmed != true || !context.mounted) return false;
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final repository = ref.read(goalRepositoryProvider);
  try {
    await repository.archiveGoal(goal.id);
    if (!context.mounted) return false;
    messenger.showSnackBar(
      SnackBar(
        content: Text(l10n.goalArchived),
        action: SnackBarAction(
          label: l10n.undo,
          onPressed: () =>
              unawaited(_restore(repository, messenger, l10n, goal)),
        ),
      ),
    );
    return true;
  } on Exception {
    if (!context.mounted) return false;
    messenger.showSnackBar(SnackBar(content: Text(l10n.goalArchiveError)));
    return false;
  }
}

Future<void> _restore(
  GoalRepository repository,
  ScaffoldMessengerState messenger,
  AppLocalizations l10n,
  Goal goal,
) async {
  try {
    await repository.restoreGoal(goal.id);
  } on Exception {
    messenger.showSnackBar(SnackBar(content: Text(l10n.goalRestoreError)));
  }
}
