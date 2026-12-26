import QOU.Transcendental.MathlibExt.CompactSurface.FunctionField
import QOU.MathlibExt.RiemannHurwitz.CoordinateDifferential

/-!
# Points of the surface and places of its function field

`mem_curvePoints_iff_ord`: the discrete valuations of the field of meromorphic functions that are
trivial on `ℂ` are the orders `ord x` at the points `x` of the surface.

Archimedean step: T3 mem_curvePoints_iff_ord
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- **The points of the function field are the points of the surface.** -/
theorem mem_curvePoints_iff_ord {ν : Mero X → ℤ} :
    ν ∈ curvePoints ℂ (Mero X) ↔ ∃ x : X, ν = ord x := by
  refine ⟨fun h => ?_, fun ⟨x, hx⟩ => hx ▸ ord_mem x⟩
  obtain ⟨_, _, _, _, _, _, _⟩ := exists_functionField X
  obtain ⟨f, hf, hp⟩ := exists_one_pole_of_point h
  by_contra hc
  push_neg at hc
  exact hf (const_of_ord_nonneg fun x => hp _ (ord_mem x) (hc x).symm)

variable (X) in
/-- The points of the surface as points of its function field. -/
noncomputable def pointEquiv : X ≃ curvePoints ℂ (Mero X) :=
  Equiv.ofBijective (fun x => ⟨ord x, ord_mem x⟩)
    ⟨fun _ _ h => ord_injective (congrArg Subtype.val h), fun ν => by
      obtain ⟨x, hx⟩ := mem_curvePoints_iff_ord.1 ν.2
      exact ⟨x, Subtype.ext hx.symm⟩⟩

end CompactSurface
