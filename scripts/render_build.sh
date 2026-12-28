#!/usr/bin/env bash
# Builds the Flutter web release for Render's static site build image,
# which does not ship Flutter. Pinned to the SDK version used in development.
set -euo pipefail

FLUTTER_VERSION="${FLUTTER_VERSION:-3.50.4}"
FLUTTER_DIR="/tmp/flutter"

if [ ! -x "$FLUTTER_DIR/bin/flutter" ]; then
  curl -fsSL \
    "https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz" \
    -o /tmp/flutter.tar.xz
  tar -xJf /tmp/flutter.tar.xz -C /tmp
fi

export PATH="$FLUTTER_DIR/bin:$PATH"
flutter config --no-analytics >/dev/null
flutter --version
flutter pub get
flutter build web --release --no-wasm-dry-run \
  --dart-define="SUPABASE_URL=${SUPABASE_URL:-}" \
  --dart-define="SUPABASE_ANON_KEY=${SUPABASE_ANON_KEY:-}"
