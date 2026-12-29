/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# DeTurck–Gluck on `S³` and `H³`: the derivative of `N(R)`

Archimedean step: T3 `hasDerivAt_normBound`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

/-- `N' = φ' · area`. -/
theorem hasDerivAt_normBound (g : Geometry) {r : ℝ} (hr : r ∈ distances g) :
    HasDerivAt (normBound g) (kernelDeriv g r * sphereArea g r) r := by
  cases g with
  | sphere =>
    have hs : sin r ≠ 0 := (sin_pos_of_mem_Ioo hr).ne'
    have h := ((((hasDerivAt_cos r).const_sub 1).const_mul 2).add
      (((hasDerivAt_id r).const_sub π).mul (hasDerivAt_sin r))).const_mul (1 / π)
    refine h.congr_deriv ?_
    simp only [kernelDeriv, sphereArea, id]
    field_simp
    ring
  | hyperbolic =>
    have hs : sinh r ≠ 0 := (sinh_pos_iff.mpr hr).ne'
    refine (hasDerivAt_sinh r).congr_deriv ?_
    simp only [kernelDeriv, sphereArea]
    field_simp

end QOU.FluidDynamics.DeTurckGluck
