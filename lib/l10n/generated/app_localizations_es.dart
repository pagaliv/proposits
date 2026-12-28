// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Propósitos';

  @override
  String get homeTitle => 'Propósitos';

  @override
  String get homeSubtitle => 'Tu año, a tu ritmo.';

  @override
  String homeYearBadge(String year) {
    return '$year';
  }

  @override
  String get emptyTitle => 'Aún no tienes propósitos';

  @override
  String get emptyBody =>
      'Empieza pequeño: elige algo que te ilusione y anótalo aquí. Un paso al día basta.';

  @override
  String get newGoal => 'Nuevo propósito';

  @override
  String get editGoal => 'Editar propósito';

  @override
  String get goalDetailTitle => 'Propósito';

  @override
  String get save => 'Guardar';

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Cerrar';

  @override
  String get edit => 'Editar';

  @override
  String get archive => 'Archivar';

  @override
  String get archiveConfirmTitle => '¿Archivar este propósito?';

  @override
  String get archiveConfirmBody =>
      'Dejará de aparecer en tu lista de propósitos activos.';

  @override
  String get goalArchived => 'Propósito archivado';

  @override
  String get goalArchiveError =>
      'No se pudo archivar el propósito. Inténtalo de nuevo.';

  @override
  String get undo => 'Deshacer';

  @override
  String get goalRestoreError =>
      'No se pudo recuperar el propósito. Inténtalo de nuevo.';

  @override
  String get goalsLoadError => 'No se pudieron cargar los propósitos.';

  @override
  String get retry => 'Reintentar';

  @override
  String get goalNotFound => 'Este propósito ya no existe.';

  @override
  String get backToList => 'Volver a la lista';

  @override
  String get formSectionDetails => 'Detalles';

  @override
  String get fieldTitleLabel => 'Título';

  @override
  String get fieldTitleHint => 'Ej. Correr una media maratón';

  @override
  String get fieldTitleRequired => 'Escribe un título para tu propósito';

  @override
  String get fieldCategoryLabel => 'Categoría';

  @override
  String get fieldTrackingLabel => 'Tipo de seguimiento';

  @override
  String get fieldTargetLabel => 'Meta numérica';

  @override
  String get fieldTargetHint => 'Ej. 500';

  @override
  String get fieldTargetInvalid => 'Introduce un número mayor que cero';

  @override
  String get fieldMotivationLabel => 'Motivación (opcional)';

  @override
  String get fieldMotivationHint => '¿Por qué lo haces? ¿Qué te lo recordará?';

  @override
  String get fieldDeadlineLabel => 'Fecha límite (opcional)';

  @override
  String get deadlineNone => 'Sin fecha límite';

  @override
  String get deadlineChoose => 'Elegir fecha';

  @override
  String get deadlineChange => 'Cambiar fecha';

  @override
  String get deadlineClear => 'Quitar fecha';

  @override
  String get formSaveError =>
      'No se pudo guardar el propósito. Inténtalo de nuevo.';

  @override
  String get detailMotivationTitle => 'Por qué importa';

  @override
  String get detailCategoryLabel => 'Categoría';

  @override
  String get detailTrackingLabel => 'Seguimiento';

  @override
  String get detailDeadlineLabel => 'Fecha límite';

  @override
  String get detailTargetLabel => 'Meta';

  @override
  String get detailNoDeadline => 'Sin fecha límite';

  @override
  String get detailProgressTitle => 'Progreso';

  @override
  String get detailCheckInsPlaceholder =>
      'Aquí verás tu progreso y tus check-ins. Llegan en la próxima versión.';

  @override
  String get goalNoCheckIns => 'Aún sin check-ins';

  @override
  String goalTargetChip(String value) {
    return 'Meta: $value';
  }

  @override
  String get categoryHealth => 'Salud';

  @override
  String get categoryMoney => 'Dinero';

  @override
  String get categoryStudies => 'Estudios';

  @override
  String get categoryWork => 'Trabajo';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get trackingHabit => 'Hábito';

  @override
  String get trackingNumericTarget => 'Meta numérica';

  @override
  String get trackingMilestone => 'Hito';

  @override
  String get trackingMixed => 'Mixto';
}
