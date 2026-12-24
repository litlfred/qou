import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Core.WeightedBorelCoeff — Borel division by a unit weight, over a commutative ring

Algebraic part of `QOU.Transcendental.HeckeTemperleyLieb.QBorelResummation` (per-theorem
transcendental strangler, owner 2026-12-04). The q-Borel transform divides the `n`-th
coefficient by the q-factorial `[n]_q!`; the classical one by `n!`. Every finite statement
about that division holds for any weight sequence `w` whose terms are units, over any
commutative ring `R` (ordered for the estimates). Division is `Ring.inverse`, which is the
field inverse over a field (`Ring.inverse_eq_inv`):

* `coeff w a n = aₙ · wₙ⁻¹`, `partialSum w a N z = Σ_{n≤N} (aₙ wₙ⁻¹) zⁿ`;
* `coeff_self`: dividing `w` by itself gives `1` ("Borel tames its own weight");
  `partialSum_self`: the transform of `Σ wₙ zⁿ` is the geometric partial sum;
* linearity: `coeff_add`, `coeff_smul`, `partialSum_add`;
* change of weight `coeff_eq_mul_ratio`: `aₙ wₙ⁻¹ = (aₙ vₙ⁻¹)(vₙ wₙ⁻¹)`; with `v = n!`,
  `w = [n]_q!` this is the q → classical bridge;
* a Gevrey-type bound `Gevrey w a C A : |aₙ| ≤ C Aⁿ wₙ` gives the geometric bounds
  `abs_coeff_le`, `abs_coeff_mul_pow_le` (`|coeff · zⁿ| ≤ C (A|z|)ⁿ`) for positive unit
  weights, and `gevrey_self`: `w` itself is Gevrey with `C = A = 1`.

Summing the geometric majorant (`Summable`) is the one archimedean step and stays in the
Transcendental file.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core.WeightedBorelCoeff

open Finset

variable {R : Type*} [CommRing R]

/-- The weighted Borel coefficient `aₙ · wₙ⁻¹`. -/
noncomputable def coeff (w a : ℕ → R) (n : ℕ) : R := a n * Ring.inverse (w n)

/-- The partial weighted Borel transform `Σ_{n≤N} (aₙ wₙ⁻¹) zⁿ`. -/
noncomputable def partialSum (w a : ℕ → R) (N : ℕ) (z : R) : R :=
  ∑ n ∈ range (N + 1), coeff w a n * z ^ n

/-- Dividing the weight by itself gives `1`. -/
theorem coeff_self {w : ℕ → R} {n : ℕ} (hw : IsUnit (w n)) : coeff w w n = 1 :=
  Ring.mul_inverse_cancel _ hw

/-- The transform of `Σ wₙ zⁿ` is the geometric partial sum. -/
theorem partialSum_self {w : ℕ → R} (hw : ∀ n, IsUnit (w n)) (N : ℕ) (z : R) :
    partialSum w w N z = ∑ n ∈ range (N + 1), z ^ n := by
  unfold partialSum
  exact sum_congr rfl fun n _ => by rw [coeff_self (hw n), one_mul]

theorem coeff_add (w a b : ℕ → R) (n : ℕ) :
    coeff w (fun k => a k + b k) n = coeff w a n + coeff w b n := by
  unfold coeff; ring

theorem coeff_smul (w : ℕ → R) (c : R) (a : ℕ → R) (n : ℕ) :
    coeff w (fun k => c * a k) n = c * coeff w a n := by
  unfold coeff; ring

theorem partialSum_add (w a b : ℕ → R) (N : ℕ) (z : R) :
    partialSum w (fun k => a k + b k) N z = partialSum w a N z + partialSum w b N z := by
  unfold partialSum
  rw [← sum_add_distrib]
  exact sum_congr rfl fun n _ => by rw [coeff_add, add_mul]

/-- **Change of weight.** `aₙ wₙ⁻¹ = (aₙ vₙ⁻¹)·(vₙ wₙ⁻¹)` for a unit `vₙ`. -/
theorem coeff_eq_mul_ratio (v w a : ℕ → R) (n : ℕ) (hv : IsUnit (v n)) :
    coeff w a n = (a n * Ring.inverse (v n)) * (v n * Ring.inverse (w n)) := by
  have h := Ring.inverse_mul_cancel _ hv
  unfold coeff
  linear_combination (-(a n * Ring.inverse (w n))) * h

section Ordered

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- Gevrey-type bound relative to the weight: `|aₙ| ≤ C·Aⁿ·wₙ`. -/
def Gevrey (w a : ℕ → R) (C A : R) : Prop :=
  ∀ n, |a n| ≤ C * A ^ n * w n

/-- The inverse of a positive unit is positive. -/
theorem inverse_pos {x : R} (hx : 0 < x) (hu : IsUnit x) : 0 < Ring.inverse x := by
  have h1 : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hu
  by_contra hle
  have : x * Ring.inverse x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx.le (not_lt.mp hle)
  rw [h1] at this
  exact absurd this (not_le.mpr one_pos)

/-- **Division by the weight turns a Gevrey bound into a geometric one.** -/
theorem abs_coeff_le {w a : ℕ → R} {C A : R} (hw : ∀ n, 0 < w n) (hu : ∀ n, IsUnit (w n))
    (h : Gevrey w a C A) (n : ℕ) : |coeff w a n| ≤ C * A ^ n := by
  have hi := inverse_pos (hw n) (hu n)
  have h1 : w n * Ring.inverse (w n) = 1 := Ring.mul_inverse_cancel _ (hu n)
  unfold coeff
  rw [abs_mul, abs_of_pos hi]
  calc |a n| * Ring.inverse (w n) ≤ C * A ^ n * w n * Ring.inverse (w n) :=
        mul_le_mul_of_nonneg_right (h n) hi.le
    _ = C * A ^ n := by rw [mul_assoc, h1, mul_one]

/-- Term-wise geometric domination: `|coeff · zⁿ| ≤ C·(A|z|)ⁿ`. -/
theorem abs_coeff_mul_pow_le {w a : ℕ → R} {C A : R} (hw : ∀ n, 0 < w n)
    (hu : ∀ n, IsUnit (w n)) (h : Gevrey w a C A) (z : R) (n : ℕ) :
    |coeff w a n * z ^ n| ≤ C * (A * |z|) ^ n := by
  calc |coeff w a n * z ^ n| = |coeff w a n| * |z| ^ n := by rw [abs_mul, abs_pow]
    _ ≤ C * A ^ n * |z| ^ n :=
        mul_le_mul_of_nonneg_right (abs_coeff_le hw hu h n) (pow_nonneg (abs_nonneg z) n)
    _ = C * (A * |z|) ^ n := by rw [mul_pow]; ring

/-- The weight itself is Gevrey with `C = A = 1`. -/
theorem gevrey_self {w : ℕ → R} (hw : ∀ n, 0 < w n) : Gevrey w w 1 1 := by
  intro n
  simp [abs_of_pos (hw n)]

end Ordered

end QOU.Core.WeightedBorelCoeff
