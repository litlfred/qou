import QOU.Transcendental.MathlibExt.MultipleZetaSum

/-!
# The coefficients of the explicit rational associators as zeta values

The explicit rational associators of `ExplicitLevelFour` and `ExplicitLevelFive`,

  `Φ₅ = 1 + L/24 + L²/1152 − [X,[X,L]]/1440 − [Y,[X,L]]/5760 − [Y,[Y,L]]/1440`,  `L = [X, Y]`,

have rational coefficients that were obtained by solving the pentagon and hexagon degree by
degree. This file records that each of them is a multiple zeta value of the same weight divided
by `(2π)^w`:

* `1/24 = ζ(2)/(2π)²`;
* `1/1152 = ½ (ζ(2)/(2π)²)²`;
* `1/1440 = ζ(4)/(2π)⁴`;
* `1/5760 = ζ(3, 1)/(2π)⁴`.

These are identities between real numbers, proved from `ζ(2) = π²/6`, `ζ(4) = π⁴/90` and
`ζ(3, 1) = π⁴/360` (`MathlibExt.MultipleZetaSum`). They agree with the weights that the
Le–Murakami formula assigns to the coefficients of the KZ associator in degrees `2` and `4`
(cited result: `le-murakami-1996-universal-vassiliev-kontsevich#prop-sec-front-matter-01`),
but they do not derive the rational associator from the KZ connection: that derivation is the
cited hypothesis `KZAssociatorExists`, proved here only through level `5`.
-/

namespace QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients

open Real QOU.MathlibExt.MZV

/-- `1/24 = ζ(2)/(2π)²`. -/
theorem coeff_two : ((1 / 24 : ℚ) : ℝ) = mzv [2] / (2 * π) ^ 2 := by
  rw [mzv_singleton_two]; field_simp; push_cast; ring

/-- `1/1152 = ½ (ζ(2)/(2π)²)²`. -/
theorem coeff_two_sq : ((1 / 1152 : ℚ) : ℝ) = (mzv [2] / (2 * π) ^ 2) ^ 2 / 2 := by
  rw [mzv_singleton_two]; field_simp; push_cast; ring

/-- `1/1440 = ζ(4)/(2π)⁴`. -/
theorem coeff_four : ((1 / 1440 : ℚ) : ℝ) = mzv [4] / (2 * π) ^ 4 := by
  rw [mzv_singleton_four]; field_simp; push_cast; ring

/-- `1/5760 = ζ(3, 1)/(2π)⁴`. -/
theorem coeff_three_one : ((1 / 5760 : ℚ) : ℝ) = mzv [3, 1] / (2 * π) ^ 4 := by
  rw [mzv_three_one]; field_simp; push_cast; ring

end QOU.BraidsAndKnots.RationalAssociator.ZetaCoefficients
