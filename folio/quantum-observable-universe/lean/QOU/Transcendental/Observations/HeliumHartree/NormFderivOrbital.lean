import QOU.Transcendental.Observations.HeliumHartree.OrbitalAttraction

/-!
# `HeliumHartree`, step 6 of 10: `norm_fderiv_orbital`

Split from `QOU.Transcendental.Observations.HeliumHartree` so that each module carries one archimedean step.
The file's overview is in `HeliumHartree.lean`. Statement and proof unchanged.

Archimedean step: T3 norm_fderiv_orbital
-/

open MeasureTheory Set Real Module
namespace QOU.Observations.HeliumHartree
open QOU.Nuclear.FccBallCoulombLimit.Newton QOU.Observations.HeliumScaleBalance
  QOU.Observations.RydbergContentLadder
variable {c : ℝ}

theorem norm_fderiv_orbital (hc : 0 < c) {x : E3} (hx : x ≠ 0) :
    ‖fderiv ℝ (orbital c) x‖ = c * orbital c x := by
  have hn : DifferentiableAt ℝ (fun y : E3 => ‖y‖) x := (contDiffAt_norm ℝ hx (n := 1)).differentiableAt one_ne_zero
  have h : HasFDerivAt (orbital c)
      ((√(c ^ 3 / π) * (exp (-(c * ‖x‖)) * -c)) • fderiv ℝ (fun y : E3 => ‖y‖) x) x := by
    have h1 := ((hn.hasFDerivAt.const_mul c).neg.exp).const_mul √(c ^ 3 / π)
    convert h1 using 1
    all_goals try (funext w; rfl)
    ext v; simp; ring
  rw [h.fderiv, norm_smul, norm_fderiv_norm hn, mul_one, Real.norm_eq_abs, abs_mul, abs_mul,
    abs_neg, abs_of_pos hc, abs_of_pos (exp_pos _), abs_of_nonneg (sqrt_nonneg _), orbital]
  ring

end QOU.Observations.HeliumHartree
