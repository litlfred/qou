import QOU.Transcendental.HyperbolicVolume.ThickThin.ExistsCuspSystem

/-!
# Outside small horoballs the quotient is compact

Let `Γ` be discrete, act freely on `H³`, and have finite covolume. Let `N` be an invariant set that contains, for every parabolic element
`γ`, the points that `γ` moves by a deviation less than some `ε(γ) > 0`. These points form a horoball, which may be as small as we like. Then
the points outside `N` lie in the translates of one compact set.

**Why.** Suppose that a parabolic element has a small deviation at `y`. Move away from its ideal point, up to the point `y'` where the least
deviation of a parabolic element is `1/100`. Then `y'` lies in a translate of a fixed compact set, so up to conjugation there are finitely
many such elements, and one number `ε` is enough for all of them.

Archimedean step: T3 Kleinian.exists_isCompact_compl
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics

/-- **Outside small horoballs the quotient is compact.** -/
theorem Kleinian.exists_isCompact_compl {Γ : Type*} [Group Γ] {φ : Γ →* SL2} (h : Kleinian φ) {F : Set H3} (hF : MeasurableSet F)
    (hFt : H3.vol F ≠ ⊤) (hcov : ∀ y, ∃ γ, smulH (φ γ) y ∈ F) {N : Set H3} (hN : ∀ γ y, smulH (φ γ) y ∈ N → y ∈ N)
    (hpar : ∀ γ, trE (ent (φ γ)) = 2 → γ ≠ 1 → ∃ ε > 0, ∀ y, dev (φ γ) y < ε → y ∈ N) :
    ∃ A : Set H3, IsCompact A ∧ ∀ y ∉ N, ∃ γ, smulH (φ γ) y ∈ A := by
  -- a compact set for the points at which all parabolic elements have deviation at least `ε`
  have hcpt : ∀ ε : ℝ, 0 < ε → ε ≤ 1 / 100 → ∃ A : Set H3, IsCompact A ∧
      ∀ y, (∀ γ, trE (ent (φ γ)) = 2 → γ ≠ 1 → ε ≤ dev (φ γ) y) → ∃ γ, smulH (φ γ) y ∈ A := fun ε h0 h1 => by
    obtain ⟨A, hA, hthick⟩ := h.exists_isCompact_thick hF hFt hcov h0
    obtain ⟨D, hD⟩ := h.exists_thick_near hA.isBounded h1 hthick
    refine ⟨Metric.cthickening D A, hA.cthickening, fun y hy => ?_⟩
    obtain ⟨y', hd, hy'⟩ := hD y hy
    obtain ⟨γ, hγ⟩ := hthick y' hy'
    exact ⟨γ, Metric.mem_cthickening_of_dist_le _ _ _ _ hγ (by rwa [dist_smulH])⟩
  obtain ⟨A, hA, hA'⟩ := hcpt (1 / 100) (by norm_num) le_rfl
  -- one `ε` for the elements that move a point of `A` a little
  obtain ⟨ε, h0, h1, hε⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 100 ∧ ∀ γ, trE (ent (φ γ)) = 2 → γ ≠ 1 → (∃ y ∈ A, dist y (smulH (φ γ) y) ≤ 4) →
      ∀ y, dev (φ γ) y < ε → y ∈ N := by
    have hfin := h.finite_dist_le hA.isBounded 4
    obtain ⟨ε, h0, h1, h2⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 / 100 ∧ ∀ γ ∈ {γ : Γ | ∃ y ∈ A, dist y (smulH (φ γ) y) ≤ 4},
        trE (ent (φ γ)) = 2 → γ ≠ 1 → ∀ y, dev (φ γ) y < ε → y ∈ N := by
      refine Set.Finite.induction_on _ hfin ⟨1 / 100, by norm_num, le_rfl, by simp⟩ fun {γ s} _ _ ih => ?_
      obtain ⟨ε, h0, h1, h2⟩ := ih
      by_cases hγ : trE (ent (φ γ)) = 2 ∧ γ ≠ 1
      · obtain ⟨ε', h0', h2'⟩ := hpar γ hγ.1 hγ.2
        refine ⟨min ε ε', lt_min h0 h0', (min_le_left _ _).trans h1, fun γ' hγ' t n y hy => ?_⟩
        rcases hγ' with rfl | hγ'
        · exact h2' y (hy.trans_le (min_le_right _ _))
        · exact h2 γ' hγ' t n y (hy.trans_le (min_le_left _ _))
      · refine ⟨ε, h0, h1, fun γ' hγ' t n y hy => ?_⟩
        rcases hγ' with rfl | hγ'
        · exact (hγ ⟨t, n⟩).elim
        · exact h2 γ' hγ' t n y hy
    exact ⟨ε, h0, h1, fun γ t n hy => h2 γ hy t n⟩
  obtain ⟨B, hB, hB'⟩ := hcpt ε h0 h1
  refine ⟨B, hB, fun y hy => hB' y fun γ htr hne => ?_⟩
  by_contra hlt
  have hlt := not_le.1 hlt
  refine hy ?_
  have hne1 : ∀ {γ}, γ ≠ 1 → φ γ ≠ 1 := fun {γ} hγ e => hγ (h.free γ basePt (by rw [e, smulH_one]))
  obtain ⟨g, β, hβ, e⟩ := exists_conj_Tm htr (hne1 hne)
  -- the parabolic elements with the same ideal point
  have hdev : ∀ {γ'} {β' : ℂ}, g⁻¹ * φ γ' * g = Tm β' → ∀ x : H3, dev (φ γ') (smulH g x) = ‖β'‖ ^ 2 / x.t ^ 2 := fun {γ' β'} e' x => by
    have h2 := dev_smulH g (Tm β') x
    rw [← e', show g * (g⁻¹ * φ γ' * g) * g⁻¹ = φ γ' by group, e'] at h2
    rw [h2, dev_eq]; simp [Tm, ent_mkSL]
  obtain ⟨x, rfl⟩ : ∃ x, smulH g x = y := ⟨smulH g⁻¹ y, by rw [← smulH_mul, mul_inv_cancel, smulH_one]⟩
  have hx := x.pos
  -- one of them has the least deviation
  have hfin : {γ' : Γ | (γ' ≠ 1 ∧ ∃ β', g⁻¹ * φ γ' * g = Tm β') ∧ dev (φ γ') (smulH g x) ≤ 1}.Finite :=
    (h.finite_dist_le (A := {smulH g x}) Bornology.isBounded_singleton 4).subset fun γ' hγ' => ⟨_, rfl, dist_le_of_dev_le hγ'.2⟩
  obtain ⟨γ₀, ⟨⟨hne₀, β₀, e₀⟩, hle₀⟩, hmin⟩ := Set.exists_min_image _ (fun γ' => dev (φ γ') (smulH g x)) hfin
    ⟨γ, ⟨hne, β, e⟩, by linarith⟩
  have hsmall : dev (φ γ₀) (smulH g x) < ε := (hmin γ ⟨⟨hne, β, e⟩, by linarith⟩).trans_lt hlt
  have hβ₀ : β₀ ≠ 0 := fun h0 => hne1 hne₀ (by
    have h2 : Tm (0 : ℂ) = 1 := rfl
    rw [h0, h2] at e₀
    calc φ γ₀ = g * (g⁻¹ * φ γ₀ * g) * g⁻¹ := by group
      _ = 1 := by rw [e₀]; group)
  have hn₀ : 0 < ‖β₀‖ := norm_pos_iff.2 hβ₀
  let x' : H3 := ⟨x.z, 10 * ‖β₀‖, by positivity⟩
  have hx' : dev (φ γ₀) (smulH g x') = 1 / 100 := by
    rw [hdev e₀]
    show ‖β₀‖ ^ 2 / (10 * ‖β₀‖) ^ 2 = _
    field_simp
    norm_num
  obtain ⟨k, hk⟩ := hA' (smulH g x') fun γ' htr' hne' => by
    by_cases hc : e10 (ent (g⁻¹ * φ γ' * g)) = 0
    · -- the same ideal point
      have h2 : g⁻¹ * φ γ' * g = Tm (e01 (ent (g⁻¹ * φ γ' * g))) := by
        have h3 : trE (ent (g⁻¹ * φ γ' * g)) = 2 := by
          have := trE_conj g⁻¹ (φ γ')
          rw [inv_inv] at this; rw [this, htr']
        have h4 := det_SL (g⁻¹ * φ γ' * g)
        rw [hc, mul_zero, sub_zero] at h4
        have h5 : e00 (ent (g⁻¹ * φ γ' * g)) + e11 (ent (g⁻¹ * φ γ' * g)) = 2 := h3
        have h6 : (e00 (ent (g⁻¹ * φ γ' * g)) - 1) ^ 2 = 0 := by linear_combination (e00 (ent (g⁻¹ * φ γ' * g))) * h5 - h4
        have h7 : e00 (ent (g⁻¹ * φ γ' * g)) = 1 := sub_eq_zero.1 (pow_eq_zero_iff two_ne_zero |>.1 h6)
        have h8 : e11 (ent (g⁻¹ * φ γ' * g)) = 1 := by rw [h7] at h5; linear_combination h5
        exact Subtype.ext (Mat2.ext h7 rfl hc h8)
      rw [← hx', hdev e₀, hdev h2]
      refine div_le_div_of_nonneg_right ?_ (by positivity)
      by_cases h3 : dev (φ γ') (smulH g x) ≤ 1
      · have := hmin γ' ⟨⟨hne', _, h2⟩, h3⟩
        simp only [hdev e₀, hdev h2] at this
        exact (div_le_div_iff_of_pos_right (by positivity)).1 this
      · have := hle₀.trans (not_le.1 h3).le
        rw [hdev e₀, hdev h2] at this
        exact (div_le_div_iff_of_pos_right (by positivity)).1 this
    · have := h.one_le_dev_mul hβ₀ e₀ hc (smulH g x')
      rw [hx'] at this
      linarith
  refine hN k _ (hε (k * γ₀ * k⁻¹) ?_ ?_ ⟨_, hk, ?_⟩ _ ?_)
  · rw [map_mul, map_mul, map_inv, trE_conj]
    have h2 : φ γ₀ = g * Tm β₀ * g⁻¹ := by rw [← e₀]; group
    rw [h2, trE_conj]
    show (1 : ℂ) + 1 = 2
    norm_num
  · intro h2
    refine hne₀ ?_
    calc γ₀ = k⁻¹ * (k * γ₀ * k⁻¹) * k := by group
      _ = 1 := by rw [h2]; group
  · refine dist_le_of_dev_le ?_
    rw [map_mul, map_mul, map_inv, dev_smulH, hx']
    norm_num
  · rw [map_mul, map_mul, map_inv, dev_smulH]
    exact hsmall

end QOU.HyperbolicVolume
