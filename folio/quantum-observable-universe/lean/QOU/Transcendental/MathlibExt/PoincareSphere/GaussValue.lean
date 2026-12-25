/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.NumberTheory.LSeries.HurwitzZetaEven
import Mathlib.NumberTheory.ModularForms.JacobiTheta.OneVariable

/-!
# The value of the quadratic Gauss sum of even modulus

`∑_{x < 2M} e^{-πi x² / (2M)} = √(2M) e^{-πi/4}` for every `M ≥ 1`, with the phase.

The proof compares two expressions for `θ(-1/L + i ε)`, where `θ(τ) = ∑ e^{πi n² τ}`, `L = 2M` and
`ε = 1/(L² T)`, as `T → ∞`. Sorting `n` by its class modulo `L` and applying the functional equation to
each class gives `√T` times a sum that tends to the Gauss sum. The functional equation of `θ`,
applied twice, with the period `2` in between, gives `√T` times a factor that tends to
`(i/L)^{-1/2} = √L e^{-πi/4}`.

Archimedean step: T3 sum_exp_neg_sq (the functional equation of the theta function).
-/

set_option autoImplicit false

namespace MathlibExt.PoincareSphere

open Complex Filter Topology HurwitzZeta

/-- **The quadratic Gauss sum of modulus `2M`**: `∑_{x < 2M} e^{-πi x²/(2M)} = √(2M) e^{-πi/4}`. -/
theorem sum_exp_neg_sq {M : ℕ} (hM : 0 < M) :
    ∑ x ∈ Finset.range (2 * M), cexp (-(Real.pi * I * x ^ 2 / (2 * M : ℕ)))
      = (√(2 * M : ℕ) : ℂ) * cexp (-(Real.pi * I / 4)) := by
  obtain ⟨L, hL⟩ : ∃ L : ℕ, L = 2 * M := ⟨_, rfl⟩
  rw [← hL]
  have hLpos : 0 < L := by omega
  haveI : NeZero L := ⟨hLpos.ne'⟩
  have hL0 : (0 : ℝ) < L := Nat.cast_pos.mpr hLpos
  have hLc : (L : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hLpos.ne'
  let q : ℕ → ℂ := fun x => cexp (-(Real.pi * I * x ^ 2 / L))
  -- the two expressions for `θ`
  have him0 : ∀ T : ℝ, 0 < T → 0 < (-1 / L + I * (1 / (L ^ 2 * T) : ℝ) : ℂ).im := by
    intro T hT
    have h1 : ((-1 / L : ℂ)).im = 0 := by
      rw [show (-1 / L : ℂ) = ((-1 / L : ℝ) : ℂ) by push_cast; rfl, ofReal_im]
    rw [add_im, h1, zero_add, I_mul_im, ofReal_re]
    positivity
  have hleft : ∀ T : ℝ, 0 < T → jacobiTheta (-1 / L + I * (1 / (L ^ 2 * T) : ℝ))
      = (√T : ℂ) * ∑ r : Fin L, q r * (cosKernel ((r / L : ℝ) : UnitAddCircle) T : ℂ) := by
    intro T hT
    have hτ := him0 T hT
    have hsum := hasSum_jacobiTheta₂_term 0 hτ
    rw [← jacobiTheta_eq_jacobiTheta₂] at hsum
    have hsum2 := ((Int.divModEquiv L).trans (Equiv.prodComm _ _)).symm.hasSum_iff.mpr hsum
    have hfib : ∀ r : Fin L, HasSum (fun m : ℤ =>
        ((fun n : ℤ => jacobiTheta₂_term n 0 (-1 / L + I * (1 / (L ^ 2 * T) : ℝ))) ∘
          ((Int.divModEquiv L).trans (Equiv.prodComm _ _)).symm) (r, m))
        (q r * (evenKernel ((r / L : ℝ) : UnitAddCircle) (1 / T) : ℂ)) := by
      intro r
      have hk := (hasSum_ofReal.mpr
        (hasSum_int_evenKernel (r / L : ℝ) (one_div_pos.mpr hT))).mul_left (q r)
      refine hk.congr_fun fun m => ?_
      have hn : ((Int.divModEquiv L).trans (Equiv.prodComm _ _)).symm (r, m) = m * L + r := rfl
      simp only [Function.comp_apply, hn, jacobiTheta₂_term, q]
      rw [ofReal_exp, ← Complex.exp_add, mul_zero, zero_add]
      refine Complex.exp_eq_exp_iff_exists_int.mpr ⟨-(M * m ^ 2 + m * r), ?_⟩
      have hTc : (T : ℂ) ≠ 0 := ofReal_ne_zero.mpr hT.ne'
      have hLM : (L : ℂ) = 2 * M := by rw [hL]; push_cast; rfl
      push_cast
      field_simp
      rw [hLM]
      ring_nf
      simp only [I_sq]
      ring
    have h2 := (hsum2.prod_fiberwise hfib).unique (hasSum_fintype _)
    rw [h2, Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [evenKernel_functional_equation, one_div_one_div, ← Real.sqrt_eq_rpow,
      Real.sqrt_div zero_le_one, Real.sqrt_one, one_div_one_div]
    push_cast
    ring
  have hperiod : ∀ (m : ℕ) (σ : ℂ), jacobiTheta (σ + 2 * m) = jacobiTheta σ := by
    intro m
    induction m with
    | zero => intro σ; simp
    | succ m ih =>
      intro σ
      rw [show σ + 2 * ((m + 1 : ℕ) : ℂ) = 2 + (σ + 2 * m) by push_cast; ring, jacobiTheta_two_add, ih]
  have hfe : ∀ τ : ℂ, jacobiTheta τ = 1 / (-I * τ) ^ (1 / 2 : ℂ) * jacobiTheta (-1 / τ) := fun τ => by
    rw [jacobiTheta_eq_jacobiTheta₂, jacobiTheta_eq_jacobiTheta₂,
      jacobiTheta₂_functional_equation 0 τ]
    simp
  have hright : ∀ T : ℝ, 0 < T → jacobiTheta (-1 / L + I * (1 / (L ^ 2 * T) : ℝ))
      = (√T : ℂ) * (1 / (I / L + (1 / (L ^ 2 * T) : ℝ)) ^ (1 / 2 : ℂ) *
        (1 / (1 / (1 - I * (1 / (L * T) : ℝ))) ^ (1 / 2 : ℂ)) *
          jacobiTheta (1 / L + I * T)) := by
    intro T hT
    have hTc : (T : ℂ) ≠ 0 := ofReal_ne_zero.mpr hT.ne'
    have hw : (1 / L + I * T : ℂ) ≠ 0 := fun h0 => by
      have := congrArg Complex.im h0
      rw [show (1 / L : ℂ) = ((1 / L : ℝ) : ℂ) by push_cast; rfl] at this
      simp at this
      exact hT.ne' this
    have hd : (1 - I * (1 / (L * T) : ℝ) : ℂ) ≠ 0 := fun h0 => by
      have := congrArg Complex.re h0
      simp at this
    have hτ : (-1 / L + I * (1 / (L ^ 2 * T) : ℝ) : ℂ) ≠ 0 := fun h0 =>
      (him0 T hT).ne' (by rw [h0, zero_im])
    have e1 : (-1 / (-1 / L + I * (1 / (L ^ 2 * T) : ℝ)) : ℂ)
        = -1 / (1 / L + I * T) + 2 * M := by
      have hLM : (2 * M : ℂ) = L := by rw [hL]; push_cast; rfl
      rw [hLM, div_eq_iff hτ, add_mul, div_mul_eq_mul_div, eq_comm, ← eq_sub_iff_add_eq,
        div_eq_iff hw]
      push_cast
      field_simp
      ring_nf
      simp only [I_sq]
      ring
    have e2 : -I * (-1 / (1 / L + I * T))
        = ((1 / T : ℝ) : ℂ) * (1 / (1 - I * (1 / (L * T) : ℝ))) := by
      rw [← mul_div_assoc, mul_one_div, div_eq_div_iff hw hd]
      push_cast
      field_simp
      ring_nf
      simp only [I_sq]
      ring
    have e3 : -I * (-1 / L + I * (1 / (L ^ 2 * T) : ℝ)) = I / L + (1 / (L ^ 2 * T) : ℝ) := by
      linear_combination (-(1 / (L ^ 2 * T) : ℝ) : ℂ) * I_sq
    have e4 : (((1 / T : ℝ) : ℂ) * (1 / (1 - I * (1 / (L * T) : ℝ)))) ^ (1 / 2 : ℂ)
        = (1 / √T : ℝ) * (1 / (1 - I * (1 / (L * T) : ℝ))) ^ (1 / 2 : ℂ) := by
      have hz : (1 / (1 - I * (1 / (L * T) : ℝ)) : ℂ) ≠ 0 := one_div_ne_zero hd
      have hr : (0 : ℝ) < 1 / T := one_div_pos.mpr hT
      rw [cpow_def_of_ne_zero (mul_ne_zero (ofReal_ne_zero.mpr hr.ne') hz), log_ofReal_mul hr hz,
        add_mul, Complex.exp_add, ← cpow_def_of_ne_zero hz]
      congr 1
      rw [show (Real.log (1 / T) : ℂ) * (1 / 2) = ((Real.log (1 / T) * (1 / 2) : ℝ) : ℂ) by
        push_cast; rfl, ← ofReal_exp, ← Real.rpow_def_of_pos hr, ← Real.sqrt_eq_rpow,
        Real.sqrt_div zero_le_one, Real.sqrt_one]
    have e5 : (-1 / (-1 / (1 / L + I * T)) : ℂ) = 1 / L + I * T := by field_simp
    have hs : (√T : ℂ) ≠ 0 := ofReal_ne_zero.mpr (Real.sqrt_pos.mpr hT).ne'
    rw [hfe, e1, hperiod, hfe (-1 / (1 / L + I * T)), e2, e3, e4, e5]
    push_cast
    field_simp
  -- the limits
  have hlim1 : Tendsto (fun T : ℝ =>
      ∑ r : Fin L, q r * (cosKernel ((r / L : ℝ) : UnitAddCircle) T : ℂ)) atTop
      (𝓝 (∑ r : Fin L, q r * 1)) := by
    refine tendsto_finset_sum _ fun r _ => Tendsto.const_mul _ ?_
    obtain ⟨p, hp, hO⟩ := isBigO_atTop_cosKernel_sub ((r / L : ℝ) : UnitAddCircle)
    have h0 : Tendsto (fun x : ℝ => Real.exp (-p * x)) atTop (𝓝 0) :=
      Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg (neg_neg_of_pos hp))
    have h1 := (hO.trans_tendsto h0).add_const 1
    simp only [sub_add_cancel, zero_add] at h1
    exact_mod_cast (continuous_ofReal.tendsto (1 : ℝ)).comp h1
  have hε : ∀ c : ℝ, 0 < c → Tendsto (fun T : ℝ => ((1 / (c * T) : ℝ) : ℂ)) atTop (𝓝 0) := by
    intro c hc
    have h1 : Tendsto (fun T : ℝ => 1 / (c * T)) atTop (𝓝 0) := by
      simpa only [one_div, Pi.inv_def, id] using (tendsto_id.const_mul_atTop hc).inv_tendsto_atTop
    exact_mod_cast (continuous_ofReal.tendsto (0 : ℝ)).comp h1
  have hslit : (I / L : ℂ) ∈ slitPlane := by
    refine mem_slitPlane_iff.mpr (Or.inr ?_)
    rw [show (I / L : ℂ) = I * ((1 / L : ℝ) : ℂ) by push_cast; ring, I_mul_im, ofReal_re]
    positivity
  have hlim2 : Tendsto (fun T : ℝ => 1 / (I / L + (1 / (L ^ 2 * T) : ℝ)) ^ (1 / 2 : ℂ) *
        (1 / (1 / (1 - I * (1 / (L * T) : ℝ))) ^ (1 / 2 : ℂ)) *
          jacobiTheta (1 / L + I * T)) atTop
      (𝓝 (1 / (I / L) ^ (1 / 2 : ℂ) * (1 / (1 : ℂ) ^ (1 / 2 : ℂ)) * 1)) := by
    refine (Tendsto.mul ?_ ?_).mul ?_
    · refine tendsto_const_nhds.div ?_ ((cpow_ne_zero_iff_of_exponent_ne_zero (by norm_num)).mpr
        (div_ne_zero I_ne_zero hLc))
      have h1 := (hε (L ^ 2) (by positivity)).const_add (I / L : ℂ)
      rw [add_zero] at h1
      exact (continuousAt_cpow_const hslit).tendsto.comp h1
    · refine tendsto_const_nhds.div ?_ (by rw [one_cpow]; exact one_ne_zero)
      have h1 := ((hε L hL0).const_mul I).const_sub 1
      rw [mul_zero, sub_zero] at h1
      have h2 := (tendsto_const_nhds (x := (1 : ℂ))).div h1 one_ne_zero
      rw [div_one] at h2
      exact (continuousAt_cpow_const one_mem_slitPlane).tendsto.comp h2
    · have him : ∀ T : ℝ, (1 / L + I * T : ℂ).im = T := fun T => by
        rw [show (1 / L : ℂ) = ((1 / L : ℝ) : ℂ) by push_cast; rfl, add_im, ofReal_im, zero_add,
          I_mul_im, ofReal_re]
      have h1 : Tendsto (fun T : ℝ => (1 / L + I * T : ℂ)) atTop (comap im atTop) := by
        rw [tendsto_comap_iff]
        exact tendsto_id.congr fun T => (him T).symm
      have h0 : Tendsto (fun τ : ℂ => Real.exp (-Real.pi * τ.im)) (comap im atTop) (𝓝 0) :=
        (Real.tendsto_exp_atBot.comp (tendsto_id.const_mul_atTop_of_neg
          (neg_neg_of_pos Real.pi_pos))).comp tendsto_comap
      have h2 := ((isBigO_at_im_infty_jacobiTheta_sub_one.trans_tendsto h0).comp h1).add_const 1
      simpa only [Function.comp_apply, sub_add_cancel, zero_add] using h2
  have heq : (fun T : ℝ => ∑ r : Fin L, q r * (cosKernel ((r / L : ℝ) : UnitAddCircle) T : ℂ))
      =ᶠ[atTop] fun T : ℝ => 1 / (I / L + (1 / (L ^ 2 * T) : ℝ)) ^ (1 / 2 : ℂ) *
        (1 / (1 / (1 - I * (1 / (L * T) : ℝ))) ^ (1 / 2 : ℂ)) * jacobiTheta (1 / L + I * T) := by
    filter_upwards [eventually_gt_atTop 0] with T hT
    have hs : (√T : ℂ) ≠ 0 := ofReal_ne_zero.mpr (Real.sqrt_pos.mpr hT).ne'
    exact mul_left_cancel₀ hs ((hleft T hT).symm.trans (hright T hT))
  have hval := tendsto_nhds_unique (hlim1.congr' heq) hlim2
  simp only [mul_one, one_cpow, div_one] at hval
  rw [Finset.sum_range]
  refine hval.trans ?_
  -- the square root of `i / L`
  have hr : (0 : ℝ) < 1 / L := by positivity
  rw [show (I / L : ℂ) = ((1 / L : ℝ) : ℂ) * I by push_cast; ring,
    cpow_def_of_ne_zero (mul_ne_zero (ofReal_ne_zero.mpr hr.ne') I_ne_zero),
    log_ofReal_mul hr I_ne_zero, log_I, add_mul, Complex.exp_add,
    show (Real.log (1 / L) : ℂ) * (1 / 2) = ((Real.log (1 / L) * (1 / 2) : ℝ) : ℂ) by
      push_cast; rfl, ← ofReal_exp, ← Real.rpow_def_of_pos hr, ← Real.sqrt_eq_rpow,
    Real.sqrt_div zero_le_one, Real.sqrt_one]
  rw [show (Real.pi / 2 * I * (1 / 2) : ℂ) = Real.pi * I / 4 by ring, Complex.exp_neg]
  have hs : (√(L : ℝ) : ℂ) ≠ 0 := ofReal_ne_zero.mpr (Real.sqrt_pos.mpr hL0).ne'
  push_cast
  field_simp

end MathlibExt.PoincareSphere
