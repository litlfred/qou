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
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# `sinh_le_mul_cosh`

Part of the proof of Johansson's Lemma 3.9: sinh on the ray of angle π/3. The overview is in
`QOU/Transcendental/MathlibExt/SchlafliBessel.lean`.

Archimedean step: T2 `sinh_le_mul_cosh`
-/

set_option autoImplicit false

namespace MathlibExt.BesselAiry



/-- The direction `e^{iπ/3}`. -/
noncomputable def rayDir : ℂ := ⟨1 / 2, √3 / 2⟩

theorem sinh_le_mul_cosh {a : ℝ} (ha : 0 ≤ a) : Real.sinh a ≤ a * Real.cosh a := by
  have h := Convex.image_sub_le_mul_sub_of_deriv_le (convex_Icc 0 a)
    Real.continuous_sinh.continuousOn Real.differentiable_sinh.differentiableOn
    (C := Real.cosh a) (fun x hx => by
      rw [interior_Icc] at hx
      rw [Real.deriv_sinh, Real.cosh_le_cosh, abs_of_pos hx.1, abs_of_nonneg ha]
      exact hx.2.le) 0 (Set.left_mem_Icc.2 ha) a (Set.right_mem_Icc.2 ha) ha
  rw [Real.sinh_zero, sub_zero, sub_zero, mul_comm] at h
  exact h

end MathlibExt.BesselAiry
