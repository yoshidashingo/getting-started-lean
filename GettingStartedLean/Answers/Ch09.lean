import GettingStartedLean.Answers.Ch08

namespace GettingStartedLean

-- 全量を確保できるなら、逐次処理と合計による更新は一致します。
theorem run_holds (s : Stock) (qs : List Nat) (h : qs.sum ≤ s.free) :
    run s (qs.map Action.hold) = ⟨s.free - qs.sum, s.held + qs.sum⟩ := by
  induction qs generalizing s with
  | nil => cases s; simp [run]
  | cons q qs ih =>
    simp only [List.sum_cons] at h
    have hq : q ≤ s.free := by omega
    have ht : qs.sum ≤ s.free - q := by omega
    simp only [List.map_cons, run, step]
    rw [hold_success s q hq]
    rw [ih _ ht]
    simp only [List.sum_cons]
    congr 1 <;> omega

def batch (s : Stock) (qs : List Nat) : Bool × Stock :=
  if qs.sum ≤ s.free then (true, run s (qs.map Action.hold)) else (false, s)

theorem batch_success_iff (s : Stock) (qs : List Nat) :
    (batch s qs).1 = true ↔ qs.sum ≤ s.free := by
  unfold batch
  split <;> simp_all

theorem batch_success (s : Stock) (qs : List Nat) (h : (batch s qs).1 = true) :
    (batch s qs).2 = ⟨s.free - qs.sum, s.held + qs.sum⟩ := by
  have hq := (batch_success_iff s qs).mp h
  simp [batch, hq, run_holds s qs hq]

theorem batch_failure (s : Stock) (qs : List Nat) (h : (batch s qs).1 = false) :
    (batch s qs).2 = s := by
  unfold batch at h ⊢
  split <;> simp_all

theorem batch_total (s : Stock) (qs : List Nat) : total (batch s qs).2 = total s := by
  unfold batch
  split <;> simp [run_total]

example : run ⟨5, 0⟩ [.hold 4, .hold 3] = ⟨1, 4⟩ := by decide
example : batch ⟨5, 0⟩ [] = (true, ⟨5, 0⟩) := by decide
example : batch ⟨0, 2⟩ [0] = (true, ⟨0, 2⟩) := by decide
example : batch ⟨0, 2⟩ [0, 0] = (true, ⟨0, 2⟩) := by decide
example : batch ⟨5, 0⟩ [2, 2] = (true, ⟨1, 4⟩) := by decide
example : batch ⟨5, 0⟩ [2, 3] = (true, ⟨0, 5⟩) := by decide
example : batch ⟨5, 0⟩ [4, 3] = (false, ⟨5, 0⟩) := by decide
example : batch ⟨5, 2⟩ [4, 3] = (false, ⟨5, 2⟩) := by decide
example : batch ⟨5, 2⟩ [2, 2] = (true, ⟨1, 6⟩) := by decide

end GettingStartedLean
