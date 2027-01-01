/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import BraidKnotOctonion.RozanskyOhtsuki.FormalSum

/-!
# Laurent polynomials at `q = 1 + x` and at a root of unity

Every Laurent polynomial in `q` with integer coefficients is approximated, to any order, by one
polynomial in `x = q - 1`, both at `q = 1 + x` and at `q = ζ`. In particular the coefficients
of its expansion in `x` are `p`-integral, and the expansion computes the value at `ζ`.
-/

set_option autoImplicit false

namespace BraidKnotOctonion.RozanskyOhtsuki

open Finset PowerSeries MathlibExt MathlibExt.GaussianComparison
open scoped LaurentPolynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]
variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

/-- The value of a Laurent polynomial in `q` at a root of unity. -/
noncomputable def atRoot : ℤ[T;T⁻¹] →+* R :=
  LaurentPolynomial.eval₂ (Int.castRingHom R) (hζ.isUnit hp.out.ne_zero).unit

omit [IsDomain R] [Algebra ℚ R] in
theorem atRoot_T : atRoot hζ (LaurentPolynomial.T 1) = ζ := by
  rw [atRoot, LaurentPolynomial.eval₂_T]; simp

theorem toX_atExp_T : toX (atExp (LaurentPolynomial.T 1)) = 1 + X := by
  rw [atExp, LaurentPolynomial.eval₂_T, zpow_one]; exact ev_halfLog_exp

omit hp in
theorem T_mul_T_neg : (LaurentPolynomial.T 1 : ℤ[T;T⁻¹]) * LaurentPolynomial.T (-1) = 1 := by
  rw [← LaurentPolynomial.T_add, add_neg_cancel, LaurentPolynomial.T_zero]

/-- A polynomial `f` approximates the Laurent polynomial `g` at `q = 1 + x` and at `q = ζ`, to
order `M` in `x`, respectively in `ζ - 1`. -/
def Approx (M : ℕ) (g : ℤ[T;T⁻¹]) (f : Polynomial (ratAt p)) : Prop :=
  X ^ M ∣ toX (atExp g) - toS f ∧
    atRoot hζ g - ev p (ζ - 1) f ∈ mult (disk p (ζ - 1)) (ζ - 1) M

theorem toS_add (f g : Polynomial (ratAt p)) : toS (f + g) = toS f + toS g := by
  simp [toS]

theorem toS_mul (f g : Polynomial (ratAt p)) : toS (f * g) = toS f * toS g := by
  simp [toS]

theorem coeff_toS (f : Polynomial (ratAt p)) (n : ℕ) : coeff n (toS f) = f.coeff n := by
  simp [toS, Polynomial.coeff_coe]

