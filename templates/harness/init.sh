#!/usr/bin/env bash
set -euo pipefail

HARNESS="=== Harness Init ==="
ALL_OK=true

echo "$HARNESS"
echo "[1/4] Checking harness files"
for f in AGENTS.md README.md directives/ execution/ evals/ tests/ docs/; do
  if [ -e "$f" ]; then
    echo "  OK: $f"
  else
    echo "  MISSING: $f"
    ALL_OK=false
  fi
done

echo "[2/4] Checking OEM setup"
if command -v oem &>/dev/null; then
  echo "  OK: oem CLI found"
else
  echo "  WARN: oem CLI not installed"
  echo "    Install: uv tool install 'git+https://github.com/xpajonx/openempiric.git#subdirectory=packages/oem-knowledge[semantic]'"
fi

echo "[3/4] Running gate tests"
if [ -d tests/ ]; then
  if command -v pytest &>/dev/null; then
    python -m pytest tests/ -v --tb=short -q 2>&1 || ALL_OK=false
  else
    echo "  SKIP: pytest not found"
  fi
else
  echo "  SKIP: no tests/ directory"
fi

echo "[4/4] Checking evals"
if [ -d evals/ ]; then
  echo "  OK: evals/ found"
  for eval_dir in evals/*/; do
    [ -d "$eval_dir" ] && echo "    - $(basename "$eval_dir")"
  done
else
  echo "  WARN: no evals/ directory"
fi

echo ""
if [ "$ALL_OK" = true ]; then
  echo "$HARNESS All checks passed"
  exit 0
else
  echo "$HARNESS Some checks failed (non-fatal)"
  exit 0
fi
