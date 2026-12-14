namespace GettingStartedLean

-- 出荷数は、注文数と在庫数の小さい方にします。
def shipQty (ordered stock : Nat) : Nat := min ordered stock

-- 具体的な数値で、出荷数を確かめます。
#eval shipQty 5 3
#eval shipQty 2 3

-- 注文数と在庫数がいくつでも、出荷数は在庫数以下です。
theorem shipQty_le_stock (ordered stock : Nat) :
    shipQty ordered stock ≤ stock := by
  exact Nat.min_le_right ordered stock

end GettingStartedLean
