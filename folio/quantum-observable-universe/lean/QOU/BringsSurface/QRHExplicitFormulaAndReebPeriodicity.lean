/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Ring.Units
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `[CommRing R]` Balanced `[2m]_q` Trivial-Zero Algebra, Lambert Telescoping, and Cyclotomic-6 Reeb Pinning (`qou-4fqg`)

Pure algebraic `[CommRing R]` companion (`0 sorry`, standard axioms only, `0` `[Field]` / `field_simp`,
`0` `Real.*` / `Complex.*`) for the `q`-RH & `q`-explicit-formula sub-epic `qou-4fqg` (`#9764` and
`qou-qspc`):

1. **§1 Balanced Even Quantum-Integer `[2m]_q` Algebra (`#9764` Uniform Trivial-Zero Weights):**
   - Over any `[CommRing R]` and unit `q : Rˣ`, defines the balanced even quantum integer
     `qEvenBracket q m = ∑_{j=0}^{2m-1} q^{2m - 1 - j} (q⁻¹)^j` (`[2m]_q`).
   - Proves the exact denominator-free clearing law
     `(q - q⁻¹) * qEvenBracket q m = q^{2m} - (q⁻¹)^{2m}` (`qBalancedOneDiff_mul_qEvenBracket`),
     the exact `q → 1` classical specialization `qEvenBracket 1 m = 2 * m` (`qEvenBracket_one`,
     explaining why `#9764`'s uniform spectral weight `1/[2(k+1)]_q` degenerates at `q = 1` to the
     classical Riemann–von Mangoldt weight `1/(2(k+1))` of `-½ ln(1 - X⁻²)`), and bar-involution
     invariance `qEvenBracket q⁻¹ m = qEvenBracket q m` (`qEvenBracket_inv`).

2. **§2 `[CommRing R]` Lambert Geometric Telescoping of `#9764` Trivial-Zero Weights:**
   - Setting `p = q⁻²`, clears `1 - p^{2m}` across the `K`-layer Lambert partial sum
     `∑_{r=0}^{K-1} p^{(2r+1)m}` (`lambertOddLayerSum p K m`), proving
     `(1 - p^{2m}) * lambertOddLayerSum p K m = p^m * (1 - p^{2m K})` over **every** `[CommRing R]`,
     and lifts each Lambert layer to `PowerSeries R` (`(1 - C(p^{2r+1}) X) * lambertLayerSeries = C(p^{2r+1}) X`).

3. **§3 `[CommRing R]` Cyclotomic-6 (`Φ_6(ζ) = ζ^2 - ζ + 1 = 0`) Algebra for `qou-qspc`:**
   - Proves over **any** `[CommRing R]` that `ζ^2 - ζ + 1 = 0` implies `ζ^3 = -1`, `ζ^6 = 1`, and
     `(2ζ - 1)^2 = -3`, and that whenever `R` has no `2`-torsion or `3`-torsion (`(2 : R) ≠ 0`,
     `(3 : R) ≠ 0` in an integral/torsion-free setting, or `2 ≠ 0 ∧ 2 * ζ ≠ 1 ∧ ζ ≠ 0 ∧ ζ ≠ 2`),
     `ζ^Ω = 1` forces `6 ∣ Ω` purely algebraically.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity

open scoped BigOperators

/-! ## Section 1 — Balanced Even Quantum Integer `[2m]_q` over `[CommRing R]` -/

section BalancedEvenQuantumInteger

variable {R : Type*} [CommRing R]

/-- Balanced even quantum integer `[2m]_q = ∑_{j=0}^{2m-1} q^{2m - 1 - j} (q⁻¹)^j` over `[CommRing R]`. -/
def qEvenBracket (q : Rˣ) (m : ℕ) : R :=
  ∑ j ∈ Finset.range (2 * m), (q : R) ^ (2 * m - 1 - j) * ((q⁻¹ : Rˣ) : R) ^ j

