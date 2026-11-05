#!/bin/sh
cd "$(dirname "$0")" || exit 1
if ! command -v python3 >/dev/null 2>&1; then
  echo 'Python 3 is needed for this optional launcher. You can instead open editor.html in Chrome or Edge and choose Open website folder.'
  read -r answer
  exit 1
fi
open 'http://localhost:8765/editor.html'
python3 -m http.server 8765 --bind 127.0.0.1
