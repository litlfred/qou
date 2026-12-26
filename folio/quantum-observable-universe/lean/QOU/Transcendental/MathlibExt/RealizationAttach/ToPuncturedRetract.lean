import QOU.Transcendental.MathlibExt.RealizationAttach.MapRetract

/-!
# RealizationAttach: `toPunctured_retract`

* `toPunctured_retract`

Archimedean step: T3 `toPunctured_retract`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem toPunctured_retract : h.toPunctured ≫ h.retract = 𝟙 _ := by
  have := h.mono
  refine TopCat.hom_ext (ContinuousMap.ext fun a => toTop_map_injective f ?_)
  exact (h.map_retract _).trans (h.homotopyFun_map 1 a)

end IsAttach

end SSet
