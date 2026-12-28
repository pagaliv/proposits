# Propòsits

App para definir y seguir tus propósitos anuales. Gratis, sin cuenta ni nube:
todo se guarda en el dispositivo. Disponible en castellano y catalán según el
idioma del sistema.

Este repo cubre M0 (esqueleto) y M1 (gestión de propósitos): listar, crear,
editar y archivar. Los check-ins llegan en M2.

## Requisitos

- Flutter estable (Dart 3) con soporte iOS/Android. En este equipo:
  `export PATH="$HOME/development/flutter/bin:$PATH"`.
- Xcode + simulador iOS para ejecutar en iPhone (solo macOS).

## Ejecutar

```bash
flutter pub get
flutter gen-l10n
dart run build_runner build
flutter run -d <dispositivo>   # p. ej. un simulador iOS
```

Para probar el idioma: en el simulador, Ajustes → General → Idioma y región.
La app sigue el idioma del sistema (es ↔ ca) en caliente.

## Tests y calidad

```bash
flutter analyze
flutter test
dart format --output=none --set-exit-if-changed .
```

No hay tests de UI en M1: la cobertura está en el dominio (`Goal`, enums) y en
el repositorio drift (`test/features/goals/`).

## Estructura

```
lib/
  app/            MaterialApp, router (go_router), tema
  core/           constantes, extensiones, tema (tokens de diseño)
  features/goals/
    data/         tablas drift, DAO, base de datos, repositorio
    domain/       Goal, enums, interfaz de repositorio, providers Riverpod
    presentation/ pantallas y widgets
  l10n/           ARB (app_es.arb, app_ca.arb) y código generado
```

## Convenciones

- Feature-first; dominio en inglés, UI en es/ca vía ARB. Ningún texto visible
  en el código: todo pasa por `context.l10n`.
- Tokens de diseño en `lib/core/theme` (`AppColors`, `AppSpacing`, `AppRadii`,
  `AppTypography`). Nada de colores o tamaños mágicos en pantallas.
- Riverpod con `riverpod_annotation`; drift para persistencia local.
- Tras cambiar providers, tablas o ARB: `dart run build_runner build` y
  `flutter gen-l10n`.
- Dependencias nuevas: solo con justificación. `material_ui` sustituye a
  `package:flutter/material.dart` en Flutter 3.50+.
- Código y comentarios en inglés; el análisis usa `very_good_analysis` sin
  avisos.
