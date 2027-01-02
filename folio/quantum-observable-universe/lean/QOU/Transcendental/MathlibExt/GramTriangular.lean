import QOU.Transcendental.MathlibExt.GramTriangular.LinearIndependentFrame

/-!
# The Gram–Schmidt coordinates of a product

An invertible operator `T` on `𝕜ᴺ` maps the standard basis to a frame.  The Gram–Schmidt vectors of
this frame, divided by their lengths, are an orthonormal family in which the frame has triangular
coordinates.

* `GramCoordinates.exists_triangular`: the orthonormal family and the coordinates.

Archimedean step: T1 `GramCoordinates.exists_triangular`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace ContDiff

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

/-- **The Gram–Schmidt decomposition of an invertible operator.**  The images of the standard basis
under `T` are triangular combinations of an orthonormal family, and the Gram–Schmidt coordinates of
`(S T)* (S T)` are triangular combinations of those of `S* S`. -/
theorem exists_triangular (T : (Op 𝕜 N)ˣ) :
    ∃ (u : ℕ → EuclideanSpace 𝕜 (Fin N)) (b : ℕ → ℕ → 𝕜),
      (∀ k < N, ∀ l < N, ⟪u k, u l⟫_𝕜 = if k = l then 1 else 0) ∧
      (∀ j < N, (T : Op 𝕜 N) (stdVec 𝕜 N j) = ∑ i ∈ Finset.range (j + 1), b i j • u i) ∧
      (∀ m < N, b m m ≠ 0 ∧ ‖b m m‖ ≤ ‖(T : Op 𝕜 N)‖ ∧ ‖(b m m)⁻¹‖ ≤ ‖(↑T⁻¹ : Op 𝕜 N)‖ ∧
        star (b m m) * b m m = len (stdVec 𝕜 N) (normSq T) m ∧
        ∀ l, b m l = b m m * coord (stdVec 𝕜 N) (normSq T) m l) ∧
      ∀ S : (Op 𝕜 N)ˣ, ∀ k < N,
        len (stdVec 𝕜 N) (normSq (S * T)) k =
          star (b k k) * b k k * len u (normSq S) k ∧
        ∀ l < N, coord (stdVec 𝕜 N) (normSq (S * T)) k l =
          ∑ m ∈ Finset.range (l + 1), (b k k)⁻¹ * b m l * coord u (normSq S) k m := by
  have hstd : ∀ k < N, ∀ l < N, ⟪stdVec 𝕜 N k, stdVec 𝕜 N l⟫_𝕜 = if k = l then 1 else 0 :=
    fun k hk l _ => inner_stdVec hk
  have hT := linearIndependent_frame hstd T
  let v := frame (stdVec 𝕜 N) (T : Op 𝕜 N)
  let G : ℕ → EuclideanSpace 𝕜 (Fin N) := fun j => WithLp.toLp 2 (gs v j)
  let b : ℕ → ℕ → 𝕜 := fun i j => (‖G i‖ : 𝕜) * coef (gs v i) (v j)
  have hunit {j : ℕ} (hj : j < N) : IsUnit (dot (gs v j) (gs v j)) :=
    (isUnit_dot_gs hT hj).1
  have hGG (i j : ℕ) : ⟪G i, G j⟫_𝕜 = dot (gs v i) (gs v j) := inner_eq_dot _ _
  have hG₀ {j : ℕ} (hj : j < N) : (‖G j‖ : 𝕜) ≠ 0 := by
    intro h
    refine (hunit hj).ne_zero ?_
    rw [← hGG, inner_self_eq_norm_sq_to_K, h]
    simp
  have hbb {j : ℕ} (hj : j < N) : b j j = ‖G j‖ := by
    change _ * coef (gs v j) (v j) = _
    rw [coef_gs_v_self v fun m hm => hunit (by omega), mul_one]
  let u : ℕ → EuclideanSpace 𝕜 (Fin N) := fun j => (‖G j‖ : 𝕜)⁻¹ • G j
  have hGu {j : ℕ} (hj : j < N) : G j = (‖G j‖ : 𝕜) • u j := by
    rw [smul_smul, mul_inv_cancel₀ (hG₀ hj), one_smul]
  have hTe {j : ℕ} (hj : j < N) : (T : Op 𝕜 N) (stdVec 𝕜 N j) =
      ∑ i ∈ Finset.range (j + 1), b i j • u i := by
    have h₁ : (T : Op 𝕜 N) (stdVec 𝕜 N j) = G j + ∑ i ∈ Finset.range j,
        coef (gs v i) (v j) • G i := by
      ext1 i; exact (congrFun (v_eq v j) i).trans (by simp [G, Finset.sum_apply])
    rw [h₁, Finset.sum_range_succ, hbb hj, ← hGu hj, add_comm]
    refine congrArg (· + _) (Finset.sum_congr rfl fun i hi => ?_)
    have hi := (Finset.mem_range.1 hi).trans hj
    conv_lhs => rw [hGu hi, smul_smul, mul_comm]
  have hu : ∀ k < N, ∀ l < N, ⟪u k, u l⟫_𝕜 = if k = l then 1 else 0 := by
    intro k hk l hl
    rw [inner_smul_left, inner_smul_right]
    split_ifs with h
    · subst h
      rw [inner_self_eq_norm_sq_to_K, map_inv₀, RCLike.conj_ofReal, pow_two, ← mul_assoc,
          ← mul_assoc,
        mul_assoc _ (_)⁻¹, inv_mul_cancel₀ (hG₀ hk), mul_one, inv_mul_cancel₀ (hG₀ hk)]
    · rw [hGG, dot_gs_gs v (fun i hi => hunit hi) hk hl h, mul_zero, mul_zero]
  have hu₁ {k : ℕ} (hk : k < N) : ‖u k‖ = 1 := by
    have h := inner_self_eq_norm_sq_to_K (𝕜 := 𝕜) (u k)
    rw [hu k hk k hk, if_pos rfl] at h
    have h₁ : ‖u k‖ ^ 2 = 1 := by exact_mod_cast h.symm
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 h₁
  have hstd₁ {k : ℕ} (hk : k < N) : ‖stdVec 𝕜 N k‖ = 1 := by
    rw [stdVec, dif_pos hk, PiLp.norm_single, norm_one]
  have hlen {m : ℕ} (hm : m < N) : star (b m m) * b m m =
      len (stdVec 𝕜 N) (normSq T) m := by
    rw [normSq, len_star_mul hT hm, hbb hm]
    refine Eq.trans ?_ (hGG m m)
    rw [inner_self_eq_norm_sq_to_K, pow_two]
    exact congrArg (· * _) (RCLike.conj_ofReal _)
  refine ⟨u, b, hu, fun j hj => hTe hj, fun m hm => ⟨by rw [hbb hm]; exact hG₀ hm, ?_, ?_, hlen hm,
      fun l => ?_⟩,
    fun S k hk => ?_⟩
  · have h₁ : ⟪u m, (T : Op 𝕜 N) (stdVec 𝕜 N m)⟫_𝕜 = b m m := by
      rw [hTe hm, inner_sum, Finset.sum_eq_single m]
      · rw [inner_smul_right, hu m hm m hm, if_pos rfl, mul_one]
      · intro i hi him
        rw [inner_smul_right, hu m hm i ((Finset.mem_range_succ_iff.1 hi).trans_lt hm),
          if_neg him.symm, mul_zero]
      · intro h
        exact absurd (Finset.self_mem_range_succ m) h
    rw [← h₁]
    refine (norm_inner_le_norm _ _).trans ?_
    rw [hu₁ hm, one_mul]
    refine (ContinuousLinearMap.le_opNorm _ _).trans_eq ?_
    rw [hstd₁ hm, mul_one]
  · obtain ⟨a, ha⟩ := exists_sub_proj v m (v m)
    have h₁ : G m = (T : Op 𝕜 N) (stdVec 𝕜 N m - ∑ l ∈ Finset.range m, a l • stdVec 𝕜 N l) := by
      rw [map_sub, map_sum]
      simp only [map_smul]
      rw [← gs_eq_proj, sub_eq_iff_eq_add] at ha
      refine eq_sub_of_add_eq ?_
      refine Eq.trans ?_ (congrArg (WithLp.toLp 2) ha).symm
      rw [add_comm]
      simp only [G, v, WithLp.toLp_add, WithLp.toLp_sum, WithLp.toLp_smul]
      rfl
    have h₂ : (↑T⁻¹ : Op 𝕜 N) (G m) =
        stdVec 𝕜 N m - ∑ l ∈ Finset.range m, a l • stdVec 𝕜 N l := by
      rw [h₁]
      exact DFunLike.congr_fun T.inv_mul _
    have h₃ : ⟪stdVec 𝕜 N m, (↑T⁻¹ : Op 𝕜 N) (G m)⟫_𝕜 = 1 := by
      rw [h₂, inner_sub_right, inner_sum, inner_stdVec hm, if_pos rfl, Finset.sum_eq_zero, sub_zero]
      intro l hl
      rw [inner_smul_right, inner_stdVec hm, if_neg (Finset.mem_range.1 hl).ne', mul_zero]
    have h₄ : ⟪stdVec 𝕜 N m, (↑T⁻¹ : Op 𝕜 N) (u m)⟫_𝕜 = (b m m)⁻¹ := by
      rw [map_smul, inner_smul_right, h₃, mul_one, hbb hm]
    rw [← h₄]
    refine (norm_inner_le_norm _ _).trans ?_
    rw [hstd₁ hm, one_mul]
    refine (ContinuousLinearMap.le_opNorm _ _).trans_eq ?_
    rw [hu₁ hm, mul_one]
  · rw [normSq, coord_star_mul hT hm, hbb hm]
  · have hS := linearIndependent_frame hu S
    have hST := linearIndependent_frame hstd (S * T)
    have hf {j : ℕ} (hj : j < N) : frame (stdVec 𝕜 N) (↑(S * T) : Op 𝕜 N) j =
        ∑ i ∈ Finset.range (j + 1), b i j • frame u (S : Op 𝕜 N) i := by
      have h₁ : (↑(S * T) : Op 𝕜 N) (stdVec 𝕜 N j) =
          ∑ i ∈ Finset.range (j + 1), b i j • (S : Op 𝕜 N) (u i) := by
        rw [← (map_sum _ _ _).trans (Finset.sum_congr rfl fun i _ => map_smul _ _ _), ← hTe hj]
        rfl
      refine (congrArg WithLp.ofLp h₁).trans ?_
      funext a
      rw [Finset.sum_apply]
      exact map_sum (EuclideanSpace.proj a : EuclideanSpace 𝕜 (Fin N) →L[𝕜] 𝕜)
        (fun i => b i j • (S : Op 𝕜 N) (u i)) (Finset.range (j + 1))
    have hg {j : ℕ} (hj : j < N) := gs_congr (k := N) (fun i hi => hf hi) j hj
    have hbu : ∀ i < N, IsUnit (b i i) := fun i hi => by
      rw [hbb hi]
      exact isUnit_iff_ne_zero.2 (hG₀ hi)
    have hSu : ∀ i < N, IsUnit (dot (gs (frame u (S : Op 𝕜 N)) i)
      (gs (frame u (S : Op 𝕜 N)) i)) := fun i hi => (isUnit_dot_gs hS hi).1
    refine ⟨?_, fun l hl => ?_⟩
    · rw [normSq, normSq, len_star_mul hST hk, len_star_mul hS hk, hg hk, dot_gs_triangular hSu hbu
          hk]
    · rw [normSq, normSq, coord_star_mul hST hk, hg hk, hf hl, coef_triangular hSu hbu hk]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [coord_star_mul hS hk, Ring.inverse_eq_inv']

end MathlibExt.GramCoordinates
