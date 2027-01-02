/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.GaussianComparison.TruncLog
import MathlibExt.CyclotomicUniformizer
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Algebra.Polynomial.RingDivision
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.RingTheory.PrincipalIdealDomain

/-!
# Polynomials in `ζ - 1` with `p`-integral coefficients

`disk p (ζ - 1)` is the ring of values at `ζ - 1` of polynomials with coefficients in `ratAt p`,
for a primitive root of unity `ζ` of prime order `p`. In this ring `p` and `(ζ - 1) ^ (p - 1)`
differ by a unit. A value divisible by `(ζ - 1) ^ c`, with `c ≤ p - 1`, comes from a polynomial
whose coefficients below degree `c` are divisible by `p`.
-/

set_option autoImplicit false

namespace MathlibExt.GaussianComparison

open Finset Polynomial

variable {p : ℕ} [hp : Fact p.Prime]
variable {R : Type*} [CommRing R] [IsDomain R] [Algebra ℚ R]

variable (p) in
/-- The subring of values at `t` of polynomials with `p`-integral coefficients. -/
noncomputable def disk (t : R) : Subring R := (ev p t).range

omit [IsDomain R] in
theorem ev_mem_disk (t : R) (f : (ratAt p)[X]) : ev p t f ∈ disk p t := ⟨f, rfl⟩

omit [IsDomain R] in
theorem self_mem_disk (t : R) : t ∈ disk p t := ⟨X, ev_X t⟩

omit [IsDomain R] in
theorem algebraMap_mem_disk (t : R) {r : ℚ} (hr : r ∈ ratAt p) : algebraMap ℚ R r ∈ disk p t :=
  ⟨C ⟨r, hr⟩, by simp⟩

variable (p) in
/-- `((1 + X) ^ p - 1) / X`. -/
noncomputable def psi : (ratAt p)[X] :=
  ∑ j ∈ range p, C ((p.choose (j + 1) : ℕ) : ratAt p) * X ^ j

theorem psi_eq : psi p = ∑ i ∈ range p, (1 + X) ^ i := by
  rw [CyclotomicUniformizer.geom_sum_one_add, psi]
  simp

theorem coeff_psi (n : ℕ) :
    (psi p).coeff n = if n < p then ((p.choose (n + 1) : ℕ) : ratAt p) else 0 := by
  rw [psi, finset_sum_coeff]
  simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
  rw [sum_ite_eq (range p) n]
  simp only [mem_range]

theorem psi_monic : (psi p).Monic ∧ (psi p).natDegree = p - 1 := by
  have hp1 := hp.out.pos
  have hd : (psi p).natDegree ≤ p - 1 := by
    rw [natDegree_le_iff_coeff_eq_zero]
    intro n hn
    rw [coeff_psi, if_neg (by omega)]
  have hc : (psi p).coeff (p - 1) = 1 := by
    rw [coeff_psi, if_pos (by omega), Nat.sub_add_cancel hp1, Nat.choose_self, Nat.cast_one]
  have hm : (psi p).Monic := monic_of_natDegree_le_of_coeff_eq_one _ hd hc
  refine ⟨hm, le_antisymm hd (le_natDegree_of_ne_zero (by rw [hc]; exact one_ne_zero))⟩

section Root

variable {ζ : R} (hζ : IsPrimitiveRoot ζ p)

omit [IsDomain R] in
variable (p) (ζ) in
theorem root_mem_disk : ζ ∈ disk p (ζ - 1) := by
  simpa using (disk p (ζ - 1)).add_mem (self_mem_disk (ζ - 1)) (disk p (ζ - 1)).one_mem

include hζ

omit [IsDomain R] [Algebra ℚ R] in
theorem sub_one_ne_zero : ζ - 1 ≠ 0 :=
  sub_ne_zero.2 (hζ.ne_one hp.out.one_lt)

theorem ev_psi : ev p (ζ - 1) (psi p) = 0 := by
  rw [psi_eq, map_sum]
  simp only [map_pow, map_add, map_one, ev_X, add_sub_cancel]
  exact hζ.geom_sum_eq_zero hp.out.one_lt

