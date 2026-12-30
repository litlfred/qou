import QOU.Transcendental.MathlibExt.CoveringAction.ExistsIsOpenLabel

/-!
# CoveringAction: `continuousConstSMul_realization`

* `continuousConstSMul_realization`: the group acts on the realization by continuous maps.

Archimedean step: T3 `continuousConstSMul_realization`
-/

open CategoryTheory Opposite Simplicial Topology

universe u v

namespace SSet

open TopCat

variable {G : Type v} [Group G] {E K : SSet.{u}} {D : Type u} (ρ : G →* End E)

variable {ρ} {p : E ⟶ K}

variable (ρ) in
/-- The group acts on the realization by continuous maps. -/
theorem continuousConstSMul_realization :
    letI := realizationAction ρ; ContinuousConstSMul G (toTop.obj E) :=
  letI := realizationAction ρ
  ⟨fun g => (toTop.map (ρ g).asHom).hom.continuous⟩

end SSet
