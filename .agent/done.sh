#!/usr/bin/env bash
# Definition of done for this repo. Run by the Stop hook, by CI, and by humans.
# Every command must pass before an agent may report a task complete.
set -uo pipefail
cd "$(dirname "$0")/.."
fail=0
run() { echo "+ $*"; "$@" || { echo "FAILED: $*"; fail=1; }; }
PY=python3; [[ -x .venv/bin/python ]] && PY=.venv/bin/python
run "$PY" -m ruff check .
run "$PY" -m pytest -q
exit $fail
