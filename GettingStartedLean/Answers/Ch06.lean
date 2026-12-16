import GettingStartedLean.Answers.Ch05

namespace GettingStartedLean

inductive Action where
  | hold (q : Nat)
  | release (q : Nat)
  deriving Repr

-- 引当済みの数を超える解除は断ります。
def step (s : Stock) : Action → Stock
  | .hold q => hold s q
  | .release q => if q ≤ s.held then ⟨s.free + q, s.held - q⟩ else s

theorem release_success (s : Stock) (q : Nat) (h : q ≤ s.held) :
    step s (.release q) = ⟨s.free + q, s.held - q⟩ := by
  simp [step, h]

theorem release_failure (s : Stock) (q : Nat) (h : s.held < q) :
    step s (.release q) = s := by
  have hn : ¬ q ≤ s.held := by omega
  simp [step, hn]

theorem step_total (s : Stock) (a : Action) : total (step s a) = total s := by
  cases a with
  | hold q => exact hold_total s q
  | release q =>
    simp only [step]
    split <;> simp_all [total] <;> omega

example : step ⟨2, 3⟩ (.release 1) = ⟨3, 2⟩ := by decide
example : step ⟨2, 3⟩ (.release 2) = ⟨4, 1⟩ := by decide
example : step ⟨2, 3⟩ (.release 3) = ⟨5, 0⟩ := by decide
example : step ⟨2, 3⟩ (.release 4) = ⟨2, 3⟩ := by decide

end GettingStartedLean
