#!/bin/bash
# Installs your own AI assistant on this Mac, then asks you to name it and set it up.
# Everything goes in ~/.assistant, plus two small apps in ~/Applications. Remove it any time with:  assistant uninstall
set -euo pipefail
BASE="${ASSISTANT_URL:-https://raw.githubusercontent.com/prodsha5k-rgb/open-jarvis/main}"
DIR="$HOME/.assistant"

say_() { printf '\033[1;35m%s\033[0m\n' "$*"; }
die() { printf '\033[1;31m%s\033[0m\n' "$*" >&2; exit 1; }

main() {
  [ "$(uname -s)" = "Darwin" ] || die "This only runs on a Mac."
  [ "$(sw_vers -productVersion | cut -d. -f1)" -ge 13 ] || die "This needs macOS 13 or newer."
  [ "$(id -u)" != 0 ] || die "Run this without sudo."
  [ "$(df -g "$HOME" | awk 'NR==2 {print $4}')" -ge 2 ] || die "This needs about 2 GB of free space."
  { : < /dev/tty; } 2>/dev/null || die "Open the Terminal app and run this there: it needs to ask you a few questions."

  say_ "Setting up your assistant. This takes a few minutes."
  mkdir -p "$DIR/bin" "$DIR/data"; chmod 700 "$DIR" "$DIR/data"
  TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT

  echo "1/3  Getting the assistant..."
  curl -fsSL "$BASE/assistant.tar.gz" -o "$TMP/a.tgz" || die "Couldn't download it. Check your internet and try again."
  echo "53434755281ad02ca4126f74865119897d574992aac408bf8bfeadd530dbf796  $TMP/a.tgz" | shasum -a 256 -c - >/dev/null 2>&1 || die "The download was damaged or changed. Nothing was installed. Try again."
  mkdir "$TMP/kit"; tar -xzf "$TMP/a.tgz" -C "$TMP/kit"
  rm -rf "$DIR/kit"; mv "$TMP/kit" "$DIR/kit"
  echo "$BASE" > "$DIR/source"

  echo "2/3  Getting Python (only for the assistant, nothing on your Mac changes)..."
  if [ ! -x "$DIR/bin/uv" ]; then
    curl -fsSL https://astral.sh/uv/install.sh -o "$TMP/uv.sh" || die "Couldn't download the Python installer. Try again."
    UV_UNMANAGED_INSTALL="$DIR/bin" sh "$TMP/uv.sh" >/dev/null 2>&1 || die "The Python installer failed. Try again."
  fi
  export UV_PYTHON_INSTALL_DIR="$DIR/python" UV_CACHE_DIR="$TMP/uv-cache"
  [ -x "$DIR/venv/bin/python" ] || "$DIR/bin/uv" venv -q --managed-python --python 3.12 "$DIR/venv"

  echo "3/3  Installing its parts..."
  "$DIR/bin/uv" pip install -q --python "$DIR/venv/bin/python" -r "$DIR/kit/requirements.txt" || die "Installing the parts failed. Run the same command again."

  ln -sf "$DIR/kit/assistant" "$DIR/bin/assistant"
  "$DIR/venv/bin/python" "$DIR/kit/setup.py" install < /dev/tty
}
main "$@"
