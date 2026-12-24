/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingEventuallyCoordNe

set_option autoImplicit false

/-!
# Embeddings in a projective space: `tendsto_ratio`

Archimedean step: T3 `tendsto_ratio`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

namespace IsEmbedding

variable {F : X → X → ι → ℂ} (h : IsEmbedding F)

include h

theorem tendsto_ratio {p : X} {j : ι} (hj : F p p j ≠ 0) (i : ι) : Tendsto (ratio F i j) (𝓝[≠] p) (𝓝 (F p p i / F p p j)) :=
  ((((h.continuousAt_lift p i).div (h.continuousAt_lift p j) hj).tendsto).congr' (h.ratio_eventuallyEq p i j).symm).mono_left
    nhdsWithin_le_nhds

end IsEmbedding

end RiemannSurfaceField
