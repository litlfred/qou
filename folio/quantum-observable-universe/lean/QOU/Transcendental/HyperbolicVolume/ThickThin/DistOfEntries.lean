import QOU.Transcendental.HyperbolicVolume.ThickThin.DevBasePt

/-!
# Elements with bounded entries move the base point a bounded distance

Archimedean step: T3 dist_le_of_entries_le
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Bounded entries bound the distance.** -/
theorem dist_le_of_entries_le {g : SL2} {R : ℝ} (h0 : ‖e00 (ent g)‖ ≤ R) (h1 : ‖e01 (ent g)‖ ≤ R)
    (h2 : ‖e10 (ent g)‖ ≤ R) (h3 : ‖e11 (ent g)‖ ≤ R) :
    dist basePt (smulH g basePt) ≤ 4 * (R + 1) ^ 2 + 4 * R := by
  have hR := (norm_nonneg _).trans h0
  have e := dev_basePt g
  have a : ‖e00 (ent g) - 1‖ ≤ R + 1 := (norm_sub_le _ _).trans (by rw [norm_one]; linarith)
  have d : ‖e11 (ent g) - 1‖ ≤ R + 1 := (norm_sub_le _ _).trans (by rw [norm_one]; linarith)
  have a2 := pow_le_pow_left₀ (norm_nonneg _) a 2
  have b2 := pow_le_pow_left₀ (norm_nonneg _) h1 2
  have c2 := pow_le_pow_left₀ (norm_nonneg _) h2 2
  have d2 := pow_le_pow_left₀ (norm_nonneg _) d 2
  have t : (trE (ent g)).re ≤ R + R := by
    rw [trE, Complex.add_re]
    exact add_le_add ((Complex.re_le_norm _).trans h0) ((Complex.re_le_norm _).trans h3)
  have c : dist basePt (smulH g basePt) ≤ Real.cosh (dist basePt (smulH g basePt)) := by
    rw [Real.cosh_eq]
    have := Real.quadratic_le_exp_of_nonneg (dist_nonneg (x := basePt) (y := smulH g basePt))
    have := Real.exp_pos (-dist basePt (smulH g basePt))
    nlinarith [sq_nonneg (dist basePt (smulH g basePt) - 1)]
  have := Real.one_le_cosh (dist basePt (smulH g basePt))
  rw [dev, devE] at e
  nlinarith

end QOU.HyperbolicVolume
