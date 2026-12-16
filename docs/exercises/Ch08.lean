import GettingStartedLean.Answers.Ch07

namespace GettingStartedLean

#check step_total
#eval total (run ⟨5, 0⟩ [.hold 4, .hold 3, .release 2])

-- TODO 下の証明全体のコメントを外すと、最後の行で止まります。
-- rw [run] まで進め、ih の中と目標にある run の第1引数を比べます。
-- theorem run_total (s : Stock) (ops : List Action) :
--     total (run s ops) = total s := by
--   induction ops with
--   | nil => rfl
--   | cons a ops ih =>
--     rw [run]
--     rw [ih, step_total]

-- TODO 帰納法の仮定をどの状態にも使えるようにして証明を完成させます。
-- この定理から二重キャンセルの防止も言えるか、理由を書いてください。

end GettingStartedLean
