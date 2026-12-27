import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgeElements

/-!
# Every ideal vertex has a nontrivial stabilizer

If the stabilizer of an ideal vertex were trivial, the links of the vertices in its orbit would be finitely many triangles in the plane, glued along
all their sides by translations of labels only. Their areas would add up to `0`, but all are positive.

Archimedean step: T1 exists_vertex_stabilizer
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core QOU.Core.VectorAction QOU.Core.MobiusDivisionRing Complex
open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags Equiv

variable {n : ℕ} {G : Gluing n}

/-- Twice the signed area of a triangle is positive when the ratio of two sides is in the upper half plane. -/
theorem area_pos {a b c Z : ℂ} (hZ : 0 < Z.im) (hab : b ≠ a) (h : c - a = Z * (b - a)) :
    0 < (starRingEnd ℂ a * b).im + (starRingEnd ℂ b * c).im + (starRingEnd ℂ c * a).im := by
  have hc : c = a + Z * (b - a) := by rw [← h]; ring
  have : (starRingEnd ℂ a * b).im + (starRingEnd ℂ b * c).im + (starRingEnd ℂ c * a).im = normSq (b - a) * Z.im := by
    rw [hc]
    simp only [mul_im, conj_re, conj_im, add_re, add_im, sub_re, sub_im, mul_re, normSq_apply]
    ring
  rw [this]
  exact mul_pos (normSq_pos.2 (sub_ne_zero.2 hab)) hZ

