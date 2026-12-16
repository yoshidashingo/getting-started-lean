namespace GettingStartedLean.Answers.Ch01

-- 元の実装と証明を保存して比較します。
def shipQty (ordered stock : Nat) : Nat := min ordered stock

#eval shipQty 5 3
#eval shipQty 2 3

theorem shipQty_le_stock (ordered stock : Nat) : shipQty ordered stock ≤ stock := by
  exact Nat.min_le_right ordered stock

def badQty (ordered stock : Nat) : Nat := min ordered (max stock 3)

def reversedQty (ordered stock : Nat) : Nat := min stock ordered

-- 同じ2例では誤りが見えません。注文5個、在庫1個が反例です。

#eval (badQty 5 3, badQty 2 3, badQty 5 1)

example : badQty 5 1 > 1 := by decide

-- 引数を交換すると、元の exact で示せる式と目標がずれます。
theorem reversed_le_stock (ordered stock : Nat) : reversedQty ordered stock ≤ stock := by
  exact Nat.min_le_left stock ordered

theorem reversed_eq_original (ordered stock : Nat) :
    reversedQty ordered stock = shipQty ordered stock := by
  exact Nat.min_comm stock ordered

example : shipQty 5 1 = 1 := by decide

end GettingStartedLean.Answers.Ch01
