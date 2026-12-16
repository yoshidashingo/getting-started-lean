import Std

namespace GettingStartedLean

-- 確保可能数が3個のとき、2つの結果から成否を読み取れますか。
#eval (3 - 3 : Nat)
#eval (3 - 5 : Nat)

-- TODO 失敗時にも残数を返す仮実装です。条件分岐を追加してください。
def reserve? (q free : Nat) : Option Nat := some (free - q)

#eval reserve? 0 3
#eval reserve? 3 3
#eval reserve? 5 3

-- TODO 3件の結果を example で検査し、次の2つを証明してください。
-- theorem reserve_success (q free remaining : Nat)
--     (h : reserve? q free = some remaining) : remaining + q = free := by
--   unfold reserve? at h
--   split at h
--   ...
--
-- theorem reserve_failure_iff (q free : Nat) : reserve? q free = none ↔ free < q := by
--   ...

end GettingStartedLean
