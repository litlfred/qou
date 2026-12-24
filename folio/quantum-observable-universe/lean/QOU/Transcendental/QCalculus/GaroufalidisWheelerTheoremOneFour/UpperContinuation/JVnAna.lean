/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.UpperContinuation.ExtOfReg

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `JVn_ana`

Continuation of the state integral to all parameters, for `τ` in the upper half plane.

Archimedean step: T3 `JVn_ana`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem JVn_ana {d : ℂ} {p : StateParam ι} (h : LineRegular d p) : MultiAnalytic (fun q => -(lineIntegral d q / (2 * Real.pi * I))) p :=
  ((lineIntegral_ana h).div (MultiAnalytic.const _) (by simp [Real.pi_ne_zero])).neg

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
