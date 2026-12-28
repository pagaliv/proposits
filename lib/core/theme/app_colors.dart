import 'package:material_ui/material_ui.dart';

abstract final class AppPalette {
  // Warm paper (light theme).
  static const cream = Color(0xFFFAF6EE);
  static const paper = Color(0xFFFFFDF8);
  static const sand = Color(0xFFF4EDE0);
  static const linen = Color(0xFFECE3D3);
  static const ink = Color(0xFF231F1A);
  static const inkSoft = Color(0xFF6B6257);
  static const line = Color(0xFFD6CBB9);
  static const lineSoft = Color(0xFFE7DECF);

  static const ember = Color(0xFFBA4A26);
  static const emberOn = Color(0xFFFFFBF7);
  static const emberSoft = Color(0xFFFBE0D4);
  static const emberInk = Color(0xFF5A1F0C);

  static const sage = Color(0xFF4F6D4A);
  static const sageOn = Color(0xFFFFFFFF);
  static const sageSoft = Color(0xFFDCE8D6);
  static const sageInk = Color(0xFF1C2E19);

  static const gold = Color(0xFFB58A2B);
  static const goldOn = Color(0xFFFFFFFF);
  static const goldSoft = Color(0xFFF6E6BF);
  static const goldInk = Color(0xFF3D2E08);

  static const errorLight = Color(0xFFB3261E);
  static const errorLightOn = Color(0xFFFFFFFF);
  static const errorLightSoft = Color(0xFFF9DEDC);
  static const errorLightInk = Color(0xFF410E0B);

  // Night (dark theme).
  static const night = Color(0xFF17140F);
  static const nightLow = Color(0xFF1E1A14);
  static const nightRaised = Color(0xFF24201A);
  static const nightHigh = Color(0xFF2D2820);
  static const moon = Color(0xFFF3ECE0);
  static const moonSoft = Color(0xFFB5AA9A);
  static const nightLine = Color(0xFF51483C);
  static const nightLineSoft = Color(0xFF3A342B);

  static const emberNight = Color(0xFFF08A63);
  static const emberNightOn = Color(0xFF3F1505);
  static const emberNightSoft = Color(0xFF5C2410);
  static const emberNightInk = Color(0xFFFFDCCF);

  static const sageNight = Color(0xFF9DBB95);
  static const sageNightOn = Color(0xFF163015);
  static const sageNightSoft = Color(0xFF2C4729);
  static const sageNightInk = Color(0xFFD5EBCF);

  static const goldNight = Color(0xFFE4C06A);
  static const goldNightOn = Color(0xFF3E2E06);
  static const goldNightSoft = Color(0xFF55430F);
  static const goldNightInk = Color(0xFFFAE7B7);

  static const errorDark = Color(0xFFF2B8B5);
  static const errorDarkOn = Color(0xFF601410);
  static const errorDarkSoft = Color(0xFF8C1D18);
  static const errorDarkInk = Color(0xFFF9DEDC);
}

@immutable
class GoalCategoryColors extends ThemeExtension<GoalCategoryColors> {
  const new({
    required this.health,
    required this.money,
    required this.studies,
    required this.work,
    required this.personal,
  });

  static const light = GoalCategoryColors(
    health: Color(0xFF467546),
    money: Color(0xFF8E6414),
    studies: Color(0xFF2F6F7E),
    work: Color(0xFFB5512F),
    personal: Color(0xFFA84A66),
  );

  static const dark = GoalCategoryColors(
    health: Color(0xFF8FBF88),
    money: Color(0xFFE0B75A),
    studies: Color(0xFF7BBAC7),
    work: Color(0xFFF08A63),
    personal: Color(0xFFE48CA6),
  );

  final Color health;
  final Color money;
  final Color studies;
  final Color work;
  final Color personal;

  @override
  GoalCategoryColors copyWith({
    Color? health,
    Color? money,
    Color? studies,
    Color? work,
    Color? personal,
  }) => GoalCategoryColors(
    health: health ?? this.health,
    money: money ?? this.money,
    studies: studies ?? this.studies,
    work: work ?? this.work,
    personal: personal ?? this.personal,
  );

  @override
  GoalCategoryColors lerp(ThemeExtension<GoalCategoryColors>? other, double t) {
    if (other is! GoalCategoryColors) return this;
    return GoalCategoryColors(
      health: Color.lerp(health, other.health, t)!,
      money: Color.lerp(money, other.money, t)!,
      studies: Color.lerp(studies, other.studies, t)!,
      work: Color.lerp(work, other.work, t)!,
      personal: Color.lerp(personal, other.personal, t)!,
    );
  }
}

@immutable
class AppColors extends ThemeExtension<AppColors> {
  const new({
    required this.background,
    required this.surface,
    required this.surfaceMuted,
    required this.surfaceStrong,
    required this.border,
    required this.borderSoft,
    required this.textPrimary,
    required this.textSecondary,
    required this.primary,
    required this.onPrimary,
    required this.primarySoft,
    required this.primaryInk,
    required this.secondary,
    required this.onSecondary,
    required this.secondarySoft,
    required this.secondaryInk,
    required this.accent,
    required this.onAccent,
    required this.accentSoft,
    required this.accentInk,
    required this.danger,
    required this.onDanger,
    required this.dangerSoft,
    required this.dangerInk,
    required this.categories,
  });

