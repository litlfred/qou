import QOU.Transcendental.SolovayKitaev.TangentExp.ExistsEigenbasis

/-!
# exists skew

The skew operator with eigenvalues `i η` in an orthonormal basis.

One step of `TangentExp.lean`.

Archimedean step: T3 `exists_skew`
-/

namespace QOU.InformationTheory

open Filter Topology

section Operators

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

/-- The skew operator with eigenvalues `i η` in an orthonormal basis. -/
theorem exists_skew [CompleteSpace E] {ι : Type*} [Fintype ι] [DecidableEq ι]
    (b : OrthonormalBasis ι ℂ E) (η : ι → ℝ) :
    ∃ X : E →L[ℂ] E, star X = -X ∧
      LinearMap.trace ℂ E (X : E →ₗ[ℂ] E) = Complex.I * ((∑ i, η i : ℝ) : ℂ) ∧
      ∀ j, X (b j) = (Complex.I * η j) • b j := by
  let X : E →L[ℂ] E := ∑ i, (Complex.I * η i) • (innerSL ℂ (b i)).smulRight (b i)
  have hX : ∀ v, X v = ∑ i, (Complex.I * η i) • inner ℂ (b i) v • b i := fun v => by
    simp [X, ContinuousLinearMap.sum_apply]
  have hXb : ∀ j, X (b j) = (Complex.I * η j) • b j := fun j => by
    rw [hX, Finset.sum_eq_single j]
    · rw [b.inner_eq_one, one_smul]
    · intro i _ hij; rw [b.inner_eq_zero hij, zero_smul, smul_zero]
    · simp
  refine ⟨X, ?_, ?_, hXb⟩
  · symm
    refine (ContinuousLinearMap.eq_adjoint_iff _ _).2 fun v w => ?_
    rw [ContinuousLinearMap.neg_apply, hX, hX, inner_neg_left, sum_inner, inner_sum,
      ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [inner_smul_left, inner_smul_left, inner_smul_right, inner_smul_right, inner_conj_symm]
    simp only [map_mul, Complex.conj_I, Complex.conj_ofReal]; ring
  · rw [LinearMap.trace_eq_sum_inner _ b]
    have : ∀ i, inner ℂ (b i) ((X : E →ₗ[ℂ] E) (b i)) = Complex.I * η i := fun i => by
      rw [ContinuousLinearMap.coe_coe, hXb, inner_smul_right, b.inner_eq_one, mul_one]
    rw [Finset.sum_congr rfl fun i _ => this i, ← Finset.mul_sum, ← Complex.ofReal_sum]

end Operators

end QOU.InformationTheory
