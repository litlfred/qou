import Mathlib.RingTheory.AdjoinRoot
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith
import QOU.Observations.VacuumRingSqrtQ

/-!
# When does the aether ring contain a square root of `q`?

Over a commutative ring, let `q` satisfy the aether relation `q² − δ q + 1 = 0`.
Ring-first, with no fractions:

* `one_add_sq`, `sub_one_sq`: `(1 + q)² = (δ + 2) q` and `(q − 1)² = (δ − 2) q`.
* `sqrt_of_add_two`, `sqrt_of_sub_two`: a unit square root `s` of `δ + 2` (or of
  `δ − 2`) gives `u = (1 + q) s⁻¹` (or `(q − 1) s⁻¹`) with `u² = q`.
* `add_two_or_sub_two_of_sqrt`: conversely, if `u = a + b q` with `a, b` from a
  domain `k`, `u² = q`, and `1, q` are independent over `k`, then `b² (δ + 2) = 1`
  or `b² (δ − 2) = 1`.
* `kauffman_add_two`, `kauffman_sub_two`: at the Kauffman loop value
  `δ = −A² − A⁻²`, `δ + 2 = −(A − A⁻¹)²` and `δ − 2 = −(A + A⁻¹)²`.
* `no_sqrt_at_A_two`: at `A = 2` over `ℚ` (`δ = −17/4`), the aether ring
  `ℚ[x]/(x² − δ x + 1)` has no element `u` with `u² = x`, so
  `VacuumRingSqrtQ` has no instance there (`not_vacuumRingSqrtQ_at_A_two`).
-/

namespace QOU.Observations.VacuumRingSqrtQCriterion

section Ring

variable {R : Type*} [CommRing R]

theorem one_add_sq {δ q : R} (h : q * q - δ * q + 1 = 0) :
    (1 + q) * (1 + q) = (δ + 2) * q := by
  linear_combination h

theorem sub_one_sq {δ q : R} (h : q * q - δ * q + 1 = 0) :
    (q - 1) * (q - 1) = (δ - 2) * q := by
  linear_combination h

theorem sqrt_of_add_two {δ q s t : R} (h : q * q - δ * q + 1 = 0)
    (hst : s * t = 1) (hs : s * s = δ + 2) :
    ((1 + q) * t) * ((1 + q) * t) = q := by
  linear_combination (t * t) * h - (q * t * t) * hs + (q * (s * t + 1)) * hst

theorem sqrt_of_sub_two {δ q s t : R} (h : q * q - δ * q + 1 = 0)
    (hst : s * t = 1) (hs : s * s = δ - 2) :
    ((q - 1) * t) * ((q - 1) * t) = q := by
  linear_combination (t * t) * h - (q * t * t) * hs + (q * (s * t + 1)) * hst

theorem kauffman_add_two {A Ai : R} (h : A * Ai = 1) :
    (-(A * A) - Ai * Ai) + 2 = -((A - Ai) * (A - Ai)) := by
  linear_combination -2 * h

theorem kauffman_sub_two {A Ai : R} (h : A * Ai = 1) :
    (-(A * A) - Ai * Ai) - 2 = -((A + Ai) * (A + Ai)) := by
  linear_combination 2 * h

/-- The Kauffman value `q = −A²` satisfies the aether relation at `δ = −A² − A⁻²`. -/
theorem kauffman_root {A Ai : R} (h : A * Ai = 1) :
    (-(A * A)) * (-(A * A)) - (-(A * A) - Ai * Ai) * (-(A * A)) + 1 = 0 := by
  linear_combination -(h * (A * Ai + 1))

end Ring

section Converse

variable {k R : Type*} [CommRing k] [IsDomain k] [CommRing R] [Algebra k R]

theorem add_two_or_sub_two_of_sqrt {δ a b : k} {q : R}
    (h : q * q - algebraMap k R δ * q + 1 = 0)
    (hind : ∀ c d : k, algebraMap k R c + algebraMap k R d * q = 0 → c = 0 ∧ d = 0)
    (hu : (algebraMap k R a + algebraMap k R b * q) *
          (algebraMap k R a + algebraMap k R b * q) = q) :
    b * b * (δ + 2) = 1 ∨ b * b * (δ - 2) = 1 := by
  have hz : algebraMap k R (a * a - b * b)
      + algebraMap k R (2 * a * b + δ * b * b - 1) * q = 0 := by
    simp only [map_sub, map_add, map_mul, map_one, map_ofNat]
    linear_combination hu - (algebraMap k R b * algebraMap k R b) * h
  obtain ⟨h0, h1⟩ := hind _ _ hz
  have hab : (a - b) * (a + b) = 0 := by linear_combination h0
  rcases mul_eq_zero.mp hab with h2 | h2
  · left; linear_combination h1 - (2 * b) * h2
  · right; linear_combination h1 - (2 * b) * h2

end Converse

section Counterexample

open Polynomial

/-- At `A = 2` the Kauffman loop value is `δ = −17/4`, with roots `−4` and `−1/4`. -/
theorem no_sqrt_at_A_two :
    ¬ ∃ u : AdjoinRoot (X ^ 2 - C (-17 / 4 : ℚ) * X + 1),
      u * u = AdjoinRoot.root (X ^ 2 - C (-17 / 4 : ℚ) * X + 1) := by
  rintro ⟨u, hu⟩
  have hroot : (X ^ 2 - C (-17 / 4 : ℚ) * X + 1).eval₂ (RingHom.id ℚ) (-4) = 0 := by
    simp only [eval₂_add, eval₂_sub, eval₂_mul, eval₂_pow, eval₂_X, eval₂_C, eval₂_one,
      RingHom.id_apply]
    norm_num
  have h := congrArg (AdjoinRoot.lift (RingHom.id ℚ) (-4) hroot) hu
  rw [map_mul, AdjoinRoot.lift_root] at h
  nlinarith [mul_self_nonneg (AdjoinRoot.lift (RingHom.id ℚ) (-4) hroot u)]

/-- So the class `VacuumRingSqrtQ` has no instance on the aether ring itself at `A = 2`. -/
theorem not_vacuumRingSqrtQ_at_A_two :
    ¬ VacuumRingSqrtQ (AdjoinRoot (X ^ 2 - C (-17 / 4 : ℚ) * X + 1))
      (AdjoinRoot.root (X ^ 2 - C (-17 / 4 : ℚ) * X + 1)) := by
  rintro ⟨u, -, hu⟩
  exact no_sqrt_at_A_two ⟨u, hu⟩

end Counterexample

end QOU.Observations.VacuumRingSqrtQCriterion
