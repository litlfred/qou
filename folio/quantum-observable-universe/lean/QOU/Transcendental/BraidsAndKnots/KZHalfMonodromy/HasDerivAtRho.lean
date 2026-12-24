import QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy.EventuallyEqOfGauge

/-!
# `KZHalfMonodromy`, step 2 of 11: `hasDerivAt_rho`

Split from `QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidsAndKnots.KZHalfMonodromy`. Names and namespaces are unchanged.

Archimedean step: `hasDerivAt_rho`
-/

set_option autoImplicit false

namespace QOU.KZ.KZHalfMonodromy
open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

theorem hasDerivAt_rho {v : ℂ} (hv : v ≠ 0) : HasDerivAt rho ((v ^ 2)⁻¹) v := by
  have := (hasDerivAt_inv hv).const_sub 1
  have e : (rho : ℂ → ℂ) = fun x => 1 - x⁻¹ := by
    funext x; simp [rho, Ring.inverse_eq_inv']
  rw [e]; simpa using this

end QOU.KZ.KZHalfMonodromy
