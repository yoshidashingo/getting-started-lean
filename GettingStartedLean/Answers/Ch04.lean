import Std

namespace GettingStartedLean

-- 残数0での成功と、在庫不足での失敗を区別します。
def reserve? (q free : Nat) : Option Nat :=
  if q ≤ free then some (free - q) else none

theorem reserve_success (q free remaining : Nat)
    (h : reserve? q free = some remaining) : remaining + q = free := by
  unfold reserve? at h
  split at h <;> simp_all <;> omega

theorem reserve_failure_iff (q free : Nat) : reserve? q free = none ↔ free < q := by
  simp [reserve?]

example : reserve? 0 3 = some 3 := by decide
example : reserve? 3 3 = some 0 := by decide
example : reserve? 5 3 = none := by decide
example : 3 - 3 = 0 ∧ 3 - 5 = 0 := by decide

end GettingStartedLean
