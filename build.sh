#!/bin/bash
# Build "EggTimer 2.alfredworkflow" in this folder. Double-click it to install.
set -euo pipefail
cd "$(dirname "$0")"
out="EggTimer 2.alfredworkflow"
rm -f "$out"
zip -qr "$out" . -x '.git/*' '.github/*' '*.alfredworkflow' 'build.sh' '.gitignore'
echo "Built $out"
