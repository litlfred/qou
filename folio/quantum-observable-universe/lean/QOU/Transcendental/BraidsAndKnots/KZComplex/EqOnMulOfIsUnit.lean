import QOU.Transcendental.BraidsAndKnots.KZComplex.EqOnOfConvex
import QOU.Transcendental.BraidsAndKnots.AssociatorKZ
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# `KZComplex`, step 11 of 11: `eqOn_mul_of_isUnit`

Split from `QOU.Transcendental.BraidsAndKnots.KZComplex` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 eqOn_mul_of_isUnit
-/


namespace QOU.KZ.KZComplex

open Set Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

section Uniqueness


omit [CompleteSpace R] in
/-- **Connection constant from one invertible value.** If `G`, `X` solve on a convex `U` and `G(c)`
is a unit, then `X = G · (G(c)⁻¹ X(c))` on `U`. -/
theorem eqOn_mul_of_isUnit {Ω : ℂ → R} {U : Set ℂ} (hU : Convex ℝ U) (hΩ : ContinuousOn Ω U)
    {G X : ℂ → R} (hG : ∀ z ∈ U, HasDerivAt G (Ω z * G z) z)
    (hX : ∀ z ∈ U, HasDerivAt X (Ω z * X z) z) {c : ℂ} (hc : c ∈ U) (hu : IsUnit (G c)) :
    EqOn X (fun z => G z * (Ring.inverse (G c) * X c)) U :=
  eqOn_of_convex hU hΩ hX (fun z hz => by simpa [mul_assoc] using (hG z hz).mul_const _) hc
    (by rw [Ring.mul_inverse_cancel_left _ _ hu])


end Uniqueness
end QOU.KZ.KZComplex
