/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.ScalarFunction.CrossesGood

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `stateIntegral_of_im`

The state integral as an analytic function of all parameters, for `τ` off the negative real axis.

Archimedean step: T3 `stateIntegral_of_im`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- the state integral as a function of all parameters, with `τ` in the slit plane -/
noncomputable def stateIntegral (p : StateParam ι) : ℂ := if p.2.im = 0 then limExt (splitIntegral p.1) {τ | τ.im = 0} p.2 else splitIntegral p.1 p.2

theorem stateIntegral_of_im {p : StateParam ι} (h : p.2.im ≠ 0) : stateIntegral p = splitIntegral p.1 p.2 := if_neg h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
