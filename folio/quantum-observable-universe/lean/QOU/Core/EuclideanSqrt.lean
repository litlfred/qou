import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Ring.Abs

/-!
# QOU.Core.EuclideanSqrt — ordered rings in which every nonnegative element is a square

A *Euclidean* ordered ring (field) is one in which every `x ≥ 0` has a square root. The class
records a chosen nonnegative root: `sqrt x ^ 2 = x` for `x ≥ 0` and `0 ≤ sqrt x`.

Why it is here (per-theorem transcendental strangler, bean `qou-tnz3`, 2026-12-04). Hoefsmit's
orthogonal normalisation of the Hecke seminormal forms uses `b = √|aa′ + 1|` with `a`, `a′`
rational in `q`. Nothing archimedean is needed for that: the square root lives in an algebraic
extension `ℚ(q)(√d)`, and every real-closed field (for example the real closure of `ℚ(q)`
ordered by `q > 1`, or the real algebraic numbers) is Euclidean. So the Hecke / Temperley–Lieb /
Young block files state their orthogonal-form results over any `[Field K] [LinearOrder K]
[IsStrictOrderedRing K] [EuclideanSqrt K]` instead of over `ℝ` with `Real.sqrt`.

`ℝ` is an instance through `Real.sqrt`; that instance lives at the real place,
`QOU/Transcendental/Realisation/RealSqrt.lean`.

The two fields are the only facts about `sqrt` the corpus uses. A nonnegative square root is
unique in a strict ordered ring, so any two instances agree (`EuclideanSqrt.sqrt_unique`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Core

/-- An ordered ring with a chosen nonnegative square root of every nonnegative element. -/
class EuclideanSqrt (K : Type*) [CommRing K] [LinearOrder K] where
  /-- The chosen square root. -/
  sqrt : K → K
  /-- `sqrt x` squares to `x` when `x ≥ 0`. -/
  sq_sqrt : ∀ {x : K}, 0 ≤ x → sqrt x ^ 2 = x
  /-- `sqrt x` is nonnegative. -/
  sqrt_nonneg : ∀ x : K, 0 ≤ sqrt x

namespace EuclideanSqrt

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- A nonnegative square root is unique: any `y ≥ 0` with `y² = x` is `sqrt x`. -/
theorem sqrt_unique [EuclideanSqrt K] {x y : K} (hy : 0 ≤ y) (h : y ^ 2 = x) :
    sqrt x = y := by
  have hx : 0 ≤ x := h ▸ sq_nonneg y
  exact (pow_left_inj₀ (sqrt_nonneg x) hy two_ne_zero).mp (by rw [sq_sqrt hx, h])

end EuclideanSqrt

end QOU.Core


