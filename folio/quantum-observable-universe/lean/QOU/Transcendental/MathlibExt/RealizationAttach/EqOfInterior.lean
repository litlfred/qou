import QOU.Transcendental.MathlibExt.RealizationAttach.MemRangeIff

/-!
# RealizationAttach: `eq_of_interior`

* `eq_of_interior`

Archimedean step: T3 `eq_of_interior`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval

universe u

namespace SSet

open TopCat

variable {F K : SSet.{u}} {n m l : ℕ}

namespace IsAttach

variable {f : F ⟶ K} {y : K _⦋m⦌} (h : IsAttach f y)

include h

theorem eq_of_interior {t t' : simplex.{u} m} (ht : Interior t) (e : pointOf y t = pointOf y t') :
    t = t' := by
  have ht' : Interior t' := by
    by_contra h'
    exact (h.mem_range_iff t).mp (e ▸ (h.mem_range_iff t').mpr h') ht
  have e := normalForm_unique h.nonDegenerate ht h.nonDegenerate ht' e
  exact congrArg Prod.snd (eq_of_heq (Sigma.mk.inj e).2)

end IsAttach

end SSet
