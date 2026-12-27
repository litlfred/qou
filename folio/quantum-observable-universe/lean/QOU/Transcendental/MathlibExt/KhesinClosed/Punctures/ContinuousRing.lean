import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.DirAdd

/-!
# The winding number on a disc with finitely many punctures: `continuous_ring`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 continuous_ring
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- The circle of radius `r` around `z`. -/
noncomputable def ring (z : ℂ) (r s : ℝ) : ℂ := z + r * Circle.exp (2 * π * s)

lemma continuous_ring (z : ℂ) : Continuous fun p : ℝ × ℝ => ring z p.1 p.2 := by
  have h1 : Continuous fun p : ℝ × ℝ => (Circle.exp (2 * π * p.2) : ℂ) :=
    continuous_subtype_val.comp (Circle.exp.continuous.comp (by fun_prop))
  unfold ring
  fun_prop

end MathlibExt.KhesinClosed
