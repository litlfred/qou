/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapEq

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ofMap_eq_zero`

Archimedean step: T3 `ofMap_eq_zero`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

theorem ofMap_eq_zero {f : X → ℂ} {hf} : ofMap f hf = 0 ↔ ∀ p, ∀ᶠ x in 𝓝[≠] p, f x = 0 :=
  ofMap_eq (g := 0) (hg := fun _ => MeromorphicAt.const 0 _)

end MeroFun

end RiemannSurfaceField
