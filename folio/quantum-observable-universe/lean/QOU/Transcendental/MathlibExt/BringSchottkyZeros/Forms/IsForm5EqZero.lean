import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.EqMulPow

/-!
# Forms for `Γ₀(5)`: `IsForm5.eq_zero`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `IsForm5.eq_zero`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.BringSchottkyZeros MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {G : ℂ → ℂ}

/-- **The vanishing criterion.** A form for `Γ₀(5)` of weight `2 m` which vanishes at `∞` to an
order larger than `m` is zero. -/
theorem IsForm5.eq_zero {m : ℕ} (hG : IsForm5 (2 * m) G)
    (h : G =O[comap Complex.im atTop] fun τ => thD τ ^ (m + 1)) :
    ∀ τ : ℂ, 0 < τ.im → G τ = 0 := by
  have hk : Even (2 * m) := even_two_mul m
  have hP := isForm_nrm hk hG
  rw [show 2 * m * 6 = 12 * m by ring] at hP
  have h1 : ∀ j : ℕ, (fun τ => sl (2 * m) G (τ + j)) =O[comap Complex.im atTop]
      fun _ => (1 : ℝ) := fun j =>
    hG.bdd_zero.comp_tendsto (k := fun τ : ℂ => τ + j) (tendsto_comap_iff.2 (by
      simpa [Function.comp_def] using tendsto_comap (f := Complex.im) (x := atTop)))
  have h2 : nrm (2 * m) G =O[comap Complex.im atTop] fun τ => thD τ ^ (m + 1) := by
    have h3 := h.norm_right.mul (IsBigO.finsetProd (s := Finset.range 5) fun j _ => h1 j)
    refine (h3.congr' ?_ ?_).of_norm_right
    · filter_upwards [eventually_im_pos] with τ h using (if_pos h).symm
    · exact .of_forall fun τ => by simp
  have hD := isForm_thD.bdd
  have h3 : (fun τ => thD τ ^ (m + 1)) =O[comap Complex.im atTop] fun τ => thD τ ^ m := by
    have := (isBigO_refl (fun τ => thD τ ^ m) (comap Complex.im atTop)).norm_right.mul hD
    refine (this.congr_left fun τ => (pow_succ _ _).symm).trans ?_
    simpa using (isBigO_refl (fun τ => thD τ ^ m) (comap Complex.im atTop)).norm_left
  obtain ⟨c, hc⟩ := eq_mul_pow hP (h2.trans h3)
  have hne : (comap Complex.im atTop).NeBot := comap_neBot fun s hs => by
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
    exact ⟨x * I, by simpa using hx⟩
  have hD0 : Tendsto thD (comap Complex.im atTop) (𝓝 0) := by
    have h4 : Tendsto (fun τ => 256 * nome τ ^ 2 * serD (nome τ)) (comap Complex.im atTop)
        (𝓝 (256 * 0 ^ 2 * serD 0)) :=
      ((tendsto_nome.pow 2).const_mul 256).mul
        ((isSer_serD (A := ⊤)).continuousAt.tendsto.comp tendsto_nome)
    rw [zero_pow two_ne_zero, mul_zero, zero_mul] at h4
    refine h4.congr' ?_
    filter_upwards [eventually_im_pos] with τ h using (serD_nome h).symm
  have hc0 : c = 0 := by
    obtain ⟨C, hC⟩ := h2.bound
    have h5 : ∀ᶠ τ in comap Complex.im atTop, ‖c‖ ≤ C * ‖thD τ‖ := by
      filter_upwards [hC, eventually_im_pos] with τ h6 h
      rw [hc τ h, norm_mul, norm_pow, norm_pow, pow_succ, mul_comm (‖thD τ‖ ^ m), ← mul_assoc] at h6
      exact le_of_mul_le_mul_right h6 (pow_pos (norm_pos_iff.2 (thD_ne h)) m)
    have h6 := ge_of_tendsto ((hD0.norm).const_mul C) h5
    rw [norm_zero, mul_zero] at h6
    exact norm_le_zero_iff.1 h6
  set U : Set ℂ := {τ | 0 < τ.im} with hU
  have hUo : IsOpen U := isOpen_lt continuous_const continuous_im
  have hUc : IsPreconnected U := (convex_halfSpace_im_gt 0).isPreconnected
  have hs : ∀ z ∈ U, DifferentiableAt ℂ (sl (2 * m) G) z := fun z hz => by
    have hz0 : z ≠ 0 := fun e => by simp [hU, e] at hz
    exact ((hG.diff _ (im_neg_inv hz)).comp z (f := fun z => -1 / z)
      ((differentiableAt_const _).div differentiableAt_id hz0)).div (by fun_prop)
      (pow_ne_zero _ hz0)
  have aG : AnalyticOnNhd ℂ G U := DifferentiableOn.analyticOnNhd
    (fun z hz => (hG.diff z hz).differentiableWithinAt) hUo
  have as : ∀ j : ℕ, AnalyticOnNhd ℂ (fun τ => sl (2 * m) G (τ + j)) U := fun j =>
    DifferentiableOn.analyticOnNhd (fun z hz => ((hs (z + j) (by simpa [hU] using hz)).comp z
      (f := fun τ : ℂ => τ + j) (by fun_prop)).differentiableWithinAt) hUo
  have key : ∀ n : ℕ, (∀ τ ∈ U, G τ * ∏ j ∈ Finset.range n, sl (2 * m) G (τ + j) = 0) →
      ∀ τ ∈ U, G τ = 0 := by
    intro n
    induction n with
    | zero => intro h τ hτ; simpa using h τ hτ
    | succ n ih =>
      intro h
      have ap : AnalyticOnNhd ℂ (fun τ => G τ * ∏ j ∈ Finset.range n, sl (2 * m) G (τ + j)) U :=
        aG.mul (Finset.analyticOnNhd_fun_prod _ fun j _ => as j)
      rcases ap.eq_zero_or_eq_zero_of_mul_eq_zero (as n) (fun τ hτ => by
        rw [mul_assoc, ← Finset.prod_range_succ]; exact h τ hτ) hUc with h7 | h7
      · exact ih h7
      · intro τ hτ
        have hτ0 : τ ≠ 0 := fun e => by simp [hU, e] at hτ
        have h8 := h7 (-1 / τ - n) (by simpa [hU] using im_neg_inv hτ)
        simp only [sub_add_cancel] at h8
        rw [sl, show -1 / (-1 / τ) = τ by field_simp] at h8
        exact (div_eq_zero_iff.1 h8).resolve_right
          (pow_ne_zero _ (div_ne_zero (by norm_num) hτ0))
  exact key 5 fun τ hτ => by
    have := hc τ hτ
    rwa [hc0, zero_mul, nrm, if_pos (show 0 < τ.im from hτ)] at this

end

end MathlibExt.BringSchottkyZeros
