import GettingStartedLean.Answers.Ch06

namespace GettingStartedLean

-- TODO 先頭しか処理しない仮実装です。残りの操作も順番に処理してください。
def run (s : Stock) : List Action → Stock
  | [] => s
  | a :: _ => step s a

#eval run ⟨5, 0⟩ []
#eval run ⟨5, 0⟩ [.hold 4, .hold 3, .release 2]
#eval run ⟨5, 0⟩ [.hold 3, .hold 4, .release 2]

-- TODO 空の履歴に続けて、上の2通りを example として追加します。
example : run ⟨5, 0⟩ [] = ⟨5, 0⟩ := by decide

-- TODO 注文AとBが各1個を引当済みです。AとBの解除、Aを2回解除する
-- 場合のそれぞれを List Action で表し、期待する残数と比べてください。
-- #eval run ⟨0, 2⟩ [...]

end GettingStartedLean
