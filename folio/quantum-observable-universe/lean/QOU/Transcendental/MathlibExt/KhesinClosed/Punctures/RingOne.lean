import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.ContinuousRing

/-!
# The winding number on a disc with finitely many punctures: `ring_one`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 ring_one
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma ring_one (z : ℂ) (r : ℝ) : ring z r 1 = ring z r 0 := by
  simp [ring, Circle.exp_two_pi]

end MathlibExt.KhesinClosed
