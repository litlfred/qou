import MathlibExt.SpectralAsymmetry

set_option autoImplicit false

/-!
# Counting positive eigenvalues with a diagonally dominant family

Let `T` be symmetric and let `w a` be a finite family of vectors with
`∑ b, ‖⟪w a, T (w b)⟫‖ < 2 Re ⟪w a, T (w a)⟫` for every `a`. This is strict diagonal dominance of the
matrix `⟪w a, T (w b)⟫`. Then `T` has at least as many positive eigenvalues as there are vectors
(`card_le_card_pos`), and the asymmetry is at most half the dimension minus their number
(`asym_sign_le`). No eigenvalue has to be computed.
-/

namespace SpectralAsymmetry

open Module Finset EigenvalueRankShift

variable {E ι : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]
  [Fintype ι] [DecidableEq ι] {T : E →ₗ[ℂ] E}

omit [FiniteDimensional ℂ E] in
/-- The quadratic form is positive on the span. -/
theorem form_pos (hT : T.IsSymmetric) (w : ι → E)
    (hw : ∀ a, ∑ b, ‖inner ℂ (w a) (T (w b))‖ < 2 * (inner ℂ (w a) (T (w a))).re)
    {c : ι → ℂ} (hc : c ≠ 0) :
    0 < (inner ℂ (T (∑ a, c a • w a)) (∑ a, c a • w a)).re := by
  let G : ι → ι → ℂ := fun a b => inner ℂ (w a) (T (w b))
  have hG : ∀ a b, ‖G a b‖ = ‖G b a‖ := fun a b => by
    change ‖inner ℂ (w a) (T (w b))‖ = ‖inner ℂ (w b) (T (w a))‖
    rw [← hT (w a) (w b), norm_inner_symm]
  have e : (inner ℂ (T (∑ a, c a • w a)) (∑ a, c a • w a)).re =
      ∑ a, ∑ b, ((starRingEnd ℂ) (c a) * (c b * G a b)).re := by
    rw [hT, map_sum, sum_inner, Complex.re_sum]
    refine sum_congr rfl fun a _ => ?_
    rw [inner_sum, Complex.re_sum]
    refine sum_congr rfl fun b _ => ?_
    rw [map_smul, inner_smul_left, inner_smul_right]
  have t : ∀ a b, (if a = b then 2 * ‖c a‖ ^ 2 * (G a a).re else 0) -
      (‖c a‖ ^ 2 + ‖c b‖ ^ 2) / 2 * ‖G a b‖ ≤ ((starRingEnd ℂ) (c a) * (c b * G a b)).re := by
    intro a b
    have h1 : -(‖c a‖ * ‖c b‖ * ‖G a b‖) ≤ ((starRingEnd ℂ) (c a) * (c b * G a b)).re := by
      have := (abs_le.1 (Complex.abs_re_le_norm ((starRingEnd ℂ) (c a) * (c b * G a b)))).1
      rwa [norm_mul, norm_mul, RCLike.norm_conj, ← mul_assoc] at this
    split_ifs with h
    · subst h
      have h2 : ((starRingEnd ℂ) (c a) * (c a * G a a)).re = ‖c a‖ ^ 2 * (G a a).re := by
        rw [← mul_assoc, ← Complex.normSq_eq_conj_mul_self, Complex.re_ofReal_mul,
          Complex.normSq_eq_norm_sq]
      rw [h2]
      nlinarith [mul_le_mul_of_nonneg_left (Complex.re_le_norm (G a a)) (sq_nonneg ‖c a‖)]
    · nlinarith [mul_nonneg (sq_nonneg (‖c a‖ - ‖c b‖)) (norm_nonneg (G a b))]
  have s1 : ∑ a, ∑ b, (‖c a‖ ^ 2 + ‖c b‖ ^ 2) / 2 * ‖G a b‖ = ∑ a, ‖c a‖ ^ 2 * ∑ b, ‖G a b‖ := by
    have h1 : ∑ a, ∑ b, ‖c b‖ ^ 2 * ‖G a b‖ = ∑ a, ∑ b, ‖c a‖ ^ 2 * ‖G a b‖ := by
      rw [sum_comm]; exact sum_congr rfl fun a _ => sum_congr rfl fun b _ => by rw [hG]
    have h2 : ∀ a b, (‖c a‖ ^ 2 + ‖c b‖ ^ 2) / 2 * ‖G a b‖ =
        ‖c a‖ ^ 2 * ‖G a b‖ / 2 + ‖c b‖ ^ 2 * ‖G a b‖ / 2 := fun a b => by ring
    simp only [h2, sum_add_distrib, ← sum_div, mul_sum]
    rw [h1]; ring
  have s2 : ∑ a, ∑ b, (if a = b then 2 * ‖c a‖ ^ 2 * (G a a).re else 0) =
      ∑ a, ‖c a‖ ^ 2 * (2 * (G a a).re) := by
    refine sum_congr rfl fun a _ => ?_
    rw [sum_ite_eq, if_pos (mem_univ _)]; ring
  obtain ⟨a₀, ha₀⟩ := Function.ne_iff.1 hc
  have pos : 0 < ∑ a, ‖c a‖ ^ 2 * (2 * (G a a).re - ∑ b, ‖G a b‖) :=
    sum_pos' (fun a _ => mul_nonneg (sq_nonneg _) (sub_pos.2 (hw a)).le)
      ⟨a₀, mem_univ _, mul_pos (pow_pos (norm_pos_iff.2 ha₀) 2) (sub_pos.2 (hw a₀))⟩
  rw [e]
  refine pos.trans_le ?_
  calc _ = ∑ a, ∑ b, ((if a = b then 2 * ‖c a‖ ^ 2 * (G a a).re else 0) -
        (‖c a‖ ^ 2 + ‖c b‖ ^ 2) / 2 * ‖G a b‖) := by
        simp only [sum_sub_distrib]; rw [s1, s2]; simp only [mul_sub, sum_sub_distrib]
    _ ≤ _ := sum_le_sum fun a _ => sum_le_sum fun b _ => t a b

