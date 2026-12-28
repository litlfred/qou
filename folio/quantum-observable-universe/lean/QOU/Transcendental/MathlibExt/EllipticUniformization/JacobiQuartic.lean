import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.TendstoThENe
import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsFormPow

/-!
# Jacobi's identity `θ₂⁴ + θ₄⁴ = θ₃⁴`

Let `P = θ₃⁴ - θ₂⁴ - θ₄⁴`. Its square is a form of weight 4 that vanishes at the cusp, so it is there of
the order of `D = (θ₂ θ₃ θ₄)⁸`. The form `P⁶` of weight 12 is a multiple `κ D`, but it is of the order of
`D³`. So `κ = 0`.

Archimedean step: T2 `jacobi_quartic`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- **Jacobi's identity** `θ₂⁴ + θ₄⁴ = θ₃⁴`. -/
theorem jacobi_quartic {τ : ℂ} (h : 0 < τ.im) : th2 τ ^ 4 + th4 τ ^ 4 = th3 τ ^ 4 := by
  set P : ℂ → ℂ := fun τ => th3 τ ^ 4 - th2 τ ^ 4 - th4 τ ^ 4 with hP
  have hT : ∀ τ, P (τ + 1) = -P τ := fun τ => by
    have e2 : th2 (τ + 1) ^ 4 = -th2 τ ^ 4 := by
      rw [(theta_add_one τ).1, mul_pow, ← Complex.exp_nat_mul,
        show ((4 : ℕ) : ℂ) * (π * I / 4) = π * I by push_cast; ring, Complex.exp_pi_mul_I]
      ring
    simp only [hP]
    rw [e2, (theta_add_one τ).2.1, (theta_add_one τ).2.2]; ring
  have hS : ∀ τ : ℂ, τ ≠ 0 → P τ ^ 2 = 1 / τ ^ 4 * P (-1 / τ) ^ 2 := fun τ h0 => by
    have hr : ((1 / (-I * τ) ^ (1 / 2 : ℂ)) ^ 4) ^ 2 = 1 / τ ^ 4 := by
      rw [← pow_mul, div_pow, sqrt_pow, one_pow]
    have e2 := congrArg (· ^ 4) (th2_inv h0)
    have e3 := congrArg (· ^ 4) (th3_inv τ)
    have e4 := congrArg (· ^ 4) (th4_inv τ)
    simp only [mul_pow (1 / (-I * τ) ^ (1 / 2 : ℂ))] at e2 e3 e4
    simp only [hP]
    rw [e2, e3, e4, ← hr]
    generalize (1 / (-I * τ) ^ (1 / 2 : ℂ)) ^ 4 = r
    ring
  have hx : ∀ τ : ℂ, 0 < τ.im → P τ = ser3 (nome τ) ^ 4 - 16 * nome τ * serU (nome τ) ^ 4 -
      ser3 (-nome τ) ^ 4 := fun τ h => by
    have e : cexp (π * I * τ / 4) ^ 4 = nome τ := by
      rw [nome, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
    simp only [hP]
    rw [th2_eq h, th3_eq h, th4_eq h, mul_pow, mul_pow, e]; ring
  have h0 : Tendsto (fun τ => P τ ^ 2) (comap Complex.im atTop) (𝓝 0) := by
    have s : IsSer ⊤ fun z => ser3 z ^ 4 - 16 * z * serU z ^ 4 - ser3 (-z) ^ 4 := by
      have s3 : IsSer ⊤ ser3 := (isSer_const (Subring.mem_top 1)).add
        ((isSer_const (Subring.mem_top 2)).mul isSer_serX)
      exact ((s3.pow 4).sub (((isSer_const (Subring.mem_top 16)).mul isSer_id).mul
        (isSer_serU.pow 4))).sub (s3.comp_neg.pow 4)
    have h1 := (s.continuousAt.tendsto.comp tendsto_nome).pow 2
    simp only [neg_zero, mul_zero, zero_mul, sub_zero, sub_self, ne_eq, OfNat.ofNat_ne_zero,
      not_false_eq_true, zero_pow] at h1
    refine h1.congr' ?_
    filter_upwards [eventually_im_pos] with τ h
    rw [hx τ h]; rfl
  have hf : IsForm 4 fun τ => P τ ^ 2 :=
    { diff := fun τ h => ((((diff_th3 h).pow 4).sub ((diff_th2 h).pow 4)).sub
        ((diff_th4 h).pow 4)).pow 2
      add_one := fun τ => by simp only [hT, neg_sq]
      inv := fun τ h => by
        have h0 : τ ≠ 0 := fun e => by simp [e] at h
        rw [hS τ h0, ← mul_assoc, mul_one_div_cancel (pow_ne_zero 4 h0), one_mul]
      bdd := h0.isBigO_one ℝ }
  have h1 : (fun τ => P τ ^ 2) =O[comap Complex.im atTop] thD :=
    (Function.Periodic.exp_decay_of_zero_at_inf one_pos (by simpa using hf.add_one)
      (eventually_im_pos.mono hf.diff) h0).trans decay_isBigO
  obtain ⟨κ, hκ⟩ := (hf.pow 3).eq_mul_thD (by simpa using h0.pow 3)
  have hD : Tendsto thD (comap Complex.im atTop) (𝓝 0) := by
    have h1 : Tendsto (fun τ => 256 * nome τ ^ 2 * serD (nome τ)) (comap Complex.im atTop)
        (𝓝 (256 * 0 ^ 2 * serD 0)) :=
      ((tendsto_nome.pow 2).const_mul 256).mul
        ((isSer_serD (A := ⊤)).continuousAt.tendsto.comp tendsto_nome)
    rw [zero_pow two_ne_zero, mul_zero, zero_mul] at h1
    refine h1.congr' ?_
    filter_upwards [eventually_im_pos] with τ h using (serD_nome h).symm
  haveI : (comap Complex.im atTop).NeBot := comap_neBot fun s hs => by
    obtain ⟨t, ht⟩ := mem_atTop_sets.1 hs
    exact ⟨⟨0, t⟩, ht t le_rfl⟩
  have hκ0 : κ = 0 := by
    obtain ⟨C, hC⟩ := h1.bound
    have h2 : Tendsto (fun τ => C ^ 3 * ‖thD τ‖ ^ 2) (comap Complex.im atTop) (𝓝 0) := by
      simpa using (hD.norm.pow 2).const_mul (C ^ 3)
    refine norm_le_zero_iff.1 (ge_of_tendsto h2 ?_)
    filter_upwards [hC, eventually_im_pos] with τ h3 h4
    have h5 : 0 < ‖thD τ‖ := norm_pos_iff.2 (thD_ne h4)
    have h6 := pow_le_pow_left₀ (norm_nonneg _) h3 3
    rw [← norm_pow, hκ τ h4, norm_mul, mul_pow] at h6
    refine le_of_mul_le_mul_right ?_ h5
    calc ‖κ‖ * ‖thD τ‖ ≤ C ^ 3 * ‖thD τ‖ ^ 3 := h6
      _ = C ^ 3 * ‖thD τ‖ ^ 2 * ‖thD τ‖ := by ring
  have h7 := hκ τ h
  rw [hκ0, zero_mul] at h7
  have h8 : P τ = 0 := by simpa using h7
  simp only [hP] at h8
  linear_combination -h8

end

end MathlibExt.ModularInvariantOrbits
