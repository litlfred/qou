import QOU.Transcendental.MathlibExt.KhesinClosed.RandomLegs.ScatterSeg

/-!
# The unit loops through a random point: `scatter_cone`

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

/-- **The cones with a random end point are spread out.** -/
theorem scatter_cone [IsFiniteMeasure ν] (hc : c ≠ ⊤) (hπ : Rand ν k 1 c π) :
    Scatter I (ν.prod π) ν fun (_ : Unit) (w : M × M) => cone k ρ (coo k 1 w.2) w.1 := by
  have h1 : Scatter I (ν.prod π) ν fun (_ : Unit) (w : M × M) => ρ w.1 :=
    ((hρ.fam (k.symm 0)).scatter (hρ.spread.imp fun C h => ⟨h.1, fun _ => h.2⟩)).comp
      (fun p : Unit => p) (φ := fun _ => Prod.fst) fun _ => measurePreserving_fst
  exact h1.jn (scatter_seg hk hρ hI hμ hν hc hπ) fun _ w =>
    (hρ.symm_tip w.1).symm.trans (cseg_zero _ _ _).symm

end

end MathlibExt.KhesinClosed
