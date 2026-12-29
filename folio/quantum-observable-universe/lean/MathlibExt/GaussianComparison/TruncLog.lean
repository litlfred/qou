/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.Near
import MathlibExt.TruncatedExpLog

/-!
# The truncated logarithm and powers of `1 + X`

Over the ring of `p`-integral rational numbers the logarithm of `1 + X` exists up to degree
`p - 1`. This file defines the truncation `lg p`, the truncated power `pw a` of `1 + X` with a
`p`-integral exponent `a`, and the truncated inverse `lgi p` of `log (1 + X) / X`. Their rules hold
modulo `X ^ p`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial TruncExpLog

variable {p : ℕ} [hp : Fact p.Prime]

variable (p) in
/-- The inverse of `n + 1`, as an element of the ring of `p`-integral rational numbers, for
`n + 1 < p`; zero otherwise. -/
noncomputable def invS (n : ℕ) : ratAt p :=
  if h : n + 1 < p then ⟨((n + 1 : ℕ) : ℚ)⁻¹, inv_natCast_mem fun h1 => by
    have := Nat.le_of_dvd n.succ_pos h1; omega⟩ else 0

variable (p) in
/-- The inverse of `n!` for `n < p`; zero otherwise. -/
noncomputable def invF (n : ℕ) : ratAt p :=
  if h : n < p then ⟨((n.factorial : ℕ) : ℚ)⁻¹, inv_factorial_mem h⟩ else 0

theorem coe_invS {n : ℕ} (h : n + 1 < p) : ((invS p n : ratAt p) : ℚ) = ((n + 1 : ℕ) : ℚ)⁻¹ := by
  rw [invS, dif_pos h]

theorem coe_invF {n : ℕ} (h : n < p) : ((invF p n : ratAt p) : ℚ) = ((n.factorial : ℕ) : ℚ)⁻¹ := by
  rw [invF, dif_pos h]

theorem factorial_mul_invF {n : ℕ} (h : n < p) : (n.factorial : ratAt p) * invF p n = 1 :=
  Subtype.ext (by
    push_cast
    rw [coe_invF h, mul_inv_cancel₀ (by exact_mod_cast n.factorial_ne_zero)])

@[simp] theorem invF_zero : invF p 0 = 1 := by
  simpa using factorial_mul_invF (p := p) (n := 0) hp.out.pos

theorem invSucc_eq (n : ℕ) : invSucc ℚ n = ((n + 1 : ℕ) : ℚ)⁻¹ :=
  eq_inv_of_mul_eq_one_right (by push_cast; exact succ_mul_invSucc n)

theorem dpOne_eq (n : ℕ) : dpOne ℚ n = ((n.factorial : ℕ) : ℚ)⁻¹ :=
  eq_inv_of_mul_eq_one_right (factorial_mul_dpOne n)

variable (p) in
/-- `log (1 + X)` up to degree `p - 1`. -/
noncomputable def lg : (ratAt p)[X] := ∑ i ∈ range (p - 1), C ((-1) ^ i * invS p i) * X ^ (i + 1)

theorem map_lg : (lg p).map (ratAt p).subtype = logP ℚ (p - 1) := by
  rw [lg, logP, Polynomial.map_sum]
  refine sum_congr rfl fun i hi => ?_
  have hi := mem_range.1 hi
  rw [Polynomial.map_mul, map_C, Polynomial.map_pow, map_X, invSucc_eq, map_mul,
    show (ratAt p).subtype (invS p i) = _ from coe_invS (by omega)]
  simp

/-- Divisibility by a power of `X` can be tested over the rational numbers. -/
theorem X_pow_dvd_of_map {n : ℕ} {f : (ratAt p)[X]}
    (h : (X : ℚ[X]) ^ n ∣ f.map (ratAt p).subtype) : X ^ n ∣ f := by
  rw [X_pow_dvd_iff] at h ⊢
  intro d hd
  have := h d hd
  rw [coeff_map] at this
  exact Subtype.ext this

/-- `(1 + X) ^ a = exp (a log (1 + X))` up to degree `p - 1`. -/
noncomputable def pw (a : ratAt p) : (ratAt p)[X] := ∑ l ∈ range p, C (a ^ l * invF p l) * lg p ^ l

theorem pw_one : (X : (ratAt p)[X]) ^ p ∣ pw (1 : ratAt p) - (1 + X) := by
  apply X_pow_dvd_of_map
  have h := exp_log (k := ℚ) (p - 1)
  have hp1 : p - 1 + 1 = p := by have := hp.out.pos; omega
  rw [hp1] at h
  convert h using 1
  rw [Polynomial.map_sub, pw, Polynomial.map_sum, expP, hp1]
  simp only [Polynomial.map_add, Polynomial.map_one, map_X]
  congr 1
  rw [← coe_compRingHom_apply, map_sum]
  refine sum_congr rfl fun i hi => ?_
  rw [Polynomial.map_mul, map_C, Polynomial.map_pow, map_lg, one_pow, one_mul, dpOne_eq,
    show (ratAt p).subtype (invF p i) = _ from coe_invF (mem_range.1 hi)]
  simp

theorem X_dvd_lg : X ∣ lg p :=
  dvd_sum fun i _ => Dvd.dvd.mul_left (dvd_pow_self X (by omega)) _

