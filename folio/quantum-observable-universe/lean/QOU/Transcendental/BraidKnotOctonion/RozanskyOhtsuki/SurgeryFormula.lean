/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.Surgery
import QOU.Transcendental.BraidKnotOctonion.RozanskyOhtsuki.GaussValue

/-!
# The surgery formula with complex phases

Let `K` be an odd prime and `ζ = e^{2πi/K}`. The number that `IsSurgeryInvariant` characterises is
the invariant `Z'(M; k)` of the formula (1.6) of Rozansky's paper,

`Z' = K^{-N/2} exp (-(πi/4) (3 + κ - 6/K) ∑ sign f_j)
  ∑_α J_α exp ((iπ/2K) ∑ f_j (α_j² - 1)) ∏ sin (π α_j / K)`,

where the sum runs over the odd `α_j` in one period of length `2K`. The source writes the period
symmetrically, from `-K` to `K`, with half weights at the ends.

The sign is `κ = 1` for `K ≡ 1 (mod 4)` and `κ = -1` for `K ≡ 3 (mod 4)`. The source prints the two
cases of (1.7) in the opposite order. Its own (2.7) needs the order used here, because
`(1 - κ K) / 4` has to be an integer, and so does the value `1` for the sphere.

Archimedean step: T3 isSurgeryInvariant_iff (the value of the Gauss sum and Euler's formula).
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Complex Finset MathlibExt.GaussianComparison

/-- **The surgery formula (1.6)** is the formula over the cyclotomic ring. -/
theorem isSurgeryInvariant_iff {K : ℕ} [hK : Fact K.Prime] (h2 : K ≠ 2) {ι : Type*} [Fintype ι]
    [DecidableEq ι] (L : ColouredJones ι) {f : ι → ℤ} (hf : ∀ j, ¬ (K : ℤ) ∣ f j) (z : ℂ) :
    IsSurgeryInvariant (Complex.isPrimitiveRoot_exp K hK.out.ne_zero) L f z ↔
      z = ((√K : ℂ) ^ Fintype.card ι)⁻¹ *
        cexp (-(Real.pi * I / 4) * (3 + (if K % 4 = 1 then 1 else -1) - 6 / K) *
          ∑ j, ((f j).sign : ℂ)) *
        ∑ b : ι → ZMod K,
          atRoot (Complex.isPrimitiveRoot_exp K hK.out.ne_zero) (L.J fun j => (b j).val) *
            cexp (Real.pi * I / (2 * K) *
              ∑ j, (f j : ℂ) * ((2 * ((b j).val : ℂ) + 1) ^ 2 - 1)) *
            ∏ j, Complex.sin (Real.pi / K * (2 * (b j).val + 1)) := by
  set hζ := Complex.isPrimitiveRoot_exp K hK.out.ne_zero with hζd
  have hK0 : (K : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hK.out.ne_zero
  have hII := Complex.I_mul_I
  have hsK : (√K : ℂ) * √K = K := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt (Nat.cast_nonneg _)]; norm_cast
  have hs0 : (√K : ℂ) ≠ 0 := left_ne_zero_of_mul (hsK ▸ hK0)
  obtain ⟨κ, hκ⟩ : ∃ κ : ℤ, κ = if K % 4 = 1 then 1 else -1 := ⟨_, rfl⟩
  have hodd : K % 2 = 1 := Nat.odd_iff.1 (hK.out.odd_of_ne_two h2)
  obtain ⟨c, hc⟩ : ∃ c : ℤ, 4 * c = 1 - κ * K := by
    rw [hκ]
    split_ifs with h
    · exact ⟨-(K / 4 : ℕ), by omega⟩
    · exact ⟨(K + 1) / 4, by omega⟩
  obtain ⟨d, hd⟩ : ∃ d : ℤ, 2 * d = K + 1 := ⟨(K + 1) / 2, by omega⟩
  have hchr : ∀ n : ℤ, chr hζ (n : ZMod K) = cexp (2 * Real.pi * I * n / K) := by
    intro n
    have h1 : ∀ m : ℕ, chr hζ (m : ZMod K) = cexp (2 * Real.pi * I * m / K) := fun m => by
      rw [chr_natCast, ← Complex.exp_nat_mul]; congr 1; ring
    obtain ⟨m, rfl | rfl⟩ := n.eq_nat_or_neg
    · exact_mod_cast h1 m
    · have h3 := chr_mul_neg hζ (m : ZMod K)
      have h4 : cexp (2 * Real.pi * I * m / K) *
          cexp (2 * Real.pi * I * ((-m : ℤ) : ℂ) / K) = 1 := by
        rw [← Complex.exp_add, ← Complex.exp_zero]; congr 1; push_cast; ring
      rw [h1] at h3
      rw [Int.cast_neg, Int.cast_natCast]
      linear_combination cexp (2 * Real.pi * I * ((-m : ℤ) : ℂ) / K) * h3 -
        chr hζ (-(m : ZMod K)) * h4
  have hq4 : (4 : ZMod K)⁻¹ = c := by
    refine inv_eq_of_mul_eq_one_right ?_
    have := congrArg (fun n : ℤ => (n : ZMod K)) hc
    push_cast at this
    rwa [ZMod.natCast_self, mul_zero, sub_zero] at this
  have hq2 : (2 : ZMod K)⁻¹ = d := by
    refine inv_eq_of_mul_eq_one_right ?_
    have := congrArg (fun n : ℤ => (n : ZMod K)) hd
    push_cast at this
    rwa [ZMod.natCast_self, zero_add] at this
  have hpi : cexp (Real.pi * I) = -1 := Complex.exp_pi_mul_I
  have hhalf : cexp (Real.pi * I / 2) = I := by
    rw [show (Real.pi * I / 2 : ℂ) = ((Real.pi / 2 : ℝ) : ℂ) * I by push_cast; ring,
      Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_pi_div_two,
      Real.sin_pi_div_two]
    push_cast; ring
  -- the Gauss sums of the signs
  have hqm := quad_neg_one_value h2
  have hq1 : quad hζ 1 = √K * if K % 4 = 1 then 1 else I := by
    have h3 := quad_mul_quad_neg hζ h2 (one_ne_zero : (1 : ZMod K) ≠ 0)
    rw [hqm] at h3
    split_ifs at h3 ⊢ with h
    · refine mul_right_cancel₀ hs0 ?_
      linear_combination h3 - hsK
    · refine mul_right_cancel₀ (mul_ne_zero hs0 (neg_ne_zero.2 Complex.I_ne_zero)) ?_
      linear_combination h3 - hsK + √K * √K * hII
  -- one component
  have key : ∀ (j : ι) (x : ZMod K), ((f j).sign : ℂ) *
      chr hζ (3 * 4⁻¹ * (f j).sign + f j * (x ^ 2 + x)) *
        (chr hζ (-(x + 2⁻¹)) - chr hζ (x + 2⁻¹)) =
      2 * quad hζ ((f j).sign : ZMod K) * ((√K : ℂ)⁻¹ *
        cexp (-(Real.pi * I / 4) * (3 + κ - 6 / K) * (f j).sign) *
        (cexp (Real.pi * I / (2 * K) * ((f j : ℂ) * ((2 * (x.val : ℂ) + 1) ^ 2 - 1))) *
          Complex.sin (Real.pi / K * (2 * x.val + 1)))) := by
    intro j x
    have hx : x = ((x.val : ℤ) : ZMod K) := by rw [Int.cast_natCast, ZMod.natCast_zmod_val]
    generalize x.val = y at hx
    subst hx
    obtain ⟨s, hs⟩ : ∃ s, s = (f j).sign := ⟨_, rfl⟩
    rw [← hs]
    have hdc : (2 * d : ℂ) = K + 1 := by exact_mod_cast hd
    have hcc : (4 * c : ℂ) = 1 - κ * K := by exact_mod_cast hc
    have e1 : chr hζ (3 * 4⁻¹ * (s : ZMod K) +
        f j * (((y : ℤ) : ZMod K) ^ 2 + ((y : ℤ) : ZMod K))) =
        cexp (3 * Real.pi * I * s / (2 * K)) * cexp (-(3 * Real.pi * I * s * κ / 2)) *
          cexp (Real.pi * I / (2 * K) * ((f j : ℂ) * ((2 * (y : ℂ) + 1) ^ 2 - 1))) := by
      rw [hq4, show 3 * (c : ZMod K) * (s : ZMod K) + f j * (((y : ℤ) : ZMod K) ^ 2 +
        ((y : ℤ) : ZMod K)) = ((3 * c * s + f j * (y ^ 2 + y) : ℤ) : ZMod K) by push_cast; ring,
        hchr, ← Complex.exp_add, ← Complex.exp_add]
      congr 1
      push_cast
      rw [show (c : ℂ) = (1 - κ * K) / 4 by linear_combination hcc / 4]
      field_simp
      ring
    have e2 : chr hζ (((y : ℤ) : ZMod K) + 2⁻¹) = -cexp (Real.pi / K * (2 * y + 1) * I) := by
      rw [hq2, ← Int.cast_add, hchr, ← neg_one_mul, ← hpi, ← Complex.exp_add]
      congr 1
      push_cast
      rw [show (d : ℂ) = (K + 1) / 2 by linear_combination hdc / 2]
      field_simp
      ring
    have e3 : chr hζ (-(((y : ℤ) : ZMod K) + 2⁻¹)) = -cexp (-(Real.pi / K * (2 * y + 1)) * I) := by
      have h3 := chr_mul_neg hζ (((y : ℤ) : ZMod K) + 2⁻¹)
      have h4 : cexp (Real.pi / K * (2 * y + 1) * I) *
          cexp (-(Real.pi / K * (2 * y + 1)) * I) = 1 := by
        rw [← Complex.exp_add, ← Complex.exp_zero]; congr 1; ring
      rw [e2] at h3
      linear_combination -cexp (-(Real.pi / K * (2 * y + 1)) * I) * h3 -
        chr hζ (-(((y : ℤ) : ZMod K) + 2⁻¹)) * h4
    have e4 : cexp (-(Real.pi * I / 4) * (3 + κ - 6 / K) * s) =
        cexp (3 * Real.pi * I * s / (2 * K)) * cexp (-(Real.pi * I * (3 + κ) * s / 4)) := by
      rw [← Complex.exp_add]; congr 1; field_simp; ring
    have e5 : (s : ℂ) * I * cexp (-(3 * Real.pi * I * s * κ / 2)) =
        quad hζ (s : ZMod K) * (√K : ℂ)⁻¹ * cexp (-(Real.pi * I * (3 + κ) * s / 4)) := by
      have hneg : cexp (-(Real.pi * I / 2)) = -I := by
        rw [Complex.exp_neg, hhalf, Complex.inv_I]
      have h3h : cexp (3 * Real.pi * I / 2) = -I := by
        rw [show (3 * Real.pi * I / 2 : ℂ) = Real.pi * I + Real.pi * I / 2 by ring,
          Complex.exp_add, hpi, hhalf]; ring
      have h3n : cexp (-(3 * Real.pi * I / 2)) = I := by
        rw [Complex.exp_neg, h3h, inv_neg, Complex.inv_I, neg_neg]
      have hpin : cexp (-(Real.pi * I)) = -1 := by rw [Complex.exp_neg, hpi]; norm_num
      have hfj : f j ≠ 0 := fun h => hf j (h ▸ dvd_zero _)
      have hsqrt : (√K : ℂ) * (√K : ℂ)⁻¹ = 1 := mul_inv_cancel₀ hs0
      rcases Int.sign_trichotomy (f j) with h | h | h
      · rw [hs, h, Int.cast_one, Int.cast_one, hq1, hκ]
        split_ifs
        · rw [show (-(3 * Real.pi * I * 1 * ((1 : ℤ) : ℂ) / 2)) = -(3 * Real.pi * I / 2) by
            push_cast; ring, show (-(Real.pi * I * (3 + ((1 : ℤ) : ℂ)) * 1 / 4)) = -(Real.pi * I) by
            push_cast; ring, h3n, hpin]
          linear_combination hII + hsqrt
        · rw [show (-(3 * Real.pi * I * 1 * ((-1 : ℤ) : ℂ) / 2)) = 3 * Real.pi * I / 2 by
            push_cast; ring, show (-(Real.pi * I * (3 + ((-1 : ℤ) : ℂ)) * 1 / 4)) =
              -(Real.pi * I / 2) by push_cast; ring, h3h, hneg]
          linear_combination (I * I) * hsqrt
      · exact absurd (Int.sign_eq_zero_iff_zero.1 h) hfj
      · rw [hs, h, Int.cast_neg, Int.cast_neg, Int.cast_one, Int.cast_one, hqm, hκ]
        split_ifs
        · rw [show (-(3 * Real.pi * I * -1 * ((1 : ℤ) : ℂ) / 2)) = 3 * Real.pi * I / 2 by
            push_cast; ring, show (-(Real.pi * I * (3 + ((1 : ℤ) : ℂ)) * -1 / 4)) = Real.pi * I by
            push_cast; ring, h3h, hpi]
          linear_combination hII + hsqrt
        · rw [show (-(3 * Real.pi * I * -1 * ((-1 : ℤ) : ℂ) / 2)) = -(3 * Real.pi * I / 2) by
            push_cast; ring, show (-(Real.pi * I * (3 + ((-1 : ℤ) : ℂ)) * -1 / 4)) =
              Real.pi * I / 2 by push_cast; ring, h3n, hhalf]
          linear_combination (I * I) * hsqrt
    rw [e1, e2, e3, e4, Complex.sin]
    linear_combination (cexp (3 * Real.pi * I * s / (2 * K)) *
      cexp (Real.pi * I / (2 * K) * ((f j : ℂ) * ((2 * (y : ℂ) + 1) ^ 2 - 1))) *
      (cexp (-(Real.pi / K * (2 * y + 1)) * I) - cexp (Real.pi / K * (2 * y + 1) * I))) *
        (I * e5) -
      (s * cexp (3 * Real.pi * I * s / (2 * K)) * cexp (-(3 * Real.pi * I * s * κ / 2)) *
        cexp (Real.pi * I / (2 * K) * ((f j : ℂ) * ((2 * (y : ℂ) + 1) ^ 2 - 1))) *
        (cexp (-(Real.pi / K * (2 * y + 1)) * I) - cexp (Real.pi / K * (2 * y + 1) * I))) * hII
  have hκc : (κ : ℂ) = if K % 4 = 1 then 1 else -1 := by rw [hκ]; split_ifs <;> simp
  rw [← hκc]
  have hP : (∏ j, 2 * quad hζ ((f j).sign : ZMod K)) ≠ 0 := by
    refine prod_ne_zero_iff.2 fun j _ => mul_ne_zero two_ne_zero fun h => ?_
    have hs : ((f j).sign : ZMod K) ≠ 0 := fun h => intCast_ne_zero' (hf j) (by
      rw [← Int.sign_mul_abs (f j), Int.cast_mul, h, zero_mul])
    have h3 := quad_mul_quad_neg hζ h2 hs
    rw [h, zero_mul] at h3
    exact hK0 h3.symm
  unfold IsSurgeryInvariant
  refine Iff.trans ?_ (mul_right_inj' hP)
  refine Eq.congr rfl ?_
  rw [mul_sum, mul_sum]
  refine sum_congr rfl fun b _ => ?_
  have hdist : ∀ (a e₁ e₂ e₃ : ι → ℂ) (r : ℂ), ∏ j, a j * (r⁻¹ * e₁ j * (e₂ j * e₃ j)) =
      (∏ j, a j) * ((r ^ Fintype.card ι)⁻¹ * (∏ j, e₁ j) * ((∏ j, e₂ j) * ∏ j, e₃ j)) := by
    intro a e₁ e₂ e₃ r
    simp only [prod_mul_distrib, prod_const, card_univ, inv_pow]
  rw [prod_congr rfl fun j _ => key j (b j), hdist, ← Complex.exp_sum, ← Complex.exp_sum,
    ← mul_sum, ← mul_sum, valueAt]
  ring

end BraidKnotOctonion.RozanskyOhtsuki
