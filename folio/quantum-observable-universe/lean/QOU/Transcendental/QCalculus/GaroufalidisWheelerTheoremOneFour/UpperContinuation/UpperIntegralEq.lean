/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.UpperContinuation.UpperIntegralAna

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `upperIntegral_eq`

Continuation of the state integral to all parameters, for `τ` in the upper half plane.

Archimedean step: T3 `upperIntegral_eq`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem upperIntegral_eq [Nonempty ι] {p : StateParam ι} (hp : p ∈ UpperPart ι) (h : p ∉ planeUnion planeMap planeConst) : upperIntegral p = residueSum p :=
  (limExt_ana arr (fun _ => residueSum_ana) (fun k hk x hx _ _ => base_points k hk x hx) planeMap_ne).2.1 p hp h

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
