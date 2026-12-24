/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Complex.HasPrimitives
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SumOverResidueClass
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import QOU.Transcendental.MathlibExt.BesselAiryReal.AiryAiZero
import QOU.Transcendental.MathlibExt.BesselAiryReal.BesselJHasSum

/-!
# `integral_cubicMoment`

Part of the proof of Johansson's Lemma 3.9: the Airy function on the ray. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `integral_cubicMoment`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry

open Complex MeasureTheory Set Filter Topology
open scoped Nat

/-- `m_n = ∫₀^∞ v^n exp(−v³/3) dv`. -/
noncomputable def cubicMoment (n : ℕ) : ℝ :=
  (3 : ℝ) ^ (((n : ℝ) + 1) / 3) * (1 / 3) * Real.Gamma (((n : ℝ) + 1) / 3)

theorem integral_cubicMoment (n : ℕ) :
    ∫ v in Ioi (0 : ℝ), v ^ n * Real.exp (-(v ^ 3 / 3)) = cubicMoment n := by
  have h1 := integral_comp_rpow_Ioi_of_pos (p := 3)
    (g := fun y : ℝ => y ^ (((n : ℝ) + 1) / 3 - 1) * Real.exp (-(1 / 3 * y))) (by norm_num)
  rw [Real.integral_rpow_mul_exp_neg_mul_Ioi (by positivity) (by norm_num)] at h1
  have h2 : ∫ v in Ioi (0 : ℝ), (3 * v ^ ((3 : ℝ) - 1)) •
      ((v ^ (3 : ℝ)) ^ (((n : ℝ) + 1) / 3 - 1) * Real.exp (-(1 / 3 * v ^ (3 : ℝ)))) =
      ∫ v in Ioi (0 : ℝ), 3 * (v ^ n * Real.exp (-(v ^ 3 / 3))) := by
    refine setIntegral_congr_fun measurableSet_Ioi fun v hv => ?_
    have hv0 : (0 : ℝ) < v := hv
    have e : v ^ ((3 : ℝ) - 1) * (v ^ (3 : ℝ)) ^ (((n : ℝ) + 1) / 3 - 1) = v ^ n := by
      rw [← Real.rpow_mul hv0.le, ← Real.rpow_add hv0, ← Real.rpow_natCast]
      congr 1
      ring
    simp only [smul_eq_mul]
    rw [mul_assoc, ← mul_assoc (v ^ ((3 : ℝ) - 1)), e, show v ^ (3 : ℝ) = v ^ 3 by norm_cast]
    congr 3
    ring
  rw [h2, integral_const_mul] at h1
  rw [cubicMoment]
  rw [one_div_one_div] at h1
  linarith

end MathlibExt.BesselAiry
