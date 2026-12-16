namespace GettingStartedLean
namespace Exercises.Ch03

-- TODO 定義を読み、3件の結果を予想してから実行してください。
def fee (amount : Nat) : Nat := if 5000 ≤ amount then 0 else 500

#eval fee 4999
#eval fee 5000
#eval fee 5001

-- TODO 下の骨組みをコメントから出し、simp に定義と仮定を渡してください。
-- theorem fee_free (amount : Nat) (h : 5000 ≤ amount) : fee amount = 0 := by
--   simp [...]
-- theorem fee_paid (amount : Nat) (h : amount < 5000) : fee amount = 500 := by
--   simp [...]

#check Nat.not_le_of_lt

-- TODO 3つの計算を example の等式として追加し、by decide で検査します。
-- TODO 証明が通ったら実装の ≤ を < に替え、各証明と計算に現れる変化を記録します。
-- 最後に条件を元に戻し、もう一度検査してください。

end Exercises.Ch03

end GettingStartedLean
