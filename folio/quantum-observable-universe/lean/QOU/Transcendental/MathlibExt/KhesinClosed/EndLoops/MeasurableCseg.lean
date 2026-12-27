import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.MeasurableMid

/-!
# The loops of a closed orbit as families: `measurable_cseg`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 measurable_cseg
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

omit [IsManifold I ∞ M] in
lemma measurable_cseg (hk : SmoothChart I k) {Z : Type*} [MeasurableSpace Z] {p q : Z → R3}
    {t : Z → ℝ}
    (hp : Measurable p) (hq : Measurable q) (ht : Measurable t) :
    Measurable fun z => cseg k (p z) (q z) (t z) :=
  hk.smooth_symm.continuous.measurable.comp (hp.add (ht.smul (hq.sub hp)))

end measurable

end

end MathlibExt.KhesinClosed
