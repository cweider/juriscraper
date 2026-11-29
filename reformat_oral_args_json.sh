#!/usr/bin/env bash
# Reformat oral_args *.compare.json files with 2-space indentation,
# matching ScraperExampleTest's json.dump(..., indent=2).
set -euo pipefail
cd "$(dirname "$0")"

python3 - <<'PY'
import json
from pathlib import Path

for path in Path("tests/examples/oral_args").rglob("*.compare.json"):
    data = json.loads(path.read_text())
    path.write_text(json.dumps(data, indent=2))
PY
