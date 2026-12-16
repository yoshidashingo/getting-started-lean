namespace GettingStartedLean
namespace Answers.Ch03

-- 金額は割引後、1円単位の自然数です。
def fee (amount : Nat) : Nat := if 5000 ≤ amount then 0 else 500

#eval fee 4999
#eval fee 5000
#eval fee 5001

example : fee 4999 = 500 := by decide
example : fee 5000 = 0 := by decide
example : fee 5001 = 0 := by decide

theorem fee_free (amount : Nat) (h : 5000 ≤ amount) : fee amount = 0 := by
  simp [fee, h]

theorem fee_paid (amount : Nat) (h : amount < 5000) : fee amount = 500 := by
  simp [fee, Nat.not_le_of_lt h]

def badFee (amount : Nat) : Nat := if 5000 < amount then 0 else 500

-- 「以上」を「より大きい」にすると境界だけがずれます。
example : badFee 5000 ≠ fee 5000 := by decide

-- 条件を厳しくしても、5,000円未満で有料という性質は残ります。
theorem badFee_paid (amount : Nat) (h : amount < 5000) : badFee amount = 500 := by
  simp [badFee, Nat.not_lt_of_ge (Nat.le_of_lt h)]

end Answers.Ch03

end GettingStartedLean
