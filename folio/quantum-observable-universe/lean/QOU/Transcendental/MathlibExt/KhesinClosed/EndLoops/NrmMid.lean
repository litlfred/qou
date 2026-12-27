import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.NrmTip

/-!
# The loops of a closed orbit as families: `nrm_mid`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 nrm_mid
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

lemma nrm_mid (A B z : R3) (x : M) : nrm (mid A B (tip k ρ x)) ≤ bd A B z := by
  have h1 := nrm_add_le A (tip k ρ x 0 • B)
  rw [nrm_smul] at h1
  have h2 : |tip k ρ x 0| ≤ 1 := (abs_apply_le_nrm _ 0).trans (hρ.src x).2
  have h3 := mul_le_mul_of_nonneg_right h2 (nrm_nonneg B)
  unfold mid bd
  linarith [nrm_nonneg z]

end points

end

end MathlibExt.KhesinClosed
