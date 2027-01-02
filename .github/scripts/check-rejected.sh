#!/usr/bin/env bash
set -euo pipefail

grader=docs/assessment/Ch09.lean
log=$(mktemp)
trap 'rm -f -- "$log"' EXIT

# 使い方 expect_rejected 提出例 想定する文字列または定理名...
# 定理名は、採点ファイルのその定理の行でエラーが出たことを確かめます。
expect_rejected() {
  local candidate=$1 expected
  shift
  printf '不合格になることを確認します %s\n' "$candidate"
  if bash docs/assessment/check-ch09.sh "$candidate" >"$log" 2>&1; then
    printf '誤答例が合格しました %s\n' "$candidate" >&2
    return 1
  fi

  # 提出例そのものの検査で止まった場合は、採点の失敗と数えません。
  if ! grep -qF '固定の受け入れ例・定理・公理の依存先を検査します。' "$log"; then
    printf '固定の採点に進む前に失敗しました %s\n' "$candidate" >&2
    cat "$log" >&2
    return 1
  fi

  local failed
  failed=$(awk '
    FNR == NR { if (/^[^ ]/) owner = ($1 == "theorem" ? $2 : ""); owners[FNR] = owner; next }
    match($0, /Ch09\.lean:[0-9]+:[0-9]+: error/) {
      split(substr($0, RSTART, RLENGTH), part, ":")
      print owners[part[2]]
    }
  ' "$grader" "$log")
  for expected in "$@"; do
    if ! grep -qxF -- "$expected" <<<"$failed" && ! grep -F ': error' "$log" | grep -qF -- "$expected"; then
      printf '想定した理由で失敗していません %s（%s）\n' "$candidate" "$expected" >&2
      cat "$log" >&2
      return 1
    fi
  done
}

expect_rejected docs/assessment/AlwaysReject.lean acceptance_empty success_iff_available
expect_rejected docs/assessment/PartialHold.lean acceptance_no_partial_hold unchanged_on_failure
expect_rejected docs/assessment/UsesHeldStock.lean acceptance_held_stock_cannot_be_used success_iff_available
expect_rejected docs/assessment/RedefinesTotal.lean 'GettingStartedLean.total の定義元が教材ではありません'
echo '誤答例はすべて、想定した理由で不合格になりました。'
