#!/usr/bin/env bash
# Reformat oral_args *.compare.json files with 2-space indentation,
# matching ScraperExampleTest's json.dump(..., indent=2).
set -euo pipefail
cd "$(dirname "$0")"

find tests/examples/oral_args -name '*.compare.json' -print0 |
  xargs -0 python3 -c '
import json, sys
for path in sys.argv[1:]:
    with open(path) as f:
        data = json.load(f)
    with open(path, "w") as f:
        json.dump(data, f, indent=2)
'
