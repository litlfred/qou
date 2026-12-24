import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# `QOU.QBeta.DEigenphaseConventionDAlgebraic` — Division-Free `[CommRing R]` Convention-`D` Phase Algebra

Stage-`T2` (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`,
zero `field_simp`, zero `ℝ`/`ℂ`, zero `Matrix`) algebraic core extracted from
`QOU.Transcendental.Nuclear.DEigenphaseRealOrImaginary` (`qou-dk7p` / `qou-tnz0`).

Given `q, q_inv : R` with `q * q_inv = 1`:
* `(q² + 1)(z_D - 1)` is represented by `zDSubOneCleared q := q ^ 3 - q ^ 2 - 1`;
* `2 (q² + 1) α_D(q)` is represented by `alphaDCleared q q_inv := (q ^ 3 - q ^ 2 - 1) * (q - q_inv)`;
* `4 (q² + 1) β_D(q)` is represented by
  `betaDCleared q q_inv := 2 * alphaDCleared q q_inv - (q ^ 2 + 1) * (q - q_inv) ^ 2`.

Proves over arbitrary `[CommRing R]` (and strict ordered `[CommRing R]` for sign):
1. `(q² + 1) z_D = q³` implies `(q² + 1)(z_D - 1) = q³ - q² - 1`;
2. On the substrate window `1 < q` (`q_inv < q`) and `q³ < q² + 1`, `alphaDCleared q q_inv < 0`;
3. When `q - q_inv` is non-zero-divisor (e.g. `q_inv < q` in a strict ordered ring),
   `alphaDCleared q q_inv = 0 ↔ q³ = q² + 1`;
4. Cleared bar defect: `q ^ 2 * alphaDCleared q_inv q + alphaDCleared q q_inv =
   (q ^ 2 + 1) * (q - q_inv) ^ 2` (since `(q⁻¹)² + 1 = q⁻² (q² + 1)`);
5. Exact bar-oddness of `β_D`: `q ^ 2 * betaDCleared q_inv q + betaDCleared q q_inv = 0`.
-/

namespace QOU.QBeta.DEigenphase

section CommRingCore

variable {R : Type*} [CommRing R]

/-- Denominator-cleared `(q² + 1)(z_D(q) - 1) = q³ - q² - 1`. -/
def zDSubOneCleared (q : R) : R :=
  q ^ 3 - q ^ 2 - 1

/-- Denominator-cleared `2 (q² + 1) α_D(q) = (q³ - q² - 1)(q - q⁻¹)`. -/
def alphaDCleared (q q_inv : R) : R :=
  zDSubOneCleared q * (q - q_inv)

/-- Denominator-cleared `4 (q² + 1) β_D(q) = 2 (2(q² + 1) α_D(q)) - (q² + 1)(q - q⁻¹)²`. -/
def betaDCleared (q q_inv : R) : R :=
  2 * alphaDCleared q q_inv - (q ^ 2 + 1) * (q - q_inv) ^ 2

/-- Whenever `(q² + 1) * z_D = q³`, `(q² + 1) * (z_D - 1) = q³ - q² - 1`. -/
theorem zD_sub_one_cleared (q z_D : R) (hz : (q ^ 2 + 1) * z_D = q ^ 3) :
    (q ^ 2 + 1) * (z_D - 1) = zDSubOneCleared q := by
  unfold zDSubOneCleared
  linear_combination hz

/-- Cleared Markov difference identity `q³ * (q⁻¹)³ - 1 = 0` and bar-sum identity:
`q ^ 2 * alphaDCleared q_inv q + alphaDCleared q q_inv = (q ^ 2 + 1) * (q - q_inv) ^ 2`
whenever `q * q_inv = 1`. -/
theorem alphaD_bar_sum_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    q ^ 2 * alphaDCleared q_inv q + alphaDCleared q q_inv =
      (q ^ 2 + 1) * (q - q_inv) ^ 2 := by
  unfold alphaDCleared zDSubOneCleared
  linear_combination
    (q ^ 2 * (-q_inv ^ 2 + q_inv + 1) +
      q * (q_inv ^ 3 - q_inv ^ 2 - 2 * q_inv + 1) +
      q_inv ^ 2 - q_inv) * hq

/-- Cleared bar-oddness of `β_D`:
`q ^ 2 * betaDCleared q_inv q + betaDCleared q q_inv = 0` whenever `q * q_inv = 1`. -/
theorem betaD_bar_odd_cleared (q q_inv : R) (hq : q * q_inv = 1) :
    q ^ 2 * betaDCleared q_inv q + betaDCleared q q_inv = 0 := by
  unfold betaDCleared alphaDCleared zDSubOneCleared
  linear_combination
    (-q ^ 3 * q_inv + q ^ 2 * (2 * q_inv + 1) +
      q * (q_inv ^ 3 - 2 * q_inv ^ 2 - 2 * q_inv + 2) +
      q_inv ^ 2 - 2 * q_inv) * hq

end CommRingCore

section OrderedCore

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- On the substrate window (`q_inv < q` and `q³ < q² + 1`), `alphaDCleared q q_inv < 0`. -/
theorem alphaD_neg_cleared {q q_inv : R} (h_ord : q_inv < q) (h_win : q ^ 3 < q ^ 2 + 1) :
    alphaDCleared q q_inv < 0 := by
  unfold alphaDCleared zDSubOneCleared
  have hz : q ^ 3 - q ^ 2 - 1 < 0 := by linarith
  have hh : 0 < q - q_inv := by linarith
  exact mul_neg_of_neg_of_pos hz hh

/-- For `q_inv < q` in any strict linearly ordered commutative ring,
`alphaDCleared q q_inv = 0 ↔ q ^ 3 = q ^ 2 + 1`. -/
theorem alphaD_eq_zero_iff_cleared {q q_inv : R} (h_ord : q_inv < q) :
    alphaDCleared q q_inv = 0 ↔ q ^ 3 = q ^ 2 + 1 := by
  unfold alphaDCleared zDSubOneCleared
  have hh_pos : 0 < q - q_inv := by linarith
  constructor
  · intro h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hneg : (q ^ 3 - q ^ 2 - 1) * (q - q_inv) < 0 :=
        mul_neg_of_neg_of_pos (by linarith) hh_pos
      linarith
    · have hpos : 0 < (q ^ 3 - q ^ 2 - 1) * (q - q_inv) :=
        mul_pos (by linarith) hh_pos
      linarith
  · intro h
    have hz : q ^ 3 - q ^ 2 - 1 = 0 := by linarith
    rw [hz, zero_mul]

end OrderedCore

end QOU.QBeta.DEigenphase