/-- A polynomial of degree less than `p - 1` that vanishes at `ζ - 1` is zero. -/
theorem eq_zero_of_ev {f : (ratAt p)[X]} (hf : ev p (ζ - 1) f = 0) (hd : f.degree < (p - 1 : ℕ)) :
    f = 0 := by
  have : CharZero R := algebraRat.charZero R
  by_contra hne
  let g : ℚ[X] := (f.map (ratAt p).subtype).comp (X - 1)
  have hinj : Function.Injective (ratAt p).subtype := Subtype.val_injective
  have hg0 : g ≠ 0 := by
    intro h0
    have h1 : (f.map (ratAt p).subtype) = g.comp (X + 1) := by
      simp only [g, comp_assoc]; simp
    rw [h0, zero_comp] at h1
    exact hne ((Polynomial.map_eq_zero_iff hinj).1 h1)
  have hgz : aeval ζ g = 0 := by
    simp only [g, aeval_comp]
    rw [map_sub, aeval_X, map_one, aeval_def, eval₂_map]
    exact hf
  have hmin : minpoly ℚ ζ = cyclotomic p ℚ := by
    refine (minpoly.eq_of_irreducible_of_monic (cyclotomic.irreducible_rat hp.out.pos) ?_
      (cyclotomic.monic p ℚ)).symm
    have := hζ.isRoot_cyclotomic hp.out.pos
    rw [aeval_def, eval₂_eq_eval_map, map_cyclotomic]
    exact this
  have h2 := degree_le_of_dvd (minpoly.dvd ℚ ζ hgz) hg0
  rw [hmin, degree_cyclotomic, Nat.totient_prime hp.out] at h2
  have h3 : g.natDegree ≤ f.natDegree := by
    refine natDegree_comp_le.trans ?_
    rw [show (X - 1 : ℚ[X]) = X - C 1 by simp, natDegree_X_sub_C, mul_one]
    exact natDegree_map_le
  have h4 : f.natDegree < p - 1 := (natDegree_lt_iff_degree_lt hne).2 hd
  have h5 : p - 1 ≤ g.natDegree := le_natDegree_of_coe_le_degree h2
  omega

