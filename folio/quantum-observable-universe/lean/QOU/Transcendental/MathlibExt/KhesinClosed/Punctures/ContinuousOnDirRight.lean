import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarDisc

/-!
# The winding number on a disc with finitely many punctures: `continuousOn_dir_right`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 continuousOn_dir_right
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

lemma continuousOn_dir_right (z : ℂ) : ContinuousOn (dir z) {w | w ≠ z} :=
  continuousOn_dir.comp (f := fun w : ℂ => (z, w)) (by fun_prop) fun _ hw => hw

end MathlibExt.KhesinClosed
