import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Existence.ThTFiveIsLittleO

/-!
# The relation has a zero: `one_zero`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `one_zero`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics BringSchottkyRelation
open MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits MathlibExt.IntegralMobius
  MathlibExt.BringSchottkyPolynomial MathlibExt.BringSchottkyCoefficients
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

/-- **Riera–Rodríguez, Theorem 3: the zeros.** The Schottky relation on Bring's half-plane has one
zero `τ₀` modulo `Γ₀(5)`, and the values of `j` there are those of the period of Bring's curve. -/
theorem one_zero (i : Fin 3) : ∃ τ₀ : ℂ, 0 < τ₀.im ∧ jInv τ₀ = -5 * 29 ^ 3 / 2 ^ 5 ∧
    jInv (5 * τ₀) = -25 / 2 ∧ ∀ τ : ℂ, 0 < τ.im → (F i (5 * τ) τ = 0 ↔
      ∃ a b c d : ℤ, a * d - 5 * b * c = 1 ∧ τ * (5 * c * τ₀ + d) = a * τ₀ + b) := by
  have hex : ∃ τ : ℂ, 0 < τ.im ∧ thT τ + 10 * thT (5 * τ) = 0 := by
    by_contra hne
    push_neg at hne
    have hU := isFam_U
    have hV := isFam_V
    have hw := hV.add (hU.smul 10)
    have h1 : (thT) =O[comap Complex.im atTop] fun τ => thT τ + 10 * thT (5 * τ) := by
      have := (thT_five_isLittleO.const_mul_left 10).right_isBigO_add
      exact this.congr_right fun τ => add_comm _ _
    have hO : (fun τ => thT (5 * τ) / (thT τ + 10 * thT (5 * τ))) =O[comap Complex.im atTop]
        thD := by
      obtain ⟨C, hC⟩ := (thT_five_isBigO'.trans ((isBigO_refl thD _).mul h1)).bound
      refine IsBigO.of_bound C ?_
      filter_upwards [hC, eventually_im_pos] with τ h2 h
      rw [norm_div, div_le_iff₀ (norm_pos_iff.2 (hne τ h)), mul_assoc, ← norm_mul]
      exact h2
    have hf : IsForm5 (2 * 0) fun τ => thT (5 * τ) / (thT τ + 10 * thT (5 * τ)) :=
      { diff := fun τ h => (hU.diff 0 τ h).div (hw.diff 0 τ h) (hne τ h)
        add_one := fun τ h => by
          rw [hw.add_one 0 τ h, hU.add_one 0 τ h, mul_div_mul_left _ _ I_ne_zero]
        low := fun τ h => by
          have h5 : 5 * τ + 1 ≠ 0 := by simpa using lin_ne h (by norm_num : (5 : ℝ) ≠ 0) 1
          rw [hw.low 0 τ h, hU.low 0 τ h, mul_div_mul_left _ _
            (mul_ne_zero (neg_ne_zero.2 I_ne_zero) (pow_ne_zero _ h5)), pow_zero, one_mul]
        ell := fun τ h => by
          have h5 : 5 * τ + 2 ≠ 0 := by simpa using lin_ne h (by norm_num : (5 : ℝ) ≠ 0) 2
          rw [hw.ell 0 τ h, hU.ell 0 τ h, mul_div_mul_left _ _
            (mul_ne_zero I_ne_zero (pow_ne_zero _ h5)), pow_zero, one_mul]
        bdd := hO.trans (tendsto_thD.isBigO_one ℝ)
        bdd_zero := by
          have hs := tendsto_scale (a := 1 / 5) (by norm_num)
          have h2 := ((thT_five_isLittleO.const_mul_left (125 / 10)).right_isBigO_add).comp_tendsto
            hs
          obtain ⟨C, hC⟩ := h2.bound
          refine IsBigO.of_bound (C / 10) ?_
          filter_upwards [hC, eventually_im_pos] with τ h3 h
          have hτ0 : τ ≠ 0 := fun e => by simp [e] at h
          have h5 : ((1 / 5 : ℝ) : ℂ) * τ ≠ 0 := by push_cast; simpa using hτ0
          simp only [Function.comp_apply] at h3
          have e5 : 5 * (((1 / 5 : ℝ) : ℂ) * τ) = τ := by push_cast; ring
          rw [e5] at h3
          have hn := hne _ (im_neg_inv h)
          have e1 : 5 * (-1 / τ) = -1 / (((1 / 5 : ℝ) : ℂ) * τ) := by push_cast; field_simp
          have eV := thT_inv hτ0
          have eU := thT_inv h5
          rw [e1, eV, eU] at hn ⊢
          generalize thT (((1 / 5 : ℝ) : ℂ) * τ) = x at *
          generalize thT τ = y at *
          have h6 : I * τ ^ 3 / 125 ≠ 0 := by
            exact div_ne_zero (mul_ne_zero I_ne_zero (pow_ne_zero _ hτ0)) (by norm_num)
          have e2 : I * τ ^ 3 * y + 10 * (I * (((1 / 5 : ℝ) : ℂ) * τ) ^ 3 * x) =
              I * τ ^ 3 / 125 * (10 * (125 / 10 * y + x)) := by push_cast; ring
          have e3 : I * (((1 / 5 : ℝ) : ℂ) * τ) ^ 3 * x = I * τ ^ 3 / 125 * x := by push_cast; ring
          rw [e2] at hn ⊢
          rw [e3, mul_div_mul_left _ _ h6, mul_zero, pow_zero, div_one, norm_one, mul_one, norm_div,
            norm_mul]
          have h7 : 125 / 10 * y + x ≠ 0 := fun h => hn (by rw [h, mul_zero, mul_zero])
          have h8 : 0 < ‖125 / 10 * y + x‖ := norm_pos_iff.2 h7
          have h9 : ‖(10 : ℂ)‖ = 10 := by norm_num
          rw [h9, div_le_iff₀ (by positivity)]
          linarith }
    have h0 := hf.eq_zero (by simpa using hO) I (by simp)
    exact (div_ne_zero (thT_ne (im_five (by simp))) (hne I (by simp))) h0
  obtain ⟨τ₀, h0, hz⟩ := hex
  obtain ⟨j0, j5⟩ := (F_zero_iff_jInv i h0).1 ((F_eq_zero_iff i h0).2 hz)
  refine ⟨τ₀, h0, j0, j5, fun τ h => ⟨fun hF => ?_, ?_⟩⟩
  · obtain ⟨k0, k5⟩ := (F_zero_iff_jInv i h).1 hF
    exact BringPeriodUnique.period_unique h h0 k0 j0 k5 j5
  · rintro ⟨a, b, c, d, hdet, e⟩
    have hdc : (5 * c * τ₀ + d : ℂ) ≠ 0 := fun h5 => by
      have hc := congrArg Complex.im h5
      have hd := congrArg Complex.re h5
      simp [h0.ne'] at hc hd
      subst hc
      simp at hd
      simp [hd] at hdet
    have e1 : τ = mob (⟨a, b, 5 * c, d, by linear_combination hdet⟩ : IntMob 1) τ₀ := by
      rw [mob, eq_div_iff (by push_cast; exact hdc)]; push_cast; exact e
    have e5 : 5 * τ = mob (⟨a, 5 * b, c, d, by linear_combination hdet⟩ : IntMob 1) (5 * τ₀) := by
      rw [mob, eq_div_iff (by simpa [mul_left_comm, mul_assoc] using hdc)]
      push_cast; linear_combination 5 * e
    refine (F_zero_iff_jInv i h).2 ⟨?_, ?_⟩
    · rw [e1, isInv_jInv.mob_eq _ _ h0, j0]
    · rw [e5, isInv_jInv.mob_eq _ _ (im_five h0), j5]

end

end MathlibExt.BringSchottkyZeros
