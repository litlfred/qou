import Mathlib.Tactic
import QOU.BringsSurface.BringHarmonicTypes

/-!
# Twist recurrences in `TL₂`, and block sizes for equivariant reduction on the darts

Two small facts used with the dart model of the Bring map (`BringDartRibbon`).

## Twist recurrence

`TL₂` is spanned by `1` and `e` with `e² = d e`. A crossing resolved by the Kauffman skein is
`X = a + b e`. Twisting one edge `m` times replaces `X` by `Xᵐ`. Because `X` satisfies the
quadratic `(X − a)(X − a − b d) = 0` (`twist_quadratic`), the twist family obeys the
second-order linear recurrence

`X^{m+2} = (2a + b d) X^{m+1} − a (a + b d) X^m` (`twist_recurrence`).

With `b = a⁻¹` and `d = −a² − a⁻²`, the second root is `a + a⁻¹ d = −a⁻³`
(`kauffman_second_root`). So every twist family on an edge of the Bring map satisfies a
two-term Chebyshev recurrence in `m`, with no R-matrix state sum. This is a recurrence in the
twist number `m`. It is not the colour recurrence of the AJ conjecture, and it says nothing
about the A-polynomial.

## Block sizes

The 120 darts form the regular representation of `S₅`. By Wedderburn, an `S₅`-equivariant
operator on `ℚ¹²⁰` decomposes into one `d_ρ × d_ρ` block for each irreducible `ρ`, repeated
`d_ρ` times. The block sizes are the degrees `1, 1, 4, 4, 5, 5, 6`, and `Σ d_ρ² = 120`
(`regular_block_sizes`). On the 30 vertices each type occurs once
(`BringDiscreteSunset.laplacian_on_types`), so the blocks there are `1 × 1`.
-/

namespace QOU.Brings.TwistRecurrence

/-- **The crossing satisfies a quadratic in `TL₂`.** -/
theorem twist_quadratic {R : Type*} [CommRing R] (a b d e : R) (he : e * e = d * e) :
    (a + b * e - a) * (a + b * e - a - b * d) = 0 := by
  linear_combination b ^ 2 * he

/-- **The twist recurrence.** `X^{m+2} = (2a + b d) X^{m+1} − a (a + b d) X^m` for
`X = a + b e`. -/
theorem twist_recurrence {R : Type*} [CommRing R] (a b d e : R) (he : e * e = d * e) (m : ℕ) :
    (a + b * e) ^ (m + 2) =
      (2 * a + b * d) * (a + b * e) ^ (m + 1) - a * (a + b * d) * (a + b * e) ^ m := by
  linear_combination (a + b * e) ^ m * twist_quadratic a b d e he

/-- **The Kauffman values.** With `b = a⁻¹` and `d = −a² − a⁻²`, the second root of the
quadratic is `a + a⁻¹ d = −a⁻³`. -/
theorem kauffman_second_root {K : Type*} [CommRing K] (a : Kˣ) :
    (a : K) + ↑a⁻¹ * (-(a : K) ^ 2 - (↑a⁻¹ : K) ^ 2) = -(↑a⁻¹ : K) ^ 3 := by
  linear_combination (-(a : K)) * Units.mul_inv a

open QOU.Brings.HarmonicTypes in
/-- **Block sizes on the darts.** The degrees of the seven irreducible characters of `S₅`
(the values at the identity class) are `1, 1, 4, 4, 5, 5, 6`, and their squares sum to
`|S₅| = 120`. -/
theorem regular_block_sizes :
    (List.finRange 7).map (fun k => irr k 0) = [1, 1, 4, 4, 5, 5, 6] ∧
      ((List.finRange 7).map (fun k => irr k 0 ^ 2)).sum = 120 := by
  decide +kernel

end QOU.Brings.TwistRecurrence
