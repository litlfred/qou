import Mathlib.Tactic
import QOU.Nuclear.LayerSpacingConjectures

/-!
# QOU.Nuclear.LayerSpacingShellQuantum — the layer spacing read as the shell term's oscillator quantum

`conj:layer-spacing-law` leaves the layer spacing `ω` open. The production shell term already carries one
oscillator quantum, `ħω(A)`, with `ħω(A)³ · A` the same number `K` for every `A`
(`ħω(A) = (5/4)(3/2)^{1/3} (ħ²/m) / (λ̄_π² A^{1/3})`). This file asks what the layer-spacing law becomes when the
spacing of layer `n` is that quantum at the closure `A = foldClosure n`.

Stated without cube roots or division: the hypothesis is `ω n ^ 3 * foldClosure n = K`.

* `twelve_asymCoeff_cube`: `(12 a)³ · 2 n (n+1) = 3 K (n+2)²`.
* `shell_ratio_strictAnti`: the factor `(n+2)² / (n(n+1))` falls strictly with `n` (division-free form), so `12 a`
  falls strictly towards the flat value `c∞` with `c∞³ = 3K/2`: the radius law of `conj:layer-spacing-law` in the limit,
  approached from above. Neither instance holds exactly on any closed layer.

No measured value appears; every statement is over an ordered field or a commutative domain of characteristic zero.
-/

namespace QOU.Nuclear.LayerSpacingShellQuantum

open QOU.Nuclear.FoldLevelLadder QOU.Nuclear.LayerSpacingConjectures

section Generic
variable {R : Type*} [CommRing R] [IsDomain R] [CharZero R]

/-- With the shell quantum as layer spacing, `ω n ^ 3 · A = K` at `A = foldClosure n`, the asymmetry coefficient obeys
`(12 a)³ · 2 n (n+1) = 3 K (n+2)²`. -/
theorem twelve_asymCoeff_cube {ω d a : ℕ → R} {n : ℕ} {K : R}
    (hA : IsAsymCoeff ω d a n) (hK : ω n ^ 3 * (foldClosure n : R) = K) :
    (12 * a n) ^ 3 * (2 * (n : R) * ((n : R) + 1)) = 3 * K * ((n : R) + 2) ^ 2 := by
  have h12 := twelve_asymCoeff hA
  have h3 : (3 : R) * (foldClosure n : R) = 2 * n * (n + 1) * (n + 2) := by
    exact_mod_cast three_mul_foldClosure n
  have hn2 : ((n : R) + 2) ≠ 0 := by
    have : ((n + 2 : ℕ) : R) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    simpa using this
  have key : ((12 * a n) ^ 3 * (2 * (n : R) * ((n : R) + 1))) * ((n : R) + 2)
      = (3 * K * ((n : R) + 2) ^ 2) * ((n : R) + 2) := by
    rw [h12, ← hK]; linear_combination (-(ω n) ^ 3 * ((n : R) + 2) ^ 3) * h3
  exact mul_right_cancel₀ hn2 key

end Generic

/-- The shell factor `(n+2)² / (n (n+1))` falls strictly from layer `n` to `n+1` (`n ≥ 1`), stated without
division: `(n+3)² · n (n+1) < (n+2)² · (n+1)(n+2)`. -/
theorem shell_ratio_strictAnti (n : ℕ) (hn : 1 ≤ n) :
    ((n : ℚ) + 3) ^ 2 * ((n : ℚ) * ((n : ℚ) + 1)) < ((n : ℚ) + 2) ^ 2 * (((n : ℚ) + 1) * ((n : ℚ) + 2)) := by
  have : (1 : ℚ) ≤ n := by exact_mod_cast hn
  nlinarith [sq_nonneg ((n : ℚ) + 1), mul_pos (by linarith : (0 : ℚ) < n) (by linarith : (0 : ℚ) < (n : ℚ) + 1)]

/-- The shell factor is always above its limit 1: `n (n+1) < (n+2)²`. -/
theorem shell_ratio_gt_one (n : ℕ) : ((n : ℚ) * ((n : ℚ) + 1)) < ((n : ℚ) + 2) ^ 2 := by
  have : (0 : ℚ) ≤ n := by positivity
  nlinarith

end QOU.Nuclear.LayerSpacingShellQuantum
