import QOU.Transcendental.BraidsAndKnots.KZComplex.HasDerivAtCpowA
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 4 of 11: `isUnit_cpowA`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 isUnit_cpowA
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]


theorem isUnit_cpowA (A : R) (z : ℂ) : IsUnit (cpowA A z) := by
  have hr : ∀ y : R, y ∈ Metric.eball (0 : R) (NormedSpace.expSeries ℂ R).radius := fun y => by
    rw [NormedSpace.expSeries_radius_eq_top]; exact edist_lt_top _ _
  have e1 : cpowA A z * NormedSpace.exp (-(Complex.log z • A)) = 1 := by
    rw [cpowA, ← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℂ)
      ((Commute.refl _).neg_right) (hr _) (hr _), add_neg_cancel, NormedSpace.exp_zero]
  have e2 : NormedSpace.exp (-(Complex.log z • A)) * cpowA A z = 1 := by
    rw [cpowA, ← NormedSpace.exp_add_of_commute_of_mem_ball (𝕂 := ℂ)
      ((Commute.refl _).neg_left) (hr _) (hr _), neg_add_cancel, NormedSpace.exp_zero]
  exact ⟨⟨_, _, e1, e2⟩, rfl⟩


end QOU.KZ.KZComplex
