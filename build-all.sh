#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cmake -S "$ROOT/module1_triage_core" -B "$ROOT/module1_triage_core/build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$ROOT/module1_triage_core/build" --parallel
ctest --test-dir "$ROOT/module1_triage_core/build" --output-on-failure
(cd "$ROOT/module2_data_nlp_pipeline" && python3 -m unittest discover -s tests -v && python3 -m src.validator && python3 -m src.build_vector_index && python3 -m src.eval_runner --engine "$ROOT/module1_triage_core/build/triage_cli")
(cd "$ROOT/module3_routing_proxy" && npm install --no-audit --no-fund --fetch-retries=2 --fetch-timeout=60000 && npm test)
(cd "$ROOT/module4_web_gui" && npm install --no-audit --no-fund --fetch-retries=2 --fetch-timeout=60000 && npm test)
printf '\nAll local build and test steps completed.\n'
