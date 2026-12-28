import QOU.Transcendental.MathlibExt.FigureEightGrowth.MurakamiTheorem.ConstantEq

/-!
# Murakami's theorem for the figure-eight knot: `murakamiS_eq`

A step of `MurakamiTheorem`.

Archimedean step: T3 murakamiS_eq
-/

set_option autoImplicit false

open Complex Filter Topology Set Asymptotics
open QOU.MathlibExt (cLiTwo cLiTwoExt cLiTwoExt_eq_cLiTwo invCombo invCombo_eq invDomain)
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41 coloredJones41_eq_newton_sum newtonLadder lam)
open scoped ComplexConjugate

namespace MathlibExt.FigureEightGrowth

variable {u : ℝ}

/-- `S(u) = i G(2π - θ)`: the inversion formula of the dilogarithm. -/
theorem murakamiS_eq (hu : 0 < u) (hu1 : 2 * Real.cosh u < 3) :
    murakamiS u = I * growthG u (2 * Real.pi - saddleAngle u) := by
  have hm := saddleAngle_mem hu hu1
  have hpi := Real.pi_pos
  have hm2 := hm.2
  set θ := saddleAngle u with hθ
  have hsin : 0 < Real.sin θ := Real.sin_pos_of_pos_of_lt_pi hm.1 (by linarith)
  -- the inversion formula at `e^{u ± iθ}`
  have key : ∀ t : ℝ, Real.sin t ≠ 0 → ∀ a : ℝ, -Real.pi < a → a ≤ Real.pi →
      exp ((u : ℂ) + a * I) = -exp (u + t * I) →
      cLiTwoExt (exp (u + t * I)) = -((Real.pi ^ 2 / 6 : ℝ) : ℂ) - cLiTwo (exp (-u - t * I)) -
        (u + a * I) ^ 2 / 2 := by
    intro t ht a h1 h2 h3
    have him : (exp ((u : ℂ) + t * I)).im ≠ 0 := by
      rw [Complex.exp_im]; simpa using ht
    have h4 := invCombo_eq (w := exp ((u : ℂ) + t * I))
        (Or.inr (by rw [Complex.neg_im]; exact neg_ne_zero.2 him))
    unfold invCombo at h4
    rw [← h3, Complex.log_exp (by simpa using h1) (by simpa using h2), ← Complex.exp_neg,
      show (-(u + t * I) : ℂ) = -u - t * I by ring,
      cLiTwoExt_eq_cLiTwo (y := exp (-u - t * I))
          (by rw [norm_exp, Real.exp_lt_one_iff]; simpa using hu)] at h4
    linear_combination h4
  have k1 := key θ hsin.ne' (θ - Real.pi) (by linarith [hm.1]) (by linarith) (by
    rw [show ((u : ℂ) + (θ - Real.pi : ℝ) * I) = (u + θ * I) - Real.pi * I by push_cast; ring,
      Complex.exp_sub_pi_mul_I])
  have k2 := key (-θ) (by rw [Real.sin_neg]; exact neg_ne_zero.2 hsin.ne') (Real.pi - θ)
      (by linarith)
    (by linarith [hm.1]) (by
    rw [show ((u : ℂ) + (Real.pi - θ : ℝ) * I) = (u + (-θ : ℝ) * I) + Real.pi *
        I by push_cast; ring,
      Complex.exp_add_pi_mul_I])
  have g := expoF_axis u (2 * Real.pi - θ)
  have e1 : exp (-(((2 * Real.pi - θ : ℝ) : ℂ) * I) - u) = exp (-u - (-θ : ℝ) * I) := by
    rw [show (-(((2 * Real.pi - θ : ℝ) : ℂ) * I) - u) = (-u - (-θ : ℝ) * I) - 2 * Real.pi * I by
      push_cast; ring, Complex.exp_periodic.sub_eq]
  have e2 : exp (((2 * Real.pi - θ : ℝ) : ℂ) * I - u) = exp (-u - θ * I) := by
    rw [show (((2 * Real.pi - θ : ℝ) : ℂ) * I - u) = (-u - θ * I) + 2 * Real.pi * I by
      push_cast; ring, Complex.exp_periodic]
  unfold expoF at g
  rw [e1, e2] at g
  have f1 : (u - phiOf u : ℂ) = u + θ * I := by unfold phiOf; ring
  have f2 : (u + phiOf u : ℂ) = u + (-θ : ℝ) * I := by unfold phiOf; push_cast; ring
  rw [← g, murakamiS, f1, f2, k1, k2, phiOf]
  push_cast
  ring

end MathlibExt.FigureEightGrowth
