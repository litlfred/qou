import QOU.Transcendental.MathlibExt.CompactSurface.PointMap.NearRegular

/-!
# A field automorphism gives a holomorphic map of the surface: `regular_transport`

One step towards `mdifferentiable_pointMap`; see `PointMap.lean`.

Archimedean step: T3 regular_transport
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- Transport of values. -/
theorem regular_transport {F G : Mero X} {x y : X} (σ : Mero X ≃ₐ[ℂ] Mero X)
    (h : ∀ H, ord y H = ord x (σ H)) (hG : σ F = G) (h0 : 0 ≤ ord y F) :
    regular G x = regular F y := by
  subst hG
  have h1 := near_regular (F := σ F) (x := x) (by rw [← h]; exact h0)
  have h2 := near_regular h0
  have h3 : Near (ord x) 1 (σ F - algebraMap ℂ _ (regular F y)) := by
    rcases h2 with h2 | h2
    · refine .inl ?_
      have := congrArg σ h2
      rwa [map_sub, map_zero, AlgEquiv.commutes] at this
    · refine .inr ?_
      rwa [h, map_sub, AlgEquiv.commutes] at h2
  exact Near.value_unique (ord_mem x).1 (ord_mem x).2.2 h1 h3

end CompactSurface
