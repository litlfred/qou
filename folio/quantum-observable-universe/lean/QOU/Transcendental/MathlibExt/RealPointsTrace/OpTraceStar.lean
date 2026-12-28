import QOU.Transcendental.MathlibExt.RealPointsTrace.OpTraceMulComm

/-!
# Traces on products of algebras of operators, step 17 of 24: `opTrace_star`

The overview is in `QOU.Transcendental.MathlibExt.RealPointsTrace`.

Archimedean step: T3 `GeneralLinear.opTrace_star`
-/

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm DiscreteLinearGroup KTheory

section Operators

variable {𝕜 : Type} [RCLike 𝕜] {κ κ₁ κ₂ : Type} [Fintype κ] [Fintype κ₁] [Fintype κ₂]

theorem opTrace_star (a : EndAlgebra 𝕜 κ) : opTrace (star a) = star (opTrace a) := by
  rw [opTrace_apply, opTrace_apply, LinearMap.trace_eq_sum_inner _ (stdOrthonormalBasis 𝕜 (EuclideanSpace 𝕜 κ)),
    LinearMap.trace_eq_sum_inner _ (stdOrthonormalBasis 𝕜 (EuclideanSpace 𝕜 κ)), star_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  exact (ContinuousLinearMap.adjoint_inner_right (op a) _ _).trans (inner_conj_symm _ _).symm

end Operators

end MathlibExt.GeneralLinear
