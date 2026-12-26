import QOU.Transcendental.MathlibExt.CompactSurface.Pullback.PullOrdAt

/-!
# Pullback of meromorphic functions: `pullFun_null`

One step towards `ord_pull`; see `Pullback.lean`.

Archimedean step: T3 pullFun_null
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

section pull

variable (φ : X ≃ₜ X) (h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ) (h2 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) φ.symm)

/-- Composition with `φ`. -/
def pullFun : merFun X →ₐ[ℂ] merFun X where
  toFun f := ⟨fun y => (f : X → ℂ) (φ y), fun x => (pull_ordAt φ h1 h2 f x).1⟩
  map_one' := rfl
  map_mul' _ _ := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  commutes' _ := rfl

theorem pullFun_null (f : merFun X) (hf : f ∈ nullIdeal X) : mk (pullFun φ h1 h2 f) = 0 := by
  refine mk_eq_zero.2 fun x => ?_
  have h3 : Tendsto φ (𝓝[≠] x) (𝓝[≠] (φ x)) :=
    tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within _
      (φ.continuous.continuousAt.tendsto.mono_left nhdsWithin_le_nhds) (by
        filter_upwards [self_mem_nhdsWithin] with y hy h
        exact hy (φ.injective h))
  exact h3.eventually (hf (φ x))

end pull

end CompactSurface
