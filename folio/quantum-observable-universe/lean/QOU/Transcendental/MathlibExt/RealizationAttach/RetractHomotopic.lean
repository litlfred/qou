import QOU.Transcendental.MathlibExt.RealizationAttach.ToPuncturedRetract

/-!
# RealizationAttach: `retract_homotopic`

* `retract_homotopic`

Archimedean step: T3 `retract_homotopic`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem retract_homotopic :
    (ContinuousMap.id (punctured y)).Homotopic (h.retract ≫ h.toPunctured).hom :=
  ⟨{ toFun := fun p => ⟨h.homotopyFun p.1 p.2, h.homotopyFun_mem _ _⟩
     continuous_toFun := h.continuous_homotopyFun.subtype_mk _
     map_zero_left := fun p => Subtype.ext (h.homotopyFun_zero p)
     map_one_left := fun p => Subtype.ext (h.map_retract p).symm }⟩

end IsAttach

end SSet
