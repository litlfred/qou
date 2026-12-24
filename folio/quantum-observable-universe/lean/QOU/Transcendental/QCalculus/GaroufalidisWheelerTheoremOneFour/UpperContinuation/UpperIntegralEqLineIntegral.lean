/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.UpperContinuation.UpperIntegralEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `upperIntegral_eq_lineIntegral`

Continuation of the state integral to all parameters, for `τ` in the upper half plane.

Archimedean step: T3 `upperIntegral_eq_lineIntegral`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem upperIntegral_eq_lineIntegral [Nonempty ι] {d : ℂ} {p : StateParam ι} (h : LineRegular d p) : upperIntegral p = -(lineIntegral d p / (2 * Real.pi * I)) :=
  (limExt_ana arr (fun _ => residueSum_ana) (fun k hk x hx _ _ => base_points k hk x hx) planeMap_ne).2.2 p h.im_pos _ (JVn_ana h).continuousAt (ext_of_reg h)

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
