/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.QEhrhartSeries
import MathlibExt.ChapotonNewtonConjecture
import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots

/-!
# The special value of an empty lattice polytope

A lattice polytope is empty when its relative interior has no lattice point. By reciprocity its
`q`-Ehrhart polynomial `L` vanishes at `[-1] = -1/q`, so `L = (1 + q x) G`, and the special value is
`G(-1/q)`. Chapoton, arXiv 1301.1844, Proposition 5.1: the poles of the special value at roots of
unity are simple.

The proof needs only the values of `L`. If `(1 + q x) G` has values in `ℤ[q]` at every `[n]` and
`d > deg G`, then the coefficients `Qᵢ` of `∏_{j < d} (y - qʲ)` give `Σᵢ Qᵢ G([i - 1]) = 0`, and
`[i] G([i - 1]) ∈ ℤ[q]`. As `[i]` divides `∏_{2 ≤ k ≤ d} Φ_k` for `i ≤ d`, this product and a power
of `q` clear the denominator of `G([-1])` (`clear_denominator`).
-/

set_option autoImplicit false

namespace MathlibExt.EmptyPolytopeSpecialValue

open Finset Polynomial PPartitionLinearExtension OrderPolytopeQEhrhart QEhrhartPolynomial
  QPolynomialSeries LatticePolytopeVertexFormula LatticePolytopeQReciprocity
  ChapotonNewtonConjecture

/-- `∏_{2 ≤ k ≤ d} Φ_k`. -/
noncomputable def cyc (d : ℕ) : ℤ[X] := ∏ k ∈ Icc 2 d, cyclotomic k ℤ

theorem geom_dvd_cyc {i d : ℕ} (hi : 0 < i) (hid : i ≤ d) :
    (∑ j ∈ range i, X ^ j : ℤ[X]) ∣ cyc d := by
  rw [← prod_cyclotomic_eq_geom_sum hi]
  refine prod_dvd_prod_of_subset _ _ _ fun k hk => ?_
  obtain ⟨h1, h2⟩ := mem_erase.1 hk
  have h3 := Nat.pos_of_mem_divisors h2
  have h4 := Nat.divisor_le h2
  exact mem_Icc.2 ⟨by omega, h4.trans hid⟩

theorem ev_geom (n : ℕ) : ev (ratQ : RatFunc ℚ) (∑ j ∈ range n, X ^ j) = qz ratQ n := by
  rw [qz_natCast, map_sum]
  exact sum_congr rfl fun j _ => by rw [map_pow, ev_X]

theorem one_add_qz (n : ℤ) : 1 + (ratQ : RatFunc ℚ) * qz ratQ n = qz ratQ (n + 1) := by
  have h1 : qz ratQ 1 = 1 := by simpa using qz_natCast ratQ 1
  rw [add_comm n 1, qz_add, h1, zpow_one]

