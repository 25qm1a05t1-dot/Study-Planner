#!/bin/sh
# ----------------------------------------------------------------------------
# Apache Maven Wrapper startup script (POSIX shell)
# ----------------------------------------------------------------------------
set -e
BASE_DIR="$(cd "$(dirname "$0")" && pwd)"
PROPS_FILE="$BASE_DIR/.mvn/wrapper/maven-wrapper.properties"
DISTRIBUTION_URL="$(grep -E '^distributionUrl=' "$PROPS_FILE" | cut -d'=' -f2- | tr -d '\r')"
DIST_FILE="$(basename "$DISTRIBUTION_URL")"
DIST_NAME="${DIST_FILE%-bin.zip}"
WRAPPER_HOME="${MAVEN_USER_HOME:-$HOME/.m2}/wrapper/dists/$DIST_NAME"
MVN_BIN="$WRAPPER_HOME/$DIST_NAME/bin/mvn"

if [ ! -x "$MVN_BIN" ]; then
  mkdir -p "$WRAPPER_HOME"
  ZIP_PATH="$WRAPPER_HOME/$DIST_FILE"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$DISTRIBUTION_URL" -o "$ZIP_PATH"
  elif command -v wget >/dev/null 2>&1; then
    wget -q "$DISTRIBUTION_URL" -O "$ZIP_PATH"
  else
    echo "Error: curl or wget is required to download Maven." >&2
    exit 1
  fi
  unzip -q -o "$ZIP_PATH" -d "$WRAPPER_HOME"
  rm -f "$ZIP_PATH"
  chmod +x "$MVN_BIN"
fi

exec "$MVN_BIN" "$@"
