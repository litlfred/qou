import QOU.Transcendental.MathlibExt.KhesinClosed.SplitPaths
import QOU.Transcendental.MathlibExt.KhesinClosed.RandomMiss
import QOU.Transcendental.MathlibExt.KhesinClosed.PathsTheorem

/-!
# Orbits with random cone points do not meet: `ae_coo_ne`

One step towards `ae_apart_random`; see `ApartPaths.lean`.

Archimedean step: T2 a `C¹` curve has volume zero
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M}

omit [CompactSpace M] [IsFiniteMeasure ν] in
/-- Two random points of a chart are almost surely different. -/
lemma ae_coo_ne [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ)
    (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) {π : Measure M} [IsProbabilityMeasure π]
    {C : ℝ≥0∞} (hC : C ≠ ⊤) (hπ : Rand ν k 1 C π) :
    ∀ᵐ w ∂(π.prod π), coo k 1 w.1 ≠ coo k 1 w.2 := by
  have hS : MeasurableSet {w : M × M | coo k 1 w.1 ≠ coo k 1 w.2} :=
    (measurableSet_eq_fun (measurable_coo.comp measurable_fst)
      (measurable_coo.comp measurable_snd)).compl
  refine (Measure.ae_prod_mem_iff_ae_ae_mem hS).2 (Eventually.of_forall fun w => ?_)
  exact ae_coo hI hμ hν hk hC hπ (Q := fun z => coo k 1 w ≠ z)
    ((measure_eq_zero_iff_ae_notMem.1 (measure_singleton (coo k 1 w))).mono
      fun z hz e => hz e.symm)

end

end MathlibExt.KhesinClosed
