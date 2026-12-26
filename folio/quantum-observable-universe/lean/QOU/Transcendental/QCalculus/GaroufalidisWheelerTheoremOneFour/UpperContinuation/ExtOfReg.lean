/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.DirectionChoice.ExistsReg

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `ext_of_reg`

Continuation of the state integral to all parameters, for `τ` in the upper half plane.

Archimedean step: T3 `ext_of_reg`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

theorem ext_of_reg [Nonempty ι] {d : ℂ} {p : StateParam ι} (h : LineRegular d p) : ∀ᶠ q in 𝓝 p, q ∉ planeUnion planeMap planeConst → residueSum q = -(lineIntegral d q / (2 * Real.pi * I)) := by
  filter_upwards [h.eventually_p] with q hq hb
  have : (2 * Real.pi * I : ℂ) ≠ 0 := by simp [Real.pi_ne_zero]
  rw [lineIntegral_eq hq hb]; field_simp

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
