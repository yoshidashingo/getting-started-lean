import GettingStartedLean.Answers.Ch05

namespace GettingStartedLean

inductive Action where
  | hold (q : Nat)
  | release (q : Nat)
  deriving Repr

-- この実装には見落としがあります。修正前にどこまで証明できるでしょうか。
def step (s : Stock) : Action → Stock
  | .hold q => hold s q
  | .release q => if 1 < q ∧ q ≤ s.held then ⟨s.free + q, s.held - q⟩ else s

#eval step ⟨2, 3⟩ (.release 2)
#eval step ⟨2, 3⟩ (.release 3)
#eval step ⟨2, 3⟩ (.release 4)

example : step ⟨2, 3⟩ (.release 2) = ⟨4, 1⟩ := by decide
example : step ⟨2, 3⟩ (.release 3) = ⟨5, 0⟩ := by decide
example : step ⟨2, 3⟩ (.release 4) = ⟨2, 3⟩ := by decide

-- TODO 合計の証明を完成させ、実装を直した後にも使えるか試してください。
-- theorem step_total (s : Stock) (a : Action) : total (step s a) = total s := by
--   cases a with
--   | hold q => exact hold_total s q
--   | release q =>
--     simp only [step]
--     split
--     ...

-- TODO 1個を解除する example を追加して、失敗した結果を控えます。
-- 次の2つの定理の結論を埋め、条件分岐を修正して証明を仕上げます。
-- theorem release_success (s : Stock) (q : Nat) (h : q ≤ s.held) :
--     step s (.release q) = ... := by
--   ...
-- theorem release_failure (s : Stock) (q : Nat) (h : s.held < q) :
--     step s (.release q) = ... := by
--   ...

end GettingStartedLean
