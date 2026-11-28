#!/usr/bin/env bash
# Build de APK release para Chaski (Expo SDK 58 / RN 0.88).
#
# Uso:  bash scripts/build-apk.sh
#
# Por qué existe este script y no se llama a gradlew directo:
#   1. Carga .env en el entorno para que Metro embeba EXPO_PUBLIC_SUPABASE_URL
#      y EXPO_PUBLIC_SUPABASE_KEY dentro del bundle JS. Sin esto el APK
#      compila igual pero la app arranca sin backend.
#   2. Fija JAVA_HOME a JDK 17: RN 0.88 y AGP 9 lo requieren; con JDK 25
#      el build falla en la compilación de Kotlin.
#   3. Fija ANDROID_HOME al SDK local.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT"

# --- 1. Cargar .env sin imprimir secretos ---
if [[ -f .env ]]; then
  set -a
  # shellcheck disable=SC1091
  source .env
  set +a
  echo "== .env cargado =="
fi

if [[ -z "${EXPO_PUBLIC_SUPABASE_URL:-}" ]]; then
  echo "ERROR: EXPO_PUBLIC_SUPABASE_URL no está definida. Revisa .env" >&2
  exit 1
fi
echo "== Supabase URL: ${EXPO_PUBLIC_SUPABASE_URL%%/} (host presente) =="

# --- 2. Toolchain ---
export JAVA_HOME="C:/Program Files/Java/jdk-17"
export ANDROID_HOME="C:/Users/Andre/AppData/Local/Android/Sdk"
export ANDROID_SDK_ROOT="$ANDROID_HOME"
export PATH="$JAVA_HOME/bin:$PATH"

echo "== Java =="
"$JAVA_HOME/bin/java" -version 2>&1 | head -1
echo "== SDK =="
echo "$ANDROID_HOME"

# --- 3. Compilar ---
cd android
echo "== assembleRelease =="
./gradlew assembleRelease --no-daemon
