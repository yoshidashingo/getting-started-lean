import GettingStartedLean.Answers.Ch08

namespace GettingStartedLean

-- TODO 先に受け入れ例と、任意の注文で保証する条件を日本語で書きます。
-- 例を1つ選び、各店舗の引当を順に実行した結果と比べてみましょう。
#eval ([4, 3] : List Nat).sum
#eval [4, 3].map Action.hold
#eval run ⟨5, 0⟩ ([4, 3].map Action.hold)

-- TODO (成否, 処理後の状態) を返す関数を書きます。
-- def batch (s : Stock) (qs : List Nat) : Bool × Stock := ...
-- #eval batch ⟨5, 0⟩ [4, 3]
-- example : batch ⟨5, 0⟩ [4, 3] = ... := by decide

-- TODO 自分の受け入れ例を追加し、最初に書いた条件を定理にします。
-- 必要なら第9章のヒントから、補題の骨組みをここにコピーします。
#check hold_success
#check run_total

-- 検証メモ
-- どの入力を与えると誤った実装を見破れますか。
-- その誤りを検出する定理はどれですか。
-- このモデルで保証できないことは何ですか。
-- 提出用のコピーを保存したら、検証メモの任意演習で [0] と [0, 0] も検査できます。

end GettingStartedLean
