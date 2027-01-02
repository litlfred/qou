import QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw.EucFractionTendstoZero
import QOU.Transcendental.MassTheory.CoordinationBulkCriterion
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic

/-!
# `HyperbolicSurfaceLaw`, step 9 of 14: `not_hasBulk_of_fraction_ge`

Split from `QOU.Transcendental.MassTheory.HyperbolicSurfaceLaw` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_hasBulk_of_fraction_ge
-/

set_option autoImplicit false


namespace QOU.Mass.HyperbolicSurfaceLaw

open Real Filter QOU.Mass.CoordinationBulkCriterion

/-- **A surface fraction bounded below by a positive constant refutes `HasBulk`.** Generic. -/
theorem not_hasBulk_of_fraction_ge (Asurf : ℝ → ℝ) (c : ℝ) (hc : 0 < c)
    (h : ∀ᶠ A in atTop, c ≤ Asurf A / A) : ¬ HasBulk Asurf := by
  rintro ⟨-, h0⟩
  obtain ⟨A₀, _, hA₀⟩ := h0 c hc
  obtain ⟨B, hB⟩ := Filter.eventually_atTop.mp h
  have h1 := hB (max A₀ B) (le_max_right _ _)
  have h2 := lt_of_le_of_lt (le_abs_self _) (hA₀ (max A₀ B) (le_max_left _ _))
  dsimp only at h2
  rw [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h2
  linarith

/-- The surface count of a hyperbolic-ball cluster under a radius assignment `Rof`: nucleon count
`A` extensive in volume, surface count extensive in area, so `A_surf = (S/V)(R(A)) · A`. -/
noncomputable def hypSurfaceCount (Rof : ℝ → ℝ) (A : ℝ) : ℝ :=
  hypArea (Rof A) / hypVol (Rof A) * A


end QOU.Mass.HyperbolicSurfaceLaw
