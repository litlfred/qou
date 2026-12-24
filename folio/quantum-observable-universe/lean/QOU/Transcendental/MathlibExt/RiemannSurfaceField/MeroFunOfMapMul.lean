/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapEqZero

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ofMap_mul`

Archimedean step: T3 `ofMap_mul`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

theorem ofMap_mul {f g : X → ℂ} {hf hg} : ofMap f hf * ofMap g hg = ofMap (f * g) fun p => MeromorphicAt.mul (hf p) (hg p) := rfl

end MeroFun

end RiemannSurfaceField