omit [IsDomain R] in
variable {hζ} in
theorem Approx.add {M : ℕ} {g g' : ℤ[T;T⁻¹]} {f f' : Polynomial (ratAt p)}
    (h : Approx hζ M g f) (h' : Approx hζ M g' f') : Approx hζ M (g + g') (f + f') := by
  refine ⟨?_, ?_⟩
  · convert dvd_add h.1 h'.1 using 1
    rw [map_add, toX_add, toS_add]; ring
  · convert AddSubgroup.add_mem _ h.2 h'.2 using 1
    rw [map_add, map_add]; ring

omit [IsDomain R] in
variable {hζ} in
theorem Approx.mul {M : ℕ} {g g' : ℤ[T;T⁻¹]} {f f' : Polynomial (ratAt p)}
    (h : Approx hζ M g f) (h' : Approx hζ M g' f') : Approx hζ M (g * g') (f * f') := by
  refine ⟨?_, ?_⟩
  · convert dvd_add (h.1.mul_right (toX (atExp g'))) (h'.1.mul_left (toS f)) using 1
    rw [map_mul, toX_mul, toS_mul]; ring
  · have h1 : atRoot hζ g' ∈ disk p (ζ - 1) := by
      have := h'.2
      obtain ⟨d, hd, e⟩ := this
      rw [sub_eq_iff_eq_add.1 e]
      exact Subring.add_mem _ (Subring.mul_mem _ (Subring.pow_mem _ (self_mem_disk _) _) hd)
        (ev_mem_disk _ _)
    convert AddSubgroup.add_mem _ (mult_mul h.2 h1) (mult_mul_left h'.2 (ev_mem_disk _ f)) using 1
    rw [map_mul, map_mul]; ring

omit [IsDomain R] in
theorem approx_T (M : ℕ) : Approx hζ M (LaurentPolynomial.T 1) (1 + Polynomial.X) := by
  refine ⟨?_, ?_⟩
  · rw [toX_atExp_T, show toS (1 + Polynomial.X : Polynomial (ratAt p)) = 1 + X by simp [toS],
      sub_self]
    exact dvd_zero _
  · rw [atRoot_T, map_add, map_one, ev_X, add_sub_cancel, sub_self]
    exact AddSubgroup.zero_mem _

omit [IsDomain R] in
theorem approx_T_neg (M : ℕ) : Approx hζ M (LaurentPolynomial.T (-1))
    (∑ i ∈ range M, (-Polynomial.X) ^ i) := by
  have hg : (1 + Polynomial.X : Polynomial (ratAt p)) * ∑ i ∈ range M, (-Polynomial.X) ^ i =
      1 - (-1) ^ M * Polynomial.X ^ M := by
    have := mul_neg_geom_sum (-Polynomial.X : Polynomial (ratAt p)) M
    rw [sub_neg_eq_add, neg_pow (Polynomial.X : Polynomial (ratAt p)) M] at this
    exact this
  refine ⟨?_, ?_⟩
  · have h1 : toX (atExp (LaurentPolynomial.T (-1))) * (1 + X) = 1 := by
      rw [← toX_atExp_T, ← toX_mul, ← map_mul, mul_comm, T_mul_T_neg, map_one, toX_one]
    have h2 := congrArg toS hg
    rw [toS_mul, show toS (1 + Polynomial.X : Polynomial (ratAt p)) = 1 + X by simp [toS],
      show toS (1 - (-1) ^ M * Polynomial.X ^ M : Polynomial (ratAt p)) = 1 - (-1) ^ M * X ^ M by
        simp [toS]] at h2
    refine ⟨toX (atExp (LaurentPolynomial.T (-1))) * (-1) ^ M, ?_⟩
    linear_combination toS (∑ i ∈ range M, (-Polynomial.X : Polynomial (ratAt p)) ^ i) * h1 -
      toX (atExp (LaurentPolynomial.T (-1))) * h2
  · have h1 : atRoot hζ (LaurentPolynomial.T (-1)) * ζ = 1 := by
      have := congrArg (atRoot hζ) T_mul_T_neg
      rwa [map_mul, atRoot_T, map_one, mul_comm] at this
    have hinv : atRoot hζ (LaurentPolynomial.T (-1)) = ζ ^ (p - 1) := by
      have h3 : ζ ^ (p - 1) * ζ = 1 := by
        rw [← pow_succ, Nat.sub_add_cancel hp.out.one_le, hζ.pow_eq_one]
      linear_combination ζ ^ (p - 1) * h1 - atRoot hζ (LaurentPolynomial.T (-1)) * h3
    have h2 := congrArg (ev p (ζ - 1)) hg
    rw [map_mul, map_add, map_one, ev_X, add_sub_cancel, map_sub, map_one, map_mul, map_pow,
      map_pow, ev_X, map_neg, map_one] at h2
    refine ⟨atRoot hζ (LaurentPolynomial.T (-1)) * (-1) ^ M, ?_, ?_⟩
    · rw [hinv]
      exact Subring.mul_mem _ (Subring.pow_mem _ (root_mem_disk p ζ) _)
        (Subring.pow_mem _ (Subring.neg_mem _ (Subring.one_mem _)) _)
    · linear_combination ev p (ζ - 1) (∑ i ∈ range M, (-Polynomial.X) ^ i) * h1 -
        atRoot hζ (LaurentPolynomial.T (-1)) * h2

omit [IsDomain R] in
/-- **Every Laurent polynomial has approximations of every order.** -/
theorem exists_approx (M : ℕ) (g : ℤ[T;T⁻¹]) : ∃ f, Approx hζ M g f := by
  induction g using LaurentPolynomial.induction_on with
  | h_C a =>
    refine ⟨Polynomial.C (a : ratAt p), ?_, ?_⟩
    · rw [atExp, LaurentPolynomial.eval₂_C, show toS (Polynomial.C (a : ratAt p)) = C (a : ℚ) by
        rw [toS, Polynomial.map_C, Polynomial.coe_C]; simp,
        show (Int.castRingHom ℚ⟦X⟧) a = C (a : ℚ) by simp, toX_C, sub_self]
      exact dvd_zero _
    · rw [atRoot, LaurentPolynomial.eval₂_C, ev_C]
      simp only [eq_intCast, Subring.coe_intCast, map_intCast, sub_self]
      exact AddSubgroup.zero_mem _
  | h_add h h' =>
    obtain ⟨f, hf⟩ := h
    obtain ⟨f', hf'⟩ := h'
    exact ⟨_, hf.add hf'⟩
  | h_C_mul_T n a h =>
    obtain ⟨f, hf⟩ := h
    have := hf.mul (approx_T hζ M)
    rw [mul_assoc, ← LaurentPolynomial.T_add] at this
    exact ⟨_, this⟩
  | h_C_mul_T_Z n a h =>
    obtain ⟨f, hf⟩ := h
    have := hf.mul (approx_T_neg hζ M)
    rw [mul_assoc, ← LaurentPolynomial.T_add, ← sub_eq_add_neg] at this
    exact ⟨_, this⟩

omit [IsDomain R] in
variable {hζ} in
theorem Approx.coeff_eq {M : ℕ} {g : ℤ[T;T⁻¹]} {f : Polynomial (ratAt p)} (h : Approx hζ M g f)
    {n : ℕ} (hn : n < M) : coeff n (toX (atExp g)) = f.coeff n := by
  have := X_pow_dvd_iff.1 h.1 n hn
  rwa [map_sub, coeff_toS, sub_eq_zero] at this

omit [IsDomain R] in
include hζ in
/-- The coefficients of `g (1 + x)` are `p`-integral. -/
theorem coeff_mem_ratAt (g : ℤ[T;T⁻¹]) (n : ℕ) : coeff n (toX (atExp g)) ∈ ratAt p := by
  obtain ⟨f, hf⟩ := exists_approx hζ (n + 1) g
  rw [hf.coeff_eq (Nat.lt_succ_self n)]
  exact (f.coeff n).2

omit [IsDomain R] in
/-- The value at `ζ` is given by the expansion in powers of `ζ - 1`, up to order `M`. -/
theorem atRoot_sub_sum_mem (M : ℕ) (g : ℤ[T;T⁻¹]) :
    atRoot hζ g - ∑ n ∈ range M, algebraMap ℚ R (coeff n (toX (atExp g))) * (ζ - 1) ^ n ∈
      mult (disk p (ζ - 1)) (ζ - 1) M := by
  obtain ⟨f, hf⟩ := exists_approx hζ M g
  have h1 : (Polynomial.X : Polynomial (ratAt p)) ^ M ∣
      f - ∑ n ∈ range M, Polynomial.C (f.coeff n) * Polynomial.X ^ n := by
    rw [Polynomial.X_pow_dvd_iff]
    intro d hd
    rw [Polynomial.coeff_sub, Polynomial.finset_sum_coeff]
    simp only [Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, mul_ite, mul_one, mul_zero]
    rw [sum_ite_eq (range M) d, if_pos (mem_range.2 hd), sub_self]
  have h2 := AddSubgroup.add_mem _ hf.2 (ev_mem_mult (t := ζ - 1) h1)
  convert h2 using 1
  rw [map_sub, map_sum, sum_congr rfl fun n hn => by rw [hf.coeff_eq (mem_range.1 hn)]]
  simp only [map_mul, map_pow, ev_C, ev_X]
  ring

/-- The value of the coloured Jones polynomial, expanded in powers of `x = q - 1`. -/
theorem coeff_J {ι : Type*} [Fintype ι] [DecidableEq ι] (L : ColouredJones ι) (β : ι → ℤ) (n : ℕ) :
    coeff n (toX (atExp (L.J β))) = ∑ m ∈ Fintype.piFinset fun _ => range (n + 1),
      coeffX L m n * ∏ j, (2 * (β j : ℚ) + 1) ^ (2 * m j + 1) := by
  set S : Finset (ι → ℕ) := Fintype.piFinset fun _ => range (n + 1)
  have h1 : X ^ (n + 1) ∣ atExp (L.J β) -
      ∑ m ∈ S, PowerSeries.mk (L.D m) * C (∏ j, (2 * (β j : ℚ) + 1) ^ (2 * m j + 1)) := by
    rw [X_pow_dvd_iff]
    intro k hk
    have hsub : (Fintype.piFinset fun _ : ι => range (k + 1)) ⊆ S :=
      Fintype.piFinset_subset _ _ fun _ => range_subset_range.2 (by omega)
    rw [map_sub, L.expansion, map_sum, sum_subset hsub fun m _ hm => ?_, sub_eq_zero]
    · exact sum_congr rfl fun m _ => by rw [coeff_mul_C, coeff_mk]
    · obtain ⟨i, hi⟩ : ∃ i, k < m i := by
        by_contra hcon
        push_neg at hcon
        exact hm (Fintype.mem_piFinset.2 fun i => mem_range.2 (Nat.lt_succ_of_le (hcon i)))
      have : L.D m k = 0 := by
        by_contra hne
        have := L.bound m k hne i
        omega
      rw [this, zero_mul]
  have h2 := X_pow_dvd_iff.1 (X_pow_dvd_toX h1) n (Nat.lt_succ_self n)
  rw [← toXHom_apply, map_sub, map_sub, map_sum, map_sum, sub_eq_zero] at h2
  rw [← toXHom_apply, h2]
  refine sum_congr rfl fun m _ => ?_
  rw [map_mul, toXHom_apply, toXHom_apply, toX_C, coeff_mul_C, coeffX]

end BraidKnotOctonion.RozanskyOhtsuki
