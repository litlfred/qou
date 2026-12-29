/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckHelicityBound
import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp

/-!
# DeTurck–Gluck on `S³` and `H³`: the constant `N(R)` is nonnegative

Archimedean step: T1 `normBound_nonneg`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open Real

theorem normBound_nonneg {g : Geometry} {R : ℝ} (hR : 0 < R) (hRπ : g = .sphere → R ≤ π) :
    0 ≤ normBound g R := by
  cases g with
  | sphere =>
    have h1 := cos_le_one R
    have h2 := sin_nonneg_of_nonneg_of_le_pi hR.le (hRπ rfl)
    exact mul_nonneg (by positivity) (add_nonneg (by linarith)
      (mul_nonneg (sub_nonneg.mpr (hRπ rfl)) h2))
  | hyperbolic => exact (sinh_pos_iff.mpr hR).le

end QOU.FluidDynamics.DeTurckGluck
