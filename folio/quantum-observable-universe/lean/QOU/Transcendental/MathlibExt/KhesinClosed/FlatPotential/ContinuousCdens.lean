import QOU.Transcendental.MathlibExt.KhesinClosed.FlatPotential.CdensExp

/-!
# The flat angle has the weak derivative of a potential: `continuous_cdens`

One step towards `Fubini's`; see `FlatPotential.lean`.

Archimedean step: T2 continuous_cdens
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Matrix
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

lemma continuous_cdens : Continuous cdens := by unfold cdens; fun_prop

end

end MathlibExt.KhesinClosed
