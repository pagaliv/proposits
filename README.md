# Propòsits

Aplicación Flutter **iPhone-first** (también web/PWA) para definir y seguir
tus propósitos anuales. Gratis y sin anuncios. En iPhone los datos viven en tu
dispositivo, sin cuenta ni nube; en la **versión web** se inicia sesión con una
cuenta para ver los mismos propósitos desde cualquier dispositivo. Interfaz en
**castellano y catalán** según el idioma del sistema, con tema claro y oscuro.

> «Tu año, a tu ritmo.»

## Estado

| Módulo | Contenido | Estado |
| --- | --- | --- |
| **M0** | Esqueleto: router, i18n es/ca, tema con tokens, Riverpod, drift | ✅ |
| **M1** | Gestión de propósitos: listar, crear, editar y archivar | ✅ |
| **Web** | Versión navegador (PWA) con cuenta y sincronización en Supabase | ✅ |
| **M2** | Check-ins y progreso real | Próximo |

El resto de módulos previstos (recordatorios, fotos, export/import local,
estadísticas) llegarán después de M2.

## Qué hace hoy (M1)

- **Lista de propósitos activos** con color e icono de categoría, fecha límite,
  meta numérica y un marcador visual de progreso (los check-ins llegan en M2).
- **Propósitos por año**: cada propósito pertenece a un año (el actual o el que
  elijas, p. ej. el que viene) y la cabecera de la lista permite recorrer los
  años para consultar el historial de cada uno.
- **Crear y editar** con validación inline: título obligatorio, categoría
  (salud, dinero, estudios, trabajo, personal), tipo de seguimiento (hábito,
  meta numérica, hito, mixto), meta numérica opcional, fecha límite opcional y
  motivación opcional.
- **Detalle** con motivación, metadatos y espacio reservado para el progreso.
- **Archivar** con confirmación; los archivados desaparecen de la lista activa.
- **Persistencia local** en SQLite (drift) en iPhone: los datos sobreviven al
  reinicio.
- **Cuenta en la web**: registro e inicio de sesión con correo y contraseña;
  los propósitos se guardan por usuario en Supabase y se ven desde cualquier
  dispositivo.

## Stack

