import 'package:material_ui/material_ui.dart';
import 'package:proposits/core/extensions/build_context_x.dart';

Future<bool?> showArchiveGoalDialog(BuildContext context) => showDialog<bool>(
  context: context,
  builder: (dialogContext) {
    final l10n = dialogContext.l10n;
    final colors = dialogContext.colors;
    return AlertDialog(
      title: Text(l10n.archiveConfirmTitle),
      content: Text(l10n.archiveConfirmBody),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: colors.danger,
            foregroundColor: colors.onDanger,
            minimumSize: const Size(0, 44),
          ),
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: Text(l10n.archive),
        ),
      ],
    );
  },
);
