import QOU.Transcendental.MathlibExt.KhesinClosed.Traces.AeApartProd

/-!
# Almost all pairs of closed orbits do not meet: `misses_orb`

One step towards `ae_apart_crv`; see `Traces.lean`.

Archimedean step: T2 misses_orb
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
variable [BorelSpace M] [CompactSpace M] [IsFiniteMeasure ν]
variable [IsManifold I ∞ M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
  {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)

omit [IsFiniteMeasure ν] in
include hν h hg in
lemma misses_orb (m : M) (T : ℝ) : Misses I ν m (orb g T) := fun e he _ => by
  filter_upwards [measure_eq_zero_iff_ae_notMem.1 (orbit_meets_null h hν hg he)] with x hx s _ t ht
    h2 using hx ⟨_, t, ht, h2⟩

end

end MathlibExt.KhesinClosed
