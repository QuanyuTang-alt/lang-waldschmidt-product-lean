#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
prefix=$(lean --print-prefix)
config=$(mktemp "${TMPDIR:-/tmp}/lang-waldschmidt-comparator.XXXXXX")
trap 'rm -f "$config"' EXIT
python3 - "$config" "$prefix" <<'PY'
import json
import sys
from pathlib import Path

result, prefix = map(Path, sys.argv[1:])
config = json.loads(Path("comparator.json").read_text())
config["external_kernels"] = {"con-ron": [str(prefix / "bin" / "con-ron")]}
result.write_text(json.dumps(config), encoding="utf-8")
PY
lake comparator --config "$config" "$@"