| Pieza | Para qué |
| --- | --- |
| [Flutter](https://flutter.dev) estable / Dart 3 | App multiplataforma con foco en iOS |
| [Riverpod](https://riverpod.dev) + `riverpod_annotation` / `riverpod_generator` | Estado e inyección de dependencias con codegen |
| [go_router](https://pub.dev/packages/go_router) | Navegación declarativa y rutas con parámetros (`/goals/:id/edit`) |
| [drift](https://drift.simonbinder.eu) + `drift_flutter` | SQLite tipado y reactivo, pensado para crecer con check-ins |
| `flutter_localizations` + `intl` | Textos es/ca desde ARB y formato de fechas y números |
| `http` | Llamadas REST a Supabase Auth y PostgREST en la versión web |
| `shared_preferences` | Guardar la sesión de la cuenta en el navegador |
| `uuid` | Identificadores de propósito |
| `very_good_analysis` | Análisis estático estricto, sin avisos |

`material_ui` es el paquete que Flutter 3.50+ usa para los widgets Material
(sustituye a `package:flutter/material.dart`).

## Puesta en marcha

Requisitos: Flutter estable con Dart 3. Para ejecutar en iPhone, macOS con
Xcode y un simulador iOS.

```bash
git clone https://github.com/pagaliv/proposits.git
cd proposits
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter run -d <dispositivo>   # p. ej. un simulador iOS
```

En este equipo Flutter no está en el `PATH`; antepón
`export PATH="$HOME/development/flutter/bin:$PATH"`.

### Probar idioma y tema

- **Idioma**: en el simulador, Ajustes → General → Idioma y región. La app
  sigue el idioma del sistema (es ↔ ca) en caliente; si el idioma no es
  ninguno de los dos, usa castellano.
- **Tema oscuro**: Ajustes → Desarrollador → Dark Appearance, o `Cmd+Shift+A`
  en el simulador.

### Versión web

Mismo código Dart; el repositorio de propósitos cambia solo en web
(`kIsWeb`): en lugar de SQLite local usa la cuenta de Supabase
(`SUPABASE_URL` y `SUPABASE_ANON_KEY` como `--dart-define`). Sin sesión, la
app redirige a `/login`. En escritorio la UI se centra en una columna de ancho
máximo 560 px.

```bash
flutter run -d chrome \
  --dart-define=SUPABASE_URL=<project-url> \
  --dart-define=SUPABASE_ANON_KEY=<anon-key>
flutter build web --release \
  --dart-define=SUPABASE_URL=<project-url> \
  --dart-define=SUPABASE_ANON_KEY=<anon-key>
```

## Configurar Supabase

1. Crea un proyecto gratuito en [supabase.com](https://supabase.com).
2. En *SQL Editor*, pega y ejecuta [`supabase/schema.sql`](supabase/schema.sql)
   (tabla `goals`, RLS por usuario y permisos). El script es idempotente:
   vuelve a ejecutarlo tras actualizar si ya tenías la tabla creada.
3. En *Authentication → Providers → Email*, deja activado Email. Si desactivas
   *Confirm email*, el registro entra directamente; si lo dejas activado, la
   app pide confirmar el correo antes de iniciar sesión.
4. Copia `Project URL` y la clave `anon public` (*Project Settings → API*) y
   pásalos a Render como `SUPABASE_URL` y `SUPABASE_ANON_KEY`.

## Despliegue en Render

En producción: https://proposits.onrender.com

El repo incluye [`render.yaml`](render.yaml) (Blueprint de Render) y
[`scripts/render_build.sh`](scripts/render_build.sh):

- **Tipo**: Static Site (`runtime: static`), publica `build/web`.
- **Build**: el script descarga Flutter `3.50.4` (fijado con la variable
  `FLUTTER_VERSION`), ejecuta `flutter pub get` y `flutter build web --release`
  pasando `SUPABASE_URL` y `SUPABASE_ANON_KEY` como `--dart-define`.
- **Variables**: `FLUTTER_VERSION`, `SUPABASE_URL`, `SUPABASE_ANON_KEY`.
- **Cabeceras COOP/COEP**: `Cross-Origin-Opener-Policy: same-origin` y
  `Cross-Origin-Embedder-Policy: require-corp` (se conservan para drift/OPFS).
- **Rewrite** `/*` → `/index.html` por si en el futuro se usan rutas sin hash.
- **Despliegue**: en Render, *New → Blueprint*, elige el repo
  `pagaliv/proposits` y aplica. Cada push a `main` reconstruye y publica.
  Si el nombre `proposits` ya está ocupado en Render, cambia `name` en
  `render.yaml` y la URL será `https://<name>.onrender.com`.

## Tests y calidad

```bash
flutter analyze
flutter test
dart format --output=none --set-exit-if-changed lib test
```

- `flutter analyze` sin avisos y `dart format` limpio.
- Tests unitarios de dominio (`Goal`, enums), del repositorio drift
  (`watchActiveGoals` por año, `watchGoal`, alta, edición, archivado y
  migración de esquema), del repositorio Supabase (mapeo, filtro por año, auth
  headers, reintento con refresh) y de la API de autenticación. En M1 no hay
  tests de UI en el repo.
- Al cambiar providers, tablas o ARB: `dart run build_runner build` y
  `flutter gen-l10n`.

## Estructura

```
lib/
  app/              MaterialApp, router (go_router)
  core/
    constants/      rutas
    extensions/     acceso a l10n, tema y colores desde BuildContext
    theme/          tokens de diseño: colores, espaciados, radios, tipografía
  features/auth/
    data/           API de Supabase Auth y almacén de sesión
    domain/         AuthSession y AuthController (Riverpod)
    presentation/   pantalla de inicio de sesión y registro
  features/goals/
    data/           tablas drift, DAO, base de datos, repositorios drift y Supabase
    domain/         Goal, enums, interfaz de repositorio, providers Riverpod
    presentation/   pantallas (lista, detalle, formulario) y widgets
  l10n/             ARB (app_es.arb, app_ca.arb) y código generado
assets/fonts/       Manrope y Space Grotesk (licencias OFL incluidas)
supabase/           schema.sql (tabla goals, RLS y permisos)
web/                index.html, manifest, iconos PWA y assets de drift
scripts/            build de Render
test/               tests de dominio y de repositorio
```

## Diseño

Identidad propia y cálida, lejos del morado por defecto:

- **Paleta**: crema, papel y arena como base; ámbar («ember»), salvia y oro
  como acentos. Tema oscuro con tonos noche cálidos.
- **Tipografía**: Space Grotesk para títulos y Manrope para texto, empaquetadas
  en `assets/fonts/` con sus licencias OFL.
- **Tokens** en `lib/core/theme`: `AppColors` (con `ThemeExtension` para
  colores de categoría), `AppSpacing`, `AppRadii`, `AppTypography`. Sin colores
  ni tamaños mágicos en las pantallas.
- **iOS**: respeta safe areas, tipografía y controles nativos; pensado para
  iPhone sin renunciar a ser multiplataforma.

## Privacidad

Sin telemetría y sin anuncios. En iPhone todo el estado se guarda en una base
SQLite local del dispositivo, sin cuenta ni servidores. En la web, la cuenta
(email y contraseña) y los propósitos se guardan en tu proyecto de Supabase,
aislados por usuario con RLS; la sesión se conserva en el navegador.

## Convenciones

- **Feature-first**; dominio en inglés, UI en es/ca vía ARB. Ningún texto
  visible hardcodeado: todo pasa por `context.l10n`.
- Código y comentarios en inglés; la UI en castellano y catalán.
- Riverpod con `riverpod_annotation`; drift para persistencia.
- Dependencias nuevas solo con justificación.

## Licencia

[MIT](LICENSE) © 2026 Pablo Galilea.
