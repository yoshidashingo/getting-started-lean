import GettingStartedLean.Answers.Ch08

namespace GettingStartedLean

def batch (s : Stock) (_ : List Nat) : Bool × Stock := (false, s)

-- 同値を片方向へ弱めると、成功する入力が一つもなくても証明できます。
theorem batch_success_iff (s : Stock) (qs : List Nat) :
    (batch s qs).1 = true → qs.sum ≤ s.free := by
  simp [batch]

theorem batch_success (s : Stock) (qs : List Nat) (h : (batch s qs).1 = true) :
    (batch s qs).2 = ⟨s.free - qs.sum, s.held + qs.sum⟩ := by
  simp [batch] at h

theorem batch_failure (s : Stock) (qs : List Nat) (_ : (batch s qs).1 = false) :
    (batch s qs).2 = s := rfl

theorem batch_total (s : Stock) (qs : List Nat) : total (batch s qs).2 = total s := rfl

end GettingStartedLean
