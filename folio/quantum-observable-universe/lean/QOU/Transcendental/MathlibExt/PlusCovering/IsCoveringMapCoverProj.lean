import QOU.Transcendental.MathlibExt.PlusCovering.MkProj

/-!
# PlusCovering: `isCoveringMap_coverProj`

* `cover`: the universal covering of the plus construction.
* `coverProj`: the covering map.
* `isCoveringMap_coverProj`

Archimedean step: T3 `isCoveringMap_coverProj`
-/

open CategoryTheory TopCat ChainComplex

universe u

namespace plusSpace

variable (P : Type u) [Group P]

/-- The universal covering of the plus construction. -/
noncomputable abbrev cover : TopCat.{u} :=
  coneCover (AcyclicCover.proj P) (AcyclicCover.mk_proj P)

/-- The covering map. -/
noncomputable abbrev coverProj : cover P ⟶ plusSpace P :=
  coneCover.proj (AcyclicCover.proj P) (AcyclicCover.mk_proj P)

theorem isCoveringMap_coverProj : IsCoveringMap (coverProj P) := coneCover.isCoveringMap_proj _ _

end plusSpace
