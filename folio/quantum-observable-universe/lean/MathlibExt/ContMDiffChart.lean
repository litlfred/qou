import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace

/-!
# Smoothness at a point, read in any chart of the atlas

For a manifold modelled on a normed space `E` over any field, a function is `Cⁿ` at `x` if and only if
its expression in any chart of the atlas around `x` is `Cⁿ` there.

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Filter Topology
open scoped Manifold ContDiff

namespace MathlibExt

/-- A function is `Cⁿ` at `x` iff its expression in a chart of the atlas is `Cⁿ`. -/
theorem contMDiffAt_iff_chart {𝕜 E F M : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E]
    [NormedSpace 𝕜 E] [NormedAddCommGroup F] [NormedSpace 𝕜 F] [TopologicalSpace M]
    [ChartedSpace E M] {n : WithTop ℕ∞} [IsManifold 𝓘(𝕜, E) n M] {e : OpenPartialHomeomorph M E}
    (he : e ∈ atlas E M) {x : M} (hx : x ∈ e.source) {f : M → F} :
    ContMDiffAt 𝓘(𝕜, E) 𝓘(𝕜, F) n f x ↔ ContDiffAt 𝕜 n (fun z => f (e.symm z)) (e x) := by
  have hm : e ∈ IsManifold.maximalAtlas 𝓘(𝕜, E) n M := IsManifold.subset_maximalAtlas he
  have hinv : e.symm (e x) = x := e.left_inv hx
  constructor
  · intro h
    refine ContMDiffAt.contDiffAt ?_
    exact ContMDiffAt.comp (e x) (g := f) (by rwa [hinv])
      (contMDiffAt_symm_of_mem_maximalAtlas hm (e.map_source hx))
  · intro h
    have h1 := ContMDiffAt.comp x (g := fun z => f (e.symm z)) h.contMDiffAt
      (contMDiffAt_of_mem_maximalAtlas hm hx)
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [e.open_source.mem_nhds hx] with y hy
    simp [e.left_inv hy]

end MathlibExt
