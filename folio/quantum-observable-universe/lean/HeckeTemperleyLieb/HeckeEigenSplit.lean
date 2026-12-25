import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
import Mathlib.Tactic.LinearCombination

/-!
# A Hecke generator's determinant and trace from its two eigenvalues

A matrix `A` with `A² = h·A + 1`, `h = q − q⁻¹`, has spectrum in `{q, −q⁻¹}`.
Over an integral domain, when its characteristic polynomial has all its roots there are `d₊, d₋` with
`d₊ + d₋ = dim`, `det A = q^{d₊}(−q⁻¹)^{d₋}` and `tr A = d₊q − d₋q⁻¹`.
So the determinant exponent `c₁ = d₊ − d₋` is fixed by the trace:
`c₁·(q + q⁻¹) = 2·tr A − dim·(q − q⁻¹)`.

For an irreducible `V_λ` of `H_n(q)` this says `c₁(V_λ)` is read off the
character. At `q = 1` it is `χ^λ(transposition)`; that `c₁` does not move with
`q` is the Tits deformation argument (cited, not formalized here). Bean qou-078y.
-/

namespace QOU.Braiding.HeckeEigenSplit

open Matrix Polynomial

variable {n K : Type*} [Fintype n] [DecidableEq n] [CommRing K] [IsDomain K]

/-- Every root `r` of the characteristic polynomial of a Hecke generator satisfies `r² = h·r + 1`. -/
theorem eigen_quadratic (A : Matrix n n K) (h : K) (hA : A * A = h • A + 1)
    {r : K} (hr : A.charpoly.IsRoot r) : r * r = h * r + 1 := by
  rw [IsRoot, Matrix.eval_charpoly] at hr
  obtain ⟨v, hv0, hv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hr
  have hAv : A *ᵥ v = r • v := by
    have e : (scalar n r - A) *ᵥ v = r • v - A *ᵥ v := by
      rw [Matrix.sub_mulVec]; congr 1; ext i; simp [Matrix.mulVec_diagonal]
    rw [e, sub_eq_zero] at hv
    exact hv.symm
  have h2 : (A * A) *ᵥ v = (r * r) • v := by
    rw [← Matrix.mulVec_mulVec, hAv, Matrix.mulVec_smul, hAv, smul_smul]
  rw [hA, Matrix.add_mulVec, Matrix.smul_mulVec, hAv, Matrix.one_mulVec, smul_smul] at h2
  have h3 : (h * r + 1 - r * r) • v = 0 := by
    rw [sub_smul, add_smul, one_smul, h2, sub_self]
  rcases eq_zero_or_eq_zero_of_smul_eq_zero h3 with h4 | h4
  · linear_combination -h4
  · exact absurd h4 hv0

/-- **Determinant and trace from the two eigenvalues.** -/
theorem det_trace_split [DecidableEq K] (A : Matrix n n K) (q : Kˣ)
    (hsep : (q : K) ≠ -(↑q⁻¹ : K))
    (hA : A * A = (q - (↑q⁻¹ : K)) • A + 1) 
    (hs : A.charpoly.roots.card = Fintype.card n) :
    ∃ dp dm : ℕ, dp + dm = Fintype.card n ∧ A.det = q ^ dp * (-(↑q⁻¹ : K)) ^ dm ∧
      A.trace = dp * q - dm * (↑q⁻¹ : K) := by
  set R := A.charpoly.roots with hR
  have hmem : ∀ r ∈ R, r = (q : K) ∨ r = -(↑q⁻¹ : K) := by
    intro r hr
    have hroot : IsRoot A.charpoly r := (mem_roots (A.charpoly_monic.ne_zero)).mp hr
    have hfac : (r - q) * (r + (↑q⁻¹ : K)) = 0 := by
      linear_combination eigen_quadratic A _ hA hroot - q.mul_inv
    rcases mul_eq_zero.mp hfac with h | h
    · exact Or.inl (sub_eq_zero.mp h)
    · exact Or.inr (eq_neg_of_add_eq_zero_left h)
  have hsplitR : R = Multiset.replicate (R.count (q : K)) (q : K)
      + Multiset.replicate (R.count (-(↑q⁻¹ : K))) (-(↑q⁻¹ : K)) := by
    rw [← Multiset.filter_eq', ← Multiset.filter_eq']
    conv_lhs => rw [← Multiset.filter_add_not (· = (q : K)) R]
    congr 1
    refine Multiset.filter_congr fun r hr => ?_
    rcases hmem r hr with h | h
    · subst h; simp [hsep]
    · subst h; simp [Ne.symm hsep]
  have hprod : (R.map fun r => X - C r).prod = A.charpoly :=
    prod_multiset_X_sub_C_of_monic_of_roots_card_eq A.charpoly_monic
      (by rw [hs, Matrix.charpoly_natDegree_eq_dim])
  obtain ⟨a, b, hab⟩ : ∃ a b : ℕ,
      R = Multiset.replicate a (q : K) + Multiset.replicate b (-(↑q⁻¹ : K)) := ⟨_, _, hsplitR⟩
  refine ⟨a, b, ?_, ?_, ?_⟩
  · rw [← hs, hab]; simp
  · have hn : a + b = Fintype.card n := by rw [← hs, hab]; simp
    rw [det_eq_sign_charpoly_coeff, ← hprod, coeff_zero_eq_eval_zero, hab, ← hn]
    simp only [Multiset.map_add, Multiset.map_replicate, Multiset.prod_add,
      Multiset.prod_replicate, eval_mul, eval_pow, eval_sub, eval_X, eval_C, zero_sub, pow_add]
    rw [mul_mul_mul_comm, ← mul_pow, ← mul_pow]
    simp
  · rw [trace_eq_neg_charpoly_nextCoeff, ← hprod, multiset_prod_X_sub_C_nextCoeff, hab]
    simp [sub_eq_add_neg, nsmul_eq_mul]

/-- **`c₁` is fixed by the character:** `(d₊ − d₋)(q + (↑q⁻¹ : K)) = 2·tr A − dim·(q − (↑q⁻¹ : K))`. -/
theorem c1_from_trace (q : Kˣ) (t : K) (dp dm N : ℕ) (hN : dp + dm = N)
    (ht : t = dp * q - dm * (↑q⁻¹ : K)) :
    ((dp : K) - dm) * (q + (↑q⁻¹ : K)) = 2 * t - N * (q - (↑q⁻¹ : K)) := by
  subst ht hN; push_cast; ring

end QOU.Braiding.HeckeEigenSplit
