$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
cmake -S "$Root/module1_triage_core" -B "$Root/module1_triage_core/build" -DCMAKE_BUILD_TYPE=Release
cmake --build "$Root/module1_triage_core/build" --config Release
ctest --test-dir "$Root/module1_triage_core/build" -C Release --output-on-failure
Push-Location "$Root/module2_data_nlp_pipeline"
python -m unittest discover -s tests -v
python -m src.validator
python -m src.build_vector_index
$Engine = "$Root/module1_triage_core/build/triage_cli.exe"
if (-not (Test-Path $Engine)) { $Engine = "$Root/module1_triage_core/build/Release/triage_cli.exe" }
if (-not (Test-Path $Engine)) { throw "Could not find triage_cli.exe in the CMake build output." }
python -m src.eval_runner --engine $Engine
Pop-Location
Push-Location "$Root/module3_routing_proxy"
npm install --no-audit --no-fund --fetch-retries=2 --fetch-timeout=60000
npm test
Pop-Location
Push-Location "$Root/module4_web_gui"
npm install --no-audit --no-fund --fetch-retries=2 --fetch-timeout=60000
npm test
Pop-Location
Write-Host "All local build and test steps completed."
