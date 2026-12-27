import QOU.Transcendental.MathlibExt.KhesinClosed.RandomRung.MeasurableDet3

/-!
# A curve and a random segment: `measurable_rungU`

One step towards `random_rung`; see `RandomRung.lean`.

Archimedean step: T3 measurable_rungU
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open MathlibExt.AsymptoticLinking QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

noncomputable section

lemma measurable_rungU {Z : Type*} [MeasurableSpace Z] {E v w : Z → E3} {t : Z → ℝ}
    (hE : Measurable E) (hv : Measurable v) (hw : Measurable w) (ht : Measurable t) :
    Measurable fun z => rungU (E z) (v z) (w z) (t z) := by
  have h1 : Measurable fun z => E z - t z • w z := hE.sub (ht.smul hw)
  exact (((continuous_abs.measurable.comp (measurable_det3 h1 hv hw)).div
      (h1.norm.pow_const 3)).ennreal_ofReal).add
    (hv.norm.ennreal_ofReal.mul h1.norm.inv.ennreal_ofReal)

end

end MathlibExt.KhesinClosed
