import GettingStartedLean.Answers.Ch04

namespace GettingStartedLean

structure Stock where
  free : Nat
  held : Nat
  deriving Repr, DecidableEq

def total (s : Stock) : Nat := s.free + s.held

-- TODO 成功時の更新に漏れがあります。内訳と合計の両方を確かめてください。
def hold (s : Stock) (q : Nat) : Stock :=
  match reserve? q s.free with
  | none => s
  | some remaining => ⟨remaining, s.held⟩

#eval hold ⟨5, 2⟩ 3
#eval hold ⟨5, 2⟩ 6
#eval total (hold ⟨5, 2⟩ 3)

-- TODO 修正後に合計の保存を証明します。
-- theorem hold_total (s : Stock) (q : Nat) : total (hold s q) = total s := by
--   simp only [hold, reserve?]
--   ...

-- TODO もう1つの実装を作ります。注文より1個多く引き当ててみてください。
-- def holdExtra (s : Stock) (q : Nat) : Stock := ...
-- #eval holdExtra ⟨5, 2⟩ 3
-- example (s : Stock) (q : Nat) : total (holdExtra s q) = total s := by
--   exact hold_total s ...

-- TODO 成功時の正確な内訳と、不足時に状態が変わらないことを証明します。
-- theorem hold_success (s : Stock) (q : Nat) (h : q ≤ s.free) : hold s q = ... := by
--   ...
-- theorem hold_failure (s : Stock) (q : Nat) (h : s.free < q) : hold s q = ... := by
--   ...

end GettingStartedLean
