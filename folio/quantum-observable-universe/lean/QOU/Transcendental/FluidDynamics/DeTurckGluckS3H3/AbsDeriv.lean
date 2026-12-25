/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Basic
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelDeriv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.KernelDerivNonneg

/-!
# DeTurck–Gluck on `S³` and `H³`: the length of the kernel

Archimedean step: T3 `absDeriv_eq`
-/

namespace QOU.FluidDynamics.DeTurckGluck

open MeasureTheory Real Set Filter

theorem absDeriv_eq (g : Geometry) {r : ℝ} (hr : r ∈ distances g) :
    |deriv (kernel g) r| = kernelDeriv g r := by
  rw [(hasDerivAt_kernel g hr).deriv, abs_of_nonneg (kernelDeriv_nonneg g hr)]

end QOU.FluidDynamics.DeTurckGluck
