/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapInv

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ordAt_mk`

Archimedean step: T3 `ordAt_mk`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

/-- The order at `p`; the order of the function `0` is set to `0`. -/
noncomputable def ordAt (p : X) (g : MeroFun X) : ℤ :=
  Germ.liftOn g.1 (fun f => (orderAt f p).untop₀) fun _ _ h => congrArg _ (orderAt_congr (eventually_codiscrete.1 h p))

theorem ordAt_mk (p : X) (f : X → ℂ) (hf) : ordAt p (ofMap f hf) = (orderAt f p).untop₀ := rfl

end MeroFun

end RiemannSurfaceField