/-- If `f(ζ - 1)` is divisible by `(ζ - 1) ^ c` with `c ≤ p - 1`, the coefficients of `f` in
degrees below `c` are divisible by `p`. -/
theorem dvd_coeff_of_ev {f : (ratAt p)[X]} {c : ℕ} (hc : c ≤ p - 1) {d : R}
    (hd : d ∈ disk p (ζ - 1)) (h : ev p (ζ - 1) f = (ζ - 1) ^ c * d) {n : ℕ} (hn : n < c) :
    (p : ratAt p) ∣ f.coeff n := by
  obtain ⟨g, rfl⟩ := hd
  obtain ⟨hm, hdeg⟩ := psi_monic (p := p)
  set F := f - X ^ c * g with hF
  have hF0 : ev p (ζ - 1) F = 0 := by rw [hF, map_sub, map_mul, map_pow, ev_X, h, sub_self]
  have hr : F %ₘ psi p = 0 := by
    apply eq_zero_of_ev hζ
    · have := congrArg (ev p (ζ - 1)) (modByMonic_add_div F (psi p))
      rwa [map_add, map_mul, ev_psi hζ, zero_mul, add_zero, hF0] at this
    · have := degree_modByMonic_lt F hm
      rwa [degree_eq_natDegree hm.ne_zero, hdeg] at this
  have hq : F = psi p * (F /ₘ psi p) := by
    have := modByMonic_add_div F (psi p)
    rw [hr, zero_add] at this
    exact this.symm
  have hcoef : f.coeff n = F.coeff n := by
    rw [hF, coeff_sub, coeff_X_pow_mul', if_neg (by omega), sub_zero]
  rw [hcoef, hq, coeff_mul]
  refine dvd_sum fun x hx => Dvd.dvd.mul_right ?_ _
  have hx := mem_antidiagonal.1 hx
  rw [coeff_psi, if_pos (by omega)]
  exact_mod_cast (Nat.cast_dvd_cast (α := ratAt p)
    (CyclotomicUniformizer.prime_dvd_choose hp.out (Nat.succ_pos _) (by omega)))

/-- `p` is divisible by `(ζ - 1) ^ (p - 1)`. -/
theorem prime_eq_pow_mul : ∃ d ∈ disk p (ζ - 1), (p : R) = (ζ - 1) ^ (p - 1) * d := by
  have h : ∏ μ ∈ primitiveRoots p R, (1 - μ) = p := by
    have := congrArg (eval 1) (cyclotomic_eq_prod_X_sub_primitiveRoots hζ)
    rw [eval_one_cyclotomic_prime, eval_prod] at this
    simpa using this.symm
  have hf : ∀ μ ∈ primitiveRoots p R, ∃ d ∈ disk p (ζ - 1), 1 - μ = (ζ - 1) * d := by
    intro μ hμ
    obtain ⟨i, -, rfl⟩ := hζ.eq_pow_of_pow_eq_one
      ((mem_primitiveRoots hp.out.pos).1 hμ).pow_eq_one
    exact ⟨-∑ j ∈ range i, ζ ^ j, Subring.neg_mem _ (Subring.sum_mem _ fun j _ =>
      Subring.pow_mem _ (root_mem_disk p ζ) _), by linear_combination mul_geom_sum ζ i⟩
  choose! d hd e using hf
  refine ⟨∏ μ ∈ primitiveRoots p R, d μ, Subring.prod_mem _ hd, ?_⟩
  rw [← h, prod_congr rfl e, prod_mul_distrib, prod_const, hζ.card_primitiveRoots,
    Nat.totient_prime hp.out]

/-- `(ζ - 1) ^ (p - 1)` is divisible by `p`. -/
theorem pow_eq_prime_mul : ∃ d ∈ disk p (ζ - 1), (ζ - 1) ^ (p - 1) = p * d := by
  have hp1 : p - 1 + 1 = p := Nat.sub_add_cancel hp.out.pos
  have h : ∑ i ∈ range p, (1 + (ζ - 1)) ^ i = 0 := by
    simp only [add_sub_cancel]; exact hζ.geom_sum_eq_zero hp.out.one_lt
  rw [CyclotomicUniformizer.geom_sum_one_add] at h
  have hsplit : ∑ j ∈ range p, (p.choose (j + 1) : R) * (ζ - 1) ^ j =
      ∑ j ∈ range (p - 1), (p.choose (j + 1) : R) * (ζ - 1) ^ j + (ζ - 1) ^ (p - 1) := by
    conv_lhs => rw [← hp1, sum_range_succ]
    rw [hp1, Nat.choose_self, Nat.cast_one, one_mul]
  rw [hsplit] at h
  refine ⟨-∑ j ∈ range (p - 1), ((p.choose (j + 1) / p : ℕ) : R) * (ζ - 1) ^ j, ?_, ?_⟩
  · exact Subring.neg_mem _ (Subring.sum_mem _ fun i _ => Subring.mul_mem _ (natCast_mem _ _)
      (Subring.pow_mem _ (self_mem_disk _) _))
  · rw [mul_neg, mul_sum, eq_neg_iff_add_eq_zero, add_comm, ← h]
    congr 1
    refine sum_congr rfl fun j hj => ?_
    have hj := mem_range.1 hj
    have := Nat.mul_div_cancel'
      (CyclotomicUniformizer.prime_dvd_choose hp.out (Nat.succ_pos j) (by omega))
    rw [← mul_assoc, ← Nat.cast_mul, this]

/-- Coefficients divisible by `p` in degrees below `c ≤ p - 1` give a value divisible by
`(ζ - 1) ^ c`. -/
theorem ev_eq_pow_mul {f : (ratAt p)[X]} {c : ℕ} (hc : c ≤ p - 1)
    (h : ∀ n < c, (p : ratAt p) ∣ f.coeff n) :
    ∃ d ∈ disk p (ζ - 1), ev p (ζ - 1) f = (ζ - 1) ^ c * d := by
  choose! g hg using h
  obtain ⟨q, hq⟩ : X ^ c ∣ f - C (p : ratAt p) * ∑ n ∈ range c, C (g n) * X ^ n := by
    rw [X_pow_dvd_iff]
    intro n hn
    rw [coeff_sub, coeff_C_mul, finset_sum_coeff]
    simp only [coeff_C_mul, coeff_X_pow, mul_ite, mul_one, mul_zero]
    rw [sum_ite_eq (range c) n, if_pos (mem_range.2 hn), hg n hn, sub_self]
  obtain ⟨d, hd, hpd⟩ := prime_eq_pow_mul hζ
  refine ⟨(ζ - 1) ^ (p - 1 - c) * d * ev p (ζ - 1) (∑ n ∈ range c, C (g n) * X ^ n) +
    ev p (ζ - 1) q, ?_, ?_⟩
  · exact Subring.add_mem _ (Subring.mul_mem _ (Subring.mul_mem _
      (Subring.pow_mem _ (self_mem_disk _) _) hd) (ev_mem_disk _ _)) (ev_mem_disk _ _)
  · have := congrArg (ev p (ζ - 1)) (sub_eq_iff_eq_add.1 hq)
    rw [map_add, map_mul, map_mul, map_pow, ev_X, ev_C] at this
    have h1 : algebraMap ℚ R ((p : ratAt p) : ℚ) = (ζ - 1) ^ c * ((ζ - 1) ^ (p - 1 - c) * d) := by
      rw [← mul_assoc, ← pow_add, Nat.add_sub_cancel' hc, ← hpd]; simp
    rw [this, h1]; ring

/-- If the square of an element is divisible by `(ζ - 1) ^ (2 * c)`, `2 * c ≤ p - 1`, the element
is divisible by `(ζ - 1) ^ c`. -/
theorem pow_dvd_of_sq {a : R} (ha : a ∈ disk p (ζ - 1)) {c : ℕ} (hc : 2 * c ≤ p - 1) {d : R}
    (hd : d ∈ disk p (ζ - 1)) (h : a ^ 2 = (ζ - 1) ^ (2 * c) * d) :
    ∃ d' ∈ disk p (ζ - 1), a = (ζ - 1) ^ c * d' := by
  obtain ⟨f, rfl⟩ := ha
  apply ev_eq_pow_mul hζ (by omega)
  have h1 : (X : (ZMod p)[X]) ^ (2 * c) ∣ (f.map (red p)) ^ 2 := by
    rw [X_pow_dvd_iff]
    intro n hn
    rw [← Polynomial.map_pow, coeff_map, red_eq_zero_iff]
    exact dvd_coeff_of_ev hζ hc hd (by rw [map_pow]; exact h) hn
  have h2 : (X : (ZMod p)[X]) ^ c ∣ f.map (red p) := by
    rw [mul_comm, pow_mul] at h1
    exact (IsIntegrallyClosed.pow_dvd_pow_iff two_ne_zero).1 h1
  intro n hn
  have := X_pow_dvd_iff.1 h2 n hn
  rwa [coeff_map, red_eq_zero_iff] at this

end Root

end MathlibExt.GaussianComparison
