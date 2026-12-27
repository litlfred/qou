import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.IsPathSystemMidPath

/-!
# The loops of a closed orbit as families: `fam_cone_leg`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 fam_cone_leg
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
include hI hμ hν

omit [CompactSpace M] in
/-- The legs, continued to a point of the chart. -/
theorem fam_cone_leg (z : R3) : Fam I ν (k.symm z) fun (_ : Unit) x => cone k ρ z x := by
  obtain ⟨C, hC, h1⟩ := hρ.spread
  have h2 := fam_cone hI hμ hν hk (P := Unit) (u := fun _ x => ρ x 1)
    (fun _ => (hρ.fam (k.symm 0)).meas () 1 ⟨zero_le_one, le_rfl⟩) (fun _ => hρ.src) hC
    (fun _ => h1 1 ⟨zero_le_one, le_rfl⟩) z
  exact (hρ.fam (k.symm z)).jn h2 fun _ x => by
    exact (hρ.symm_tip x).symm.trans (cseg_zero _ _ _).symm

end families

end

end MathlibExt.KhesinClosed