omit [DecidableEq ι] in
/-- If `s ⟪T v, v⟫` is positive for every nontrivial combination `v` of the family, then at least as
many eigenvalues have the sign of `s` as there are vectors. -/
theorem card_le_of_form (hT : T.IsSymmetric) (s : ℝ) (w : ι → E)
    (hw : ∀ c : ι → ℂ, c ≠ 0 →
      0 < s * (inner ℂ (T (∑ a, c a • w a)) (∑ a, c a • w a)).re) :
    Fintype.card ι ≤ (univ.filter fun i => 0 < s * hT.eigenvalues rfl i).card := by
  by_contra hlt
  let L : (ι → ℂ) →ₗ[ℂ] ({i // 0 < s * hT.eigenvalues rfl i} → ℂ) :=
    { toFun := fun c i => (hT.eigenvectorBasis rfl).repr (∑ a, c a • w a) i.1
      map_add' := fun c d => by
        ext i; simp only [Pi.add_apply, add_smul, sum_add_distrib, map_add, PiLp.add_apply]
      map_smul' := fun r c => by
        ext i
        simp only [Pi.smul_apply, smul_eq_mul, mul_smul, ← smul_sum, map_smul, PiLp.smul_apply,
          RingHom.id_apply] }
  have hd : finrank ℂ ({i // 0 < s * hT.eigenvalues rfl i} → ℂ) < finrank ℂ (ι → ℂ) := by
    rw [finrank_fintype_fun_eq_card, finrank_fintype_fun_eq_card, Fintype.card_subtype]
    exact not_le.1 hlt
  obtain ⟨c, hc, hc0⟩ := (Submodule.ne_bot_iff _).1 (LinearMap.ker_ne_bot_of_finrank_lt (f := L) hd)
  have h1 := hw c hc0
  have h2 := re_inner_eq_sum hT rfl (∑ a, c a • w a)
  have h3 : s * ∑ i, hT.eigenvalues rfl i *
      ‖(hT.eigenvectorBasis rfl).repr (∑ a, c a • w a) i‖ ^ 2 ≤ 0 := by
    rw [mul_sum]
    refine sum_nonpos fun i _ => ?_
    rw [← mul_assoc]
    by_cases hi : 0 < s * hT.eigenvalues rfl i
    · have : (hT.eigenvectorBasis rfl).repr (∑ a, c a • w a) i = 0 :=
        congrFun (show L c = 0 from hc) ⟨i, hi⟩
      rw [this]; simp
    · exact mul_nonpos_of_nonpos_of_nonneg (not_lt.1 hi) (sq_nonneg _)
  rw [← h2] at h3
  exact absurd h1 (not_lt.2 h3)

/-- **There are at least as many positive eigenvalues as vectors in the family.** -/
theorem card_le_card_pos (hT : T.IsSymmetric) (w : ι → E)
    (hw : ∀ a, ∑ b, ‖inner ℂ (w a) (T (w b))‖ < 2 * (inner ℂ (w a) (T (w a))).re) :
    Fintype.card ι ≤ (univ.filter fun i => 0 < hT.eigenvalues rfl i).card := by
  simpa only [one_mul] using card_le_of_form hT 1 w fun c hc => by
    rw [one_mul]; exact form_pos hT w hw hc

/-- **The asymmetry is at most half the dimension minus the size of the family.** -/
theorem asym_sign_le (hT : T.IsSymmetric) (w : ι → E)
    (hw : ∀ a, ∑ b, ‖inner ℂ (w a) (T (w b))‖ < 2 * (inner ℂ (w a) (T (w a))).re) :
    asym Real.sign hT ≤ (finrank ℂ E : ℝ) / 2 - Fintype.card ι := by
  have h1 := card_le_card_pos hT w hw
  have h2 : (univ.filter fun i => hT.eigenvalues rfl i < 0).card +
      (univ.filter fun i => 0 < hT.eigenvalues rfl i).card ≤ finrank ℂ E := by
    rw [← card_union_of_disjoint (disjoint_filter.2 fun i _ h h' => lt_asymm h h')]
    exact (card_le_univ _).trans (by simp)
  have h1' : (Fintype.card ι : ℝ) ≤ (univ.filter fun i => 0 < hT.eigenvalues rfl i).card := by
    exact_mod_cast h1
  have h2' : ((univ.filter fun i => hT.eigenvalues rfl i < 0).card : ℝ) +
      (univ.filter fun i => 0 < hT.eigenvalues rfl i).card ≤ finrank ℂ E := by exact_mod_cast h2
  rw [asym_sign_eq_card]
  linarith

end SpectralAsymmetry
