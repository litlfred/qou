import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Algebra.Order.Ring.Defs

set_option autoImplicit false

/-!
# A distance of a turn from the vacuum that tells two neutrons from the deuteron

Isospin one half and one have the energies `a₁`, `a₂` above the vacuum, spin one half and one the energies `b₁`, `b₂`, and label zero
has energy zero. The gain of a piece is the energy of its nucleons, `a₁ + b₁` each, minus its own.

* `split`: the deuteron gains `a₂ - b₂` more than two neutrons.
* `pattern`: tritium gains more than the deuteron, and helium-4 more than two deuterons, exactly when `0 < b₂`.

Then the distance of the turn from one, written in `u`, where `q` is the square of `u`, and `u v = 1`: `a₁ = u³ - 1`, `b₁ = 1 - v³`, `a₂ = u⁸ - 1`, `b₂ = 1 - v⁸`.

* `split_square`: the deuteron gains `(u⁴ - v⁴)²` more than two neutrons.
* `deuteron_bound`: it gains something for every `u > 1`.
* `neutrons_bound`: two neutrons gain something for `1 < q ≤ 6 / 5`.
* `neutrons_unbound`: they gain nothing when `q + 1 ≤ q⁴`, for example for `q ≥ 5 / 4`.
-/

namespace QOU.Nuclear.TurnDistanceSplit

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem split (a₁ a₂ b₁ b₂ : R) :
    (2 * (a₁ + b₁) - b₂) - (2 * (a₁ + b₁) - a₂) = a₂ - b₂ := by ring

/-- Tritium has the labels of one nucleon, and helium-4 has label zero. -/
theorem pattern (a₁ b₁ b₂ : R) :
    (2 * (a₁ + b₁) - b₂ < 3 * (a₁ + b₁) - (a₁ + b₁) ∧
      2 * (2 * (a₁ + b₁) - b₂) < 4 * (a₁ + b₁)) ↔ 0 < b₂ := by
  constructor
  · rintro ⟨h, _⟩; linarith
  · intro h; constructor <;> linarith

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem split_square {u v : R} (h : u * v = 1) :
    (u ^ 8 - 1) - (1 - v ^ 8) = (u ^ 4 - v ^ 4) ^ 2 := by
  have e : u ^ 4 * v ^ 4 = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination (2 : R) * e

theorem deuteron_bound {u v : R} (h : u * v = 1) (hu : 1 < u) :
    0 < 2 * ((u ^ 3 - 1) + (1 - v ^ 3)) - (1 - v ^ 8) := by
  have v0 : 0 < v := by
    by_contra hv
    have : u * v ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) (not_lt.mp hv)
    linarith
  have v1 : v < 1 := by
    by_contra hv
    have : u * 1 ≤ u * v := mul_le_mul_of_nonneg_left (not_lt.mp hv) (by linarith)
    linarith
  have u3 : 1 + 3 * (u - 1) ≤ u ^ 3 := by
    have : 0 ≤ (u - 1) ^ 2 * (u + 2) := by positivity
    linarith [show u ^ 3 - (1 + 3 * (u - 1)) = (u - 1) ^ 2 * (u + 2) by ring]
  have uv : 1 - v ≤ u - 1 := by
    have e : (u - 1) - (1 - v) = (u - 1) * (1 - v) := by linear_combination (1 : R) * h
    have : 0 ≤ (u - 1) * (1 - v) := mul_nonneg (by linarith) (by linarith)
    linarith
  have e : 2 * ((u ^ 3 - 1) + (1 - v ^ 3)) - (1 - v ^ 8) =
      2 * (u ^ 3 - (1 + 3 * (u - 1))) + 6 * ((u - 1) - (1 - v)) +
        (1 - v) * (6 + 2 * (1 + v + v ^ 2) - (1 + v + v ^ 2 + v ^ 3 + v ^ 4 + v ^ 5 + v ^ 6 + v ^ 7)) := by ring
  have p : ∀ n : ℕ, v ^ n ≤ 1 := fun n => pow_le_one₀ v0.le v1.le
  have q : 0 < 6 + 2 * (1 + v + v ^ 2) - (1 + v + v ^ 2 + v ^ 3 + v ^ 4 + v ^ 5 + v ^ 6 + v ^ 7) := by
    have := p 3; have := p 4; have := p 5; have := p 6; have := p 7
    have : 0 < v ^ 2 := by positivity
    linarith
  have := mul_pos (sub_pos.mpr v1) q
  rw [e]; linarith