/-- **The stabilizer of an ideal vertex is not trivial.** -/
theorem exists_vertex_stabilizer (h : G.WellFormed) {Γ : Subgroup (SL2 ℂ)} {X : Fin n → Fin 4 → Fin 2 → ℂ}
    (h0 : ∀ i a b, a ≠ b → br (X i a) (X i b) ≠ 0) {γ : Fin n → Fin 4 → Γ} {e : Fin n → Fin 4 → Fin 4 → ℂ}
    (hγ : ∀ i k a, a ≠ k → act (γ i k : SL2 ℂ) (X i a) = e i k a • X (G.partner i k).1 (G.perm i k a))
    (hz : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → ∃ Z : ℂ, 0 < Z.im ∧ Z * (br (X i (σ 1)) (X i (σ 2)) * br (X i (σ 0)) (X i (σ 3))) =
      br (X i (σ 1)) (X i (σ 3)) * br (X i (σ 0)) (X i (σ 2))) (i₀ : Fin n) (a₀ : Fin 4) :
    ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2 ℂ) (X i₀ a₀) = c • X i₀ a₀ := by
  classical
  by_contra hcon
  push_neg at hcon
  set C := X i₀ a₀ with hC
  have hne : ∀ i a, X i a ≠ 0 := fun i a h1 => by
    obtain ⟨b, hb⟩ : ∃ b : Fin 4, a ≠ b := (exists_ne a).imp fun _ => Ne.symm
    exact h0 i a b hb (by rw [h1]; simp [br])
  have hinv : ∀ (δ : Γ) v, act ((δ⁻¹ : Γ) : SL2 ℂ) (act (δ : SL2 ℂ) v) = v := fun δ v => by
    rw [← act_mul, ← Subgroup.coe_mul, inv_mul_cancel, Subgroup.coe_one, act_one]
  have hC0 : ∀ δ : Γ, act (δ : SL2 ℂ) C ≠ 0 := fun δ h1 => by
    have := hinv δ C
    rw [h1] at this
    exact hne i₀ a₀ (by rw [← hC, ← this]; funext e; simp [act])
  have huniq : ∀ (δ δ' : Γ) (i a) (c c' : ℂ), act (δ : SL2 ℂ) C = c • X i a → act (δ' : SL2 ℂ) C = c' • X i a → δ' = δ := by
    intro δ δ' i a c c' h1 h2
    have hc' : c' ≠ 0 := fun e => hC0 δ' (by rw [h2, e, zero_smul])
    by_contra hd
    refine hcon (δ'⁻¹ * δ) (fun e => hd (inv_mul_eq_one.1 e)) (c * c'⁻¹) ?_
    have : X i a = c'⁻¹ • act (δ' : SL2 ℂ) C := by rw [h2, smul_smul, inv_mul_cancel₀ hc', one_smul]
    rw [Subgroup.coe_mul, act_mul, h1, this, act_smul, act_smul, hinv, smul_smul]
  obtain ⟨D, hD⟩ : ∃ D : Fin 2 → ℂ, br D C = 1 := by
    by_cases h1 : C 0 = 0
    · have h2 : C 1 ≠ 0 := fun h2 => hne i₀ a₀ (by funext e; fin_cases e; exacts [h1, h2])
      exact ⟨![(C 1)⁻¹, 0], by simp [br, h2]⟩
    · exact ⟨![0, -(C 0)⁻¹], by simp [br, h1]⟩
  let P : Fin n → Fin 4 → Prop := fun i a => ∃ δ : Γ, ∃ c : ℂ, act (δ : SL2 ℂ) C = c • X i a
  have hδ : ∀ i a, ∃ δ : Γ, P i a → ∃ c : ℂ, act (δ : SL2 ℂ) C = c • X i a := fun i a => by
    by_cases hp : P i a
    · obtain ⟨δ, hh⟩ := hp
      exact ⟨δ, fun _ => hh⟩
    · exact ⟨1, fun q => absurd q hp⟩
  choose δ hδ using hδ
  let Y : Fin n → Fin 4 → Fin 4 → Fin 2 → ℂ := fun i a b => act (((δ i a)⁻¹ : Γ) : SL2 ℂ) (X i b)
  let w : Fin n → Fin 4 → Fin 4 → ℂ := fun i a b => br D (Y i a b) / br C (Y i a b)
  have hY : ∀ i a b, a ≠ b → P i a → br C (Y i a b) ≠ 0 := fun i a b hab hp => by
    obtain ⟨c, hc⟩ := hδ i a hp
    have hc0 : c ≠ 0 := fun e => hC0 (δ i a) (by rw [hc, e, zero_smul])
    have : C = c • Y i a a := by
      simp only [Y]
      rw [← act_smul, ← hc, hinv]
    rw [this, br_smul_left]
    simp only [Y]
    rw [br_act]
    exact mul_ne_zero hc0 (h0 i a b hab)
  have hw : ∀ i a b b', a ≠ b → a ≠ b' → P i a → (w i a b' - w i a b) * (br C (Y i a b) * br C (Y i a b')) = br (X i b') (X i b) := by
    intro i a b b' hb hb' hp
    have e1 := hY i a b hb hp
    have e2 := hY i a b' hb' hp
    have e3 : br (X i b') (X i b) = br (Y i a b') (Y i a b) := (br_act _ _ _).symm
    have e4 := br_plucker D C (Y i a b') (Y i a b)
    rw [hD] at e4
    rw [e3]
    simp only [w]
    field_simp
    linear_combination -e4
  let q : TetFlag n → ℝ := fun x => if P x.1 (x.2 0) then (starRingEnd ℂ (w x.1 (x.2 0) (x.2 1)) * w x.1 (x.2 0) (x.2 2)).im else 0
  have hP3 : ∀ x : TetFlag n, P x.1 (x.2 0) → P (step h 3 x).1 ((step h 3 x).2 0) := fun x hp => by
    obtain ⟨e1, e2⟩ := step_three_apply h x
    obtain ⟨d, c, hc⟩ := hp
    rw [e1, e2]
    refine ⟨γ x.1 (x.2 3) * d, c * e x.1 (x.2 3) (x.2 0), ?_⟩
    rw [Subgroup.coe_mul, act_mul, hc, act_smul, hγ _ _ _ (x.2.injective.ne (by decide)), smul_smul]
  have hq3 : ∀ x : TetFlag n, q (step h 3 x) = q x := fun x => by
    by_cases hp : P x.1 (x.2 0)
    · have hp' := hP3 x hp
      have hwb : ∀ b : Fin 4, b ≠ 3 → w (step h 3 x).1 ((step h 3 x).2 0) ((step h 3 x).2 b) = w x.1 (x.2 0) (x.2 b) := fun b hb => by
        obtain ⟨c, hc⟩ := hδ _ _ hp
        obtain ⟨c', hc'⟩ := hδ _ _ hp'
        obtain ⟨e1, e2⟩ := step_three_apply h x
        have g0 := hγ x.1 (x.2 3) (x.2 0) (x.2.injective.ne (by decide))
        have gb := hγ x.1 (x.2 3) (x.2 b) (x.2.injective.ne hb)
        rw [← e1, ← e2] at g0 gb
        have hd : δ (step h 3 x).1 ((step h 3 x).2 0) = γ x.1 (x.2 3) * δ x.1 (x.2 0) :=
          huniq _ _ _ _ (c * e x.1 (x.2 3) (x.2 0)) c' (by rw [Subgroup.coe_mul, act_mul, hc, act_smul, g0, smul_smul]) hc'
        have hy : Y x.1 (x.2 0) (x.2 b) = e x.1 (x.2 3) (x.2 b) • Y (step h 3 x).1 ((step h 3 x).2 0) ((step h 3 x).2 b) := by
          simp only [Y]
          rw [← act_smul, ← gb, hd, mul_inv_rev, Subgroup.coe_mul, act_mul, hinv]
        have he : e x.1 (x.2 3) (x.2 b) ≠ 0 := fun e0 => by
          have := hinv (γ x.1 (x.2 3)) (X x.1 (x.2 b))
          rw [gb, e0, zero_smul] at this
          exact hne _ _ (by rw [← this]; funext e; simp [act])
        simp only [w]
        rw [hy, br_smul_right, br_smul_right, mul_div_mul_left _ _ he]
      simp only [q, if_pos hp, if_pos hp']
      rw [hwb 1 (by decide), hwb 2 (by decide)]
    · have hp' : ¬ P (step h 3 x).1 ((step h 3 x).2 0) := fun hh => hp (by
        have := hP3 _ hh
        rwa [step_step] at this)
      simp only [q, if_neg hp, if_neg hp']
  have hs0 : ∑ x : TetFlag n, (GluingFlags.sgn x : ℝ) * q x = 0 := by
    have hb : Function.Bijective (step h 3) := (show Function.Involutive (step h 3) from step_step h 3).bijective
    have := hb.sum_comp fun x => (GluingFlags.sgn x : ℝ) * q x
    simp only [hq3, sgn_step, Int.cast_neg, neg_mul, Finset.sum_neg_distrib] at this
    linarith
  have hrot : ∀ c : Perm (Fin 4), Perm.sign c = 1 → ∑ x : TetFlag n, (GluingFlags.sgn x : ℝ) * q (x.1, x.2 * c) = 0 := fun c hc => by
    rw [← hs0]
    refine Fintype.sum_equiv ((Equiv.refl _).prodCongr (Equiv.mulRight c)) _ _ fun x => ?_
    show ((Perm.sign x.2 : ℤ) : ℝ) * _ = ((Perm.sign (x.2 * c) : ℤ) : ℝ) * _
    rw [Perm.sign_mul, hc, mul_one]
    rfl
  let A : TetFlag n → ℝ := fun x => q x + q (x.1, x.2 * (swap 1 2 * swap 2 3)) + q (x.1, x.2 * (swap 2 3 * swap 1 2))
  have hA : ∑ x : TetFlag n, (GluingFlags.sgn x : ℝ) * A x = 0 := by
    simp only [A, mul_add, Finset.sum_add_distrib]
    rw [hs0, hrot _ (by decide), hrot _ (by decide)]
    norm_num
  have hAv : ∀ x : TetFlag n, P x.1 (x.2 0) → A x =
      (starRingEnd ℂ (w x.1 (x.2 0) (x.2 1)) * w x.1 (x.2 0) (x.2 2)).im + (starRingEnd ℂ (w x.1 (x.2 0) (x.2 2)) * w x.1 (x.2 0) (x.2 3)).im +
        (starRingEnd ℂ (w x.1 (x.2 0) (x.2 3)) * w x.1 (x.2 0) (x.2 1)).im := fun x hp => by
    have a0 : (swap 1 2 * swap 2 3 : Perm (Fin 4)) 0 = 0 := by decide
    have a1 : (swap 1 2 * swap 2 3 : Perm (Fin 4)) 1 = 2 := by decide
    have a2 : (swap 1 2 * swap 2 3 : Perm (Fin 4)) 2 = 3 := by decide
    have b0 : (swap 2 3 * swap 1 2 : Perm (Fin 4)) 0 = 0 := by decide
    have b1 : (swap 2 3 * swap 1 2 : Perm (Fin 4)) 1 = 3 := by decide
    have b2 : (swap 2 3 * swap 1 2 : Perm (Fin 4)) 2 = 1 := by decide
    simp only [A, q, Perm.mul_apply x.2, a0, a1, a2, b0, b1, b2, if_pos hp]
  have hev : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → P i (σ 0) → 0 < A (i, σ) := fun i σ hσ hp => by
    rw [hAv _ hp]
    obtain ⟨Z, hZ, hz⟩ := hz i σ hσ
    have d : ∀ {a b : Fin 4}, a ≠ b → σ a ≠ σ b := fun hab => σ.injective.ne hab
    have w2 := hw i (σ 0) (σ 1) (σ 2) (d (by decide)) (d (by decide)) hp
    have w3 := hw i (σ 0) (σ 1) (σ 3) (d (by decide)) (d (by decide)) hp
    have y1 := hY i (σ 0) (σ 1) (d (by decide)) hp
    have y2 := hY i (σ 0) (σ 2) (d (by decide)) hp
    have y3 := hY i (σ 0) (σ 3) (d (by decide)) hp
    have b12 := h0 i (σ 1) (σ 2) (d (by decide))
    have b02 := h0 i (σ 0) (σ 2) (d (by decide))
    have b03 := h0 i (σ 0) (σ 3) (d (by decide))
    obtain ⟨c, hc⟩ := hδ i (σ 0) hp
    have hyc : ∀ b, br C (Y i (σ 0) b) = c * br (X i (σ 0)) (X i b) := fun b => by
      have : C = c • Y i (σ 0) (σ 0) := by
        simp only [Y]
        rw [← act_smul, ← hc, hinv]
      rw [this, br_smul_left]
      simp only [Y]
      rw [br_act]
    refine area_pos hZ (fun e0 => ?_) ?_
    · change w i (σ 0) (σ 2) = w i (σ 0) (σ 1) at e0
      rw [e0, sub_self, zero_mul, br_swap] at w2
      exact b12 (by linear_combination w2)
    · change w i (σ 0) (σ 3) - w i (σ 0) (σ 1) = Z * (w i (σ 0) (σ 2) - w i (σ 0) (σ 1))
      have hc0 : c ≠ 0 := fun e => y1 (by rw [hyc, e, zero_mul])
      have b01 := h0 i (σ 0) (σ 1) (d (by decide))
      rw [br_swap (X i (σ 1)) (X i (σ 2))] at w2
      rw [br_swap (X i (σ 1)) (X i (σ 3))] at w3
      rw [hyc, hyc] at w2 w3
      refine mul_right_cancel₀ (mul_ne_zero (mul_ne_zero (mul_ne_zero hc0 b01) (mul_ne_zero hc0 b03)) b02) ?_
      linear_combination (br (X i (σ 0)) (X i (σ 2))) * w3 - Z * (br (X i (σ 0)) (X i (σ 3))) * w2 + hz
  have hall : ∀ x : TetFlag n, 0 ≤ (GluingFlags.sgn x : ℝ) * A x ∧ (P x.1 (x.2 0) → 0 < (GluingFlags.sgn x : ℝ) * A x) := fun x => by
    obtain ⟨i, σ⟩ := x
    by_cases hp : P i (σ 0)
    · suffices hh : 0 < (GluingFlags.sgn (i, σ) : ℝ) * A (i, σ) from ⟨hh.le, fun _ => hh⟩
      rcases Int.units_eq_one_or (Perm.sign σ) with q1 | q1
      · simpa [GluingFlags.sgn, q1] using hev i σ q1 hp
      · have t0 : (σ * swap 2 3 : Perm (Fin 4)) 0 = σ 0 := congrArg σ (by decide)
        have t1 : (σ * swap 2 3 : Perm (Fin 4)) 1 = σ 1 := congrArg σ (by decide)
        have t2 : (σ * swap 2 3 : Perm (Fin 4)) 2 = σ 3 := congrArg σ (by decide)
        have t3 : (σ * swap 2 3 : Perm (Fin 4)) 3 = σ 2 := congrArg σ (by decide)
        have := hev i (σ * swap 2 3) (by rw [Perm.sign_mul, q1, Perm.sign_swap (by decide)]; rfl) (by rw [t0]; exact hp)
        rw [hAv _ (by rw [t0]; exact hp)] at this
        rw [hAv _ hp]
        simp only [t0, t1, t2, t3] at this
        have hsw : ∀ u v : ℂ, (starRingEnd ℂ u * v).im = -(starRingEnd ℂ v * u).im := fun u v => by
          simp only [mul_im, conj_re, conj_im]; ring
        simp only [GluingFlags.sgn, q1, Units.val_neg, Units.val_one, Int.cast_neg, Int.cast_one]
        rw [hsw (w i (σ 0) (σ 1)) (w i (σ 0) (σ 3)), hsw (w i (σ 0) (σ 3)) (w i (σ 0) (σ 2)), hsw (w i (σ 0) (σ 2)) (w i (σ 0) (σ 1))] at this
        linarith
    · have a0 : (swap 1 2 * swap 2 3 : Perm (Fin 4)) 0 = 0 := by decide
      have b0 : (swap 2 3 * swap 1 2 : Perm (Fin 4)) 0 = 0 := by decide
      have : A (i, σ) = 0 := by
        simp only [A, q, Perm.mul_apply σ, a0, b0, if_neg hp, add_zero]
      exact ⟨by rw [this, mul_zero], fun hh => absurd hh hp⟩
  have hz0 := (Finset.sum_eq_zero_iff_of_nonneg fun x _ => (hall x).1).1 hA (i₀, swap 0 a₀) (Finset.mem_univ _)
  refine ((hall (i₀, swap 0 a₀)).2 ?_).ne' hz0
  show P i₀ (swap 0 a₀ 0)
  rw [swap_apply_left]
  exact ⟨1, 1, by rw [Subgroup.coe_one, act_one, one_smul]⟩

end QOU.HyperbolicVolume.Neumann
