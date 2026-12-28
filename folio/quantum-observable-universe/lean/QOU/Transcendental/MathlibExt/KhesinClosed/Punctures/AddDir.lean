import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.CoeDir

/-!
# The winding number on a disc with finitely many punctures: `add_dir`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 add_dir
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma add_dir (z w : ℂ) : z + ‖w - z‖ * (dir z w : ℂ) = w := by
  rcases eq_or_ne w z with rfl | h
  · simp
  · rw [dir, Circle.coe_exp, Complex.norm_mul_exp_arg_mul_I, add_sub_cancel]

end MathlibExt.KhesinClosed
