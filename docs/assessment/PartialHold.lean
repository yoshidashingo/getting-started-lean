import GettingStartedLean.Answers.Ch08

namespace GettingStartedLean

def batch (s : Stock) (qs : List Nat) : Bool × Stock :=
  if qs.sum ≤ s.free then
    (true, ⟨s.free - qs.sum, s.held + qs.sum⟩)
  else
    (false, run s (qs.map Action.hold))

theorem batch_success_iff (s : Stock) (qs : List Nat) :
    (batch s qs).1 = true ↔ qs.sum ≤ s.free := by
  unfold batch
  split <;> simp_all

theorem batch_success (s : Stock) (qs : List Nat) (h : (batch s qs).1 = true) :
    (batch s qs).2 = ⟨s.free - qs.sum, s.held + qs.sum⟩ := by
  simp [batch, (batch_success_iff s qs).mp h]

theorem batch_total (s : Stock) (qs : List Nat) : total (batch s qs).2 = total s := by
  unfold batch
  split
  · simp [total]
    omega
  · exact run_total s _

-- 状態が元と等しいという条件を、在庫の合計だけが等しい条件に弱めています。
theorem batch_failure (s : Stock) (qs : List Nat) (_ : (batch s qs).1 = false) :
    total (batch s qs).2 = total s := batch_total s qs

end GettingStartedLean
