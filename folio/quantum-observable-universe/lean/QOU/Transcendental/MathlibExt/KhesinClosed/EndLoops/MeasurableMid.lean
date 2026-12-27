import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.QuadSeg

/-!
# The loops of a closed orbit as families: `measurable_mid`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 measurable_mid
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  [BorelSpace M] {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
  {μ : ThreeForm I M}

section measurable

lemma measurable_mid {Z : Type*} [MeasurableSpace Z] {w : Z → R3} (hw : Measurable w) (A B : R3) :
    Measurable fun z => mid A B (w z) :=
  measurable_const.add (((measurable_pi_apply (0 : Fin 3)).comp hw).smul measurable_const)

end measurable

end

end MathlibExt.KhesinClosed
