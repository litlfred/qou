import QOU.Transcendental.MathlibExt.KhesinClosed.EndLoops.NrmEnd

/-!
# The loops of a closed orbit as families: `quad_seg`

One step towards `fam_leg`; see `EndLoops.lean`.

Archimedean step: T1 quad_seg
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

lemma quad_seg (A B z : R3) (x' x : M) (i : Fin 4) : ∃ p q : R3, nrm p ≤ bd A B z ∧
    nrm q ≤ bd A B z ∧ quad k ρ A B z x' x i = cseg k p q := by
  fin_cases i
  exacts [⟨_, _, nrm_tip hρ A B z x', nrm_mid hρ A B z x, rfl⟩,
    ⟨_, _, nrm_mid hρ A B z x, nrm_tip hρ A B z x, rfl⟩,
    ⟨_, _, nrm_end A B z, nrm_tip hρ A B z x, rfl⟩,
    ⟨_, _, nrm_tip hρ A B z x', nrm_end A B z, rfl⟩]

end points

end

end MathlibExt.KhesinClosed
