import QOU.Transcendental.MathlibExt.FormPrimitive.IsPrimAlongAddConst
import QOU.Transcendental.MathlibExt.FormPrimitive.SubConst
import Mathlib.Topology.Connected.Clopen

/-!
# Primitives of a form along a map

`IsPrimAlong ω f G`: near each point of its source, the function `G` is a primitive of `ω` composed
with the map `f`. On a connected source such a function is unique up to a constant. The increase of
`G` along a path is the integral of `ω`.

Archimedean step: T2 `IsPrimAlong.sub_eq`
-/

set_option autoImplicit false
open Filter Topology
open scoped Manifold

namespace MathlibExt.FormPrimitive

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] {Z : Type*} [TopologicalSpace Z]

variable {ω ω' : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G G' : Z → ℂ}

/-- **Two primitives along a map from a connected space differ by a constant.** -/
theorem IsPrimAlong.sub_eq [IsManifold 𝓘(ℂ) 1 X] [PreconnectedSpace Z] (hf : Continuous f)
    (h : IsPrimAlong ω f G) (h' : IsPrimAlong ω f G') (z w : Z) : G z - G' z = G w - G' w := by
  refine IsLocallyConstant.apply_eq_of_preconnectedSpace (f := fun z => G z - G' z)
    ((IsLocallyConstant.iff_eventually_eq _).2 fun z => ?_) z w
  obtain ⟨W, hW, e⟩ := h z
  obtain ⟨W', hW', e'⟩ := h' z
  filter_upwards [e, e', hf.continuousAt.eventually (hW.eventually_sub_eq hW')] with v h1 h2 h3
  rw [h1, h2, h3, e.self_of_nhds, e'.self_of_nhds]

end MathlibExt.FormPrimitive
