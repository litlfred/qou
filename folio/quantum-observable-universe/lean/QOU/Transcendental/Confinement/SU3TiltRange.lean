import Mathlib.Analysis.Complex.ExponentialBounds
import QOU.Transcendental.Confinement.ExpQuadraticBoundsOf

set_option autoImplicit false

/-!
# The numbers behind the influence of one `SU(3)` neighbour

The exponent of the Wilson weight of one `SU(3)` link with at most six neighbours lies between `-3 β`
and `6 β`, and its mean square is at most `2 β²`. `TiltRange β c` says that `ExponentialTilt` then
gives an influence of at most `c` for each neighbour. It holds (`tiltRange`) for

* `β ≤ 1/5` with `c = 5 β / 18`,
* `β ≤ 3/10` with `c = β / 2`.

The second needs `exp (18/5) ≤ 36.6112` and `exp (9/10) ≤ 1 / 0.40375`.

Archimedean step: T2 `tiltRange`
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Real

/-- At the coupling `β`, the quadratic bounds for the exponential on `[-3 β, 12 β]` give an influence
of at most `c` for one neighbour of an `SU(3)` link. -/
def TiltRange (β c : ℝ) : Prop :=
  0 ≤ β ∧ 0 ≤ c ∧ ∃ a₀ b₀ ρ : ℝ, 0 ≤ a₀ ∧ 0 ≤ ρ ∧
    (∀ x, -(3 * β) ≤ x → 1 + x + a₀ * x ^ 2 ≤ exp x) ∧
    (∀ x, x ≤ 12 * β → exp x ≤ 1 + x + b₀ * x ^ 2) ∧
    (∀ v, 0 ≤ v → v ≤ 2 * β ^ 2 → 1 + 4 * b₀ * v ≤ ρ * (1 + a₀ * v) ^ 2) ∧
    ρ / 2 * (β / √6) ≤ c

/-- **Two ranges of the coupling.** -/
theorem tiltRange {β : ℝ} (hβ : 0 ≤ β) :
    (β ≤ 1 / 5 → TiltRange β (5 * β / 18)) ∧ (β ≤ 3 / 10 → TiltRange β (β / 2)) := by
  have h6 : 0 < √6 := sqrt_pos.2 (by norm_num)
  have e1 := exp_one_lt_d9.le
  have rt : ∀ (s B : ℝ) (n k : ℕ), 0 ≤ B → n ≠ 0 → (n : ℝ) * s = k * 1 →
      2.7182818286 ^ k ≤ B ^ n → exp s ≤ B := fun s B n k hB hn e h => by
    refine le_of_pow_le_pow_left₀ hn hB ?_
    rw [← exp_nat_mul, e, exp_nat_mul]
    exact (pow_le_pow_left₀ (exp_pos _).le e1 k).trans h
  have lo : ∀ s B : ℝ, 0 < B → exp s ≤ B⁻¹ → B ≤ exp (-s) := fun s B hB h => by
    rw [exp_neg]; exact (le_inv_comm₀ hB (exp_pos _)).2 h
  constructor
  · intro h
    have q : β ^ 2 ≤ (1 / 5) ^ 2 := pow_le_pow_left₀ hβ h 2
    refine ⟨hβ, by positivity, 2 / 5, 27 / 20, 34 / 25, by norm_num, by norm_num,
      fun x hx => (ExpQuadraticBounds.exp_quadratic_bounds_of x).2 _ (3 / 5) (by norm_num) (by norm_num)
        (lo _ _ (by norm_num) (rt _ _ 5 3 (by norm_num) (by norm_num) (by norm_num) (by norm_num)))
        (by linarith),
      fun x hx => (ExpQuadraticBounds.exp_quadratic_bounds_of x).1 _ (12 / 5) (by norm_num)
        (rt _ _ 5 12 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by linarith),
      fun v h0 h1 => by nlinarith [sq_nonneg v], ?_⟩
    have h7 : 306 / 125 ≤ √6 := le_sqrt_of_sq_le (by norm_num)
    rw [← mul_div_assoc, div_le_iff₀ h6]
    linarith [mul_le_mul_of_nonneg_left h7 hβ]
  · intro h
    have q : β ^ 2 ≤ (3 / 10) ^ 2 := pow_le_pow_left₀ hβ h 2
    refine ⟨hβ, by positivity, 3 / 8, 247 / 100, 61 / 25, by norm_num, by norm_num,
      fun x hx => (ExpQuadraticBounds.exp_quadratic_bounds_of x).2 _ (9 / 10) (by norm_num) (by norm_num)
        (lo _ _ (by norm_num) (rt _ _ 10 9 (by norm_num) (by norm_num) (by norm_num) (by norm_num)))
        (by linarith),
      fun x hx => (ExpQuadraticBounds.exp_quadratic_bounds_of x).1 _ (18 / 5) (by norm_num)
        (rt _ _ 5 18 (by norm_num) (by norm_num) (by norm_num) (by norm_num)) (by linarith),
      fun v h0 h1 => by nlinarith [sq_nonneg (v - 9 / 50)], ?_⟩
    have h7 : 61 / 25 ≤ √6 := le_sqrt_of_sq_le (by norm_num)
    rw [← mul_div_assoc, div_le_iff₀ h6]
    linarith [mul_le_mul_of_nonneg_left h7 hβ]

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
