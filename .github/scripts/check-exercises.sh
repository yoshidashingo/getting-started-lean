#!/usr/bin/env bash
set -euo pipefail
shopt -s nullglob

exercises=(docs/exercises/*.lean)
if ((${#exercises[@]} == 0)); then
  echo '配布用の演習がありません。docs/exercises/ を確認してください。' >&2
  exit 1
fi

printf '配布用の演習を %d 本確認します。\n' "${#exercises[@]}"
for exercise in "${exercises[@]}"; do
  printf '検査中 %s\n' "$exercise"
  if ! lake env lean -DwarningAsError=true "$exercise"; then
    printf '検査失敗 %s\n' "$exercise" >&2
    exit 1
  fi
done
