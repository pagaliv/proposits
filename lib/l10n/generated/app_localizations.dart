import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ca.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ca'),
    Locale('es'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Propósitos'**
  String get appTitle;

  /// No description provided for @homeTitle.
  ///
  /// In es, this message translates to:
  /// **'Propósitos'**
  String get homeTitle;

  /// No description provided for @homeSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tu año, a tu ritmo.'**
  String get homeSubtitle;

  /// No description provided for @homeYearBadge.
  ///
  /// In es, this message translates to:
  /// **'{year}'**
  String homeYearBadge(String year);

  /// No description provided for @emptyTitle.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes propósitos'**
  String get emptyTitle;

  /// No description provided for @emptyBody.
  ///
  /// In es, this message translates to:
  /// **'Empieza pequeño: elige algo que te ilusione y anótalo aquí. Un paso al día basta.'**
  String get emptyBody;

  /// No description provided for @newGoal.
  ///
  /// In es, this message translates to:
  /// **'Nuevo propósito'**
  String get newGoal;

  /// No description provided for @editGoal.
  ///
  /// In es, this message translates to:
  /// **'Editar propósito'**
  String get editGoal;

  /// No description provided for @goalDetailTitle.
  ///
  /// In es, this message translates to:
  /// **'Propósito'**
  String get goalDetailTitle;

  /// No description provided for @save.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get close;

  /// No description provided for @edit.
  ///
  /// In es, this message translates to:
  /// **'Editar'**
  String get edit;

  /// No description provided for @archive.
  ///
  /// In es, this message translates to:
  /// **'Archivar'**
  String get archive;

  /// No description provided for @archiveConfirmTitle.
  ///
  /// In es, this message translates to:
  /// **'¿Archivar este propósito?'**
  String get archiveConfirmTitle;

  /// No description provided for @archiveConfirmBody.
  ///
  /// In es, this message translates to:
  /// **'Dejará de aparecer en tu lista de propósitos activos.'**
  String get archiveConfirmBody;

  /// No description provided for @goalArchived.
  ///
  /// In es, this message translates to:
  /// **'Propósito archivado'**
  String get goalArchived;

  /// No description provided for @goalArchiveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo archivar el propósito. Inténtalo de nuevo.'**
  String get goalArchiveError;

  /// No description provided for @undo.
  ///
  /// In es, this message translates to:
  /// **'Deshacer'**
  String get undo;

  /// No description provided for @goalRestoreError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo recuperar el propósito. Inténtalo de nuevo.'**
  String get goalRestoreError;

  /// No description provided for @goalsLoadError.
  ///
  /// In es, this message translates to:
  /// **'No se pudieron cargar los propósitos.'**
  String get goalsLoadError;

  /// No description provided for @retry.
  ///
  /// In es, this message translates to:
  /// **'Reintentar'**
  String get retry;

  /// No description provided for @goalNotFound.
  ///
  /// In es, this message translates to:
  /// **'Este propósito ya no existe.'**
  String get goalNotFound;

  /// No description provided for @backToList.
  ///
  /// In es, this message translates to:
  /// **'Volver a la lista'**
  String get backToList;

  /// No description provided for @formSectionDetails.
  ///
  /// In es, this message translates to:
  /// **'Detalles'**
  String get formSectionDetails;

  /// No description provided for @fieldTitleLabel.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get fieldTitleLabel;

  /// No description provided for @fieldTitleHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. Correr una media maratón'**
  String get fieldTitleHint;

  /// No description provided for @fieldTitleRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe un título para tu propósito'**
  String get fieldTitleRequired;

  /// No description provided for @fieldCategoryLabel.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get fieldCategoryLabel;

  /// No description provided for @fieldTrackingLabel.
  ///
  /// In es, this message translates to:
  /// **'Tipo de seguimiento'**
  String get fieldTrackingLabel;

  /// No description provided for @fieldYearLabel.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get fieldYearLabel;

  /// No description provided for @yearPrevious.
  ///
  /// In es, this message translates to:
  /// **'Año anterior'**
  String get yearPrevious;

  /// No description provided for @yearNext.
  ///
  /// In es, this message translates to:
  /// **'Año siguiente'**
  String get yearNext;

  /// No description provided for @fieldTargetLabel.
  ///
  /// In es, this message translates to:
  /// **'Meta numérica'**
  String get fieldTargetLabel;

  /// No description provided for @fieldTargetHint.
  ///
  /// In es, this message translates to:
  /// **'Ej. 500'**
  String get fieldTargetHint;

  /// No description provided for @fieldTargetInvalid.
  ///
  /// In es, this message translates to:
  /// **'Introduce un número mayor que cero'**
  String get fieldTargetInvalid;

  /// No description provided for @fieldMotivationLabel.
  ///
  /// In es, this message translates to:
  /// **'Motivación (opcional)'**
  String get fieldMotivationLabel;

  /// No description provided for @fieldMotivationHint.
  ///
  /// In es, this message translates to:
  /// **'¿Por qué lo haces? ¿Qué te lo recordará?'**
  String get fieldMotivationHint;

  /// No description provided for @fieldDeadlineLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha límite (opcional)'**
  String get fieldDeadlineLabel;

  /// No description provided for @deadlineNone.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha límite'**
  String get deadlineNone;

  /// No description provided for @deadlineChoose.
  ///
  /// In es, this message translates to:
  /// **'Elegir fecha'**
  String get deadlineChoose;

  /// No description provided for @deadlineChange.
  ///
  /// In es, this message translates to:
  /// **'Cambiar fecha'**
  String get deadlineChange;

  /// No description provided for @deadlineClear.
  ///
  /// In es, this message translates to:
  /// **'Quitar fecha'**
  String get deadlineClear;

  /// No description provided for @formSaveError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar el propósito. Inténtalo de nuevo.'**
  String get formSaveError;

  /// No description provided for @detailMotivationTitle.
  ///
  /// In es, this message translates to:
  /// **'Por qué importa'**
  String get detailMotivationTitle;

  /// No description provided for @detailCategoryLabel.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get detailCategoryLabel;

  /// No description provided for @detailTrackingLabel.
  ///
  /// In es, this message translates to:
  /// **'Seguimiento'**
  String get detailTrackingLabel;

  /// No description provided for @detailYearLabel.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get detailYearLabel;

  /// No description provided for @detailDeadlineLabel.
  ///
  /// In es, this message translates to:
  /// **'Fecha límite'**
  String get detailDeadlineLabel;

  /// No description provided for @detailTargetLabel.
  ///
  /// In es, this message translates to:
  /// **'Meta'**
  String get detailTargetLabel;

  /// No description provided for @detailNoDeadline.
  ///
  /// In es, this message translates to:
  /// **'Sin fecha límite'**
  String get detailNoDeadline;

  /// No description provided for @detailProgressTitle.
  ///
  /// In es, this message translates to:
  /// **'Progreso'**
  String get detailProgressTitle;

  /// No description provided for @detailCheckInsPlaceholder.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás tu progreso y tus check-ins. Llegan en la próxima versión.'**
  String get detailCheckInsPlaceholder;

  /// No description provided for @goalNoCheckIns.
  ///
  /// In es, this message translates to:
  /// **'Aún sin check-ins'**
  String get goalNoCheckIns;

  /// No description provided for @goalTargetChip.
  ///
  /// In es, this message translates to:
  /// **'Meta: {value}'**
  String goalTargetChip(String value);

  /// No description provided for @categoryHealth.
  ///
  /// In es, this message translates to:
  /// **'Salud'**
  String get categoryHealth;

  /// No description provided for @categoryMoney.
  ///
  /// In es, this message translates to:
  /// **'Dinero'**
  String get categoryMoney;

  /// No description provided for @categoryStudies.
  ///
  /// In es, this message translates to:
  /// **'Estudios'**
  String get categoryStudies;

  /// No description provided for @categoryWork.
  ///
  /// In es, this message translates to:
  /// **'Trabajo'**
  String get categoryWork;

  /// No description provided for @categoryPersonal.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get categoryPersonal;

  /// No description provided for @trackingHabit.
  ///
  /// In es, this message translates to:
  /// **'Hábito'**
  String get trackingHabit;

  /// No description provided for @trackingNumericTarget.
  ///
  /// In es, this message translates to:
  /// **'Meta numérica'**
  String get trackingNumericTarget;

  /// No description provided for @trackingMilestone.
  ///
  /// In es, this message translates to:
  /// **'Hito'**
  String get trackingMilestone;

  /// No description provided for @trackingMixed.
  ///
  /// In es, this message translates to:
  /// **'Mixto'**
  String get trackingMixed;

  /// No description provided for @authSignInTitle.
  ///
  /// In es, this message translates to:
  /// **'Entra en tus propósitos'**
  String get authSignInTitle;

  /// No description provided for @authSignUpTitle.
  ///
  /// In es, this message translates to:
  /// **'Crea tu cuenta'**
  String get authSignUpTitle;

  /// No description provided for @authSignInSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Tus propósitos te esperan en cualquier dispositivo.'**
  String get authSignInSubtitle;

  /// No description provided for @authSignUpSubtitle.
  ///
  /// In es, this message translates to:
  /// **'Con una cuenta, tus propósitos te siguen a todas partes.'**
  String get authSignUpSubtitle;

  /// No description provided for @authEmailLabel.
  ///
  /// In es, this message translates to:
  /// **'Correo electrónico'**
  String get authEmailLabel;

  /// No description provided for @authEmailHint.
  ///
  /// In es, this message translates to:
  /// **'tu@ejemplo.com'**
  String get authEmailHint;

  /// No description provided for @authEmailRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu correo'**
  String get authEmailRequired;

  /// No description provided for @authEmailInvalid.
  ///
  /// In es, this message translates to:
  /// **'Escribe un correo válido'**
  String get authEmailInvalid;

  /// No description provided for @authPasswordLabel.
  ///
  /// In es, this message translates to:
  /// **'Contraseña'**
  String get authPasswordLabel;

  /// No description provided for @authPasswordHint.
  ///
  /// In es, this message translates to:
  /// **'Mínimo 6 caracteres'**
  String get authPasswordHint;

  /// No description provided for @authPasswordRequired.
  ///
  /// In es, this message translates to:
  /// **'Escribe tu contraseña'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In es, this message translates to:
  /// **'La contraseña necesita al menos 6 caracteres'**
  String get authPasswordTooShort;

  /// No description provided for @authSignInAction.
  ///
  /// In es, this message translates to:
  /// **'Iniciar sesión'**
  String get authSignInAction;

  /// No description provided for @authSignUpAction.
  ///
  /// In es, this message translates to:
  /// **'Crear cuenta'**
  String get authSignUpAction;

  /// No description provided for @authSwitchToSignUp.
  ///
  /// In es, this message translates to:
  /// **'¿No tienes cuenta? Crea una'**
  String get authSwitchToSignUp;

  /// No description provided for @authSwitchToSignIn.
  ///
  /// In es, this message translates to:
  /// **'¿Ya tienes cuenta? Inicia sesión'**
  String get authSwitchToSignIn;

  /// No description provided for @authShowPassword.
  ///
  /// In es, this message translates to:
  /// **'Mostrar contraseña'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In es, this message translates to:
  /// **'Ocultar contraseña'**
  String get authHidePassword;

  /// No description provided for @authConfirmEmailSent.
  ///
  /// In es, this message translates to:
  /// **'Te hemos enviado un correo para confirmar tu cuenta. Ábrelo y después inicia sesión.'**
  String get authConfirmEmailSent;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In es, this message translates to:
  /// **'Correo o contraseña incorrectos.'**
  String get authInvalidCredentials;

  /// No description provided for @authEmailNotConfirmed.
  ///
  /// In es, this message translates to:
  /// **'Confirma tu correo antes de iniciar sesión.'**
  String get authEmailNotConfirmed;

  /// No description provided for @authEmailInUse.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una cuenta con ese correo.'**
  String get authEmailInUse;

  /// No description provided for @authWeakPassword.
  ///
  /// In es, this message translates to:
  /// **'La contraseña es demasiado débil. Usa al menos 6 caracteres.'**
  String get authWeakPassword;

  /// No description provided for @authRateLimited.
  ///
  /// In es, this message translates to:
  /// **'Demasiados intentos. Espera un momento y vuelve a probar.'**
  String get authRateLimited;

  /// No description provided for @authNetworkError.
  ///
  /// In es, this message translates to:
  /// **'No hay conexión con el servidor. Revisa tu conexión e inténtalo de nuevo.'**
  String get authNetworkError;

  /// No description provided for @authNotConfigured.
  ///
  /// In es, this message translates to:
  /// **'El inicio de sesión no está configurado en esta versión.'**
  String get authNotConfigured;

  /// No description provided for @authUnknownError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo completar la operación. Inténtalo de nuevo.'**
  String get authUnknownError;

  /// No description provided for @authSignOut.
  ///
  /// In es, this message translates to:
  /// **'Cerrar sesión'**
  String get authSignOut;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ca', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ca':
      return AppLocalizationsCa();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
