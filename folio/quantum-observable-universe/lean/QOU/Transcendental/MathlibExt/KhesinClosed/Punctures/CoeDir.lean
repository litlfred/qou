import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.ExistsAngle

/-!
# The winding number on a disc with finitely many punctures: `coe_dir`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 coe_dir
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- The direction of `w` seen from `z`. -/
noncomputable def dir (z w : ℂ) : Circle := Circle.exp (Complex.arg (w - z))

lemma coe_dir {z w : ℂ} (h : w ≠ z) : (dir z w : ℂ) = (w - z) / ‖w - z‖ := by
  have h1 : (‖w - z‖ : ℂ) ≠ 0 := by
    rw [Complex.ofReal_ne_zero]; exact norm_ne_zero_iff.2 (sub_ne_zero.2 h)
  rw [dir, Circle.coe_exp, eq_div_iff h1, mul_comm]
  exact Complex.norm_mul_exp_arg_mul_I _

end MathlibExt.KhesinClosed
