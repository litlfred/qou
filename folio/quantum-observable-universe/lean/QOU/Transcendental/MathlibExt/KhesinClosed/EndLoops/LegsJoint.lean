import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.MeasurableJnPrime

/-!
# The loops of a closed orbit as families: `Legs.joint`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 Legs.joint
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

include hρ in
omit [IsManifold I ∞ M] [CompactSpace M] in
lemma Legs.joint : Measurable fun z : M × ℝ => ρ z.1 z.2 := by
  have h1 := measurable_cut ((hρ.fam (k.symm 0)).meas ()) fun x =>
    continuousOn_of_piecewise (hρ.piecewise x)
  have h2 : (fun z : M × ℝ => ρ z.1 z.2) = fun z => ρ z.1 (KhesinClosed.cut z.2) :=
    funext fun z => hρ.cut z.1 z.2
  rw [h2]; exact h1

end families

end

end MathlibExt.KhesinClosed
