/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# DeTurck–Gluck on `S³` and `H³`: the volume of balls grows by the area of spheres

Archimedean step: T3 `hasDerivAt_ballVolume`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

theorem hasDerivAt_ballVolume (g : Geometry) (r : ℝ) :
    HasDerivAt (ballVolume g) (sphereArea g r) r := by
  cases g with
  | sphere =>
    have h := ((hasDerivAt_id r).sub ((hasDerivAt_sin r).mul (hasDerivAt_cos r))).const_mul (2 * π)
    refine h.congr_deriv ?_
    simp only [sphereArea]
    linear_combination -(2 * π) * (sin_sq_add_cos_sq r)
  | hyperbolic =>
    have h := (((hasDerivAt_sinh r).mul (hasDerivAt_cosh r)).sub (hasDerivAt_id r)).const_mul
      (2 * π)
    refine h.congr_deriv ?_
    simp only [sphereArea]
    linear_combination (2 * π) * (cosh_sq r)

end QOU.FluidDynamics.DeTurckGluck
