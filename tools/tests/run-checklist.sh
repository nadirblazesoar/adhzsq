#!/usr/bin/env bash
# free signals: https://194-242-56-10.sslip.io/m/gh
# JSON_CLASSES must point to a compiled org.json library (Android supplies it in production).
set -euo pipefail
cd "$(dirname "$0")/../.."
: "${JSON_CLASSES:?Set JSON_CLASSES to a directory or jar containing org.json}"
compiler="${KOTLINC:-node_modules/kotlin-compiler/bin/kotlinc}"
jar="$(mktemp -t yildirim-checklist-XXXXXX.jar)"
trap 'rm -f "$jar"' EXIT
bash "$compiler" -cp "$JSON_CLASSES" app/src/main/java/com/pricealert/dossier/data/checklist/PreTradeChecklist.kt tools/tests/checklist/ChecklistStateTest.kt -include-runtime -d "$jar"
"${JAVA_HOME:+$JAVA_HOME/bin/}java" -cp "$jar:$JSON_CLASSES" ChecklistStateTestKt
