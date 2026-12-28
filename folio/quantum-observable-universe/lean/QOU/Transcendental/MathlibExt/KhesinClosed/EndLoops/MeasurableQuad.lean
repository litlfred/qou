import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.LegsTipMeas

/-!
# The loops of a closed orbit as families: `measurable_quad`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 measurable_quad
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

section families

variable [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
include hk hρ

omit [IsManifold I ∞ M] [CompactSpace M] in
lemma measurable_quad {Z : Type*} [MeasurableSpace Z] {x' x : Z → M} (hx' : Measurable x')
    (hx : Measurable x) (A B z : R3) (i : Fin 4) {t : Z → ℝ} (ht : Measurable t) :
    Measurable fun w => quad k ρ A B z (x' w) (x w) i (t w) := by
  have h1 := hρ.tip_meas.comp hx'
  have h2 := hρ.tip_meas.comp hx
  have h3 := measurable_mid h2 A B
  fin_cases i
  exacts [measurable_cseg hk h1 h3 ht, measurable_cseg hk h3 h2 ht,
    measurable_cseg hk measurable_const h2 ht, measurable_cseg hk h1 measurable_const ht]

end families

end

end MathlibExt.KhesinClosed
