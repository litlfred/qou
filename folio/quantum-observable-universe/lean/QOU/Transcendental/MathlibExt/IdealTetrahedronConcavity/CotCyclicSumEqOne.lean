import QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity.SinΓPos
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
import QOU.Core.OrderedRingConvexity

/-!
# `IdealTetrahedronConcavity`, step 7 of 12: `cot_cyclic_sum_eq_one`

Split from `QOU.Transcendental.MathlibExt.IdealTetrahedronConcavity` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cot_cyclic_sum_eq_one
-/


namespace IdealTetrahedronConcavity

open Real


/-! ## Identity 1 — the determinant is exactly 1 -/

/-- **`cot α cot β + cot β cot γ + cot γ cot α = 1` for `α + β + γ = π`.**

This is what makes `det H = 1` exactly, at every interior point.  Proved by
clearing denominators onto the sine addition formula: with
`sin(α+β) = sin γ` and `cos(α+β) = -cos γ`, the numerator collapses. -/
theorem cot_cyclic_sum_eq_one (t : AngleTriple) :
    Real.cos t.α / Real.sin t.α * (Real.cos t.β / Real.sin t.β)
      + Real.cos t.β / Real.sin t.β * (Real.cos t.γ / Real.sin t.γ)
      + Real.cos t.γ / Real.sin t.γ * (Real.cos t.α / Real.sin t.α) = 1 := by
  have sa := t.sin_α_pos; have sb := t.sin_β_pos; have sg := t.sin_γ_pos
  -- γ = π - (α + β), so sin γ = sin (α+β) and cos γ = -cos (α+β)
  have hγ : t.γ = Real.pi - (t.α + t.β) := by have := t.sum; linarith
  have hsin : Real.sin t.γ = Real.sin t.α * Real.cos t.β + Real.cos t.α * Real.sin t.β := by
    rw [hγ, Real.sin_pi_sub, Real.sin_add]
  have hcos : Real.cos t.γ = -(Real.cos t.α * Real.cos t.β - Real.sin t.α * Real.sin t.β) := by
    rw [hγ, Real.cos_pi_sub, Real.cos_add]
  field_simp
  rw [hsin, hcos]
  ring


end IdealTetrahedronConcavity
