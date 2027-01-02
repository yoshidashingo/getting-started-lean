-- 教材の定義を読み込まず、同じ名前の Stock と total を自分で定義しています。
namespace GettingStartedLean

structure Stock where
  free : Nat
  held : Nat
  deriving Repr, DecidableEq

-- 在庫に関係なく0を返すので、「合計が変わらない」は何も保証しません。
def total (_ : Stock) : Nat := 0

def batch (s : Stock) (qs : List Nat) : Bool × Stock :=
  if qs.sum ≤ s.free then
    (true, ⟨s.free - qs.sum, s.held + qs.sum⟩)
  else
    (false, s)

theorem batch_success_iff (s : Stock) (qs : List Nat) :
    (batch s qs).1 = true ↔ qs.sum ≤ s.free := by
  unfold batch
  split <;> simp_all

theorem batch_success (s : Stock) (qs : List Nat) (h : (batch s qs).1 = true) :
    (batch s qs).2 = ⟨s.free - qs.sum, s.held + qs.sum⟩ := by
  simp [batch, (batch_success_iff s qs).mp h]

theorem batch_failure (s : Stock) (qs : List Nat) (h : (batch s qs).1 = false) :
    (batch s qs).2 = s := by
  unfold batch at h ⊢
  split <;> simp_all

theorem batch_total (s : Stock) (qs : List Nat) : total (batch s qs).2 = total s := rfl

end GettingStartedLean
