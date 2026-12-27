import MathlibExt.ContMDiffChart
import Mathlib.Analysis.Calculus.ContDiff.RestrictScalars

/-!
# Restriction of scalars for manifolds

Let `𝕜'` be a normed algebra over a field `𝕜`, and `E` a normed space over both. A `Cⁿ` manifold over
`𝕜'` modelled on `E` is a `Cⁿ` manifold over `𝕜` with the same charts, and a function that is `Cⁿ`
over `𝕜'` at a point is `Cⁿ` over `𝕜` there. For `ℂ` over `ℝ`: a complex manifold is a smooth real
manifold, and holomorphic functions on it are smooth.

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open scoped Manifold ContDiff

namespace MathlibExt

variable (𝕜 : Type*) {𝕜' E F M : Type*} [NontriviallyNormedField 𝕜] [NontriviallyNormedField 𝕜']
  [NormedAlgebra 𝕜 𝕜'] [NormedAddCommGroup E] [NormedSpace 𝕜 E] [NormedSpace 𝕜' E]
  [IsScalarTower 𝕜 𝕜' E] [NormedAddCommGroup F] [NormedSpace 𝕜 F] [NormedSpace 𝕜' F]
  [IsScalarTower 𝕜 𝕜' F] [TopologicalSpace M] [ChartedSpace E M] {n : WithTop ℕ∞}

variable (𝕜' E M) in
/-- A manifold over `𝕜'` is a manifold over `𝕜`, with the same atlas. -/
theorem isManifold_restrictScalars [IsManifold 𝓘(𝕜', E) n M] : IsManifold 𝓘(𝕜, E) n M := by
  refine isManifold_of_contDiffOn _ _ _ fun e e' he he' => ?_
  have h := HasGroupoid.compatible (G := contDiffGroupoid n 𝓘(𝕜', E)) he he'
  rw [contDiffGroupoid, mem_groupoid_of_pregroupoid] at h
  exact ContDiffOn.restrict_scalars 𝕜 h.1

/-- A function that is `Cⁿ` at `x` over `𝕜'` is `Cⁿ` at `x` over `𝕜`. -/
theorem contMDiffAt_restrictScalars [IsManifold 𝓘(𝕜', E) n M] {f : M → F} {x : M}
    (hf : ContMDiffAt 𝓘(𝕜', E) 𝓘(𝕜', F) n f x) : ContMDiffAt 𝓘(𝕜, E) 𝓘(𝕜, F) n f x := by
  haveI := isManifold_restrictScalars 𝕜 𝕜' E M (n := n)
  have hc := ChartedSpace.chart_mem_atlas (H := E) x
  have hx := mem_chart_source E x
  exact (contMDiffAt_iff_chart hc hx).2
    (((contMDiffAt_iff_chart hc hx).1 hf).restrict_scalars 𝕜)

end MathlibExt
