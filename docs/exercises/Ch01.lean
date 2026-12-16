namespace GettingStartedLean.Exercises.Ch01

-- 最初は shipQty の定義だけを編集します。元の定義を控えてください。
def shipQty (ordered stock : Nat) : Nat := min ordered stock

#eval shipQty 5 3
#eval shipQty 2 3

theorem shipQty_le_stock (ordered stock : Nat) : shipQty ordered stock ≤ stock := by
  exact Nat.min_le_right ordered stock

-- TODO 定義を min ordered (max stock 3) に替え、型の不一致を観察します。
-- 注文5個、在庫1個を試し、実装を元に戻してください。

#eval shipQty 5 1

-- TODO 今度は定義を min stock ordered に替え、型の不一致を観察します。
-- こちらも条件が偽でしょうか。計算と #check で調べ、証明を直してください。

#check Nat.min_le_left
#check Nat.min_comm

-- TODO 次の骨組みをコメントから出し、交換後と元の定義の等しさを証明してください。
-- example (ordered stock : Nat) : shipQty ordered stock = min ordered stock := by
--   exact ...
-- エラーだけでは実装と証明のどちらを直すべきか決まりません。
end GettingStartedLean.Exercises.Ch01
