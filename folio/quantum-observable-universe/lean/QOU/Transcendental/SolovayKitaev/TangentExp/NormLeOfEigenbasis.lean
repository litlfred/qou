import QOU.Transcendental.SolovayKitaev.TangentExp.ExistsSkew

/-!
# norm le of eigenbasis

The norm of an operator with an orthonormal basis of eigenvectors.

One step of `TangentExp.lean`.

Archimedean step: T3 `norm_le_of_eigenbasis`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

omit [FiniteDimensional ℂ E] in
/-- The norm of an operator with an orthonormal basis of eigenvectors. -/
theorem norm_le_of_eigenbasis {ι : Type*} [Fintype ι] (b : OrthonormalBasis ι ℂ E) {A : E →L[ℂ] E}
    {z : ι → ℂ} (hA : ∀ i, A (b i) = z i • b i) {C : ℝ} (hC : 0 ≤ C) (hz : ∀ i, ‖z i‖ ≤ C) :
    ‖A‖ ≤ C := by
  refine A.opNorm_le_bound hC fun v => ?_
  have h1 : ∀ i, b.repr (A v) i = z i * b.repr v i := by
    intro i
    have h2 : A v = ∑ j, b.repr v j • z j • b j := by
      conv_lhs => rw [← b.sum_repr v, map_sum]
      exact Finset.sum_congr rfl fun j _ => by rw [map_smul, hA]
    rw [b.repr_apply_apply (A v), h2, inner_sum, Finset.sum_eq_single i]
    · rw [inner_smul_right, inner_smul_right, b.inner_eq_one]; ring
    · intro j _ hj
      rw [inner_smul_right, inner_smul_right, b.inner_eq_zero (Ne.symm hj)]; ring
    · simp
  rw [← b.repr.norm_map (A v), ← b.repr.norm_map v, EuclideanSpace.norm_eq, EuclideanSpace.norm_eq,
    ← Real.sqrt_sq hC, ← Real.sqrt_mul (sq_nonneg C), Finset.mul_sum]
  refine Real.sqrt_le_sqrt (Finset.sum_le_sum fun i _ => ?_)
  rw [h1, norm_mul, mul_pow]
  have := hz i
  gcongr

end Operators

end QOU.InformationTheory
