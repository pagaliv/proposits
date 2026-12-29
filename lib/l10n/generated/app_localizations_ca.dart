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
  String get fieldYearLabel => 'Any';

  @override
  String get yearPrevious => 'Any anterior';

  @override
  String get yearNext => 'Any següent';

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
  String get detailYearLabel => 'Any';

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

  @override
  String get authSignInTitle => 'Entra als teus propòsits';

  @override
  String get authSignUpTitle => 'Crea el teu compte';

  @override
  String get authSignInSubtitle =>
      'Els teus propòsits t\'esperen a qualsevol dispositiu.';

  @override
  String get authSignUpSubtitle =>
      'Amb un compte, els teus propòsits et segueixen a tot arreu.';

  @override
  String get authEmailLabel => 'Correu electrònic';

  @override
  String get authEmailHint => 'tu@exemple.com';

  @override
  String get authEmailRequired => 'Escriu el teu correu';

  @override
  String get authEmailInvalid => 'Escriu un correu vàlid';

  @override
  String get authPasswordLabel => 'Contrasenya';

  @override
  String get authPasswordHint => 'Mínim 6 caràcters';

  @override
  String get authPasswordRequired => 'Escriu la teva contrasenya';

  @override
  String get authPasswordTooShort =>
      'La contrasenya necessita almenys 6 caràcters';

  @override
  String get authSignInAction => 'Iniciar sessió';

  @override
  String get authSignUpAction => 'Crear compte';

  @override
  String get authSwitchToSignUp => 'No tens compte? Crea\'n un';

  @override
  String get authSwitchToSignIn => 'Ja tens compte? Inicia sessió';

  @override
  String get authShowPassword => 'Mostrar la contrasenya';

  @override
  String get authHidePassword => 'Amagar la contrasenya';

  @override
  String get authConfirmEmailSent =>
      'T\'hem enviat un correu per confirmar el teu compte. Obre\'l i després inicia sessió.';

  @override
  String get authInvalidCredentials => 'Correu o contrasenya incorrectes.';

  @override
  String get authEmailNotConfirmed =>
      'Confirma el teu correu abans d\'iniciar sessió.';

  @override
  String get authEmailInUse => 'Ja existeix un compte amb aquest correu.';

  @override
  String get authWeakPassword =>
      'La contrasenya és massa feble. Fes servir almenys 6 caràcters.';

  @override
  String get authRateLimited =>
      'Massa intents. Espera un moment i torna-ho a provar.';

  @override
  String get authNetworkError =>
      'No hi ha connexió amb el servidor. Revisa la connexió i torna-ho a provar.';

  @override
  String get authNotConfigured =>
      'L\'inici de sessió no està configurat en aquesta versió.';

  @override
  String get authUnknownError =>
      'No s\'ha pogut completar l\'operació. Torna-ho a provar.';

  @override
  String get authSignOut => 'Tancar sessió';
}
