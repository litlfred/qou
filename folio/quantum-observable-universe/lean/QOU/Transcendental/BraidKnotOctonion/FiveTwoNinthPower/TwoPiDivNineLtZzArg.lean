import QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower.ZzPowNineArgPos
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds
import QOU.Transcendental.BraidKnotOctonion.FiveTwoShapeBounds.FiveTwoShapeNormSqGtOne

/-!
# `FiveTwoNinthPower`, step 7 of 15: `two_pi_div_nine_lt_zz_arg`

Split from `QOU.Transcendental.BraidKnotOctonion.FiveTwoNinthPower` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_pi_div_nine_lt_zz_arg
-/

namespace QOU.Knot.FiveTwoNinthPower
open QOU.Knot.FiveTwoVolume QOU.Knot.FiveTwoShapeBounds

open Real Complex in
/-- **`2π/9 < arg z`** — the smallest dihedral angle of the 5₂ tetrahedron
exceeds `2π/9`.

This is the inequality the Rivin-concavity chord bound needs, and it is reached
without a single value of a transcendental function: `z³ = z − 1` gives
`z⁹ = −3z² + 4z − 2`, whose imaginary part is positive precisely when
`Re z < 2/3`, which is the quadratic `−3t² + 6t − 2 > 0`. -/
theorem two_pi_div_nine_lt_zz_arg : 2 * π / 9 < zz.arg := by
  have hpi := Real.pi_pos
  have hlo := pi_div_six_lt_zz_arg
  have hhi := zz_arg_lt_pi_div_four
  have h9 := zz_pow_nine_arg_pos
  have h9le : (zz ^ 9).arg ≤ π := Complex.arg_le_pi _
  have hangle : (((zz ^ 9).arg : ℝ) : Real.Angle) = ((9 * zz.arg : ℝ) : Real.Angle) := by
    rw [show (9 * zz.arg : ℝ) = (9 : ℕ) • zz.arg by simp [nsmul_eq_mul]]
    rw [Real.Angle.coe_nsmul, Complex.arg_pow_coe_angle]
  obtain ⟨k, hk⟩ := Real.Angle.angle_eq_iff_two_pi_dvd_sub.mp hangle
  -- `hk : arg (z^9) - 9 * arg z = 2 * π * k`, and the window forces `k = -1`.
  have hkr1 : (-2 : ℝ) < (k : ℝ) := by nlinarith
  have hkr2 : (k : ℝ) < 0 := by nlinarith
  have hkz : k = -1 := by
    have a : (-2 : ℤ) < k := by exact_mod_cast hkr1
    have b : k < 0 := by exact_mod_cast hkr2
    omega
  rw [hkz] at hk
  push_cast at hk
  linarith

/-! ## §8 — Back to the tetrahedron

`z` is not an auxiliary quantity: `arg z` **is** the 5₂ tetrahedron's third
dihedral angle, `tetAngle₃ y₁ = arg (1 − 1/y₁)`. -/

end QOU.Knot.FiveTwoNinthPower
