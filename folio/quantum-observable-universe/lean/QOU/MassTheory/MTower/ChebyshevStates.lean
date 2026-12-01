import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Rat.Init
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Algebraic `K₀(Rep U_q(sl₂))` Chebyshev States (`[CommRing R]` / `[Field R]`)

Pure algebraic half (§7c / `qou-dk7p`) of `QOU/MassTheory/MTower/SuqStates.lean`
(`prop:mass-states-classification`), with **zero** `ℝ` and **zero** transcendental imports:
* `qi`, `qi_two`, `qi_add_two` (`[CommRing R]`)
* `multiplicative_state_forced` (`[CommRing R]`)
* `qdim_bridge` (`[Field R]`)
* `classical_dim` (`[CommRing R]`)
* `frobenius_h2_iff` (`[Field R]`)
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

/-- The pivotal value `δ = q + q⁻¹` gives the quantum dimension. -/
theorem qdim_bridge {R : Type*} [Field R] (q : R) (hq : q ≠ 0) (hd : q - q⁻¹ ≠ 0) :
    ∀ n, qi (q + q⁻¹) n = (q ^ n - (q ^ n)⁻¹) / (q - q⁻¹) := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    match n, ih with
    | 0, _ => simp [qi]
    | 1, _ => simp [qi, div_self hd]
    | m + 2, ih =>
      rw [show qi (q + q⁻¹) (m + 2) = (q + q⁻¹) * qi (q + q⁻¹) (m + 1) - qi (q + q⁻¹) m from rfl,
        ih (m + 1) (by omega), ih m (by omega)]
      field_simp
      ring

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
`1/(1 + q²) = 1/P_{S₂}(q²)` iff z = 0, the symmetrising axiom. -/
theorem frobenius_h2_iff {R : Type*} [Field R] (q z : R) (hq : q ≠ 0) (hP : 1 + q ^ 2 ≠ 0) :
    (1 + q * z) / (1 + q ^ 2) = 1 / (1 + q ^ 2) ↔ z = 0 := by
  constructor
  · intro h
    rw [div_eq_div_iff hP hP] at h
    have h2 : 1 + q * z = 1 := mul_right_cancel₀ hP h
    have : q * z = 0 := by linear_combination h2
    exact (mul_eq_zero.mp this).resolve_left hq
  · rintro rfl; simp

/-- At q = 1: the Frobenius value `1/2` ≠ the normalised dimension value `3/4`. -/
theorem q_one_states_differ :
    (1 : ℚ) / (1 + 1 ^ 2) ≠ (qi (2 : ℚ) 3) / (qi (2 : ℚ) 2) ^ 2 := by
  rw [classical_dim, classical_dim]; norm_num

end QOU.MTower.SuqStates
