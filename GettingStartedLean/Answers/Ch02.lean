import GettingStartedLean.Shipping

namespace GettingStartedLean
namespace Answers.Ch02

-- 2つの上限を守っても、注文どおりの数を出荷できるとは限りません。
def zeroQty (_ordered _stock : Nat) : Nat := 0

theorem zero_le_stock (ordered stock : Nat) : zeroQty ordered stock ≤ stock := by
  exact Nat.zero_le stock

theorem zero_le_ordered (ordered stock : Nat) : zeroQty ordered stock ≤ ordered := by
  exact Nat.zero_le ordered

#eval (zeroQty 2 3, shipQty 2 3)

theorem shipQty_le_ordered (ordered stock : Nat) : shipQty ordered stock ≤ ordered := by
  exact Nat.min_le_left ordered stock

theorem shipQty_of_enough (ordered stock : Nat) (h : ordered ≤ stock) :
    shipQty ordered stock = ordered := by
  exact Nat.min_eq_left h

theorem shipQty_of_short (ordered stock : Nat) (h : stock ≤ ordered) :
    shipQty ordered stock = stock := by
  exact Nat.min_eq_right h

-- 常に0個を返す実装は在庫が十分なこの注文を満たしません。
example : zeroQty 2 3 ≠ 2 := by decide

-- 等しい場合は両方の前提を使えます。
example : shipQty 3 3 = 3 := shipQty_of_enough 3 3 (by decide)
example : shipQty 3 3 = 3 := shipQty_of_short 3 3 (by decide)

end Answers.Ch02

end GettingStartedLean
