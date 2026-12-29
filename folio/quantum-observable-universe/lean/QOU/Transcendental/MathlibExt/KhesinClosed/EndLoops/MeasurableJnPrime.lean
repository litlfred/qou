import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.MeasurableCseg

/-!
# The loops of a closed orbit as families: `measurable_jn'`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 measurable_jn'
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

lemma measurable_jn' {Z Y : Type*} [MeasurableSpace Z] [MeasurableSpace Y] {f f' : Z → ℝ → Y}
    (h : Measurable fun z : Z × ℝ => f z.1 z.2) (h' : Measurable fun z : Z × ℝ => f' z.1 z.2) :
    Measurable fun z : Z × ℝ => jn (f z.1) (f' z.1) z.2 :=
  Measurable.ite (measurableSet_le measurable_snd measurable_const)
    (h.comp (measurable_fst.prodMk (measurable_snd.const_mul 2)))
      (h'.comp (measurable_fst.prodMk ((measurable_snd.const_mul 2).sub_const 1)))

end measurable

end

end MathlibExt.KhesinClosed
