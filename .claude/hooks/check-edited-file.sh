#!/usr/bin/env bash
# Claude Code PostToolUse hook: syntax-check the file that was just edited.
# Exit 2 sends the error to Claude. A missing tool is not an error.

find_php() {
  if command -v php >/dev/null 2>&1; then
    echo php
    return
  fi
  # LocalWP bundles PHP on Windows without adding it to PATH.
  ls /c/Users/*/AppData/Roaming/Local/lightning-services/php-*/bin/win64/php.exe 2>/dev/null | head -n 1
}

PHP_BIN="$(find_php)"
[ -n "$PHP_BIN" ] || exit 0

FILE="$("$PHP_BIN" -r '$d = json_decode( stream_get_contents( STDIN ), true ); echo $d["tool_input"]["file_path"] ?? "";')"
[ -n "$FILE" ] && [ -f "$FILE" ] || exit 0

case "$FILE" in
  *.php)
    OUTPUT="$("$PHP_BIN" -l "$FILE" 2>&1)" || { echo "PHP syntax error: $OUTPUT" >&2; exit 2; }
    ;;
  *.js)
    command -v node >/dev/null 2>&1 || exit 0
    OUTPUT="$(node --check "$FILE" 2>&1)" || { echo "JavaScript syntax error: $OUTPUT" >&2; exit 2; }
    ;;
  *.json)
    "$PHP_BIN" -r 'json_decode( file_get_contents( $argv[1] ) ); exit( json_last_error() ? 1 : 0 );' "$FILE" || { echo "Invalid JSON: $FILE" >&2; exit 2; }
    ;;
esac

exit 0
