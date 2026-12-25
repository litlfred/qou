/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunOfMapMul

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ofMap_add`

Archimedean step: T3 `ofMap_add`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

theorem ofMap_add {f g : X → ℂ} {hf hg} : ofMap f hf + ofMap g hg = ofMap (f + g) fun p => MeromorphicAt.add (hf p) (hg p) := rfl

end MeroFun

end RiemannSurfaceField
