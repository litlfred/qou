import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.OrderOfElement
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.LinearCombination

/-!
# Why the Bring cover has degree 3: the quadric argument, and unitarity picks the golden root

Follow-up to `DegreeFiveForcing` (PR #11360) on the symmetries the earlier Bring work left
unused: the parity swap of the two rulings, and the `√5` Galois swap. Bean `qou-khmu` (gap G2:
"why degree 3").

## Setup (classical, cited)

A non-hyperelliptic genus-4 curve whose canonical quadric is smooth lies on `ℙ¹ × ℙ¹` as a curve
of bidegree `(3,3)`; the two projections are its two trigonal maps (Bring: Edge 1978,
Braden–Disney-Hogg 2022 §2.3). More generally, a smooth curve `C` of bidegree `(d,d)` has genus
`(d−1)²` (adjunction) and each projection is a degree-`d` map to `ℙ¹` with total ramification
`2d(d−1)` (Riemann–Hurwitz). If `A₅` acts on both factors and the curve, the branch locus of each
projection is a union of `A₅`-orbits on `ℙ¹`, each orbit carrying at least one ramification point
per point.

## Results (Derived, Lean)

* `alternating_five_order_le_five`: every element of `A₅` has order at most 5. Since point
  stabilisers of a finite subgroup of `PGL₂` are cyclic (cited), every `A₅`-orbit on `ℙ¹` has at
  least `60/5 = 12` points (`min_orbit_twelve`).
* `ramification_of_bidegree`: `2(d−1)² − 2 = d·(−2) + 2d(d−1)`.
* `degree_three_least`: `2d(d−1) ≥ 12` iff `d ≥ 3`. So the least bidegree `(d,d)`, `d ≥ 2`, whose
  projections can be branched over an `A₅`-invariant set is `d = 3`, with exactly one 12-point
  orbit (the icosahedral vertices) and genus `(3−1)² = 4`. `d = 1` is the diagonal `ℙ¹`, which
  carries no `S₅`; `d = 2` (genus 1) would need ramification 4 < 12.
* `fib_unitary_unique`: over an ordered field, a solution of `A² + A = 1` with `A > 0` (positive
  quantum dimension `d = A⁻¹`) is unique, and lies in `(0,1)`; the Galois twin `−1 − A` is
  negative (`fib_galois_twin_negative`). So unitarity, not the pentagon, picks Fibonacci over
  Yang–Lee: the `√5` swap exchanges a unitary and a non-unitary solution.

## Labels

`degree_three_least` answers G2's "why degree 3" **Conditionally**: on the quadric model (Bring's
canonical quadric is smooth, classical), on cyclic point stabilisers (classical), and on the
branch locus being `A₅`-invariant (follows from equivariance). The arithmetic is Derived. That the
chirality bit of the corpus is the Galois choice of §`fib_unitary_unique` is a **Reading**.
No measured number enters any statement.
-/

set_option autoImplicit false

namespace QOU.BringsSurface.DegreeThreeFromQuadric

open Equiv

/-- Every element of `A₅` has order at most 5 (orders are 1, 2, 3, 5). -/
theorem alternating_five_order_le_five (g : alternatingGroup (Fin 5)) : orderOf g ≤ 5 := by
  have key : ∀ x : Perm (Fin 5), Perm.sign x = 1 →
      x = 1 ∨ x ^ 2 = 1 ∨ x ^ 3 = 1 ∨ x ^ 5 = 1 := by
    decide +kernel
  rw [← Subgroup.orderOf_coe]
  rcases key g (Perm.mem_alternatingGroup.mp g.2) with h1 | h2 | h3 | h5
  · rw [h1]; simp
  · exact (orderOf_le_of_pow_eq_one (by norm_num) h2).trans (by norm_num)
  · exact (orderOf_le_of_pow_eq_one (by norm_num) h3).trans (by norm_num)
  · exact orderOf_le_of_pow_eq_one (by norm_num) h5

/-- An orbit of a group of order 60 whose stabilisers have order at most 5 has at least 12
points (orbit–stabiliser: `|orbit| · |stab| = 60`). -/
theorem min_orbit_twelve (orbit stab : ℕ) (h : orbit * stab = 60) (hs : stab ≤ 5) :
    12 ≤ orbit := by
  by_contra hc
  push_neg at hc
  have : orbit * stab ≤ 11 * 5 := Nat.mul_le_mul (by omega) hs
  omega

/-- Riemann–Hurwitz for a projection of a `(d,d)` curve of genus `(d−1)²`. -/
theorem ramification_of_bidegree (d : ℤ) :
    2 * (d - 1) ^ 2 - 2 = d * (-2) + 2 * d * (d - 1) := by ring

/-- **Degree 3 is the least bidegree branched over an `A₅`-orbit.** -/
theorem degree_three_least (d : ℕ) : 12 ≤ 2 * d * (d - 1) ↔ 3 ≤ d := by
  constructor
  · intro h
    by_contra hc
    push_neg at hc
    interval_cases d <;> omega
  · intro h
    have h1 : 2 ≤ d - 1 := by omega
    have : 2 * 3 * 2 ≤ 2 * d * (d - 1) := Nat.mul_le_mul (Nat.mul_le_mul_left 2 h) h1
    omega

/-- At `d = 3` the ramification is exactly one 12-point orbit and the genus is 4. -/
theorem degree_three_bring : 2 * 3 * (3 - 1) = 12 ∧ (3 - 1) ^ 2 = 4 := by norm_num

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Unitarity picks the golden root.** Two positive solutions of `A² + A = 1` coincide. -/
theorem fib_unitary_unique {A A' : K} (hA : A ^ 2 + A = 1) (hA' : A' ^ 2 + A' = 1)
    (hpos : 0 < A) (hpos' : 0 < A') : A = A' := by
  have h : (A - A') * (A + A' + 1) = 0 := by linear_combination hA - hA'
  rcases mul_eq_zero.mp h with h | h
  · linarith
  · linarith

/-- A positive solution lies in `(0, 1)`. -/
theorem fib_unitary_lt_one {A : K} (hA : A ^ 2 + A = 1) (hpos : 0 < A) : A < 1 := by
  nlinarith

/-- The Galois twin `−1 − A` of a positive solution is negative (Yang–Lee is non-unitary). -/
theorem fib_galois_twin_negative {A : K} (hpos : 0 < A) : -1 - A < 0 := by linarith

end QOU.BringsSurface.DegreeThreeFromQuadric
