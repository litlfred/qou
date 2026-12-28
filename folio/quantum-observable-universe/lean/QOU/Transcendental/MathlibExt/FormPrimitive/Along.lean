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

/-- **`G` is a primitive of `ω` along the map `f`.** -/
def IsPrimAlong (ω : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ) (f : Z → X) (G : Z → ℂ) : Prop :=
  ∀ z, ∃ W, IsPrim ω W (f z) ∧ ∀ᶠ w in 𝓝 z, G w = W (f w)

variable {ω ω' : ∀ x : X, TangentSpace 𝓘(ℂ) x →L[ℂ] ℂ} {f : Z → X} {G G' : Z → ℂ}

theorem IsPrimAlong.comp (h : IsPrimAlong ω f G) {Y : Type*} [TopologicalSpace Y] {g : Y → Z}
    (hg : Continuous g) : IsPrimAlong ω (f ∘ g) (G ∘ g) := fun y => by
  obtain ⟨W, hW, e⟩ := h (g y)
  exact ⟨W, hW, hg.continuousAt.eventually e⟩

theorem IsPrim.lin {W W' : X → ℂ} {p : X} (h : IsPrim ω W p) (h' : IsPrim ω' W' p) (a b : ℂ) :
    IsPrim (a • ω + b • ω') (fun x => a * W x + b * W' x) p := by
  filter_upwards [h, h'] with x h1 h2
  exact (h1.const_smul a).add (h2.const_smul b)

theorem IsPrimAlong.lin (h : IsPrimAlong ω f G) (h' : IsPrimAlong ω' f G') (a b : ℂ) :
    IsPrimAlong (a • ω + b • ω') f fun z => a * G z + b * G' z := fun z => by
  obtain ⟨W, hW, e⟩ := h z
  obtain ⟨W', hW', e'⟩ := h' z
  refine ⟨_, hW.lin hW' a b, ?_⟩
  filter_upwards [e, e'] with w h1 h2
  rw [h1, h2]

theorem IsPrimAlong.add_const (h : IsPrimAlong ω f G) (c : ℂ) :
    IsPrimAlong ω f fun z => G z + c := fun z => by
  obtain ⟨W, hW, e⟩ := h z
  refine ⟨fun x => W x + c, hW.mono fun x hx => ?_, e.mono fun w hw => by simp only [hw]⟩
  have := hx.add (hasMFDerivAt_const (I := 𝓘(ℂ)) (I' := 𝓘(ℂ)) c x)
  rwa [add_zero] at this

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
