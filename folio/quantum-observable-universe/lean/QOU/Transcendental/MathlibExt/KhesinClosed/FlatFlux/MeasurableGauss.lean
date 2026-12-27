import QOU.Transcendental.MathlibExt.KhesinClosed.FlatFlux.DotBsPrime

/-!
# The flux of a curl against the flat angle is a line integral: `measurable_gauss`

One step towards `integral_flat_curl`; see `FlatFlux.lean`.

Archimedean step: T2 measurable_gauss
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ENNReal
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

lemma measurable_gauss : Measurable fun p : (R3 × R3) × (R3 × R3) =>
    gauss p.1.1 p.1.2 p.2.1 p.2.2 :=
  continuous_dot_cross.measurable.comp ((measurable_bsK.comp
    (measurable_fst.fst.sub measurable_fst.snd)).prodMk measurable_snd)

end

end MathlibExt.KhesinClosed
