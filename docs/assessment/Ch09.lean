import Candidate
import Lean

namespace GettingStartedLean.Grading

-- 定理の文に出てくる語と、注文履歴の定義が教材のものかを先に確かめます。
run_cmd do
  let env ← Lean.getEnv
  let definitions := [``Stock, ``total, `GettingStartedLean.Action, `GettingStartedLean.step, `GettingStartedLean.run]
  for decl in definitions do
    let source := (env.getModuleIdxFor? decl).map (fun idx => env.header.moduleNames[idx.toNat]!)
    unless source.any (fun name => Lean.Name.isPrefixOf `GettingStartedLean.Answers name) do
      Lean.logError m!"{decl} の定義元が教材ではありません。GettingStartedLean.Answers の定義を使ってください。"

-- このファイルの式を固定し、Candidate だけを差し替えます。
theorem acceptance_empty : batch ⟨5, 0⟩ [] = (true, ⟨5, 0⟩) := by decide
theorem acceptance_zero : batch ⟨0, 2⟩ [0] = (true, ⟨0, 2⟩) := by decide
theorem acceptance_two_zeros : batch ⟨0, 2⟩ [0, 0] = (true, ⟨0, 2⟩) := by decide
theorem acceptance_within_stock : batch ⟨5, 0⟩ [2, 2] = (true, ⟨1, 4⟩) := by decide
theorem acceptance_exact_stock : batch ⟨5, 0⟩ [2, 3] = (true, ⟨0, 5⟩) := by decide
theorem acceptance_no_partial_hold : batch ⟨5, 0⟩ [4, 3] = (false, ⟨5, 0⟩) := by decide
theorem acceptance_held_stock_cannot_be_used : batch ⟨5, 2⟩ [4, 3] = (false, ⟨5, 2⟩) := by decide
theorem acceptance_existing_hold_is_kept : batch ⟨5, 2⟩ [2, 2] = (true, ⟨1, 6⟩) := by decide

theorem success_iff_available (s : Stock) (qs : List Nat) :
    (batch s qs).1 = true ↔ qs.sum ≤ s.free :=
  batch_success_iff s qs

theorem successful_state (s : Stock) (qs : List Nat) (h : (batch s qs).1 = true) :
    (batch s qs).2 = ⟨s.free - qs.sum, s.held + qs.sum⟩ :=
  batch_success s qs h

theorem unchanged_on_failure (s : Stock) (qs : List Nat) (h : (batch s qs).1 = false) :
    (batch s qs).2 = s :=
  batch_failure s qs h

theorem total_is_preserved (s : Stock) (qs : List Nat) :
    total (batch s qs).2 = total s :=
  batch_total s qs

#print axioms success_iff_available
#print axioms successful_state
#print axioms unchanged_on_failure
#print axioms total_is_preserved

run_cmd do
  let env ← Lean.getEnv
  let declarations := [``batch, ``batch_success_iff, ``batch_success, ``batch_failure, ``batch_total]
  for decl in declarations do
    let source := (env.getModuleIdxFor? decl).map (fun idx => env.header.moduleNames[idx.toNat]!)
    unless source == some `Candidate do
      throwError "{decl} を提出ファイルに定義してください。"
    for axiomName in ← Lean.collectAxioms decl do
      unless [``propext, ``Quot.sound, ``Classical.choice].contains axiomName do
        throwError "{decl} が追加の公理 {axiomName} に依存しています。"

end GettingStartedLean.Grading
