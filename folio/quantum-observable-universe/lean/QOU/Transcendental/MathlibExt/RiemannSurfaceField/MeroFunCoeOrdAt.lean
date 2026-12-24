/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunNeZeroOfOfMap

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `coe_ordAt`

Archimedean step: T3 `coe_ordAt`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

variable [T1Space X] [ConnectedSpace X]

theorem coe_ordAt {f : X → ℂ} {hf} (h : ofMap f hf ≠ 0) (p : X) : ((ordAt p (ofMap f hf) : ℤ) : WithTop ℤ) = orderAt f p := by
  refine WithTop.coe_untop₀_of_ne_top fun e => ?_
  have := punctured_neBot p
  obtain ⟨x, h1, h2⟩ := (Filter.Eventually.and (orderAt_eq_top.1 e) (ne_zero_of_ofMap h p)).exists
  exact h2 h1

end MeroFun

end RiemannSurfaceField
