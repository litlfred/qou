import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# The kernel for `s ≥ 1`

One step of the chain in `FigureEightResurgence.lean`.

`sinh s ≥ eˢ/4` and `sinh τs ≥ (1 − e^{−2τ}) e^{τs}/2`, against `|sinh θs| ≤ e^{(1 + τ − η)s}`.

Archimedean step: T2 sinh_ratio_large
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- The kernel for `s ≥ 1`: `e^{−ηs}` is left over. -/
theorem sinh_ratio_large {τ η : ℝ} (hτ : 0 < τ) (hη : 0 < η) {θ : ℂ} (hre : |θ.re| ≤ 1 + τ - η) {s : ℝ}
    (h1 : 1 ≤ s) : ‖sinh (θ * s)‖ / (s * Real.sinh (τ * s) * Real.sinh s) ≤
      8 / ((1 - Real.exp (-(2 * τ))) * η) * (s ^ 2)⁻¹ := by
  have hs : 0 < s := by linarith
  have κ0 : 0 < 1 - Real.exp (-(2 * τ)) := by
    have : Real.exp (-(2 * τ)) < 1 := Real.exp_lt_one_iff.2 (by linarith)
    linarith
  have g1 : Real.exp s / 4 ≤ Real.sinh s := by
    rw [Real.sinh_eq]
    have a1 := Real.add_one_le_exp s
    have a2 : Real.exp (-s) ≤ 1 := Real.exp_le_one_iff.2 (by linarith)
    linarith
  have g2 : (1 - Real.exp (-(2 * τ))) * Real.exp (τ * s) / 2 ≤ Real.sinh (τ * s) := by
    rw [Real.sinh_eq]
    have a1 : Real.exp (-(τ * s)) ≤ Real.exp (-(2 * τ)) * Real.exp (τ * s) := by
      rw [← Real.exp_add]; exact Real.exp_le_exp.2 (by nlinarith)
    linarith
  have g3 : ‖sinh (θ * s)‖ ≤ Real.exp ((1 + τ - η) * s) := by
    have r1 : (θ * s).re = θ.re * s := re_mul_ofReal _ _
    have a := abs_le.1 hre
    rw [sinh, norm_div, Complex.norm_ofNat]
    have b := norm_sub_le (exp (θ * s)) (exp (-(θ * s)))
    rw [norm_exp, norm_exp, neg_re, r1] at b
    have b1 : Real.exp (θ.re * s) ≤ Real.exp ((1 + τ - η) * s) := Real.exp_le_exp.2 (by gcongr; exact a.2)
    have b2 : Real.exp (-(θ.re * s)) ≤ Real.exp ((1 + τ - η) * s) :=
      Real.exp_le_exp.2 (by rw [← neg_mul]; gcongr; linarith [a.1])
    linarith
  have g4 : Real.exp (-(η * s)) ≤ 1 / (η * s) := by
    have := Real.add_one_le_exp (η * s)
    rw [Real.exp_neg, ← one_div]
    exact one_div_le_one_div_of_le (by positivity) (by linarith)
  generalize 1 - Real.exp (-(2 * τ)) = κ at *
  have d1 : s * (κ * Real.exp (τ * s) / 2) * (Real.exp s / 4) ≤ s * Real.sinh (τ * s) * Real.sinh s := by gcongr
  calc _ ≤ Real.exp ((1 + τ - η) * s) / (s * (κ * Real.exp (τ * s) / 2) * (Real.exp s / 4)) := by gcongr
    _ = 8 / (κ * s) * Real.exp (-(η * s)) := by
        rw [show (1 + τ - η) * s = s + τ * s + -(η * s) by ring, Real.exp_add, Real.exp_add]
        field_simp; ring
    _ ≤ 8 / (κ * s) * (1 / (η * s)) := by gcongr
    _ = _ := by field_simp

end QOU.QCalculus.FigureEightResurgence
