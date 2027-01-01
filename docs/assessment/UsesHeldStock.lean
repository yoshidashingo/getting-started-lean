import GettingStartedLean.Answers.Ch08

namespace GettingStartedLean

def batch (s : Stock) (qs : List Nat) : Bool × Stock :=
  if qs.sum ≤ total s then
    (true, run s (qs.map Action.hold))
  else
    (false, s)

-- 判定に使う値と、同値性の右辺の両方を同じように変えています。
theorem batch_success_iff (s : Stock) (qs : List Nat) :
    (batch s qs).1 = true ↔ qs.sum ≤ total s := by
  unfold batch
  split <;> simp_all

theorem batch_success (s : Stock) (qs : List Nat) (h : (batch s qs).1 = true) :
    (batch s qs).2 = run s (qs.map Action.hold) := by
  simp [batch, (batch_success_iff s qs).mp h]

theorem batch_failure (s : Stock) (qs : List Nat) (h : (batch s qs).1 = false) :
    (batch s qs).2 = s := by
  unfold batch at h ⊢
  split <;> simp_all

theorem batch_total (s : Stock) (qs : List Nat) : total (batch s qs).2 = total s := by
  unfold batch
  split <;> simp [run_total]

end GettingStartedLean
