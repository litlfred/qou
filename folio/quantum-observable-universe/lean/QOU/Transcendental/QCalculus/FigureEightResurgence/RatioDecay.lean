import QOU.Transcendental.QCalculus.FigureEightResurgence.Defs
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# Decay of the quotient of hyperbolic functions

One step of the chain in `FigureEightResurgence.lean`.

`1 − e^{−2s} ≥ 2s/(1 + 2s)`.

Archimedean step: T3 ratio_decay
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `s cosh(xs)/sinh s ≤ (1 + 2s) e^{−(1−x)s}` for `0 ≤ x`. -/
theorem ratio_decay {s x : ℝ} (hs : 0 < s) (hx : 0 ≤ x) :
    s / Real.sinh s * Real.cosh (x * s) ≤ (1 + 2 * s) * Real.exp (-((1 - x) * s)) := by
  have S := Real.sinh_pos_iff.2 hs
  have h1 : s / Real.sinh s ≤ (1 + 2 * s) * Real.exp (-s) := by
    rw [div_le_iff₀ S, Real.sinh_eq]
    have e1 : Real.exp (-s) * Real.exp s = 1 := by rw [← Real.exp_add, neg_add_cancel, Real.exp_zero]
    have e2 : Real.exp (-s) * Real.exp (-s) ≤ (1 + 2 * s)⁻¹ := by
      rw [← Real.exp_add, show -s + -s = -(2 * s) by ring, Real.exp_neg]
      exact inv_anti₀ (by positivity) (by linarith [Real.add_one_le_exp (2 * s)])
    have e3 : (1 + 2 * s) * (Real.exp (-s) * Real.exp (-s)) ≤ 1 := by
      calc _ ≤ (1 + 2 * s) * (1 + 2 * s)⁻¹ := by gcongr
        _ = 1 := mul_inv_cancel₀ (by positivity)
    nlinarith
  have h2 : Real.cosh (x * s) ≤ Real.exp (x * s) := by
    rw [Real.cosh_eq]
    have : Real.exp (-(x * s)) ≤ Real.exp (x * s) := Real.exp_le_exp.2 (by have := mul_nonneg hx hs.le; linarith)
    linarith
  calc _ ≤ (1 + 2 * s) * Real.exp (-s) * Real.exp (x * s) := by
        gcongr
    _ = _ := by rw [mul_assoc, ← Real.exp_add]; ring_nf

end QOU.QCalculus.FigureEightResurgence
