import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Data.Nat.Cast.Order.Ring
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# The Borel variable is the proper time of a single mode

Bean `qou-q04o`, `conj:schwinger-measure-computational-time`. The one-loop determinant weighs the proper time `s` by
`ς Tr' exp (-sΔ) ds/s`, a sum over the non-zero eigenvalues `μ i` of `Δ`. By Euler's integral the `n`-th moment of one
mode is `(n-1)! x^n` with `x = 1/μ`. So the `n`-th moment of the loop is

  `ς (n-1)! ∑ i, x i ^ n`.

The conjecture says that this is the binding normaliser `(n-1)!`.

* `single_scale`: any three consecutive moments already force `x i = 1` for every mode, and `ς` times the number of modes
  is `1`. So all eigenvalues are `1`. The unit is `1` only for a loop with one mode.
* `two_values_fail`: a loop with two different eigenvalues never has the binding moments, whatever the unit.
* `mode_rescale`: one mode has the binding moments in the variable `μ s`, not in `s`. The factor differs from mode to mode.

Everything is over an ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.MassTheory.BorelVariableLoopModes

open Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- The `(m+1)`-th proper-time moment of a loop with the inverse eigenvalues `x i` and the unit `ς`. -/
def loopMoment {ι : Type*} (S : Finset ι) (ς : R) (x : ι → R) (m : ℕ) : R :=
  ς * (m.factorial * ∑ i ∈ S, x i ^ (m + 1))

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- One mode in the variable `μ s`: the moment `m! x^(m+1)` times `μ^(m+1)` is `m!`. -/
theorem mode_rescale (x μ : R) (h : μ * x = 1) (m : ℕ) :
    μ ^ (m + 1) * (m.factorial * x ^ (m + 1)) = (m.factorial : R) := by
  rw [mul_left_comm, ← mul_pow, h, one_pow, mul_one]

/-- **The binding moments force one scale.** Any three consecutive moments are enough. -/
theorem single_scale {ι : Type*} (S : Finset ι) (ς : R) (x : ι → R) (hς : 0 < ς) (hx : ∀ i ∈ S, 0 < x i) (k : ℕ)
    (h : ∀ m, k ≤ m → m < k + 3 → loopMoment S ς x m = (m.factorial : R)) :
    (∀ i ∈ S, x i = 1) ∧ ς * #S = 1 := by
  have red : ∀ m, k ≤ m → m < k + 3 → ς * ∑ i ∈ S, x i ^ (m + 1) = 1 := by
    intro m h1 h2
    have f : (m.factorial : R) ≠ 0 := by exact_mod_cast m.factorial_ne_zero
    refine mul_left_cancel₀ f ?_
    have := h m h1 h2
    rw [loopMoment] at this
    linear_combination this
  have h0 := red k le_rfl (by omega)
  have h1 := red (k + 1) (by omega) (by omega)
  have h2 := red (k + 2) (by omega) (by omega)
  have z : ∑ i ∈ S, ς * (x i ^ (k + 1) * (x i - 1) ^ 2) = 0 := by
    have e : ∀ i ∈ S, ς * (x i ^ (k + 1) * (x i - 1) ^ 2) =
        ς * x i ^ (k + 2 + 1) - 2 * (ς * x i ^ (k + 1 + 1)) + ς * x i ^ (k + 1) := fun i _ => by ring
    rw [sum_congr rfl e, sum_add_distrib, sum_sub_distrib, ← mul_sum, ← mul_sum, ← mul_sum, ← mul_sum, h0, h1, h2]
    ring
  have nn : ∀ i ∈ S, 0 ≤ ς * (x i ^ (k + 1) * (x i - 1) ^ 2) := fun i hi =>
    mul_nonneg hς.le (mul_nonneg (pow_pos (hx i hi) _).le (sq_nonneg _))
  have one : ∀ i ∈ S, x i = 1 := by
    intro i hi
    have a := (sum_eq_zero_iff_of_nonneg nn).mp z i hi
    have b := (mul_eq_zero.mp a).resolve_left hς.ne'
    have c := (mul_eq_zero.mp b).resolve_left (pow_pos (hx i hi) _).ne'
    exact sub_eq_zero.mp (pow_eq_zero_iff two_ne_zero |>.mp c)
  refine ⟨one, ?_⟩
  have : ∀ i ∈ S, x i ^ (k + 1) = 1 := fun i hi => by rw [one i hi, one_pow]
  rw [sum_congr rfl this] at h0
  simpa using h0

/-- **Two different eigenvalues are too many.** -/
theorem two_values_fail {ι : Type*} (S : Finset ι) (ς : R) (x : ι → R) (hς : 0 < ς) (hx : ∀ i ∈ S, 0 < x i)
    {i j : ι} (hi : i ∈ S) (hj : j ∈ S) (hij : x i ≠ x j) (k : ℕ) :
    ¬ ∀ m, k ≤ m → m < k + 3 → loopMoment S ς x m = (m.factorial : R) :=
  fun h => hij (((single_scale S ς x hς hx k h).1 i hi).trans ((single_scale S ς x hς hx k h).1 j hj).symm)

/-- A pair of modes `±k` with the same eigenvalue rules out the unit `1`. -/
theorem pair_unit {ι : Type*} (S : Finset ι) (x : ι → R) (hx : ∀ i ∈ S, 0 < x i) (h2 : 2 ≤ #S) (k : ℕ) :
    ¬ ∀ m, k ≤ m → m < k + 3 → loopMoment S 1 x m = (m.factorial : R) := by
  intro h
  have := (single_scale S 1 x one_pos hx k h).2
  rw [one_mul] at this
  have h1 : #S = 1 := by exact_mod_cast this
  omega

#print axioms single_scale
#print axioms two_values_fail
end QOU.MassTheory.BorelVariableLoopModes
