import QOU.Transcendental.MathlibExt.FigureEightGrowth.SumLimit
import QCalculus.HabiroNewtonLadder
import QOU.Transcendental.QCalculus.ComplexDilogarithmInversion.InvComboEq
import Mathlib.Analysis.Asymptotics.AsymptoticEquivalent

/-!
# Murakami's theorem for the figure-eight knot: `two_cosh_lt`

A step of `MurakamiTheorem`.

Archimedean step: T3 two_cosh_lt
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- `φ(u) = arccosh (cosh u - 1/2)`, on the branch `-π/3 < Im φ < 0`. -/
noncomputable def phiOf (u : ℝ) : ℂ := -(I * saddleAngle u)

/-- `S(u) = Li₂(e^{u-φ}) - Li₂(e^{u+φ}) - uφ`. -/
noncomputable def murakamiS (u : ℝ) : ℂ :=
  cLiTwoExt (exp (u - phiOf u)) - cLiTwoExt (exp (u + phiOf u)) - u * phiOf u

/-- `T(u) = 2/√((e^u + e^{-u} + 1)(e^u + e^{-u} - 3))`, the root being a positive multiple of `i`.
-/
noncomputable def murakamiT (u : ℝ) : ℂ :=
  2 / (I * √(-((Real.exp u + Real.exp (-u) + 1) * (Real.exp u + Real.exp (-u) - 3))))

theorem two_cosh_lt (hu : 0 < u) (hu1 : u < Real.log ((3 + √5) / 2)) : 2 * Real.cosh u < 3 := by
  have h5 : √(5 : ℝ) ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have h50 : 0 ≤ √(5 : ℝ) := Real.sqrt_nonneg _
  have hx : Real.exp u < (3 + √5) / 2 := (Real.lt_log_iff_exp_lt (by positivity)).1 hu1
  have h1 : 1 < Real.exp u := Real.one_lt_exp_iff.2 hu
  have h2 : Real.exp u * Real.exp (-u) = 1 := by rw [← Real.exp_add]; simp
  have h5' : 1 < √(5 : ℝ) := by nlinarith
  have h3 : Real.exp u ^ 2 - 3 * Real.exp u + 1 < 0 := by nlinarith
  rw [Real.cosh_eq]
  have h4 := Real.exp_pos (-u)
  have h6 := mul_neg_of_neg_of_pos h3 h4
  have h7 : (Real.exp u ^ 2 - 3 * Real.exp u + 1) * Real.exp (-u) = Real.exp u + Real.exp
      (-u) - 3 := by
    linear_combination (Real.exp u - 3) * h2
  linarith

end MathlibExt.FigureEightGrowth
