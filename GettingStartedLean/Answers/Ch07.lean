import GettingStartedLean.Answers.Ch06

namespace GettingStartedLean

-- 断った操作があっても、残りの履歴は処理します。
def run (s : Stock) : List Action → Stock
  | [] => s
  | a :: ops => run (step s a) ops

example : run ⟨5, 0⟩ [] = ⟨5, 0⟩ := by decide
example : run ⟨5, 0⟩ [.hold 4, .hold 3, .release 2] = ⟨3, 2⟩ := by decide
example : run ⟨5, 0⟩ [.hold 3, .hold 4, .release 2] = ⟨4, 1⟩ := by decide
-- 注文IDは記録していません。同じ注文の二重キャンセルかは判定できません。
example : run ⟨0, 2⟩ [.release 1, .release 1] = ⟨2, 0⟩ := by decide

end GettingStartedLean
