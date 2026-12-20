import QOU.Transcendental.BraidsAndKnots.KZ4.Curvature

/-! Chain step of `QOU.Transcendental.BraidsAndKnots.KZ4`: `hasDerivAt_w_s`. Statement and proof unchanged. -/

namespace QOU.KZ.KZ4
open Set
variable {R : Type*} [NormedRing R]
open Res
variable [NormedAlgebra ℂ R] {t : Res R}
variable (t)

theorem hasDerivAt_w_s (e a : ℝ) : HasDerivAt (fun a => 1 - e * (1 - a)) e a := by
  simpa using (((hasDerivAt_id' a).const_sub 1).const_mul e).const_sub 1

end QOU.KZ.KZ4
