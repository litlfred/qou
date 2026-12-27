import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.FamConeLeg

/-!
# The loops of a closed orbit as families

The loops `legLoop` through a point of the chart are a family that is spread out off that point
(`fam_leg`). The paths through a middle point form a path system (`isPathSystem_midPath`).

Archimedean step: T1 fam_leg of bounded speed have bounded length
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

/-- **The unit loops** of the orbits. -/
theorem fam_leg {ξ : Field I M} (h : IsFieldOn I μ ξ) {g : ℝ → M → M} (hg : IsFlow ξ g) (z : R3) :
    Fam I ν (k.symm z) fun (p : Icc (0 : ℝ) 1) x => legLoop g (cone k ρ z) p x := by
  have h1 := fam_cone_leg hI hμ hν hk hρ z
  have hc := isPath_cone hk hρ z
  refine (fam_orbit h hν hg (k.symm z)).jn ((h1.comp (fun _ : Icc (0 : ℝ) 1 => ())
    (φ := fun p => g p) fun p => flow_pres h hν hg p).jn ((h1.comp (fun _ : Icc (0 : ℝ) 1 => ())
      (φ := fun _ x => x) fun _ => MeasurePreserving.id ν).rev) fun p x => ?_) fun p x => ?_
  · beta_reduce
    rw [(hc _).2.1, rev, sub_zero, (hc x).2.1]
  · beta_reduce
    rw [jn_left _ _ (by norm_num), mul_zero, (hc _).1, mul_one]

end families

end

end MathlibExt.KhesinClosed
