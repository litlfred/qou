/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.IsEmbeddingRatioEventuallyEq

set_option autoImplicit false

/-!
# Embeddings in a projective space: `mero_ratio`

Archimedean step: T3 `mero_ratio`
-/

open Filter Topology

namespace RiemannSurfaceField

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {ι : Type*}

namespace IsEmbedding

variable {F : X → X → ι → ℂ} (h : IsEmbedding F)

include h

theorem mero_ratio (i j : ι) (p : X) : MeroAt (ratio F i j) p :=
  (show MeroAt (fun x => F p x i / F p x j) p from (h.holo p i).meromorphicAt.div (h.holo p j).meromorphicAt).congr
    (nhdsWithin_le_nhds (h.ratio_eventuallyEq p i j).symm)

end IsEmbedding

end RiemannSurfaceField
