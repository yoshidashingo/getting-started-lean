#!/usr/bin/env bash
set -euo pipefail

if (($# != 1)) || [[ ! -f "$1" ]]; then
  echo '使い方 bash docs/assessment/check-ch09.sh Practice/Ch09.lean' >&2
  exit 2
fi

grading_dir=$(mktemp -d)
trap 'rm -rf -- "$grading_dir"' EXIT
cp -- "$1" "$grading_dir/Candidate.lean"

printf '提出ファイルを検査します %s\n' "$1"
lake env lean -DwarningAsError=true --root="$grading_dir" -o "$grading_dir/Candidate.olean" "$grading_dir/Candidate.lean"

echo '固定の受け入れ例・定理・公理の依存先を検査します。'
LEAN_PATH="$grading_dir${LEAN_PATH:+:$LEAN_PATH}" lake env lean -DwarningAsError=true docs/assessment/Ch09.lean