/-- `u³` times the gain of two neutrons. -/
theorem neutrons_gain {u v : R} (h : u * v = 1) :
    u ^ 3 * (2 * ((u ^ 3 - 1) + (1 - v ^ 3)) - (u ^ 8 - 1)) =
      2 * ((u ^ 2) ^ 3 - 1) - u ^ 2 * u * ((u ^ 2) ^ 4 - 1) := by
  have e : u ^ 3 * v ^ 3 = 1 := by rw [← mul_pow, h, one_pow]
  linear_combination (-2 : R) * e

theorem neutrons_bound {u v : R} (h : u * v = 1) (hu : 1 < u) (hs : 5 * u ^ 2 ≤ 6) :
    0 < 2 * ((u ^ 3 - 1) + (1 - v ^ 3)) - (u ^ 8 - 1) := by
  have q1 : 1 < u ^ 2 := one_lt_pow₀ hu two_ne_zero
  refine pos_of_mul_pos_right (a := u ^ 3) ?_ (by positivity)
  rw [neutrons_gain h]
  have hu2 : 2 * u ≤ 1 + u ^ 2 := by
    have : 0 ≤ (u - 1) ^ 2 := sq_nonneg _
    linarith [show (u - 1) ^ 2 = u ^ 2 - 2 * u + 1 by ring]
  generalize u ^ 2 = q at *
  have q4 : 0 ≤ q * (q ^ 4 - 1) := by
    have : 1 ≤ q ^ 4 := one_le_pow₀ q1.le
    exact mul_nonneg (by linarith) (by linarith)
  have a : q * (q ^ 4 - 1) * (2 * u) ≤ q * (q ^ 4 - 1) * (1 + q) := mul_le_mul_of_nonneg_left hu2 q4
  have b : 0 < 4 * (q ^ 2 + q + 1) - q * (1 + q) ^ 2 * (q ^ 2 + 1) := by
    obtain ⟨t, rfl⟩ : ∃ t, q = 1 + t := ⟨q - 1, by ring⟩
    have t0 : 0 < t := by linarith
    have t5 : 5 * t ≤ 1 := by linarith
    have t2 : 5 * t ^ 2 ≤ t := by nlinarith
    have t3 : 5 * t ^ 3 ≤ t ^ 2 := by nlinarith [sq_nonneg t]
    have t4 : 5 * t ^ 4 ≤ t ^ 3 := by nlinarith [pow_pos t0 3]
    have t6 : 5 * t ^ 5 ≤ t ^ 4 := by nlinarith [pow_pos t0 4]
    have e : 4 * ((1 + t) ^ 2 + (1 + t) + 1) - (1 + t) * (1 + (1 + t)) ^ 2 * ((1 + t) ^ 2 + 1) =
      4 - 12 * t - 26 * t ^ 2 - 20 * t ^ 3 - 7 * t ^ 4 - t ^ 5 := by ring
    rw [e]; linarith
  have c := mul_pos (sub_pos.mpr q1) b
  linarith [show (q - 1) * (4 * (q ^ 2 + q + 1) - q * (1 + q) ^ 2 * (q ^ 2 + 1)) =
    4 * (q ^ 3 - 1) - q * (q ^ 4 - 1) * (1 + q) by ring]

theorem neutrons_unbound {u v : R} (h : u * v = 1) (hu : 1 < u) (hs : u ^ 2 + 1 ≤ (u ^ 2) ^ 4) :
    2 * ((u ^ 3 - 1) + (1 - v ^ 3)) - (u ^ 8 - 1) ≤ 0 := by
  have q1 : 1 < u ^ 2 := one_lt_pow₀ hu two_ne_zero
  refine nonpos_of_mul_nonpos_right (a := u ^ 3) ?_ (by positivity)
  rw [neutrons_gain h]
  have hu2 : 2 * u ^ 2 ≤ u * (1 + u ^ 2) := by
    have : 0 ≤ u * (u - 1) ^ 2 := by positivity
    linarith [show u * (u - 1) ^ 2 = u * (1 + u ^ 2) - 2 * u ^ 2 by ring]
  generalize u ^ 2 = q at *
  have q4 : 0 ≤ q * (q ^ 4 - 1) := by
    have : 1 ≤ q ^ 4 := one_le_pow₀ q1.le
    exact mul_nonneg (by linarith) (by linarith)
  have a := mul_le_mul_of_nonneg_left hu2 q4
  have b : 0 ≤ (q - 1) * (1 + q) * (q ^ 4 - (q + 1)) :=
    mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
  refine nonpos_of_mul_nonpos_right (a := 1 + q) ?_ (by linarith)
  linarith [show 2 * ((q - 1) * (1 + q) * (q ^ 4 - (q + 1))) =
    q * (q ^ 4 - 1) * (2 * q) - 2 * (1 + q) * (q ^ 3 - 1) by ring]

end QOU.Nuclear.TurnDistanceSplit
