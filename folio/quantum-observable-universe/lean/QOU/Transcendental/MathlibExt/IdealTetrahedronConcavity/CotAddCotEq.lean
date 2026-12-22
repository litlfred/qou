import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.CotCyclicSumEqOne
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 8 of 12: `cot_add_cot_eq`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cot_add_cot_eq
-/


namespace IdealTetrahedronConcavity

open Real


/-! ## Identity 2 — the diagonal entries are negative -/

/-- **`cot α + cot γ = sin β / (sin α sin γ)`.**  Immediate from the sine
addition formula, since `α + γ = π - β`. -/
theorem cot_add_cot_eq (t : AngleTriple) :
    Real.cos t.α / Real.sin t.α + Real.cos t.γ / Real.sin t.γ
      = Real.sin t.β / (Real.sin t.α * Real.sin t.γ) := by
  have sa := t.sin_α_pos; have sg := t.sin_γ_pos
  have hβ : t.β = Real.pi - (t.α + t.γ) := by have := t.sum; linarith
  have hsin : Real.sin t.β = Real.sin t.α * Real.cos t.γ + Real.cos t.α * Real.sin t.γ := by
    rw [hβ, Real.sin_pi_sub, Real.sin_add]
  field_simp
  rw [hsin]; ring


end IdealTetrahedronConcavity
