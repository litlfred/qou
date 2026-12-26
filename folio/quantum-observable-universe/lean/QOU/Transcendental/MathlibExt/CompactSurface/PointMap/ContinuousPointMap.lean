import QOU.Transcendental.MathlibExt.CompactSurface.PointMap.TendstoPole

/-!
# A field automorphism gives a holomorphic map of the surface: `continuous_pointMap`

One step towards `mdifferentiable_pointMap`; see `PointMap.lean`.

Archimedean step: T3 continuous_pointMap
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]
variable {φ : X → X} {σ : Mero X ≃ₐ[ℂ] Mero X} (h : ∀ x H, ord (φ x) H = ord x (σ H))
include h

/-- **The map on points is continuous.** -/
theorem continuous_pointMap : Continuous φ := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  obtain ⟨d, F, hd, hF, ho⟩ := exists_one_pole (φ x)
  have hval : ∀ y, y ≠ φ x → 0 ≤ ord y F := fun y hy =>
    (hF.1 y hy).elim (fun h0 => by rw [h0, ord_zero]) id
  refine tendsto_nhds.2 fun U hU hxU => ?_
  obtain ⟨C, hC⟩ : ∃ C, ∀ y ∈ Uᶜ, ‖regular F y‖ ≤ C :=
    (hU.isClosed_compl.isCompact).exists_bound_of_continuousOn fun y hy =>
      (regular_mdifferentiableAt (hval y fun e => hy (e ▸ hxU))).continuousAt.continuousWithinAt
  have h1 : ord x (σ F) < 0 := by rw [← h, ho]; omega
  have h2 := (tendsto_pole h h1).eventually (eventually_gt_atTop C)
  have h3 : ∀ᶠ y in 𝓝[≠] x, φ y ∈ U := by
    filter_upwards [h2] with y hy
    by_cases hy2 : φ y = φ x
    · rw [hy2]; exact hxU
    by_contra hy3
    rw [regular_transport σ (h y) rfl (hval _ hy2)] at hy
    exact absurd (hC _ hy3) (not_le.2 hy)
  filter_upwards [eventually_nhdsWithin_iff.1 h3] with y hy
  by_cases hyx : y = x
  · rw [hyx]; exact hxU
  · exact hy hyx

end CompactSurface
