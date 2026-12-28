// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get appTitle => 'Propòsits';

  @override
  String get homeTitle => 'Propòsits';

  @override
  String get homeSubtitle => 'El teu any, al teu ritme.';

  @override
  String homeYearBadge(String year) {
    return '$year';
  }

  @override
  String get emptyTitle => 'Encara no tens cap propòsit';

  @override
  String get emptyBody =>
      'Comença petit: tria una cosa que t\'il·lusioni i apunta-la aquí. Un pas al dia n\'hi ha prou.';

  @override
  String get newGoal => 'Nou propòsit';

  @override
  String get editGoal => 'Editar propòsit';

  @override
  String get goalDetailTitle => 'Propòsit';

  @override
  String get save => 'Desa';

  @override
  String get cancel => 'Cancel·lar';

  @override
  String get close => 'Tancar';

  @override
  String get edit => 'Editar';

  @override
  String get archive => 'Arxivar';

  @override
  String get archiveConfirmTitle => 'Vols arxivar aquest propòsit?';

  @override
  String get archiveConfirmBody =>
      'Deixarà d\'aparèixer a la teva llista de propòsits actius.';

  @override
  String get goalArchived => 'Propòsit arxivat';

  @override
  String get goalArchiveError =>
      'No s\'ha pogut arxivar el propòsit. Torna-ho a provar.';

  @override
  String get undo => 'Desfés';

  @override
  String get goalRestoreError =>
      'No s\'ha pogut recuperar el propòsit. Torna-ho a provar.';

  @override
  String get goalsLoadError => 'No s\'han pogut carregar els propòsits.';

  @override
  String get retry => 'Tornar a provar';

  @override
  String get goalNotFound => 'Aquest propòsit ja no existeix.';

  @override
  String get backToList => 'Tornar a la llista';

  @override
  String get formSectionDetails => 'Detalls';

  @override
  String get fieldTitleLabel => 'Títol';

  @override
  String get fieldTitleHint => 'P. ex. Córrer una mitja marató';

  @override
  String get fieldTitleRequired => 'Escriu un títol per al teu propòsit';

  @override
  String get fieldCategoryLabel => 'Categoria';

  @override
  String get fieldTrackingLabel => 'Tipus de seguiment';

  @override
  String get fieldTargetLabel => 'Meta numèrica';

  @override
  String get fieldTargetHint => 'P. ex. 500';

  @override
  String get fieldTargetInvalid => 'Introdueix un nombre més gran que zero';

  @override
  String get fieldMotivationLabel => 'Motivació (opcional)';

  @override
  String get fieldMotivationHint => 'Per què ho fas? Què te\'n recordarà?';

  @override
  String get fieldDeadlineLabel => 'Data límit (opcional)';

  @override
  String get deadlineNone => 'Sense data límit';

  @override
  String get deadlineChoose => 'Triar data';

  @override
  String get deadlineChange => 'Canviar data';

  @override
  String get deadlineClear => 'Treure data';

  @override
  String get formSaveError =>
      'No s\'ha pogut desar el propòsit. Torna-ho a provar.';

  @override
  String get detailMotivationTitle => 'Per què importa';

  @override
  String get detailCategoryLabel => 'Categoria';

  @override
  String get detailTrackingLabel => 'Seguiment';

  @override
  String get detailDeadlineLabel => 'Data límit';

  @override
  String get detailTargetLabel => 'Meta';

  @override
  String get detailNoDeadline => 'Sense data límit';

  @override
  String get detailProgressTitle => 'Progrés';

  @override
  String get detailCheckInsPlaceholder =>
      'Aquí veuràs el teu progrés i els teus check-ins. Arriben a la propera versió.';

  @override
  String get goalNoCheckIns => 'Encara sense check-ins';

  @override
  String goalTargetChip(String value) {
    return 'Objectiu: $value';
  }

  @override
  String get categoryHealth => 'Salut';

  @override
  String get categoryMoney => 'Diners';

  @override
  String get categoryStudies => 'Estudis';

  @override
  String get categoryWork => 'Feina';

  @override
  String get categoryPersonal => 'Personal';

  @override
  String get trackingHabit => 'Hàbit';

  @override
  String get trackingNumericTarget => 'Meta numèrica';

  @override
  String get trackingMilestone => 'Fita';

  @override
  String get trackingMixed => 'Mixt';
}
