import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.AlgebraMap
import Mathlib.Algebra.Group.ForwardDiff
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel

/-!
# `QOU.Nuclear.LevelFillingAnySpectrum` — symmetry and odd-even terms of filled levels

Beans `qou-o16c`, `qou-r6r0`.  `PauliLadderSymmetry` treats equally spaced levels.  Here the levels
`e 0, e 1, …` are arbitrary, each holding two nucleons of one species.

* `sym_eq_sum`: moving `k` nucleons from one species to the other costs
  `Σ_{j<k} (e((n+j)/2) − e((n−1−j)/2))`.
* `sym_nonneg`: for non-decreasing levels this is never negative, so the sign of the symmetry
  energy needs no density, no spacing and no equal steps.
* `filter_even`, `filter_odd`: the three-point difference is the level step at an even centre and
  `0` at an odd centre, for every spectrum.
* `no_parity_of_poly`: an energy that is a polynomial of degree `< m` in `Z` along an isobar has no
  odd-even term `p (−1)^Z`: `2^m p = 0`.  This applies to cell counts averaged over all
  placements of the protons: for cells with at most four corners the average is a combination of
  products `C(Z, j) C(A − Z, k − j)`, `k ≤ 4`, so `m = 5` (that step is by inspection, not in Lean).
  It says nothing about counts at one fixed placement.

No measured value and no energy scale.
-/

namespace QOU.Nuclear.LevelFilling

open Finset

section Filling

variable {R : Type*} [CommRing R]

/-- Energy of `n` nucleons of one species in twofold levels `e`. -/
def fill (e : ℕ → R) (n : ℕ) : R := ∑ j ∈ range n, e (j / 2)

theorem fill_succ (e : ℕ → R) (n : ℕ) : fill e (n + 1) = fill e n + e (n / 2) :=
  sum_range_succ _ _

/-- Cost of moving `k` nucleons from one species to the other, starting from `n` each. -/
theorem sym_eq_sum (e : ℕ → R) (n k : ℕ) (hk : k ≤ n) :
    fill e (n + k) + fill e (n - k) - 2 * fill e n
      = ∑ j ∈ range k, (e ((n + j) / 2) - e ((n - 1 - j) / 2)) := by
  induction k with
  | zero => simp; ring
  | succ k ih =>
    have h1 : fill e (n - k) = fill e (n - (k + 1)) + e ((n - 1 - k) / 2) := by
      rw [show n - k = (n - (k + 1)) + 1 by omega, fill_succ,
        show n - (k + 1) = n - 1 - k by omega]
    rw [sum_range_succ, ← ih (by omega), ← add_assoc, fill_succ, h1]
    ring

/-- Three-point difference at an even centre: the step between two levels. -/
theorem filter_even (e : ℕ → R) (m : ℕ) :
    fill e (2 * m + 1) - 2 * fill e (2 * m + 2) + fill e (2 * m + 3) = e (m + 1) - e m := by
  rw [fill_succ e (2 * m + 2), fill_succ e (2 * m + 1),
    show (2 * m + 2) / 2 = m + 1 by omega, show (2 * m + 1) / 2 = m by omega]
  ring

/-- Three-point difference at an odd centre: zero for every spectrum. -/
theorem filter_odd (e : ℕ → R) (m : ℕ) :
    fill e (2 * m) - 2 * fill e (2 * m + 1) + fill e (2 * m + 2) = 0 := by
  rw [fill_succ e (2 * m + 1), fill_succ e (2 * m), show (2 * m + 1) / 2 = m by omega,
    show 2 * m / 2 = m by omega]
  ring

/-- The symmetry cost is never negative when the levels do not decrease. -/
theorem sym_nonneg [LinearOrder R] [IsStrictOrderedRing R] (e : ℕ → R) (he : Monotone e)
    (n k : ℕ) (hk : k ≤ n) : 0 ≤ fill e (n + k) + fill e (n - k) - 2 * fill e n := by
  rw [sym_eq_sum e n k hk]
  exact sum_nonneg fun j _ => sub_nonneg.mpr (he (by omega))

end Filling

section Parity

variable {R : Type*} [CommRing R]

/-- Forward difference in the proton number. -/
def diff (f : ℕ → R) (Z : ℕ) : R := f (Z + 1) - f Z

theorem diff_iter_parity (p : R) (m : ℕ) :
    diff^[m] (fun Z => p * (-1) ^ Z) = fun Z => (-2) ^ m * (p * (-1) ^ Z) := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Function.iterate_succ_apply', ih]
    funext Z; simp only [diff]; ring

theorem diff_iter_sub (f g : ℕ → R) (m : ℕ) :
    diff^[m] (fun Z => f Z - g Z) = fun Z => diff^[m] f Z - diff^[m] g Z := by
  induction m generalizing f g with
  | zero => rfl
  | succ m ih =>
    simp only [Function.iterate_succ_apply]
    rw [← ih]; congr 1; funext Z; simp only [diff]; ring

/-- If the `m`-th differences of two smooth parts vanish, they cannot differ by a parity term. -/
theorem no_parity (f g : ℕ → R) (p : R) (m : ℕ) (hf : diff^[m] f = 0) (hg : diff^[m] g = 0)
    (h : ∀ Z, f Z - g Z = p * (-1) ^ Z) : 2 ^ m * p = 0 := by
  have h1 := congrFun (diff_iter_sub f g m) 0
  rw [show (fun Z => f Z - g Z) = fun Z => p * (-1) ^ Z from funext h, diff_iter_parity, hf, hg]
    at h1
  simp only [Pi.zero_apply, sub_zero, pow_zero, mul_one] at h1
  calc 2 ^ m * p = (-1) ^ m * ((-2) ^ m * p) := by rw [← mul_assoc, ← mul_pow]; norm_num
    _ = 0 := by rw [h1, mul_zero]

open Polynomial in
theorem diff_iter_poly (P : R[X]) (m : ℕ) (hm : P.natDegree < m) :
    diff^[m] (fun Z => P.eval (Z : R)) = 0 := by
  have h := Polynomial.fwdDiff_iter_eq_zero_of_degree_lt hm
  have e : ∀ k, diff^[k] (fun Z : ℕ => P.eval (Z : R))
      = fun Z : ℕ => (fwdDiff 1)^[k] P.eval (Z : R) := by
    intro k
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', ih, Function.iterate_succ_apply']
      funext Z; simp [diff, fwdDiff]
  rw [e, h]; rfl

open Polynomial in
/-- **No odd-even term from averaged cell counts.** -/
theorem no_parity_of_poly (P Q : R[X]) (p : R) (m : ℕ) (hP : P.natDegree < m)
    (hQ : Q.natDegree < m) (h : ∀ Z : ℕ, P.eval (Z : R) - Q.eval (Z : R) = p * (-1) ^ Z) :
    2 ^ m * p = 0 :=
  no_parity _ _ p m (diff_iter_poly P m hP) (diff_iter_poly Q m hQ) h

end Parity

end QOU.Nuclear.LevelFilling
