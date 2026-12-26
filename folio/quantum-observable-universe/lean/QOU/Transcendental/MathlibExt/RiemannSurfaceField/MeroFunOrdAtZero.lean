/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOrdAtMk

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ordAt_zero`

Archimedean step: T3 `ordAt_zero`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

theorem ordAt_zero (p : X) : ordAt p (0 : MeroFun X) = 0 := by
  have h : orderAt (0 : X → ℂ) p = ⊤ := orderAt_eq_top.2 (.of_forall fun _ => rfl)
  exact (ordAt_mk p 0 fun _ => MeromorphicAt.const 0 _).trans (by rw [h]; rfl)

end MeroFun

end RiemannSurfaceField