  static const light = AppColors(
    background: AppPalette.cream,
    surface: AppPalette.paper,
    surfaceMuted: AppPalette.sand,
    surfaceStrong: AppPalette.linen,
    border: AppPalette.line,
    borderSoft: AppPalette.lineSoft,
    textPrimary: AppPalette.ink,
    textSecondary: AppPalette.inkSoft,
    primary: AppPalette.ember,
    onPrimary: AppPalette.emberOn,
    primarySoft: AppPalette.emberSoft,
    primaryInk: AppPalette.emberInk,
    secondary: AppPalette.sage,
    onSecondary: AppPalette.sageOn,
    secondarySoft: AppPalette.sageSoft,
    secondaryInk: AppPalette.sageInk,
    accent: AppPalette.gold,
    onAccent: AppPalette.goldOn,
    accentSoft: AppPalette.goldSoft,
    accentInk: AppPalette.goldInk,
    danger: AppPalette.errorLight,
    onDanger: AppPalette.errorLightOn,
    dangerSoft: AppPalette.errorLightSoft,
    dangerInk: AppPalette.errorLightInk,
    categories: GoalCategoryColors.light,
  );

  static const dark = AppColors(
    background: AppPalette.night,
    surface: AppPalette.nightLow,
    surfaceMuted: AppPalette.nightRaised,
    surfaceStrong: AppPalette.nightHigh,
    border: AppPalette.nightLine,
    borderSoft: AppPalette.nightLineSoft,
    textPrimary: AppPalette.moon,
    textSecondary: AppPalette.moonSoft,
    primary: AppPalette.emberNight,
    onPrimary: AppPalette.emberNightOn,
    primarySoft: AppPalette.emberNightSoft,
    primaryInk: AppPalette.emberNightInk,
    secondary: AppPalette.sageNight,
    onSecondary: AppPalette.sageNightOn,
    secondarySoft: AppPalette.sageNightSoft,
    secondaryInk: AppPalette.sageNightInk,
    accent: AppPalette.goldNight,
    onAccent: AppPalette.goldNightOn,
    accentSoft: AppPalette.goldNightSoft,
    accentInk: AppPalette.goldNightInk,
    danger: AppPalette.errorDark,
    onDanger: AppPalette.errorDarkOn,
    dangerSoft: AppPalette.errorDarkSoft,
    dangerInk: AppPalette.errorDarkInk,
    categories: GoalCategoryColors.dark,
  );

  final Color background;
  final Color surface;
  final Color surfaceMuted;
  final Color surfaceStrong;
  final Color border;
  final Color borderSoft;
  final Color textPrimary;
  final Color textSecondary;
  final Color primary;
  final Color onPrimary;
  final Color primarySoft;
  final Color primaryInk;
  final Color secondary;
  final Color onSecondary;
  final Color secondarySoft;
  final Color secondaryInk;
  final Color accent;
  final Color onAccent;
  final Color accentSoft;
  final Color accentInk;
  final Color danger;
  final Color onDanger;
  final Color dangerSoft;
  final Color dangerInk;
  final GoalCategoryColors categories;

  @override
  AppColors copyWith({
    Color? background,
    Color? surface,
    Color? surfaceMuted,
    Color? surfaceStrong,
    Color? border,
    Color? borderSoft,
    Color? textPrimary,
    Color? textSecondary,
    Color? primary,
    Color? onPrimary,
    Color? primarySoft,
    Color? primaryInk,
    Color? secondary,
    Color? onSecondary,
    Color? secondarySoft,
    Color? secondaryInk,
    Color? accent,
    Color? onAccent,
    Color? accentSoft,
    Color? accentInk,
    Color? danger,
    Color? onDanger,
    Color? dangerSoft,
    Color? dangerInk,
    GoalCategoryColors? categories,
  }) => AppColors(
    background: background ?? this.background,
    surface: surface ?? this.surface,
    surfaceMuted: surfaceMuted ?? this.surfaceMuted,
    surfaceStrong: surfaceStrong ?? this.surfaceStrong,
    border: border ?? this.border,
    borderSoft: borderSoft ?? this.borderSoft,
    textPrimary: textPrimary ?? this.textPrimary,
    textSecondary: textSecondary ?? this.textSecondary,
    primary: primary ?? this.primary,
    onPrimary: onPrimary ?? this.onPrimary,
    primarySoft: primarySoft ?? this.primarySoft,
    primaryInk: primaryInk ?? this.primaryInk,
    secondary: secondary ?? this.secondary,
    onSecondary: onSecondary ?? this.onSecondary,
    secondarySoft: secondarySoft ?? this.secondarySoft,
    secondaryInk: secondaryInk ?? this.secondaryInk,
    accent: accent ?? this.accent,
    onAccent: onAccent ?? this.onAccent,
    accentSoft: accentSoft ?? this.accentSoft,
    accentInk: accentInk ?? this.accentInk,
    danger: danger ?? this.danger,
    onDanger: onDanger ?? this.onDanger,
    dangerSoft: dangerSoft ?? this.dangerSoft,
    dangerInk: dangerInk ?? this.dangerInk,
    categories: categories ?? this.categories,
  );

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      surfaceStrong: Color.lerp(surfaceStrong, other.surfaceStrong, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderSoft: Color.lerp(borderSoft, other.borderSoft, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      primaryInk: Color.lerp(primaryInk, other.primaryInk, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      onSecondary: Color.lerp(onSecondary, other.onSecondary, t)!,
      secondarySoft: Color.lerp(secondarySoft, other.secondarySoft, t)!,
      secondaryInk: Color.lerp(secondaryInk, other.secondaryInk, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      accentInk: Color.lerp(accentInk, other.accentInk, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      onDanger: Color.lerp(onDanger, other.onDanger, t)!,
      dangerSoft: Color.lerp(dangerSoft, other.dangerSoft, t)!,
      dangerInk: Color.lerp(dangerInk, other.dangerInk, t)!,
      categories:
          categories.lerp(other.categories, t) as GoalCategoryColors? ??
          categories,
    );
  }
}
