/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.QuadSum
import QOU.Transcendental.MathlibExt.PoincareSphere.GaussValue
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# The value of the quadratic Gauss sum at an odd prime

For an odd prime `K` and `ζ = e^{2πi/K}`, the sum `∑ ζ ^ (-x²)` over the residues modulo `K` is `√K`
if `K ≡ 1 (mod 4)`, and `-i √K` if `K ≡ 3 (mod 4)`. The sum of even modulus `2K`, whose value is
known, splits into the even residues `2 y` and the odd residues `K + 2 y`; both parts are multiples
of the sum modulo `K`.

Archimedean step: T3 quad_neg_one_value (the value of the Gauss sum of modulus `2K`).
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Complex Finset MathlibExt.GaussianComparison

/-- **The quadratic Gauss sum of an odd prime modulus**, with its phase. -/
theorem quad_neg_one_value {K : ℕ} [hK : Fact K.Prime] (h2 : K ≠ 2) :
    quad (Complex.isPrimitiveRoot_exp K hK.out.ne_zero) (-1) =
      (√K : ℂ) * if K % 4 = 1 then 1 else -I := by
  set hζ := Complex.isPrimitiveRoot_exp K hK.out.ne_zero
  have hK0 : (K : ℂ) ≠ 0 := Nat.cast_ne_zero.2 hK.out.ne_zero
  have h0 := MathlibExt.PoincareSphere.sum_exp_neg_sq hK.out.pos
  let F : ZMod (2 * K) → ℂ := fun x => cexp (-(Real.pi * I * (x.val : ℂ) ^ 2 / (2 * K : ℕ)))
  have : NeZero (2 * K) := ⟨by have := hK.out.pos; omega⟩
  -- the summand has period `2 K`
  have hF : ∀ n : ℕ, F n = cexp (-(Real.pi * I * (n : ℂ) ^ 2 / (2 * K : ℕ))) := by
    intro n
    simp only [F, ZMod.val_natCast]
    obtain ⟨r, m, hr, hn⟩ : ∃ r m : ℕ, r = n % (2 * K) ∧ n = r + 2 * K * m :=
      ⟨_, n / (2 * K), rfl, (Nat.mod_add_div n (2 * K)).symm⟩
    rw [← hr, hn, Complex.exp_eq_exp_iff_exists_int]
    refine ⟨r * m + K * m ^ 2, ?_⟩
    push_cast
    field_simp
    ring
  have h1 : ∀ y : ℕ, F ((2 * y : ℕ) : ZMod (2 * K)) = chr hζ (-1 * (y : ZMod K) ^ 2) := by
    intro y
    have h3 : chr hζ (-1 * (y : ZMod K) ^ 2) * chr hζ ((y ^ 2 : ℕ) : ZMod K) = 1 := by
      rw [← AddChar.map_add_eq_mul, show (-1 * (y : ZMod K) ^ 2 + ((y ^ 2 : ℕ) : ZMod K)) = 0 by
        push_cast; ring, AddChar.map_zero_eq_one]
    have h4 : F ((2 * y : ℕ) : ZMod (2 * K)) * chr hζ ((y ^ 2 : ℕ) : ZMod K) = 1 := by
      rw [hF, chr_natCast, ← Complex.exp_nat_mul, ← Complex.exp_add, ← Complex.exp_zero]
      congr 1
      push_cast
      field_simp
      ring
    linear_combination F ((2 * y : ℕ) : ZMod (2 * K)) * (-h3) + chr hζ (-1 * (y : ZMod K) ^ 2) * h4
  have h3 : ∀ y : ℕ, F ((K + 2 * y : ℕ) : ZMod (2 * K)) =
      cexp (-(Real.pi * I * K / 2)) * F ((2 * y : ℕ) : ZMod (2 * K)) := by
    intro y
    rw [hF, hF, ← Complex.exp_add, Complex.exp_eq_exp_iff_exists_int]
    refine ⟨-y, ?_⟩
    push_cast
    field_simp
    ring
  have hodd : K % 2 = 1 := Nat.odd_iff.1 (hK.out.odd_of_ne_two h2)
  have h5 : quad hζ (-1) = ∑ y ∈ range K, F ((2 * y : ℕ) : ZMod (2 * K)) := by
    rw [quad]
    refine (sum_nbij' (fun y : ℕ => (y : ZMod K)) ZMod.val (fun _ _ => mem_univ _)
      (fun x _ => mem_range.2 (ZMod.val_lt x)) (fun y hy => ZMod.val_natCast_of_lt (mem_range.1 hy))
      (fun x _ => ZMod.natCast_zmod_val x) fun y _ => h1 y).symm
  have h6 : ∑ x : ZMod (2 * K), F x = quad hζ (-1) * (1 + cexp (-(Real.pi * I * K / 2))) := by
    have e : univ = (range K).image (fun y => ((2 * y : ℕ) : ZMod (2 * K))) ∪
        (range K).image fun y => ((K + 2 * y : ℕ) : ZMod (2 * K)) := by
      ext x
      simp only [mem_univ, true_iff, mem_union, mem_image, mem_range]
      have hx := ZMod.val_lt x
      rcases Nat.even_or_odd' x.val with ⟨k, hk | hk⟩
      · exact Or.inl ⟨k, by omega, by rw [← hk, ZMod.natCast_zmod_val]⟩
      · right
        by_cases hle : K ≤ x.val
        · exact ⟨(x.val - K) / 2, by omega, by
            rw [show K + 2 * ((x.val - K) / 2) = x.val by omega, ZMod.natCast_zmod_val]⟩
        · refine ⟨(x.val + K) / 2, by omega, ?_⟩
          rw [show K + 2 * ((x.val + K) / 2) = x.val + 2 * K by omega, Nat.cast_add,
            ZMod.natCast_self, add_zero, ZMod.natCast_zmod_val]
    have hval : ∀ a b : ℕ, ((a : ℕ) : ZMod (2 * K)) = b → a % (2 * K) = b % (2 * K) := fun a b h =>
      (ZMod.natCast_eq_natCast_iff' a b _).1 h
    rw [e, sum_union, sum_image, sum_image, h5, mul_add, mul_one, sum_mul]
    · congr 1
      exact sum_congr rfl fun y _ => by rw [h3, mul_comm]
    · intro a ha b hb hab
      have := hval _ _ hab
      have ha := mem_range.1 (mem_coe.1 ha)
      have hb := mem_range.1 (mem_coe.1 hb)
      have h7 := Nat.ModEq.add_left_cancel' K (show K + 2 * a ≡ K + 2 * b [MOD 2 * K] from this)
      have h8 : 2 * a % (2 * K) = 2 * b % (2 * K) := h7
      rw [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at h8
      omega
    · intro a ha b hb hab
      have := hval _ _ hab
      have ha := mem_range.1 (mem_coe.1 ha)
      have hb := mem_range.1 (mem_coe.1 hb)
      rw [Nat.mod_eq_of_lt (by omega), Nat.mod_eq_of_lt (by omega)] at this
      omega
    · rw [disjoint_left]
      intro x hx hx'
      obtain ⟨a, -, rfl⟩ := mem_image.1 hx
      obtain ⟨b, -, hb⟩ := mem_image.1 hx'
      have := hval _ _ hb
      have h7 : (K + 2 * b) % 2 = 2 * a % 2 := by
        rw [← Nat.mod_mul_right_mod (K + 2 * b) 2 K, this, Nat.mod_mul_right_mod]
      omega
  have h7 : ∑ x ∈ range (2 * K), cexp (-(Real.pi * I * x ^ 2 / (2 * K : ℕ))) =
      ∑ x : ZMod (2 * K), F x :=
    sum_nbij' (fun y : ℕ => (y : ZMod (2 * K))) ZMod.val (fun _ _ => mem_univ _)
      (fun x _ => mem_range.2 (ZMod.val_lt x)) (fun y hy => ZMod.val_natCast_of_lt (mem_range.1 hy))
      (fun x _ => ZMod.natCast_zmod_val x) fun y _ => (hF y).symm
  rw [h7, h6] at h0
  -- the phases
  have hc : cexp (-(Real.pi * I / 4)) = (√2 / 2 : ℂ) * (1 - I) := by
    rw [show -(Real.pi * I / 4 : ℂ) = ((-(Real.pi / 4) : ℝ) : ℂ) * I by push_cast; ring,
      Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_neg, Real.sin_neg,
      Real.cos_pi_div_four, Real.sin_pi_div_four]
    push_cast; ring
  have h22 : (√2 : ℂ) * √2 = 2 := by
    rw [← Complex.ofReal_mul, Real.mul_self_sqrt zero_le_two]; norm_num
  have hs : ((√(2 * K : ℕ) : ℝ) : ℂ) = √2 * √K := by
    rw [Nat.cast_mul, Real.sqrt_mul (by norm_num)]; push_cast; rfl
  have hII := Complex.I_mul_I
  have hneg : cexp (-(Real.pi * I / 2)) = -I := by
    rw [show -(Real.pi * I / 2 : ℂ) = ((-(Real.pi / 2) : ℝ) : ℂ) * I by push_cast; ring,
      Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin, Real.cos_neg, Real.sin_neg,
      Real.cos_pi_div_two, Real.sin_pi_div_two]
    push_cast; ring
  have hphase : cexp (-(Real.pi * I * K / 2)) = (-I) ^ K := by
    rw [← hneg, ← Complex.exp_nat_mul]; congr 1; ring
  rw [hs, hc, hphase] at h0
  have hI4 : (-I) ^ 4 = 1 := by linear_combination (I * I - 1) * hII
  have hpw : (-I) ^ K = (-I) ^ (K % 4) := by
    conv_lhs => rw [← Nat.div_add_mod K 4, pow_add, pow_mul, hI4, one_pow, one_mul]
  rw [hpw] at h0
  split_ifs with h4
  · rw [h4] at h0
    linear_combination (1 + I) / 2 * h0 + (quad hζ (-1) / 2 - √2 * √K * √2 / 4) * hII +
      (√K / 2 : ℂ) * h22
  · rw [show K % 4 = 3 by omega] at h0
    linear_combination (1 - I) / 2 * h0 + (quad hζ (-1) / 2 * (I + 1 - I ^ 2) +
      √2 * √2 * √K / 4) * hII - I * √K / 2 * h22

end BraidKnotOctonion.RozanskyOhtsuki
