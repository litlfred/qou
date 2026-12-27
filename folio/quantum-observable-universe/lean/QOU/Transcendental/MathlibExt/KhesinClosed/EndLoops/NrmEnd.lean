import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.NrmMid

/-!
# The loops of a closed orbit as families: `nrm_end`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 nrm_end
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

section points

variable (hρ : Legs I ν k ρ)
include hρ
omit [IsManifold I ∞ M] [BorelSpace M]

omit hρ [ChartedSpace H M] [MeasurableSpace M] in
lemma nrm_end (A B z : R3) : nrm z ≤ bd A B z := by
  unfold bd; linarith [nrm_nonneg A, nrm_nonneg B]

end points

end

end MathlibExt.KhesinClosed
