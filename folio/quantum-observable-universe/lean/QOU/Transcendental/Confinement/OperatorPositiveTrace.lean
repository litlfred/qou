import QOU.Confinement.SemidefiniteKKT
import Mathlib.Analysis.InnerProductSpace.Trace
import Mathlib.Analysis.InnerProductSpace.Adjoint

/-!
# The trace is a positive faithful trace on the operators of a Euclidean space

A block of the confinement program is the algebra of operators on a finite-dimensional real inner
product space `V`, with the adjoint as star and the trace. This file shows that the trace is a
positive faithful trace there (`IsPositiveTrace`), with no choice of coordinates in the statement.

Why. Take an orthonormal basis `b` of `V`. The trace of `T† T` is `∑ i, ⟪b i, T† T (b i)⟫`, which
is `∑ i, ‖T (b i)‖²` by the defining property of the adjoint. It is a sum of squares, hence
non-negative, and it vanishes only when `T` kills every basis vector, that is when `T = 0`.

Archimedean step: T3 `isPositiveTrace_opTrace`

-- Ref: [leitner2026] bean qou-t3cf
-/

namespace QOU.Confinement

open scoped InnerProductSpace

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-- The trace of an operator on `V`. -/
noncomputable def opTrace (T : V →L[ℝ] V) : ℝ := LinearMap.trace ℝ V (T : V →ₗ[ℝ] V)

/-- **The trace is a positive faithful trace on the operators of a Euclidean space.** -/
theorem isPositiveTrace_opTrace : IsPositiveTrace ℝ (opTrace (V := V)) := by
  have hsq : ∀ T : V →L[ℝ] V, opTrace (star T * T) =
      ∑ i, ‖T (stdOrthonormalBasis ℝ V i)‖ ^ 2 := by
    intro T
    rw [opTrace, LinearMap.trace_eq_sum_inner _ (stdOrthonormalBasis ℝ V)]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [ContinuousLinearMap.star_eq_adjoint]
    simp only [ContinuousLinearMap.coe_mul, ContinuousLinearMap.coe_coe]
    rw [Module.End.mul_apply]
    simp only [ContinuousLinearMap.coe_coe]
    rw [ContinuousLinearMap.adjoint_inner_right,
      real_inner_self_eq_norm_sq]
  refine ⟨fun x y => ?_, fun r x => ?_, fun x y => ?_, fun x => ?_, fun x hx => ?_⟩
  · simp [opTrace, map_add]
  · simp [opTrace, map_smul]
  · simp only [opTrace]
    exact LinearMap.trace_mul_comm ℝ _ _
  · rw [hsq]
    exact Finset.sum_nonneg fun i _ => sq_nonneg _
  · rw [hsq] at hx
    have h0 : ∀ i, x (stdOrthonormalBasis ℝ V i) = 0 := fun i => by
      have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => sq_nonneg
        ‖x (stdOrthonormalBasis ℝ V i)‖).1 hx i (Finset.mem_univ _)
      simpa using this
    refine ContinuousLinearMap.coe_injective ((stdOrthonormalBasis ℝ V).toBasis.ext fun i => ?_)
    simpa using h0 i

end QOU.Confinement
