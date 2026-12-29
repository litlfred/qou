import QOU.Transcendental.MathlibExt.KhesinClosed.LegQuad.QuadIn

/-!
# Linking numbers with the quadrilaterals of the end loops: `bd_nonneg`

One step towards `leg_quad`; see `LegQuad.lean`.

Archimedean step: T2 bd_nonneg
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

section quads

variable (hμ : IsVolumeForm μ) (hk : SmoothChart I k) (hρ : Legs I ν k ρ)

lemma bd_nonneg (A B z : R3) : 0 ≤ bd A B z := by
  unfold bd; linarith [nrm_nonneg A, nrm_nonneg B, nrm_nonneg z]

end quads

end

end MathlibExt.KhesinClosed
