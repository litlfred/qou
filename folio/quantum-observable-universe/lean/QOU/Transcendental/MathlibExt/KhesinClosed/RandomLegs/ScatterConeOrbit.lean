import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs.ScatterCone

/-!
# The unit loops through a random point: `scatter_cone_orbit`

One step towards `scatter_end`; see `RandomLegs.lean`.

Archimedean step: T2 a homothety multiplies volumes by a constant
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M]
  {ν : Measure M} {S : Type*}
variable [IsManifold I ∞ M] [CompactSpace M] [BorelSpace M] {μ : ThreeForm I M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M}
variable {π : Measure M} [IsProbabilityMeasure π] {c : ℝ≥0∞} (hk : SmoothChart I k)
  (hρ : Legs I ν k ρ) (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
  (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν)
include hk hρ hI hμ hν
variable {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g)
include h hg

/-- The cones at the points of the orbits. -/
theorem scatter_cone_orbit [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (p : ℝ) (w : M × M) => cone k ρ (coo k 1 w.2) (g p w.1) :=
  (scatter_cone hk hρ hI hμ hν hc hπ).comp (fun _ : ℝ => ()) (φ := fun p => Prod.map (g p) id)
    fun p => (flow_pres h hν hg p).prod (MeasurePreserving.id π)

end

end MathlibExt.KhesinClosed