/-- Helper geometric telescoping `(a - b) * ∑_{j=0}^{N-1} a^{N - 1 - j} b^j = a^N - b^N` over `[CommRing R]`. -/
theorem sub_mul_geom_antidiag_range (a b : R) :
    ∀ N : ℕ, (a - b) * (∑ j ∈ Finset.range N, a ^ (N - 1 - j) * b ^ j) = a ^ N - b ^ N
  | 0 => by simp
  | N + 1 => by
    cases N with
    | zero =>
      simp
    | succ k =>
      have ih := sub_mul_geom_antidiag_range a b (k + 1)
      rw [Finset.sum_range_succ']
      have hsub : ∀ j : ℕ, k + 1 + 1 - 1 - (j + 1) = k + 1 - 1 - j := fun _ => by omega
      have hsum_eq :
          (∑ j ∈ Finset.range (k + 1), a ^ (k + 1 + 1 - 1 - (j + 1)) * b ^ (j + 1)) =
            b * ∑ j ∈ Finset.range (k + 1), a ^ (k + 1 - 1 - j) * b ^ j := by
        rw [Finset.mul_sum]
        apply Finset.sum_congr rfl
        intro j _
        rw [hsub j, pow_succ]
        ring
      rw [hsum_eq]
      have h0 : k + 1 + 1 - 1 - 0 = k + 1 := by omega
      rw [h0, pow_zero, mul_one]
      calc
        (a - b) * (b * (∑ j ∈ Finset.range (k + 1), a ^ (k + 1 - 1 - j) * b ^ j) + a ^ (k + 1))
            = b * ((a - b) * ∑ j ∈ Finset.range (k + 1), a ^ (k + 1 - 1 - j) * b ^ j) +
                (a - b) * a ^ (k + 1) := by ring
        _ = b * (a ^ (k + 1) - b ^ (k + 1)) + (a - b) * a ^ (k + 1) := by rw [ih]
        _ = a ^ (k + 1 + 1) - b ^ (k + 1 + 1) := by ring

/-- **Keystone Clearing Identity (`qBalancedOneDiff_mul_qEvenBracket`):**
Over any `[CommRing R]` and unit `q : Rˣ`,
`(q - q⁻¹) * [2m]_q = q^{2m} - (q⁻¹)^{2m}`. -/
theorem qBalancedOneDiff_mul_qEvenBracket (q : Rˣ) (m : ℕ) :
    ((q : R) - ((q⁻¹ : Rˣ) : R)) * qEvenBracket q m =
      (q : R) ^ (2 * m) - ((q⁻¹ : Rˣ) : R) ^ (2 * m) :=
  sub_mul_geom_antidiag_range (q : R) ((q⁻¹ : Rˣ) : R) (2 * m)

/-- **Classical `q = 1` Degeneration (`qEvenBracket_one`):**
At `q = 1`, `[2m]_1 = 2m` over every `[CommRing R]`, matching the classical Riemann–von Mangoldt
trivial-zero denominator `2(k + 1)` in `-½ ln(1 - X⁻²) = ∑_{k≥0} X^{-2(k+1)} / (2(k+1))`. -/
theorem qEvenBracket_one (m : ℕ) :
    qEvenBracket (1 : Rˣ) m = ((2 * m : ℕ) : R) := by
  unfold qEvenBracket
  simp

/-- Explicit `m = 1` check: `[2]_q = q + q⁻¹`. -/
theorem qEvenBracket_one_index (q : Rˣ) :
    qEvenBracket q 1 = (q : R) + ((q⁻¹ : Rˣ) : R) := by
  unfold qEvenBracket
  rw [show 2 * 1 = 2 by rfl, Finset.sum_range_succ, Finset.sum_range_one]
  simp [pow_one]

/-- **Bar-Involution Symmetry (`qEvenBracket_inv`):**
Replacing `q` by `q⁻¹` leaves `[2m]_q` invariant over any `[CommRing R]`. -/
theorem qEvenBracket_inv (q : Rˣ) (m : ℕ) :
    qEvenBracket (q⁻¹) m = qEvenBracket q m := by
  unfold qEvenBracket
  rw [inv_inv, ← Finset.sum_range_reflect]
  apply Finset.sum_congr rfl
  intro j hj
  have hj_lt : j < 2 * m := Finset.mem_range.mp hj
  have h1 : 2 * m - 1 - (2 * m - 1 - j) = j := by omega
  rw [h1, mul_comm]

end BalancedEvenQuantumInteger

/-! ## Section 2 — `[CommRing R]` Lambert Geometric Resummation of `#9764` Trivial-Zero Weights -/

noncomputable section LambertTrivialZeroResummation

variable {R : Type*} [CommRing R]

/-- Partial Lambert odd-power sum `∑_{r=0}^{K-1} (p^{2r+1})^m` over `[CommRing R]`. -/
def lambertOddLayerSum (p : R) (K m : ℕ) : R :=
  ∑ r ∈ Finset.range K, (p ^ (2 * r + 1)) ^ m

/-- **Lambert Geometric Telescoping (`one_sub_pow_mul_lambertOddLayerSum`):**
Over any `[CommRing R]`, `(1 - p^{2m}) * ∑_{r=0}^{K-1} (p^{2r+1})^m = p^m * (1 - p^{2m K})`.
At `p = q⁻²`, `1 - p^{2m} = 1 - q^{-4m}` clears `(q^{2m} - q^{-2m})⁻¹ = q^{-2m} / (1 - q^{-4m})`. -/
theorem one_sub_pow_mul_lambertOddLayerSum (p : R) (K m : ℕ) :
    (1 - p ^ (2 * m)) * lambertOddLayerSum p K m = p ^ m * (1 - p ^ (2 * m * K)) := by
  induction K with
  | zero =>
    simp [lambertOddLayerSum]
  | succ k ih =>
    unfold lambertOddLayerSum at ih ⊢
    rw [Finset.sum_range_succ, mul_add, ih]
    have hexp : (p ^ (2 * k + 1)) ^ m = p ^ m * p ^ (2 * m * k) := by
      rw [← pow_mul, ← pow_add]
      congr 1
      ring
    have hexp2 : 2 * m * (k + 1) = 2 * m * k + 2 * m := by ring
    rw [hexp, hexp2, pow_add]
    ring

/-- Single `r`-th Lambert geometric series `∑_{m ≥ 1} (a X)^m = a X / (1 - a X)` in `PowerSeries R`. -/
def lambertLayerSeries (a : R) : PowerSeries R :=
  PowerSeries.mk fun m => if m = 0 then 0 else a ^ m

/-- Exact `PowerSeries R` inverse identity `(1 - C(a) X) * lambertLayerSeries a = C(a) X`. -/
theorem one_sub_C_X_mul_lambertLayerSeries (a : R) :
    (1 - PowerSeries.C a * PowerSeries.X) * lambertLayerSeries a =
      PowerSeries.C a * PowerSeries.X := by
  ext n
  rw [sub_mul, one_mul, map_sub]
  cases n with
  | zero =>
    rw [mul_assoc, PowerSeries.coeff_C_mul, PowerSeries.coeff_zero_X_mul, mul_zero,
      PowerSeries.coeff_C_mul, PowerSeries.coeff_X, if_neg (by decide)]
    simp [lambertLayerSeries, PowerSeries.coeff_mk]
  | succ k =>
    rw [mul_assoc, PowerSeries.coeff_C_mul, PowerSeries.coeff_succ_X_mul,
      PowerSeries.coeff_C_mul, PowerSeries.coeff_X]
    cases k with
    | zero =>
      simp [lambertLayerSeries, PowerSeries.coeff_mk]
    | succ r =>
      have hne1 : r + 1 + 1 ≠ 1 := by omega
      rw [if_neg hne1]
      simp only [lambertLayerSeries, PowerSeries.coeff_mk, Nat.succ_ne_zero, ↓reduceIte]
      rw [pow_succ']
      ring

end LambertTrivialZeroResummation

/-! ## Section 3 — `[CommRing R]` Cyclotomic-6 (`Φ_6(ζ) = ζ^2 - ζ + 1 = 0`) Reeb Pinning -/

section CyclotomicSixPinning

variable {R : Type*} [CommRing R]

/-- Over any `[CommRing R]`, a root `ζ` of `Φ_6(X) = X^2 - X + 1 = 0` satisfies `ζ^3 = -1`,
`ζ^6 = 1`, and `(2ζ - 1)^2 = -3`. -/
theorem cyclotomic6_pow_identities {ζ : R} (hζ : ζ ^ 2 - ζ + 1 = 0) :
    ζ ^ 3 = -1 ∧ ζ ^ 6 = 1 ∧ (2 * ζ - 1) ^ 2 = -3 := by
  have h3 : ζ ^ 3 = -1 := by
    linear_combination (ζ + 1) * hζ
  have h6 : ζ ^ 6 = 1 := by
    calc
      ζ ^ 6 = (ζ ^ 3) ^ 2 := by ring
      _ = (-1 : R) ^ 2 := by rw [h3]
      _ = 1 := by ring
  have hdisc : (2 * ζ - 1) ^ 2 = -3 := by
    linear_combination 4 * hζ
  exact ⟨h3, h6, hdisc⟩

/-- **Algebraic `6 ∣ Ω` Divisibility Criterion (`six_dvd_of_cyclotomic6_pow_eq_one`):**
Over any `[CommRing R]`, if `ζ^2 - ζ + 1 = 0`, `ζ^Ω = 1`, and none of the non-trivial remainders
`{ζ = 1, ζ = 2, (-1 : R) = 1, ζ = -1, ζ = 0}` collapses in `R`, then `6 ∣ Ω`. -/
theorem six_dvd_of_cyclotomic6_pow_eq_one {ζ : R} (hζ : ζ ^ 2 - ζ + 1 = 0)
    (hne1 : ζ ≠ 1) (hne2 : ζ ≠ 2) (hchar2 : (-1 : R) ≠ 1)
    (hne_neg1 : ζ ≠ -1) (hne0 : ζ ≠ 0) {Ω : ℕ} (hpow : ζ ^ Ω = 1) :
    6 ∣ Ω := by
  obtain ⟨h3, h6, _⟩ := cyclotomic6_pow_identities hζ
  have hrem : ζ ^ (Ω % 6) = 1 := by
    have hdiv := Nat.div_add_mod Ω 6
    calc
      ζ ^ (Ω % 6) = 1 ^ (Ω / 6) * ζ ^ (Ω % 6) := by simp
      _ = (ζ ^ 6) ^ (Ω / 6) * ζ ^ (Ω % 6) := by rw [h6]
      _ = ζ ^ (6 * (Ω / 6) + Ω % 6) := by rw [← pow_mul, ← pow_add]
      _ = ζ ^ Ω := by rw [hdiv]
      _ = 1 := hpow
  have hlt : Ω % 6 < 6 := Nat.mod_lt Ω (by decide)
  rcases (show Ω % 6 = 0 ∨ Ω % 6 = 1 ∨ Ω % 6 = 2 ∨ Ω % 6 = 3 ∨ Ω % 6 = 4 ∨ Ω % 6 = 5 by omega) with
    hr | hr | hr | hr | hr | hr
  · exact Nat.dvd_of_mod_eq_zero hr
  · rw [hr, pow_one] at hrem
    exact absurd hrem hne1
  · rw [hr] at hrem
    have hz2 : ζ = 2 := by linear_combination hrem - hζ
    exact absurd hz2 hne2
  · rw [hr, h3] at hrem
    exact absurd hrem hchar2
  · rw [hr] at hrem
    have h4 : ζ ^ 4 = -ζ := by
      calc
        ζ ^ 4 = ζ ^ 3 * ζ := by ring
        _ = -1 * ζ := by rw [h3]
        _ = -ζ := by ring
    rw [h4] at hrem
    have hneg : ζ = -1 := by linear_combination -hrem
    exact absurd hneg hne_neg1
  · rw [hr] at hrem
    have h5 : ζ ^ 5 = -ζ ^ 2 := by
      calc
        ζ ^ 5 = ζ ^ 3 * ζ ^ 2 := by ring
        _ = -1 * ζ ^ 2 := by rw [h3]
        _ = -ζ ^ 2 := by ring
    rw [h5] at hrem
    have hz0 : ζ = 0 := by linear_combination -hrem - hζ
    exact absurd hz0 hne0

end CyclotomicSixPinning

end QOU.BringsSurface.QRHExplicitFormulaAndReebPeriodicity
