/-
  The 5₂ smallest dihedral angle exceeds `2π/9` — as a POLYNOMIAL condition.

  Bean `qou-52ch`.  This is the step that lets the Rivin-concavity chord bound
  close `VOL_4_1 < VOL_5_2`.

  ═══ WHY `z⁹` ═══

  `2π/9` is exactly one ninth of a full turn, so for `z` whose argument is pinned
  to a window narrow enough to fix the branch,

      arg z > 2π/9   ↔   9·arg z > 2π   ↔   0 < Im (z ^ 9)

  because `arg (z ^ 9) = 9 · arg z` in `Real.Angle` and a positive imaginary part
  is exactly `arg ∈ (0, π)`.  The alternative — comparing `arg z` to `2π/9`
  through `tan` — needs `tan_three_mul`, which Mathlib does not have, plus a
  rational bracket on the algebraic number `tan (2π/9)`.  This route needs
  neither.

  ═══ WHY IT REDUCES TO A QUADRATIC ═══

  Write `t := realRoot`.  Then `‖y₁‖² = t² − 2t + 3`, and the cubic
  `t³ − 2t² + 3t − 1 = 0` says exactly `t · (t² − 2t + 3) = 1`, i.e. `‖y₁‖² = 1/t`
  and `y₁⁻¹ = t · conj y₁`.  Hence for `z = 1 − y₁⁻¹`,

      z.re = (t² − 2t + 2)/2         z.im = t · √(3t² − 4t + 8) / 2

  `Im (z ^ 9) = z.im · Q (z.re², z.im²)` with
  `Q A B = 9A⁴ − 84A³B + 126A²B² − 36AB³ + B⁴`, and both `z.re²` and `z.im²` are
  polynomial in `t`.  So the condition is a degree-15 polynomial in `t` — which,
  **reduced modulo the cubic**, collapses to

      Q ≡ −3t² + 6t − 2.

  ⚠ That reduction is valid *because* `t` is the root.  Evaluating the same
  expression along a free parameter is not the same object: `‖y₁‖² = 1/t` is the
  cubic in disguise and fails off the root.  A first pass did exactly that and
  concluded the existing `2/5` bracket sufficed; it does not
  (`−3(2/5)² + 6(2/5) − 2 = −2/25 < 0`).

  Archimedean (ℝ): ordering — §7c.

  -- Ref: [neumann2004] Prop 2.5 (the 5₂ root data)
  -- Ref: [leitner2026] bean qou-52ch

The polynomial part (the bracket `3/7 < t`, the three reduced conditions, `z³ = z − 1`,
`z⁹ = −3z² + 4z − 2`) is in `QOU.Core.FiveTwoShapeRoot`, over an ordered commutative ring.

Archimedean step: T3 two_mul_zz

The remaining 14 archimedean statement(s) of this file are one per module in the `FiveTwoNinthPower/` chain (one archimedean step per module, per the precedent of #15725); import `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.AllAnglesGtTwoPiDivNine` for all of them.
-/

import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

namespace QOU.Knot.FiveTwoNinthPower

open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds QOU.Core.FiveTwoShapeRoot

/-! ## The third tetrahedral parameter

`z = 1 − y₁⁻¹` is the quantity whose argument is the SMALLEST dihedral angle of the 5₂
tetrahedron (`tetAngle₃ y₁ = arg (1 − 1/y₁)`). Everything polynomial about it is proved in
`QOU.Core.FiveTwoShapeRoot`: `z³ = z − 1`, `z⁹ = −3z² + 4z − 2`, and the inequalities between
`x = 2 Re z` and `y = 2 Im z` (`x_pos`, `y_pos`, `y_lt_x`, `x_sq_lt`, `three_x_lt_four`). The
theorem below carries them to `ℂ`. -/

/-- The third tetrahedral parameter. -/
noncomputable def zz : ℂ := 1 - fiveTwoShape⁻¹

/-- **`2z = x + y·i` and `z³ = z − 1`**, with `x`, `y` from the root data. The first part is
`shape_mul_inv` (the inverse of `y₁` is `t` times its conjugate), the second `landen_cubic`. -/
theorem two_mul_zz : 2 * zz = (fiveTwoRootData.x : ℂ) + (fiveTwoRootData.y : ℂ) * Complex.I ∧
    zz ^ 3 - zz + 1 = 0 := by
  set d := fiveTwoRootData with hd
  have hy : 2 * fiveTwoShape = (2 - (d.t : ℂ)) + (d.s : ℂ) * Complex.I := by
    apply Complex.ext
    · simp [fiveTwoShape_re, hd, fiveTwoRootData]; ring
    · simp [fiveTwoShape_im, hd, fiveTwoRootData]; ring
  have ht : (d.t : ℂ) ^ 3 - 2 * (d.t : ℂ) ^ 2 + 3 * (d.t : ℂ) - 1 = 0 := by
    exact_mod_cast congrArg (Complex.ofReal) d.cubic
  have hs : (d.s : ℂ) ^ 2 = 3 * (d.t : ℂ) ^ 2 - 4 * (d.t : ℂ) + 8 := by
    exact_mod_cast congrArg (Complex.ofReal) d.s_sq
  have h4 := shape_mul_inv (w := (d.t : ℂ) * ((2 - (d.t : ℂ)) - (d.s : ℂ) * Complex.I) / 2)
    Complex.I_sq ht hs hy (by ring)
  have h1 : fiveTwoShape * ((d.t : ℂ) * ((2 - (d.t : ℂ)) - (d.s : ℂ) * Complex.I) / 2) = 1 := by
    linear_combination h4 / 4
  have hinv := inv_eq_of_mul_eq_one_right h1
  refine ⟨?_, landen_cubic (y := fiveTwoShape) ?_ fiveTwoShape_cubic⟩
  · rw [zz, hinv]
    simp only [RootData.x, RootData.y]
    push_cast
    ring
  · rw [zz, sub_sub_cancel, hinv, h1]

end QOU.Knot.FiveTwoNinthPower
