import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.ContinuousOnDir

/-!
# The winding number on a disc with finitely many punctures: `dir_add`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 dir_add
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma dir_add {z : ℂ} {r : ℝ} (hr : 0 < r) (u : Circle) : dir z (z + r * u) = u := by
  have h1 : z + r * (u : ℂ) ≠ z := by
    simp [hr.ne', u.coe_ne_zero]
  refine Circle.ext ?_
  rw [coe_dir h1, add_sub_cancel_left, norm_mul, Circle.norm_coe, mul_one, Complex.norm_real,
    Real.norm_of_nonneg hr.le]
  have : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hr.ne'
  field_simp

end MathlibExt.KhesinClosed
