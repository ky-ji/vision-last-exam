#!/usr/bin/env bash
set -euo pipefail

tests_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
workspace="${VLE_WORKSPACE_DIR:-/workspace}"
log_dir="${VLE_LOG_DIR:-/logs/verifier}"
py_bin="${VLE_PYTHON:-python3}"

mkdir -p "$log_dir"
rm -f "$log_dir/reward.txt" "$log_dir/report.json"

"$py_bin" "$tests_dir/evaluate.py" \
  --pred "$workspace/answer.json" \
  --gt "$tests_dir/gt.json" \
  --reward "$log_dir/reward.txt" \
  --report "$log_dir/report.json"
