/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.CyclotomicDisk
import Mathlib.NumberTheory.GaussSum
import Mathlib.NumberTheory.LegendreSymbol.Basic
import Mathlib.Data.ZMod.ValMinAbs

/-!
# Quadratic Gauss sums and their moments

For a primitive root of unity `ζ` of odd prime order `p`, `quad hζ c` is the sum of `ζ ^ (c a²)`
over the residues `a`, and `mom hζ c l` is the same sum weighted by `a ^ l`, with residues of
least absolute value. The file has the rules for completing the square, for the product of the
sums of `c` and `-c`, and for the dependence on `c` through the quadratic character.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset

variable {p : ℕ} [hp : Fact p.Prime]
variable {R : Type*} [CommRing R] [IsDomain R]

instance : NeZero p := ⟨hp.out.ne_zero⟩

/-- The additive character `a ↦ ζ ^ a` of `ZMod p`. -/
def chr {ζ : R} (hζ : IsPrimitiveRoot ζ p) : AddChar (ZMod p) R := AddChar.zmodChar p hζ.pow_eq_one

variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

omit [IsDomain R] in
theorem chr_natCast (n : ℕ) : chr hζ n = ζ ^ n := AddChar.zmodChar_apply' hζ.pow_eq_one n

omit [IsDomain R] in
theorem chr_mul_neg (a : ZMod p) : chr hζ a * chr hζ (-a) = 1 := by
  rw [← AddChar.map_add_eq_mul, add_neg_cancel, AddChar.map_zero_eq_one]

theorem sum_chr_mul (b : ZMod p) : ∑ x, chr hζ (x * b) = if b = 0 then (p : R) else 0 := by
  have := AddChar.sum_mulShift b (AddChar.zmodChar_primitive_of_primitive_root p hζ)
  rw [ZMod.card] at this
  refine Eq.trans this ?_
  split_ifs <;> simp

/-- The quadratic Gauss sum `∑ ζ ^ (c a²)`. -/
def quad (c : ZMod p) : R := ∑ a, chr hζ (c * a ^ 2)

omit [IsDomain R] in
/-- Completing the square. -/
theorem sum_quad_add {c r : ZMod p} (hcr : 4 * c * r = -1) (n : ZMod p) :
    ∑ a, chr hζ (c * a ^ 2 + n * a) = quad hζ c * chr hζ (r * n ^ 2) := by
  rw [quad, sum_mul, ← Equiv.sum_comp (Equiv.addRight (2 * r * n))]
  refine sum_congr rfl fun a _ => ?_
  rw [← AddChar.map_add_eq_mul]
  congr 1
  simp only [Equiv.coe_addRight]
  linear_combination (n * a + n ^ 2 * r) * hcr

theorem two_ne_zero_of (h2 : p ≠ 2) : (2 : ZMod p) ≠ 0 := by
  intro h
  have : ((2 : ℕ) : ZMod p) = 0 := by exact_mod_cast h
  exact h2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).1
    ((ZMod.natCast_eq_zero_iff _ _).1 this))

