import QOU.Transcendental.MathlibExt.CompactSurface.Points.RegularMdifferentiableAt

/-!
# The order at a point is a discrete valuation: `const_of_ord_nonneg`

One step towards `ord_mem`; see `Points.lean`.

Archimedean step: T3 const_of_ord_nonneg
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
variable [CompactSpace X] [ConnectedSpace X]

/-- **A function without poles is constant.** -/
theorem const_of_ord_nonneg {F : Mero X} (h : ∀ x, 0 ≤ ord x F) :
    F ∈ Set.range (algebraMap ℂ (Mero X)) := by
  have h1 : MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (regular F) := fun x => regular_mdifferentiableAt (h x)
  obtain ⟨c, hc⟩ := h1.exists_eq_const_of_compactSpace
  refine ⟨c, ?_⟩
  rw [← mk_rep F, ← mk.commutes c]
  refine mk_eq.2 fun x => ?_
  filter_upwards [(regular_spec F (mk_rep F) x).1] with y hy
  rw [← hy, hc]; rfl

end CompactSurface
