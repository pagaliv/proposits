import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/constants/app_routes.dart';
import 'package:proposits/core/extensions/build_context_x.dart';
import 'package:proposits/core/theme/app_spacing.dart';

class GoalNotFoundView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = context.l10n;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search_off_rounded,
              size: 40,
              color: colors.textSecondary,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              l10n.goalNotFound,
              textAlign: TextAlign.center,
              style: context.textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.lg),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(0, 44),
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              ),
              onPressed: () => context.go(AppRoutes.home),
              child: Text(l10n.backToList),
            ),
          ],
        ),
      ),
    );
  }
}
