/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.OrderSimpleZero

set_option autoImplicit false

/-!
# Embeddings in a projective space: `ratio_eventuallyEq`

Archimedean step: T3 `ratio_eventuallyEq`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

namespace IsEmbedding

variable {F : X → X → ι → ℂ} (h : IsEmbedding F)

include h

theorem ratio_eventuallyEq (p : X) (i j : ι) : ratio F i j =ᶠ[𝓝 p] fun x => F p x i / F p x j := by
  filter_upwards [h.scale p] with x hx
  obtain ⟨c, hc, e⟩ := hx
  rw [e, Pi.smul_apply, Pi.smul_apply, smul_eq_mul, smul_eq_mul, mul_div_mul_left _ _ hc]
  rfl

end IsEmbedding

end RiemannSurfaceField
