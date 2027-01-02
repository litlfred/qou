import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The hexadecapole moment of a polar cap

`prop:polar-cap-hexadecapole-sign`. `P₄ = (35x⁴ - 30x² + 3)/8` is the fourth Legendre polynomial and
`F = (7x⁵ - 10x³ + 3x)/8`. The statements hold over every commutative ring in which `8` is a unit,
and the signs over every ordered one.
-/

namespace QOU.Nuclear.PolarCap

open Polynomial

universe u

variable {R : Type u} [CommRing R]

/-- The fourth Legendre polynomial; `e` is the inverse of `8`. -/
noncomputable def legendre4 (e : R) : R[X] := C e * (35 * X ^ 4 - 30 * X ^ 2 + 3)

/-- The primitive `F` of `P₄`; `e` is the inverse of `8`. -/
noncomputable def primitive4 (e : R) : R[X] := C e * (7 * X ^ 5 - 10 * X ^ 3 + 3 * X)

/-- The second Legendre polynomial; `e` is the inverse of `8`. -/
noncomputable def legendre2 (e : R) : R[X] := C (4 * e) * (3 * X ^ 2 - 1)

/-- The primitive of `P₂`; `e` is the inverse of `8`. -/
noncomputable def primitive2 (e : R) : R[X] := C (4 * e) * (X ^ 3 - X)

/-- **`prop:polar-cap-hexadecapole-sign`, every item.** Let `8e = 1`. The derivative of `F` is `P₄`,
`F(1) - F(a) = a (1 - a²)(7a² - 3)/8`, and over an ordered ring this is positive for `0 < a < 1`,
`7a² > 3`, and negative for `0 < a < 1`, `7a² < 3`; it is zero at
`a = 0`. For `P₂ = (3x² - 1)/2` the difference is `a (1 - a²)/2`, positive for all `0 < a < 1`. -/
theorem polar_cap_every_item :
    (∀ {R : Type u} [CommRing R] (e : R), 8 * e = 1 →
      derivative (primitive4 e) = legendre4 e ∧
      (∀ a : R, (primitive4 e).eval 1 - (primitive4 e).eval a
        = e * (a * (1 - a ^ 2) * (7 * a ^ 2 - 3))) ∧
      (primitive4 e).eval 1 - (primitive4 e).eval 0 = 0 ∧
      derivative (primitive2 e) = legendre2 e ∧
      ∀ a : R, (primitive2 e).eval 1 - (primitive2 e).eval a = 4 * e * (a * (1 - a ^ 2))) ∧
    ∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (e : R), 8 * e = 1 →
      ∀ a : R, 0 < a → a < 1 →
        (3 < 7 * a ^ 2 → 0 < (primitive4 e).eval 1 - (primitive4 e).eval a) ∧
        (7 * a ^ 2 < 3 → (primitive4 e).eval 1 - (primitive4 e).eval a < 0) ∧
        0 < (primitive2 e).eval 1 - (primitive2 e).eval a := by
  have key : ∀ {R : Type u} [CommRing R] (e a : R), (primitive4 e).eval 1 - (primitive4 e).eval a
      = e * (a * (1 - a ^ 2) * (7 * a ^ 2 - 3)) := by
    intro R _ e a
    simp only [primitive4, eval_mul, eval_C, eval_add, eval_sub, eval_pow, eval_X, eval_ofNat]
    ring
  have key2 : ∀ {R : Type u} [CommRing R] (e a : R),
      (primitive2 e).eval 1 - (primitive2 e).eval a = 4 * e * (a * (1 - a ^ 2)) := by
    intro R _ e a
    simp only [primitive2, eval_mul, eval_C, eval_sub, eval_pow, eval_X]
    ring
  refine ⟨fun e _ => ⟨?_, key e, by rw [key]; ring, ?_, key2 e⟩, fun e he a h0 h1 => ?_⟩
  · simp only [primitive4, legendre4, derivative_mul, derivative_C, derivative_add, derivative_sub,
      derivative_X_pow, derivative_X, derivative_ofNat, map_natCast]
    push_cast
    ring
  · simp only [primitive2, legendre2, derivative_mul, derivative_C, derivative_sub,
      derivative_X_pow, derivative_X, map_natCast]
    push_cast
    ring
  · have he0 : 0 < e := by
      by_contra h
      push_neg at h
      linarith
    have h2 : 0 < 1 - a ^ 2 := by nlinarith
    rw [key, key2]
    refine ⟨fun h => ?_, fun h => ?_, by positivity⟩
    · exact mul_pos he0 (mul_pos (mul_pos h0 h2) (by linarith))
    · exact mul_neg_of_pos_of_neg he0 (mul_neg_of_pos_of_neg (mul_pos h0 h2) (by linarith))

end QOU.Nuclear.PolarCap
