import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Data.Rat.Init
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Algebraic `K₀(Rep U_q(sl₂))` Chebyshev States (`[CommRing R]`)

Pure algebraic half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqStates.lean`
(`prop:mass-states-classification`), with **zero** `ℝ` and **zero** transcendental imports:
* `qi`, `qi_two`, `qi_add_two` (`[CommRing R]`)
* `multiplicative_state_forced` (`[CommRing R]`)
* `qdim_bridge_mul`, `qdim_bridge` (`[CommRing R]`, `q : Rˣ`)
* `classical_dim` (`[CommRing R]`)
* `frobenius_h2_iff` (`[CommRing R]`, `q : Rˣ`)
* `q_one_states_differ` (`ℚ`)

Imported by `SuqStates.lean`, `SuqStatesUpstream.lean`, and `HalfRatioState.lean` so all
algebraic state consumers are 100% import-clean (`0` transcendental taint).
-/

set_option autoImplicit false

namespace QOU.MTower.SuqStates

/-- Chebyshev q-integers: `[0] = 0`, `[1] = 1`, `[n+2] = δ[n+1] − [n]`. -/
def qi {R : Type*} [CommRing R] (δ : R) : ℕ → R
  | 0 => 0
  | 1 => 1
  | n + 2 => δ * qi δ (n + 1) - qi δ n

theorem qi_two {R : Type*} [CommRing R] (δ : R) : qi δ 2 = δ := by simp [qi]

theorem qi_add_two_eq {R : Type*} [CommRing R] (δ : R) (n : ℕ) :
    qi δ (n + 2) = δ * qi δ (n + 1) - qi δ n := rfl

/-- A state that respects the K₀ product (Clebsch–Gordan) is forced by `δ = φ[V₁]`. -/
theorem multiplicative_state_forced {R : Type*} [CommRing R] (φ : ℕ → R) (h0 : φ 0 = 1)
    (hCG : ∀ k, φ 1 * φ (k + 1) = φ (k + 2) + φ k) : ∀ k, φ k = qi (φ 1) (k + 1) := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k, ih with
    | 0, _ => simp [qi, h0]
    | 1, _ => simp [qi]
    | n + 2, ih =>
      have e := hCG n
      have a := ih n (by omega)
      have b := ih (n + 1) (by omega)
      show φ (n + 2) = qi (φ 1) (n + 3)
      rw [show qi (φ 1) (n + 3) = φ 1 * qi (φ 1) (n + 2) - qi (φ 1) (n + 1) from rfl, ← a, ← b]
      linear_combination -e

/-- The pivotal value `δ = q + q⁻¹` gives the quantum dimension, in cleared form:
`[n] (q − q⁻¹) = qⁿ − q⁻ⁿ` for every invertible `q`. -/
theorem qdim_bridge_mul {R : Type*} [CommRing R] (q : Rˣ) :
    ∀ n, qi ((q : R) + ↑q⁻¹) n * ((q : R) - ↑q⁻¹) = (q : R) ^ n - (↑q⁻¹ : R) ^ n := by
  have hq : (q : R) * ↑q⁻¹ = 1 := q.mul_inv
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi]
    | m + 2, ih =>
      have a := ih m (by omega)
      have b := ih (m + 1) (by omega)
      have c1 : (q : R) * (↑q⁻¹ : R) ^ (m + 1) = (↑q⁻¹ : R) ^ m := by
        rw [pow_succ]; linear_combination (↑q⁻¹ : R) ^ m * hq
      have c2 : (↑q⁻¹ : R) * (q : R) ^ (m + 1) = (q : R) ^ m := by
        rw [pow_succ]; linear_combination (q : R) ^ m * hq
      rw [qi_add_two_eq]
      linear_combination ((q : R) + ↑q⁻¹) * b - a - c1 + c2

/-- The pivotal value `δ = q + q⁻¹` gives the quantum dimension
`[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)` when `q − q⁻¹` is a unit (over a field: `q − q⁻¹ ≠ 0`). -/
theorem qdim_bridge {R : Type*} [CommRing R] (q : Rˣ) (hd : IsUnit ((q : R) - ↑q⁻¹)) :
    ∀ n, qi ((q : R) + ↑q⁻¹) n =
      ((q : R) ^ n - (↑q⁻¹ : R) ^ n) * Ring.inverse ((q : R) - ↑q⁻¹) := by
  intro n
  rw [← qdim_bridge_mul q n, mul_assoc, Ring.mul_inverse_cancel _ hd, mul_one]

/-- `δ = 2` (q = 1) gives the classical dimension. -/
theorem classical_dim {R : Type*} [CommRing R] : ∀ n, qi (2 : R) n = n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi]
    | m + 2, ih =>
      rw [show qi (2 : R) (m + 2) = 2 * qi 2 (m + 1) - qi 2 m from rfl, ih (m + 1) (by omega),
        ih m (by omega)]
      push_cast; ring

/-- On H₂ a trace with t(1) = 1, t(T) = z sends the symmetric idempotent `(1 + qT)/(1 + q²)` to
`1/(1 + q²) = 1/P_{S₂}(q²)` iff z = 0, the symmetrising axiom (`q`, `1 + q²` units). -/
theorem frobenius_h2_iff {R : Type*} [CommRing R] (q : Rˣ) (z : R) (hP : IsUnit (1 + (q : R) ^ 2)) :
    (1 + (q : R) * z) * Ring.inverse (1 + (q : R) ^ 2) = Ring.inverse (1 + (q : R) ^ 2) ↔
      z = 0 := by
  constructor
  · intro h
    have h2 : 1 + (q : R) * z = 1 := by
      have := congrArg (· * (1 + (q : R) ^ 2)) h
      simpa only [mul_assoc, Ring.inverse_mul_cancel _ hP, mul_one, one_mul] using this
    have hz : (q : R) * z = 0 := by linear_combination h2
    have := congrArg ((↑q⁻¹ : R) * ·) hz
    simpa only [← mul_assoc, q.inv_mul, one_mul, mul_zero] using this
  · rintro rfl; simp

/-- At q = 1: the Frobenius value `1/2` ≠ the normalised dimension value `3/4`. -/
theorem q_one_states_differ :
    (1 : ℚ) / (1 + 1 ^ 2) ≠ (qi (2 : ℚ) 3) / (qi (2 : ℚ) 2) ^ 2 := by
  rw [classical_dim, classical_dim]; norm_num

end QOU.MTower.SuqStates
