import QOU.Transcendental.MassTheory.FHWExponentWindow.BfhwWindowMobiusUnique
import QOU.Transcendental.MassTheory.MobiusMutualChannel
import QOU.Transcendental.MassTheory.MobiusMutualChannel.MobiusB3DiffersForcesSepDiffer
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.FHWExponentWindowAlgebra

/-!
# `FHWExponentWindow`, step 3 of 3: `neg_two_satisfies_both`

Split from `QOU.Transcendental.MassTheory.FHWExponentWindow` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 neg_two_satisfies_both
-/


namespace QOU.FHWExponentWindow

open QOU.MobiusMutualChannel


/-- The converse half: `−2` really does satisfy both criteria, so the
    intersection is the nonempty set `{−2}` rather than empty. -/
theorem neg_two_satisfies_both :
    BFHWWindow (-2) ∧ MobiusInvariantKernel (fun d => d ^ (-2 : ℝ)) := by
  refine ⟨neg_two_mem_bfhwWindow, ?_⟩
  have hrpow : ∀ x : ℝ, 0 < x → x ^ (-2 : ℝ) = 1 / x ^ 2 := by
    intro x hx
    rw [show (-2 : ℝ) = ((-2 : ℤ) : ℝ) by norm_num, Real.rpow_intCast]
    simp
    try norm_cast
  intro d da db hd hda hdb
  have hq : (0:ℝ) < d / (da * db) := by positivity
  simp only [hrpow _ hq, hrpow _ hd]
  have hd' : d ≠ 0 := ne_of_gt hd
  have hda' : da ≠ 0 := ne_of_gt hda
  have hdb' : db ≠ 0 := ne_of_gt hdb
  field_simp


end QOU.FHWExponentWindow
