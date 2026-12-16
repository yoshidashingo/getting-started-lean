import GettingStartedLean.Shipping

namespace GettingStartedLean
namespace Exercises.Ch02

def zeroQty (_ordered _stock : Nat) : Nat := 0

example (ordered stock : Nat) : zeroQty ordered stock ≤ stock := by
  exact Nat.zero_le stock

example (ordered stock : Nat) : zeroQty ordered stock ≤ ordered := by
  exact Nat.zero_le ordered

#eval (zeroQty 2 3, shipQty 2 3)

-- TODO 期待する出荷数を先に日本語で書き、上限2つで十分か判断してください。
-- どんな前提なら何個を必ず出荷すべきでしょうか。等しい場合も考えます。

#check Nat.min_le_left
#check Nat.min_eq_left
#check Nat.min_eq_right

-- TODO コメントを外し、exact に渡す定理を補って最初の証明を完成させます。
-- example (ordered stock : Nat) : shipQty ordered stock ≤ ordered := by
--   exact ...
-- TODO 自分で決めた前提と等式を example に書き、上の定理で証明してください。
-- example (ordered stock : Nat) (h : ...) : ... := by
--   exact ...
-- TODO 常に0個を返す実装への反例と、注文数=在庫数の検査例も追加してください。
end Exercises.Ch02

end GettingStartedLean
