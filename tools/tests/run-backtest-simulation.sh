#!/usr/bin/env bash
# free signals: https://194-242-56-10.sslip.io/m/gh
set -euo pipefail
cd "$(dirname "$0")/../.."
tmp="$(mktemp -d)"; trap 'rm -rf "$tmp"' EXIT
compiler="${KOTLINC:-node_modules/kotlin-compiler/bin/kotlinc}"
bash "$compiler" tools/tests/native-position-trace/Candle.kt tools/tests/backtest-simulation/SimulationTest.kt app/src/main/java/com/pricealert/dossier/backtest/SimulatedPosition.kt -include-runtime -d "$tmp/test.jar"
"${JAVA_HOME:+$JAVA_HOME/bin/}java" -jar "$tmp/test.jar"
