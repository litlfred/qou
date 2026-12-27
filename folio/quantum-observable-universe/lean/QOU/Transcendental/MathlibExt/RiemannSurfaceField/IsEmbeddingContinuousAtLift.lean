/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingMeroRatio

set_option autoImplicit false

/-!
# Embeddings in a projective space: `continuousAt_lift`

Archimedean step: T3 `continuousAt_lift`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

namespace IsEmbedding

variable {F : X → X → ι → ℂ} (h : IsEmbedding F)

include h

theorem continuousAt_lift (p : X) (i : ι) : ContinuousAt (fun x => F p x i) p := by
  have h1 := (h.holo p i).continuousAt.comp ((chartAt ℂ p).continuousAt (mem_chart_source ℂ p))
  exact h1.congr (coordFun_chart p _)

end IsEmbedding

end RiemannSurfaceField
