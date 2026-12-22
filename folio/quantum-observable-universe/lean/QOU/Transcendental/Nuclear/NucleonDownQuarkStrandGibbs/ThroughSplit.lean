import QOU.Transcendental.Nuclear.NucleonDownQuarkStrandGibbs
import QOU.Nuclear.NucleonDownQuarkStrand
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `NucleonDownQuarkStrandGibbs`, step 2 of 3: `through_split`

Split from `QOU.Transcendental.Nuclear.NucleonDownQuarkStrandGibbs` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 through_split
-/


namespace QOU.Nuclear.NucleonDownQuarkStrand


/-- Through reading: `E·log(q/q⁻¹) = 2E·log q` (the existing `K`-weight cell). -/
theorem through_split (q E : ℝ) (hq : 0 < q) :
    E * Real.log (q / q⁻¹) = 2 * E * Real.log q := by
  have : q / q⁻¹ = q ^ 2 := by field_simp
  rw [this, Real.log_pow]; push_cast; ring


end QOU.Nuclear.NucleonDownQuarkStrand
