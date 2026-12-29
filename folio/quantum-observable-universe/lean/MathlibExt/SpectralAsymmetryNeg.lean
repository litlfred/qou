import MathlibExt.PositiveSubspaceCount

set_option autoImplicit false

/-!
# Operators exchanged with a sign have opposite asymmetry

If `W` is an isometry up to a positive factor and `T' W = -W T`, then every eigenvalue of `T` of one
sign gives an eigenvalue of `T'` of the other sign (`card_le_card`). When the same holds with `T` and
`T'` exchanged, the asymmetries are opposite (`asym_sign_neg`).
-/

namespace SpectralAsymmetry

open Module Finset EigenvalueRankShift

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  {T T' : E →ₗ[ℂ] E}

theorem card_le_card (hT : T.IsSymmetric) (hT' : T'.IsSymmetric) (W : E →ₗ[ℂ] E) {k : ℝ}
    (hk : 0 < k) (hW : ∀ x y, inner ℂ (W x) (W y) = (k : ℂ) * inner ℂ x y)
    (h : ∀ x, T' (W x) = -W (T x)) (s : ℝ) :
    (univ.filter fun i => 0 < s * hT.eigenvalues rfl i).card ≤
      (univ.filter fun i => 0 < -s * hT'.eigenvalues rfl i).card := by
  let ι := {i // 0 < s * hT.eigenvalues rfl i}
  let v : ι → E := fun i => hT.eigenvectorBasis rfl i.1
  have hv : Orthonormal ℂ v :=
    (hT.eigenvectorBasis rfl).orthonormal.comp _ Subtype.val_injective
  have hTv : ∀ i, T (v i) = ((hT.eigenvalues rfl i.1 : ℝ) : ℂ) • v i := fun i =>
    hT.apply_eigenvectorBasis rfl i.1
  rw [← Fintype.card_subtype]
  refine card_le_of_form hT' (-s) (fun i => W (v i)) fun c hc => ?_
  have e1 : ∑ i, c i • W (v i) = W (∑ i, c i • v i) := by simp only [map_sum, map_smul]
  have e2 : T (∑ i, c i • v i) = ∑ i, (c i * ((hT.eigenvalues rfl i.1 : ℝ) : ℂ)) • v i := by
    simp only [map_sum, map_smul, hTv, smul_smul]
  have e3 : (inner ℂ (T (∑ i, c i • v i)) (∑ i, c i • v i)).re =
      ∑ i : ι, hT.eigenvalues rfl i.1 * ‖c i‖ ^ 2 := by
    rw [e2, hv.inner_sum, Complex.re_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [map_mul, Complex.conj_ofReal, mul_right_comm, ← Complex.normSq_eq_conj_mul_self,
      ← Complex.ofReal_mul, Complex.ofReal_re, Complex.normSq_eq_norm_sq, mul_comm]
  rw [e1, h, inner_neg_left, hW, Complex.neg_re, Complex.re_ofReal_mul, e3, neg_mul_neg,
    mul_left_comm, mul_sum]
  obtain ⟨a, ha⟩ := Function.ne_iff.1 hc
  refine mul_pos hk (sum_pos' (fun i _ => ?_) ⟨a, mem_univ _, ?_⟩)
  · rw [← mul_assoc]; exact mul_nonneg i.2.le (sq_nonneg _)
  · rw [← mul_assoc]; exact mul_pos a.2 (pow_pos (norm_pos_iff.2 ha) 2)

/-- **The asymmetries are opposite.** -/
theorem asym_sign_neg (hT : T.IsSymmetric) (hT' : T'.IsSymmetric) (W : E →ₗ[ℂ] E) {k : ℝ}
    (hk : 0 < k) (hW : ∀ x y, inner ℂ (W x) (W y) = (k : ℂ) * inner ℂ x y)
    (h : ∀ x, T' (W x) = -W (T x)) (h' : ∀ x, T (W x) = -W (T' x)) :
    asym Real.sign hT' = -asym Real.sign hT := by
  have a1 := card_le_card hT hT' W hk hW h 1
  have a2 := card_le_card hT hT' W hk hW h (-1)
  have b1 := card_le_card hT' hT W hk hW h' 1
  have b2 := card_le_card hT' hT W hk hW h' (-1)
  simp only [one_mul, neg_neg, neg_one_mul, neg_pos] at a1 a2 b1 b2
  rw [asym_sign_eq_card, asym_sign_eq_card, le_antisymm a1 b2, le_antisymm a2 b1]
  ring

end SpectralAsymmetry
