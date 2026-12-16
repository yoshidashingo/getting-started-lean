import GettingStartedLean.Answers.Ch07

namespace GettingStartedLean

theorem run_total (s : Stock) (ops : List Action) : total (run s ops) = total s := by
  -- sを固定すると、step s aから始める残りの履歴に帰納法の仮定を使えません。
  induction ops generalizing s with
  | nil => rfl
  | cons a ops ih => rw [run, ih, step_total]

end GettingStartedLean
