/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# DeTurck–Gluck on `S³` and `H³`: the derivative of the kernel in closed form

Archimedean step: T3 `hasDerivAt_kernel`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

theorem hasDerivAt_kernel (g : Geometry) {α : ℝ} (hα : α ∈ distances g) :
    HasDerivAt (kernel g) (kernelDeriv g α) α := by
  cases g with
  | sphere =>
    have hs : sin α ≠ 0 := (sin_pos_of_mem_Ioo hα).ne'
    have h := ((((hasDerivAt_id α).const_sub π).const_mul (-(1 / (4 * π ^ 2)))).div
      (hasDerivAt_sin α) hs)
    refine h.congr_deriv ?_
    simp only [kernelDeriv, id]
    field_simp
    ring
  | hyperbolic =>
    have hs : sinh α ≠ 0 := (sinh_pos_iff.mpr hα).ne'
    have h := (hasDerivAt_const α (-(1 / (4 * π)))).div (hasDerivAt_sinh α) hs
    refine h.congr_deriv ?_
    simp only [kernelDeriv]
    field_simp
    ring

end QOU.FluidDynamics.DeTurckGluck
