/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.MeroFunExistsOfMap

set_option autoImplicit false

/-!
# The field of meromorphic functions on a Riemann surface: `ofMap_eq`

Archimedean step: T3 `ofMap_eq`
-/

open Filter Topology

namespace RiemannSurfaceField

variable (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X]

namespace MeroFun

variable {X}

theorem ofMap_eq {f g : X → ℂ} {hf hg} : ofMap f hf = ofMap g hg ↔ ∀ p, f =ᶠ[𝓝[≠] p] g :=
  Subtype.ext_iff.trans (Germ.coe_eq.trans eventually_codiscrete)

end MeroFun

end RiemannSurfaceField