theorem invF_mul_invF {i j : ℕ} (h : i + j < p) :
    invF p i * invF p j = ((i + j).choose i : ratAt p) * invF p (i + j) := by
  apply Subtype.ext
  push_cast
  rw [coe_invF (by omega), coe_invF (by omega), coe_invF h]
  have h1 : ((i.factorial : ℕ) : ℚ) ≠ 0 := by exact_mod_cast i.factorial_ne_zero
  have h2 : ((j.factorial : ℕ) : ℚ) ≠ 0 := by exact_mod_cast j.factorial_ne_zero
  have h3 : (((i + j).factorial : ℕ) : ℚ) ≠ 0 := by exact_mod_cast (i + j).factorial_ne_zero
  have h4 : ((i + j).choose i : ℚ) * i.factorial * j.factorial = (i + j).factorial := by
    rw [Nat.choose_symm_add]
    exact_mod_cast Nat.add_choose_mul_factorial_mul_factorial i j
  rw [← mul_inv, inv_eq_iff_eq_inv, mul_inv, inv_inv, eq_comm, ← h4]
  have h5 : ((i + j).choose i : ℚ) ≠ 0 := by
    intro h0; rw [h0, zero_mul, zero_mul] at h4; exact h3 h4.symm
  rw [mul_assoc, inv_mul_cancel_left₀ h5]

theorem pw_add (a b : ratAt p) : (X : (ratAt p)[X]) ^ p ∣ pw a * pw b - pw (a + b) := by
  have h1 : pw a * pw b = ∑ x ∈ range p ×ˢ range p,
      C (a ^ x.1 * invF p x.1 * (b ^ x.2 * invF p x.2)) * lg p ^ (x.1 + x.2) := by
    rw [pw, pw, sum_mul_sum, sum_product]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [C_mul (a := a ^ i * invF p i), pow_add]; ring
  have h2 : pw (a + b) = ∑ x ∈ (range p ×ˢ range p) with x.1 + x.2 < p,
      C (a ^ x.1 * invF p x.1 * (b ^ x.2 * invF p x.2)) * lg p ^ (x.1 + x.2) := by
    rw [pw, ← sum_fiberwise_of_maps_to (g := fun x : ℕ × ℕ => x.1 + x.2) (t := range p)
      (fun x hx => mem_range.2 (mem_filter.1 hx).2)]
    refine sum_congr rfl fun n hn => ?_
    have hn := mem_range.1 hn
    have hs : ((range p ×ˢ range p).filter fun x => x.1 + x.2 < p).filter
        (fun x => x.1 + x.2 = n) = antidiagonal n := by
      ext x
      simp only [mem_filter, mem_product, mem_range, mem_antidiagonal]
      constructor
      · exact fun h => h.2
      · intro h; omega
    rw [hs, (Commute.all a b).add_pow', sum_mul, map_sum, sum_mul]
    refine sum_congr rfl fun x hx => ?_
    have hx := mem_antidiagonal.1 hx
    rw [hx]
    congr 2
    have := invF_mul_invF (p := p) (i := x.1) (j := x.2) (by omega)
    rw [hx] at this
    rw [nsmul_eq_mul]
    linear_combination -(a ^ x.1 * b ^ x.2) * this
  rw [h1, h2, ← sum_filter_add_sum_filter_not (range p ×ˢ range p) (fun x => x.1 + x.2 < p),
    add_sub_cancel_left]
  refine dvd_sum fun x hx => Dvd.dvd.mul_left ?_ _
  have := (mem_filter.1 hx).2
  exact (pow_dvd_pow X (not_lt.1 this)).trans (pow_dvd_pow_of_dvd X_dvd_lg _)

theorem pw_zero : pw (0 : ratAt p) = 1 := by
  rw [pw, sum_eq_single_of_mem 0 (mem_range.2 hp.out.pos)]
  · simp
  · intro i _ hi; simp [hi]

theorem pw_natCast (n : ℕ) : (X : (ratAt p)[X]) ^ p ∣ pw (n : ratAt p) - (1 + X) ^ n := by
  induction n with
  | zero => simp [pw_zero]
  | succ n ih =>
    have h1 := pw_add (n : ratAt p) 1
    have h2 := pw_one (p := p)
    push_cast
    have e : pw ((n : ratAt p) + 1) - (1 + X) ^ (n + 1) =
        (pw (n : ratAt p) - (1 + X) ^ n) * pw 1 + (1 + X) ^ n * (pw 1 - (1 + X)) -
          (pw (n : ratAt p) * pw 1 - pw ((n : ratAt p) + 1)) := by ring
    rw [e]
    exact ((ih.mul_right _).add (h2.mul_left _)).sub h1

variable (p) in
/-- `log (1 + X) / X` up to degree `p - 2`. -/
noncomputable def lgq : (ratAt p)[X] := ∑ i ∈ range (p - 1), C ((-1) ^ i * invS p i) * X ^ i

theorem lg_eq : lg p = X * lgq p := by
  rw [lg, lgq, mul_sum]
  exact sum_congr rfl fun i _ => by ring

variable (p) in
/-- `X / log (1 + X)` up to degree `p - 1`. -/
noncomputable def lgi : (ratAt p)[X] := ∑ i ∈ range p, (1 - lgq p) ^ i

theorem X_dvd_one_sub_lgq : X ∣ 1 - lgq p := by
  rw [X_dvd_iff, coeff_sub, coeff_one_zero, lgq, finset_sum_coeff]
  have h2 := hp.out.two_le
  rw [sum_eq_single_of_mem 0 (mem_range.2 (by omega))]
  · have : invS p 0 = 1 := Subtype.ext (by rw [coe_invS (by omega)]; simp)
    simp [this]
  · intro i _ hi; rw [coeff_C_mul, coeff_X_pow, if_neg hi.symm, mul_zero]

theorem lgq_mul_lgi : (X : (ratAt p)[X]) ^ p ∣ lgq p * lgi p - 1 := by
  have h := mul_neg_geom_sum (1 - lgq p) p
  rw [sub_sub_cancel] at h
  rw [lgi, h, sub_sub_cancel_left]
  exact (pow_dvd_pow_of_dvd X_dvd_one_sub_lgq p).neg_right

end MathlibExt.GaussianComparison
