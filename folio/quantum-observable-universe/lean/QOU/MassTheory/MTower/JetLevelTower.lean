import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# Higher jet levels of the mass integrand (`qou-m2tr`, conjecture assumed false)

Owner, 2026-12-07 13:58Z: *"Let's work on the higher level terms and assume this conjecture is
false. It seems like we should always have an more and more terms potentially."*

Work in a commutative ring `K` (the representation ring of the tower, or any ring receiving its
classes). The jet prolongation is `A_{n+1} = A_n ⊕ Ω_n`; when the calculus has a fixed module of
left-invariant one-forms `e`, `Ω_n = A_n ⊗ e`, so `A_{n+1} = A_n · (1 + e)`.

* `jetLevel_eq`: `A_N = A_0 · (1 + e)^N`.
* `transient_sum`: `∑_{n<N} A_n · e = A_N − A_0` (the transients never stop unless `e = 0`;
  this is the counted-once telescoping with every transient kept).
* `shiftInvariant_total_zero`: if `e` is a unit, the shift-invariant value `s` of
  `∑_n (1 + e)^n` (the `s` with `s = 1 + (1 + e) s`) is `-e⁻¹`, and the regularised infinite
  tower `A_0 + A_0 · e · s` is `0`. So the whole tower, summed by shift invariance, is the vacuum.

Ring-first: no order, no field, no analysis. No `sorry`, no custom axiom, no measured value.
-/

namespace QOU.MassTheory.MTower.JetLevelTower

open Finset

variable {K : Type*} [CommRing K]

/-- The jet-level class `A_n`, with `A_{n+1} = A_n + A_n · e`. -/
def jetLevel (a0 e : K) : ℕ → K
  | 0 => a0
  | n + 1 => jetLevel a0 e n + jetLevel a0 e n * e

theorem jetLevel_eq (a0 e : K) (N : ℕ) : jetLevel a0 e N = a0 * (1 + e) ^ N := by
  induction N with
  | zero => simp [jetLevel]
  | succ n ih => rw [jetLevel, ih, pow_succ]; ring

/-- The transient at level `n + 1` is `Ω_n = A_n · e`; their sum telescopes to `A_N − A_0`. -/
theorem transient_sum (a0 e : K) (N : ℕ) :
    ∑ n ∈ range N, jetLevel a0 e n * e = jetLevel a0 e N - a0 := by
  induction N with
  | zero => simp [jetLevel]
  | succ n ih => rw [sum_range_succ, ih, jetLevel]; ring

/-- A shift-invariant value `s` of `∑_{n ≥ 0} (1 + e)^n` is `-e⁻¹` when `e` is a unit. -/
theorem shiftInvariant_value (e : Kˣ) {s : K} (hs : s = 1 + (1 + (e : K)) * s) :
    s = -(↑e⁻¹ : K) := by
  have h : (e : K) * s = -1 := by linear_combination -hs
  calc s = (↑e⁻¹ : K) * ((e : K) * s) := by rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = -(↑e⁻¹ : K) := by rw [h]; ring

/-- **The regularised infinite tower is the vacuum.** With the shift-invariant value of the
geometric sum, `A_0 + A_0 · e · ∑_n (1 + e)^n = 0`. -/
theorem shiftInvariant_total_zero (a0 : K) (e : Kˣ) {s : K}
    (hs : s = 1 + (1 + (e : K)) * s) : a0 + a0 * (e : K) * s = 0 := by
  rw [shiftInvariant_value e hs, mul_assoc, mul_neg, Units.mul_inv]; ring

end QOU.MassTheory.MTower.JetLevelTower
