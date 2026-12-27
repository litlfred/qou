import QOU.Transcendental.MathlibExt.KhesinClosed.ChartPotential.Det3MulVec

/-!
# A potential of the field in a small chart: `contDiff_adjugate`

One step towards `exists_chart_potential`; see `ChartPotential.lean`.

Archimedean step: T1 contDiff_adjugate
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff Matrix
open MathlibExt.KhesinCorrected MathlibExt.ArnoldSphere QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

lemma contDiff_adjugate {J : R3 → Matrix (Fin 3) (Fin 3) ℝ}
    (hJ : ∀ i j, ContDiff ℝ 1 fun z => J z i j) (i j : Fin 3) :
    ContDiff ℝ 1 fun z => (J z).adjugate i j := by
  have h : ∀ a b c d a' b' c' d', ContDiff ℝ 1 fun z =>
      J z a b * J z c d - J z a' b' * J z c' d' := fun a b c d a' b' c' d' =>
    ((hJ a b).mul (hJ c d)).sub ((hJ a' b').mul (hJ c' d'))
  have h' : ∀ a b c d a' b' c' d', ContDiff ℝ 1 fun z =>
      -(J z a b * J z c d) + J z a' b' * J z c' d' := fun a b c d a' b' c' d' =>
    ((hJ a b).mul (hJ c d)).neg.add ((hJ a' b').mul (hJ c' d'))
  simp only [Matrix.adjugate_fin_three]
  fin_cases i <;> fin_cases j <;> first | exact h _ _ _ _ _ _ _ _ | exact h' _ _ _ _ _ _ _ _

end

end MathlibExt.KhesinClosed