theorem quad_mul_quad_neg (h2 : p ≠ 2) {c : ZMod p} (hc : c ≠ 0) :
    quad hζ c * quad hζ (-c) = p := by
  have h2' := two_ne_zero_of h2
  rw [quad, quad, sum_mul_sum, sum_comm]
  have h1 : ∀ b : ZMod p, ∑ a, chr hζ (c * a ^ 2) * chr hζ (-c * b ^ 2) =
      ∑ u, chr hζ (c * u ^ 2) * chr hζ (b * (2 * c * u)) := by
    intro b
    rw [← Equiv.sum_comp (Equiv.addRight b)]
    refine sum_congr rfl fun u _ => ?_
    rw [← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul]
    congr 1
    simp only [Equiv.coe_addRight]
    ring
  rw [sum_congr rfl fun b _ => h1 b, sum_comm]
  simp_rw [← mul_sum, sum_chr_mul]
  rw [sum_eq_single_of_mem (0 : ZMod p) (mem_univ _)]
  · simp
  · intro u _ hu
    rw [if_neg (mul_ne_zero (mul_ne_zero h2' hc) hu), mul_zero]

/-- The dependence of the Gauss sum on the multiplier. -/
theorem quad_eq (h2 : p ≠ 2) {c : ZMod p} (hc : c ≠ 0) :
    quad hζ c = (quadraticChar (ZMod p) c : R) * quad hζ 1 := by
  have hchar : ringChar (ZMod p) ≠ 2 := (ZMod.ringChar_zmod_n p).substr h2
  have hsum : ∀ c : ZMod p, c ≠ 0 →
      quad hζ c = ∑ b, (quadraticChar (ZMod p) b : R) * chr hζ (c * b) := by
    intro c hc
    have h0 : ∑ b, chr hζ (c * b) = 0 := by
      have := sum_chr_mul hζ c
      rw [if_neg hc] at this
      rw [← this]
      exact sum_congr rfl fun _ _ => by rw [mul_comm]
    have h1 : quad hζ c = ∑ b, ((quadraticChar (ZMod p) b + 1 : ℤ) : R) * chr hζ (c * b) := by
      rw [quad, ← sum_fiberwise (s := univ) (g := fun a : ZMod p => a ^ 2)]
      refine sum_congr rfl fun b _ => ?_
      rw [← quadraticChar_card_sqrts hchar b,
        sum_congr rfl (g := fun _ => chr hζ (c * b)) (fun a ha => by rw [(mem_filter.1 ha).2]),
        sum_const, nsmul_eq_mul, Int.cast_natCast]
      congr 3
      ext a; simp
    rw [h1]
    simp only [Int.cast_add, Int.cast_one, add_mul, one_mul, sum_add_distrib, h0, add_zero]
  rw [hsum c hc, hsum 1 one_ne_zero, mul_sum, ← Equiv.sum_comp (Equiv.mulLeft₀ c hc) fun b =>
    (quadraticChar (ZMod p) c : R) * ((quadraticChar (ZMod p) b : R) * chr hζ (1 * b))]
  refine sum_congr rfl fun b _ => ?_
  rw [show (Equiv.mulLeft₀ c hc) b = c * b from rfl, one_mul,
    map_mul (quadraticChar (ZMod p)) c b, Int.cast_mul]
  have := quadraticChar_sq_one hc
  have h3 : (quadraticChar (ZMod p) c : R) * (quadraticChar (ZMod p) c : R) = 1 := by
    rw [← Int.cast_mul, ← sq, this, Int.cast_one]
  linear_combination -((quadraticChar (ZMod p) b : R) * chr hζ (c * b)) * h3

theorem quad_sq (h2 : p ≠ 2) {c : ZMod p} (hc : c ≠ 0) :
    quad hζ c ^ 2 = (quadraticChar (ZMod p) (-1) : R) * p := by
  have h1 := quad_eq hζ h2 hc
  have h3 := quad_eq hζ h2 (neg_ne_zero.2 hc)
  have h4 := quad_mul_quad_neg hζ h2 hc
  have h5 : (quadraticChar (ZMod p) (-1) : R) * (quadraticChar (ZMod p) (-1) : R) = 1 := by
    rw [← Int.cast_mul, ← sq, quadraticChar_sq_one (neg_ne_zero.2 one_ne_zero), Int.cast_one]
  rw [show -c = -1 * c by ring, map_mul, Int.cast_mul, mul_assoc, ← h1] at h3
  rw [show -c = -1 * c by ring] at h4
  rw [← h4, h3]
  linear_combination -(quad hζ c ^ 2) * h5

/-- The moment `∑ ζ ^ (c a²) a ^ l` over the residues `a` of least absolute value. -/
def mom (c : ZMod p) (l : ℕ) : R := ∑ a, chr hζ (c * a ^ 2) * (a.valMinAbs : R) ^ l

theorem mom_odd [CharZero R] (h2 : p ≠ 2) (c : ZMod p) {l : ℕ} (hl : Odd l) : mom hζ c l = 0 := by
  have h : mom hζ c l = -mom hζ c l := by
    conv_lhs => rw [mom, ← Equiv.sum_comp (Equiv.neg (ZMod p))]
    rw [mom, ← sum_neg_distrib]
    refine sum_congr rfl fun a _ => ?_
    have hodd := hp.out.eq_two_or_odd.resolve_left h2
    rw [Equiv.neg_apply, ZMod.valMinAbs_neg_of_ne_half (by omega), neg_sq, Int.cast_neg,
      hl.neg_pow, mul_neg]
  have h1 : (2 : R) * mom hζ c l = 0 := by linear_combination h
  exact (mul_eq_zero.1 h1).resolve_left two_ne_zero

end MathlibExt.GaussianComparison
