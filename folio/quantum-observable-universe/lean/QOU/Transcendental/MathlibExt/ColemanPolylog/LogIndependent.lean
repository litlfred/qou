/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.MathlibExt.ColemanPolylog.ExistsLogNeZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.IsLogBranchOfPowEqOne
import QOU.Transcendental.MathlibExt.ColemanPolylog.LaurentEqZero
import QOU.Transcendental.MathlibExt.ColemanPolylog.NormNatCastPLtOne
import QOU.Transcendental.MathlibExt.ColemanPolylog.OneAddNeZero

/-!
# The logarithm is independent over Laurent series

Archimedean step: T3 `log_independent`

The logarithm takes the same value at `ζ x` for every root of unity `ζ`, so the coefficients of a
fixed degree give a polynomial that vanishes at `log x` for every `x`. The points `x = p (1 + y)^k`
give infinitely many zeros `log p + k log (1 + y)`.

-- Ref: [besser-dejeu2008] library/s0025-5718-07-02027-3, §2
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace MathlibExt.ColemanPolylog

open Finset Filter Topology

variable {p : ℕ} [hp : Fact p.Prime] {K : Type*} [NontriviallyNormedField K] [NormedAlgebra ℚ_[p] K]
  [IsUltrametricDist K] [CompleteSpace K] {log : K → K}

variable (p) in
include hp in
/-- If a polynomial in `log x` with Laurent series as coefficients vanishes on the punctured disc,
all the coefficients of the Laurent series vanish. -/
theorem log_independent (hl : IsLogBranch log)
    (hζ : ∀ N : ℕ, 0 < N → ∃ ζ : K, IsPrimitiveRoot ζ N) {d : ℕ} {c : ℕ → ℤ → K} {v : ℕ → K → K}
    (hv : ∀ i x, x ≠ 0 → ‖x‖ < 1 → HasSum (fun m : ℤ => c i m * x ^ m) (v i x))
    (h : ∀ x, x ≠ 0 → ‖x‖ < 1 → ∑ i ∈ range d, v i x * log x ^ i = 0)
    {i : ℕ} (hi : i < d) (m : ℤ) : c i m = 0 := by
  haveI := charZero_of_padic p K
  have h1 (x : K) (h0 : x ≠ 0) (hx : ‖x‖ < 1) : ∑ i ∈ range d, c i m * log x ^ i = 0 := by
    refine laurent_eq_zero hζ (c := fun m => ∑ i ∈ range d, c i m * log x ^ i) h0 ?_ m
    intro ζ N hN hζN
    have hζ0 : ζ ≠ 0 := by rintro rfl; simp [hN.ne'] at hζN
    have hn : ‖ζ‖ = 1 := by
      refine (pow_eq_one_iff_of_nonneg (norm_nonneg ζ) hN.ne').1 ?_
      rw [← norm_pow, hζN, norm_one]
    have h2 : ζ * x ≠ 0 := mul_ne_zero hζ0 h0
    have h3 : ‖ζ * x‖ < 1 := by rwa [norm_mul, hn, one_mul]
    have h4 : log (ζ * x) = log x := by
      rw [hl.mul _ _ hζ0 h0, hl.of_pow_eq_one p hN.ne' hζN, zero_add]
    have h5 := h _ h2 h3
    rw [h4] at h5
    rw [← h5]
    convert hasSum_sum (s := range d) fun i _ => (hv i _ h2 h3).mul_right (log x ^ i) using 1
    funext k
    rw [sum_mul]
    exact sum_congr rfl fun i _ => by ring
  obtain ⟨y, hy, hy0⟩ := exists_log_ne_zero p hl
  have hy1 := one_add_ne_zero hy
  have hyn : ‖1 + y‖ = 1 := norm_eq_one_of_near (w := (1 : K)) (by simpa using hy) (by simp)
  have hpK : (p : K) ≠ 0 := natCast_p_ne_zero
  set P : Polynomial K := ∑ i ∈ range d, Polynomial.C (c i m) * Polynomial.X ^ i with hP
  have hroot (k : ℕ) : P.IsRoot (log p + k * log (1 + y)) := by
    have h2 := h1 (p * (1 + y) ^ k) (mul_ne_zero hpK (pow_ne_zero k hy1))
      (by rw [norm_mul, norm_pow, hyn, one_pow, mul_one]; exact norm_natCast_p_lt_one)
    rw [hl.mul _ _ hpK (pow_ne_zero k hy1), hl.pow hy1] at h2
    simpa [hP, Polynomial.IsRoot, Polynomial.eval_finset_sum] using h2
  have hP0 : P = 0 := by
    refine Polynomial.eq_zero_of_infinite_isRoot P ?_
    refine (Set.infinite_range_of_injective (f := fun k : ℕ => log p + k * log (1 + y)) ?_).mono ?_
    · intro a b hab
      have : (a : K) = b := mul_right_cancel₀ hy0 (add_left_cancel hab)
      exact_mod_cast this
    · rintro _ ⟨k, rfl⟩; exact hroot k
  have h6 := congrArg (fun Q => Polynomial.coeff Q i) hP0
  simpa [hP, Polynomial.finset_sum_coeff, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow, hi]
    using h6

end MathlibExt.ColemanPolylog
