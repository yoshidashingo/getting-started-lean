import GettingStartedLean.Answers.Ch04

namespace GettingStartedLean

structure Stock where
  free : Nat
  held : Nat
  deriving Repr, DecidableEq

def total (s : Stock) : Nat := s.free + s.held

def hold (s : Stock) (q : Nat) : Stock :=
  match reserve? q s.free with
  | none => s
  | some remaining => ⟨remaining, s.held + q⟩

theorem hold_success (s : Stock) (q : Nat) (h : q ≤ s.free) :
    hold s q = ⟨s.free - q, s.held + q⟩ := by simp [hold, reserve?, h]

theorem hold_failure (s : Stock) (q : Nat) (h : s.free < q) : hold s q = s := by
  have hn : ¬ q ≤ s.free := by omega
  simp [hold, reserve?, hn]

theorem hold_total (s : Stock) (q : Nat) : total (hold s q) = total s := by
  simp only [hold, reserve?]
  split <;> simp_all [total] <;> omega

example : hold ⟨5, 2⟩ 3 = ⟨2, 5⟩ := by decide
example : hold ⟨5, 2⟩ 6 = ⟨5, 2⟩ := by decide
-- 数量を取り違えても、合計の保存は証明できます。
def holdExtra (s : Stock) (q : Nat) : Stock := hold s (q + 1)

example (s : Stock) (q : Nat) : total (holdExtra s q) = total s := by
  exact hold_total s (q + 1)

example : holdExtra ⟨5, 2⟩ 3 = ⟨1, 6⟩ := by decide
example : holdExtra ⟨5, 2⟩ 3 ≠ hold ⟨5, 2⟩ 3 := by decide

end GettingStartedLean
