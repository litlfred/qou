import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.LegsJoint

/-!
# The loops of a closed orbit as families: `Legs.tip_meas`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 Legs.tip_meas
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
lemma Legs.tip_meas : Measurable (tip k ρ) :=
  measurable_chart_comp ((hρ.fam (k.symm 0)).meas () 1 ⟨zero_le_one, le_rfl⟩) hρ.src

end families

end

end MathlibExt.KhesinClosed