/-- If `(1 + q x) G` has integral values at the `q`-integers, one factor `Φ_k` for each
`k ≤ deg G + 1` and a power of `q` clear the denominator of `G([-1])`. -/
theorem clear_denominator {G : (RatFunc ℚ)[X]}
    (hG : ∀ n : ℕ, (1 + (ratQ : RatFunc ℚ) * qz ratQ n) * G.eval (qz ratQ n) ∈
      (ev (ratQ : RatFunc ℚ)).range) :
    ∃ (N : ℕ) (P : ℤ[X]), ev (ratQ : RatFunc ℚ) (X ^ N * cyc (G.natDegree + 1)) *
      G.eval (qz ratQ (-1)) = ev (ratQ : RatFunc ℚ) P := by
  set d := G.natDegree + 1
  obtain ⟨c, hc⟩ := exists_expansion (le_refl G.natDegree)
  let Q : ℤ[X][X] := ∏ j ∈ range d, (X - C (X ^ j))
  have hQdeg : Q.natDegree = d := by
    rw [natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _,
      sum_congr rfl fun j _ => natDegree_X_sub_C _]
    simp
  have hQ0 : ∃ N : ℕ, Q.coeff 0 = (-1) ^ d * X ^ N := by
    refine ⟨∑ j ∈ range d, j, ?_⟩
    rw [coeff_zero_prod, ← prod_pow_eq_pow_sum, prod_congr rfl fun j _ => show
      (X - C (X ^ j) : ℤ[X][X]).coeff 0 = -1 * X ^ j by
        rw [coeff_sub, coeff_X_zero, coeff_C_zero]; ring, prod_mul_distrib, prod_const, card_range]
  have hzero : ∑ i ∈ range (d + 1), ev (ratQ : RatFunc ℚ) (Q.coeff i) *
      G.eval (qz ratQ ((i : ℤ) - 1)) = 0 := by
    have h1 : ∀ i : ℕ, G.eval (qz ratQ ((i : ℤ) - 1)) = ∑ j ∈ range d,
        c j * ((ratQ ^ (-(j : ℤ)) : (RatFunc ℚ)ˣ) : RatFunc ℚ) * ((ratQ : RatFunc ℚ) ^ j) ^ i :=
      fun i => by
        conv_lhs => rw [hc]
        rw [eval_expPoly, expSum]
        refine sum_congr rfl fun j _ => ?_
        rw [mul_assoc, ← pow_mul, ← Units.val_pow_eq_pow_val, ← zpow_natCast, ← Units.val_mul,
          ← zpow_add]
        congr 3; push_cast; ring
    simp_rw [h1, mul_sum]
    rw [sum_comm]
    refine sum_eq_zero fun j hj => ?_
    have h2 : (Q.map (ev (ratQ : RatFunc ℚ))).eval ((ratQ : RatFunc ℚ) ^ j) = 0 := by
      rw [Polynomial.map_prod, eval_prod]
      exact prod_eq_zero hj (by simp)
    rw [eval_map, eval₂_eq_sum_range, hQdeg] at h2
    calc _ = c j * ((ratQ ^ (-(j : ℤ)) : (RatFunc ℚ)ˣ) : RatFunc ℚ) * ∑ i ∈ range (d + 1),
          ev (ratQ : RatFunc ℚ) (Q.coeff i) * ((ratQ : RatFunc ℚ) ^ j) ^ i := by
          rw [mul_sum]; exact sum_congr rfl fun i _ => by ring
      _ = 0 := by rw [h2, mul_zero]
  have hterm : ∀ i ∈ range d, ev (ratQ : RatFunc ℚ) (cyc d) *
      (ev (ratQ : RatFunc ℚ) (Q.coeff (i + 1)) * G.eval (qz ratQ (((i + 1 : ℕ) : ℤ) - 1))) ∈
        (ev (ratQ : RatFunc ℚ)).range := fun i hi => by
    obtain ⟨D, hD⟩ := geom_dvd_cyc i.succ_pos (Nat.succ_le_of_lt (mem_range.1 hi))
    have h3 := hG i
    rw [one_add_qz] at h3
    have h4 : ev (ratQ : RatFunc ℚ) (cyc d) *
        (ev (ratQ : RatFunc ℚ) (Q.coeff (i + 1)) * G.eval (qz ratQ (((i + 1 : ℕ) : ℤ) - 1))) =
        ev (ratQ : RatFunc ℚ) (D * Q.coeff (i + 1)) *
          (qz ratQ ((i : ℤ) + 1) * G.eval (qz ratQ (i : ℤ))) := by
      rw [hD, map_mul, map_mul, ev_geom, show ((i + 1 : ℕ) : ℤ) - 1 = i by push_cast; ring,
        show ((i.succ : ℕ) : ℤ) = i + 1 from Nat.cast_succ i]
      ring
    rw [h4]
    exact mul_mem ⟨_, rfl⟩ h3
  obtain ⟨P, hP⟩ := sum_mem hterm
  obtain ⟨N, hN⟩ := hQ0
  refine ⟨N, -((-1) ^ d * P), ?_⟩
  rw [sum_range_succ', hN, Nat.cast_zero, zero_sub] at hzero
  rw [← mul_sum] at hP
  have h5 : ((-1 : RatFunc ℚ) ^ d) * (-1) ^ d = 1 := by rw [← mul_pow]; simp
  simp only [map_mul, map_neg, map_pow, map_one, ev_X] at hzero ⊢
  rw [hP]
  linear_combination (-1) ^ d * ev (ratQ : RatFunc ℚ) (cyc d) * hzero -
    (ratQ : RatFunc ℚ) ^ N * ev (ratQ : RatFunc ℚ) (cyc d) * G.eval (qz ratQ (-1)) * h5

theorem not_cyclotomic_dvd_X {k : ℕ} (hk : 0 < k) : ¬ cyclotomic k ℤ ∣ X := fun h => by
  have h1 := (cyclotomic.irreducible hk).associated_of_dvd irreducible_X h
  have h2 : (cyclotomic k ℤ).coeff 0 = 0 := X_dvd_iff.1 h1.symm.dvd
  rcases Nat.lt_or_ge 1 k with h3 | h3
  · rw [cyclotomic_coeff_zero ℤ h3] at h2; exact one_ne_zero h2
  · obtain rfl : k = 1 := by omega
    simp at h2

/-- `X^N ∏_{2 ≤ j ≤ d} Φ_j` is not divisible by the square of a cyclotomic polynomial. -/
theorem not_sq_dvd {k : ℕ} (hk : 0 < k) (N d : ℕ) : ¬ cyclotomic k ℤ ^ 2 ∣ X ^ N * cyc d := by
  have hp : Prime (cyclotomic k ℤ) := (cyclotomic.irreducible hk).prime
  have hne : ∀ j, 0 < j → j ≠ k → ¬ cyclotomic k ℤ ∣ cyclotomic j ℤ := fun j hj hjk h =>
    hjk (cyclotomic_injective (R := ℤ) (eq_of_monic_of_associated (cyclotomic.monic k ℤ)
      (cyclotomic.monic j ℤ)
      ((cyclotomic.irreducible hk).associated_of_dvd (cyclotomic.irreducible hj) h))).symm
  have hrest : ¬ cyclotomic k ℤ ∣ X ^ N * ∏ j ∈ (Icc 2 d).erase k, cyclotomic j ℤ := fun h => by
    rcases hp.dvd_or_dvd h with h | h
    · exact not_cyclotomic_dvd_X hk (hp.dvd_of_dvd_pow h)
    · obtain ⟨j, hj, h⟩ := hp.exists_mem_finset_dvd h
      obtain ⟨h1, h2⟩ := mem_erase.1 hj
      exact hne j (by have := mem_Icc.1 h2; omega) h1 h
  intro h
  by_cases hkd : k ∈ Icc 2 d
  · rw [cyc, ← mul_prod_erase _ _ hkd, mul_left_comm, sq] at h
    exact hrest ((mul_dvd_mul_iff_left hp.ne_zero).1 h)
  · rw [erase_eq_of_notMem hkd] at hrest
    exact hrest (dvd_trans (dvd_pow_self _ two_ne_zero) h)

variable {n d : ℕ}

/-- **Chapoton, Proposition 5.1.** The `q`-Ehrhart polynomial `L` of an empty lattice polytope is
`(1 + q x) G`, and in lowest terms the denominator `B` of the special value `G(-1/q)` divides a
power of `q` times `∏_{2 ≤ k ≤ d} Φ_k`, for some `d`. So no square of a cyclotomic polynomial
divides it: the poles at roots of unity are simple. -/
theorem special_value {s : Fin n → Fin d → ℤ} (hs : IsVertexList s) (hn : 0 < n)
    {ℓ : (Fin d → ℤ) →+ ℤ} (hℓ : IsGeneric s ℓ) (hpos : ∀ i, 0 ≤ ℓ (s i)) {L : (RatFunc ℚ)[X]}
    (hL : ∀ t : ℕ, L.eval (qz ratQ t) = weight s ℓ ratQ t) (hempty : interiorPts s 1 = ∅) :
    ∃ G : (RatFunc ℚ)[X], L = (1 + C (ratQ : RatFunc ℚ) * X) * G ∧
      ∀ A B : ℤ[X], IsRelPrime B A →
        ev (ratQ : RatFunc ℚ) B * G.eval (-(ratQ : RatFunc ℚ)⁻¹) = ev (ratQ : RatFunc ℚ) A →
        (∃ N, B ∣ X ^ N * cyc (G.natDegree + 1)) ∧ ∀ k, 0 < k → ¬ cyclotomic k ℤ ^ 2 ∣ B := by
  have hq : (ratQ : RatFunc ℚ) * (ratQ : RatFunc ℚ)⁻¹ = 1 := mul_inv_cancel₀ ratQ.ne_zero
  have hneg : qz ratQ (-1) = -(ratQ : RatFunc ℚ)⁻¹ := by
    have h := one_add_qz (-1)
    rw [neg_add_cancel, qz_zero] at h
    linear_combination (ratQ : RatFunc ℚ)⁻¹ * h - qz ratQ (-1) * hq
  have h0 : L.eval (-(ratQ : RatFunc ℚ)⁻¹) = 0 := by
    have h := chapoton_reciprocity hs hn hℓ hpos hL (le_refl 1)
    rw [Nat.cast_one, hneg] at h
    rw [h, interiorWeight, Nat.cast_one, hempty]
    simp
  obtain ⟨H, hH⟩ := dvd_iff_isRoot.2 h0
  have hfac : (1 + C (ratQ : RatFunc ℚ) * X : (RatFunc ℚ)[X]) =
      C (ratQ : RatFunc ℚ) * (X - C (-(ratQ : RatFunc ℚ)⁻¹)) := by
    rw [mul_sub, ← C_mul, mul_neg, hq, C_neg, C_1]; ring
  refine ⟨C (ratQ : RatFunc ℚ)⁻¹ * H, ?_, fun A B hAB h => ?_⟩
  · rw [hfac, hH]
    have h1 : (C (ratQ : RatFunc ℚ) * C (ratQ : RatFunc ℚ)⁻¹ : (RatFunc ℚ)[X]) = 1 := by
      rw [← C_mul, hq, C_1]
    linear_combination (-(X - C (-(ratQ : RatFunc ℚ)⁻¹)) * H) * h1
  · obtain ⟨N, P, hP⟩ := clear_denominator (G := C (ratQ : RatFunc ℚ)⁻¹ * H) fun t => by
      have h2 := hL t
      rw [hH, eval_mul, eval_sub, eval_X, eval_C] at h2
      have h3 : (1 + (ratQ : RatFunc ℚ) * qz ratQ t) *
          (C (ratQ : RatFunc ℚ)⁻¹ * H).eval (qz ratQ t) = weight s ℓ ratQ t := by
        rw [← h2, eval_mul, eval_C]
        linear_combination (qz ratQ t * H.eval (qz ratQ t)) * hq
      rw [h3]
      exact QEhrhartSeries.weight_integral hn hpos ratQ t
    rw [hneg] at hP
    have h4 : B * P = X ^ N * cyc ((C (ratQ : RatFunc ℚ)⁻¹ * H).natDegree + 1) * A := by
      refine ev_ratQ_injective ?_
      rw [map_mul, map_mul, ← hP, ← h]; ring
    have h5 := hAB.dvd_of_dvd_mul_right ⟨P, h4.symm⟩
    exact ⟨⟨N, h5⟩, fun k hk h6 => not_sq_dvd hk N _ (h6.trans h5)⟩

end MathlibExt.EmptyPolytopeSpecialValue
