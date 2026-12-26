import QOU.Transcendental.MathlibExt.FrameNorm.InnerStdVecRight

/-!
# The norm of an operator with bounded Gram–Schmidt coefficients

Let `T` be an invertible operator on `𝕜ᴺ` for which the Gram–Schmidt coefficients of the frame `T
e_0, …, T e_{N-1}` are at most `c`.  Then `‖T‖` is at most a constant times the largest length of a
Gram–Schmidt vector, and `‖T⁻¹‖` is at most a constant times the inverse of the smallest one.

* `GramCoordinates.exists_norm_le`: the two bounds.

Archimedean step: T1 `GramCoordinates.exists_norm_le`
-/

namespace MathlibExt.GramCoordinates

open Finset
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

/-- **The bounds for the norm.** -/
theorem exists_norm_le (𝕜 : Type*) [RCLike 𝕜] (N : ℕ) {c : ℝ} (hc : 0 ≤ c) :
    ∃ C, 0 ≤ C ∧ ∀ T : (Op 𝕜 N)ˣ,
      (∀ k < N, ∀ l < N, k < l → ‖coord (stdVec 𝕜 N) (normSq T) k l‖ ≤ c) →
      (∀ M : ℝ, (∀ k < N, RCLike.re (len (stdVec 𝕜 N) (normSq T) k) ≤ M ^ 2) → 0 ≤ M →
        ‖(T : Op 𝕜 N)‖ ≤ C * M) ∧
      ∀ M : ℝ, (∀ k < N, M ^ 2 ≤ RCLike.re (len (stdVec 𝕜 N) (normSq T) k)) → 0 < M →
        ‖(↑T⁻¹ : Op 𝕜 N)‖ ≤ C * M⁻¹ := by
  obtain ⟨C, hC, hC'⟩ := exists_backward_bound N hc
  refine ⟨N * ((1 + c) * N) + N * C, by positivity, fun T hT => ?_⟩
  obtain ⟨u, b, hu, hTe, hb, -⟩ := exists_triangular T
  have hu₁ {k : ℕ} (hk : k < N) : ‖u k‖ = 1 := by
    have h := inner_self_eq_norm_sq_to_K (𝕜 := 𝕜) (u k)
    rw [hu k hk k hk, if_pos rfl] at h
    have h₁ : ‖u k‖ ^ 2 = 1 := by exact_mod_cast h.symm
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h₁
  have hlen {k : ℕ} (hk : k < N) :
      ‖b k k‖ ^ 2 = RCLike.re (len (stdVec 𝕜 N) (normSq T) k) := by
    rw [← (hb k hk).2.2.2.1, RCLike.star_def, RCLike.conj_mul, ← RCLike.ofReal_pow,
        RCLike.ofReal_re]
  constructor
  · intro M hM hM₀
    have h₁ {k : ℕ} (hk : k < N) : ‖b k k‖ ≤ M :=
      (sq_le_sq₀ (norm_nonneg _) hM₀).1 ((hlen hk).trans_le (hM k hk))
    have h₂ {i j : ℕ} (hj : j < N) (hi : i ≤ j) : ‖b i j‖ ≤ M * (1 + c) := by
      rcases hi.eq_or_lt with rfl | hi
      · exact (h₁ hj).trans (le_mul_of_one_le_right hM₀ (by linarith))
      · rw [(hb i (hi.trans hj)).2.2.2.2 j, norm_mul]
        exact mul_le_mul (h₁ (hi.trans hj)) ((hT i (hi.trans hj) j hj hi).trans (by linarith))
          (norm_nonneg _) hM₀
    have h₃ {j : ℕ} (hj : j < N) : ‖(T : Op 𝕜 N) (stdVec 𝕜 N j)‖ ≤ N * (M * (1 + c)) := by
      rw [hTe j hj]
      refine (norm_sum_le _ _).trans ((sum_le_card_nsmul _ _ (M * (1 + c)) fun i hi => ?_).trans ?_)
      · rw [mem_range] at hi
        rw [norm_smul, hu₁ (by omega), mul_one]
        exact h₂ hj (by omega)
      · rw [card_range, nsmul_eq_mul]
        refine mul_le_mul_of_nonneg_right ?_ (by positivity)
        exact_mod_cast hj
    refine (ContinuousLinearMap.opNorm_le_bound _ (M := N * (N * (M * (1 + c)))) (by positivity)
      fun x => ?_).trans ?_
    · conv_lhs => rw [sum_smul_stdVec x, map_sum]
      refine (norm_sum_le _ _).trans ((sum_le_card_nsmul _ _ (‖x‖ * (N * (M * (1 + c))))
        fun j _ => ?_).trans_eq ?_)
      · rw [map_smul, norm_smul]
        exact mul_le_mul (PiLp.norm_apply_le x j) (h₃ j.2) (norm_nonneg _) (norm_nonneg _)
      · rw [card_univ, Fintype.card_fin, nsmul_eq_mul]
        ring
    · have h₄ : 0 ≤ N * C * M := by positivity
      linarith
  · intro M hM hM₀
    have h₁ {k : ℕ} (hk : k < N) : M ≤ ‖b k k‖ :=
      (sq_le_sq₀ hM₀.le (norm_nonneg _)).1 ((hM k hk).trans_eq (hlen hk).symm)
    -- the coordinates of `x` in terms of `T x`
    have h₂ (x : EuclideanSpace 𝕜 (Fin N)) (i : Fin N) :
        ‖x i‖ ≤ C * (M⁻¹ * ‖(T : Op 𝕜 N) x‖) := by
      let a (j : ℕ) : 𝕜 := if h : j < N then x ⟨j, h⟩ else 0
      have ha (j : Fin N) : a j = x j := dif_pos j.2
      have h₃ {i : ℕ} (hi : i < N) : ⟪u i, (T : Op 𝕜 N) x⟫_𝕜 =
          b i i * a i + ∑ j ∈ Ioo i N, a j * b i j := by
        have h₄ {j : ℕ} (hj : j < N) : ⟪u i, (T : Op 𝕜 N) (stdVec 𝕜 N j)⟫_𝕜 =
            if i ≤ j then b i j else 0 := by
          rw [hTe j hj, inner_sum]
          split_ifs with h
          · rw [sum_eq_single i, inner_smul_right, hu i hi i hi, if_pos rfl, mul_one]
            · intro k hk hki
              rw [mem_range] at hk
              rw [inner_smul_right, hu i hi k (by omega), if_neg hki.symm, mul_zero]
            · intro h'
              exact absurd (mem_range.2 (by omega)) h'
          · refine sum_eq_zero fun k hk => ?_
            rw [mem_range] at hk
            rw [inner_smul_right, hu i hi k (by omega), if_neg (by omega), mul_zero]
        have h₅ : ⟪u i, (T : Op 𝕜 N) x⟫_𝕜 =
            ∑ j ∈ range N, a j * if i ≤ j then b i j else 0 := by
          conv_lhs => rw [sum_smul_stdVec x, map_sum, inner_sum]
          rw [← Fin.sum_univ_eq_sum_range (fun j => a j * if i ≤ j then b i j else 0)]
          refine sum_congr rfl fun j _ => ?_
          rw [map_smul, inner_smul_right, h₄ j.2, ha]
        have h₆ : ∑ j ∈ range N, (a j * if i ≤ j then b i j else 0) =
            ∑ j ∈ Ico i N, a j * b i j := by
          rw [range_eq_Ico, ← sum_Ico_consecutive _ (Nat.zero_le i) hi.le, sum_eq_zero, zero_add]
          · refine sum_congr rfl fun j hj => ?_
            rw [if_pos (mem_Ico.1 hj).1]
          · intro j hj
            rw [if_neg (not_le.2 (mem_Ico.1 hj).2), mul_zero]
        rw [h₅, h₆, ← Ioo_insert_left hi, sum_insert left_notMem_Ioo, mul_comm]
      have h₄ : ∀ i < N, ‖a i‖ ≤ M⁻¹ * ‖(T : Op 𝕜 N) x‖ + c * ∑ j ∈ Ioo i N, ‖a j‖ := by
        intro i hi
        have hbi : b i i ≠ 0 := (hb i hi).1
        have h₅ : a i = (b i i)⁻¹ * ⟪u i, (T : Op 𝕜 N) x⟫_𝕜 -
            ∑ j ∈ Ioo i N, a j * coord (stdVec 𝕜 N) (normSq T) i j := by
          rw [h₃ hi, mul_add, inv_mul_cancel_left₀ hbi, mul_sum, add_sub_assoc, left_eq_add,
            ← sum_sub_distrib]
          refine sum_eq_zero fun j _ => ?_
          rw [(hb i hi).2.2.2.2 j]
          field_simp
          ring
        rw [h₅]
        refine (norm_sub_le _ _).trans (add_le_add ?_ ?_)
        · rw [norm_mul, norm_inv]
          refine mul_le_mul (inv_anti₀ hM₀ (h₁ hi)) ?_ (norm_nonneg _) (inv_pos.2 hM₀).le
          refine (norm_inner_le_norm _ _).trans_eq ?_
          rw [hu₁ hi, one_mul]
        · rw [mul_sum]
          refine (norm_sum_le _ _).trans (sum_le_sum fun j hj => ?_)
          rw [mem_Ioo] at hj
          rw [norm_mul, mul_comm]
          exact mul_le_mul_of_nonneg_right (hT i hi j hj.2 hj.1) (norm_nonneg _)
      have h₅ := hC' (fun j => ‖a j‖) _ (by positivity) (fun _ _ => norm_nonneg _) h₄ i i.2
      change ‖a i‖ ≤ _ at h₅
      rwa [ha] at h₅
    refine (ContinuousLinearMap.opNorm_le_bound _ (M := N * (C * M⁻¹)) (by positivity)
      fun y => ?_).trans ?_
    · let x := (↑T⁻¹ : Op 𝕜 N) y
      have hx : (T : Op 𝕜 N) x = y := DFunLike.congr_fun T.mul_inv y
      change ‖x‖ ≤ _
      conv_lhs => rw [sum_smul_stdVec x]
      refine (norm_sum_le _ _).trans ((sum_le_card_nsmul _ _ (C * (M⁻¹ * ‖y‖))
        fun j _ => ?_).trans_eq ?_)
      · rw [norm_smul, norm_stdVec j.2, mul_one, ← hx]
        exact h₂ x j
      · rw [card_univ, Fintype.card_fin, nsmul_eq_mul]
        ring
    · have h₄ : 0 ≤ N * ((1 + c) * N) * M⁻¹ := by positivity
      linarith

end MathlibExt.GramCoordinates
