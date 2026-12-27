import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs.ScatterLeg

/-!
# The unit loops through a random point

A segment of a chart with two independent random ends is spread out over the manifold
(`scatter_seg`). So the unit loops of the orbits, closed through a random point of the chart, are
spread out (`scatter_leg`), and the same is true for the two cones of the end loops
(`scatter_end`).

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

/-- **The cones of the end loops through a random point are spread out.** -/
theorem scatter_end [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (T : ℝ) (w : M × M) => jn (cone k ρ (coo k 1 w.2) w.1)
      (rev 1 (cone k ρ (coo k 1 w.2) (g T w.1))) := by
  have h2 := scatter_cone_orbit hk hρ hI hμ hν h hg hc hπ
  have hcn := isPath_cone hk hρ
  refine ((scatter_cone hk hρ hI hμ hν hc hπ).comp (fun _ : ℝ => ()) (φ := fun _ => id)
    fun _ => MeasurePreserving.id _).jn h2.rev fun T w => ?_
  simp only [id]
  rw [(hcn _ _).2.1, rev, sub_zero, (hcn _ _).2.1]

end

end MathlibExt.KhesinClosed
