/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.PLCollinear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# A collinear corner on every component

`PolygonalLink.deltaEquiv_insertCollinear` puts one collinear corner on the closing edge of one
component. Doing it for each component in turn puts one on every component at once.

## What is a THEOREM here

* `PolygonalLink.deltaEquiv_insertAll` — a collinear corner on the closing edge of every
  component.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace PolygonalLink

variable {𝕜 : Type*} [CommRing 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E : Type*} [AddCommGroup E] [Module 𝕜 E]

/-- **A collinear corner on the closing edge of every component.** -/
theorem deltaEquiv_insertAll [NoZeroSMulDivisors 𝕜 E] (L : PolygonalLink 𝕜 E) (c : Fin L.k → E)
    (hc : ∀ i, c i ∈ openSegment 𝕜 ((L.comp i).v (Fin.last _)) ((L.comp i).v 0)) :
    ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧ ∃ hk : L.k = L'.k,
      ∀ i, L'.comp (Fin.cast hk i) = (L.comp i).subdivideLast (c i) := by
  have key : ∀ S : Finset (Fin L.k), ∃ L' : PolygonalLink 𝕜 E, DeltaEquiv L L' ∧
      ∃ hk : L.k = L'.k, ∀ i, L'.comp (Fin.cast hk i) =
        if i ∈ S then (L.comp i).subdivideLast (c i) else L.comp i := by
    intro S
    induction S using Finset.induction_on with
    | empty => exact ⟨L, Relation.EqvGen.refl _, rfl, fun i => by simp⟩
    | insert a S ha ih =>
      obtain ⟨L', hd, hk, hc'⟩ := ih
      have hca : c a ∈ openSegment 𝕜 ((L'.comp (Fin.cast hk a)).v (Fin.last _))
          ((L'.comp (Fin.cast hk a)).v 0) := by
        rw [hc', if_neg ha]; exact hc a
      refine ⟨L'.insertCollinear (Fin.cast hk a) (c a) hca,
        Relation.EqvGen.trans _ _ _ hd (L'.deltaEquiv_insertCollinear _ _ hca), hk, fun i => ?_⟩
      rw [insertCollinear_comp]
      by_cases hi : i = a
      · subst hi
        rw [Function.update_self, hc', if_neg ha, if_pos (Finset.mem_insert_self _ _)]
      · rw [Function.update_of_ne (fun e => hi (Fin.cast_injective hk e)), hc']
        simp [Finset.mem_insert, hi]
  obtain ⟨L', hd, hk, hc'⟩ := key Finset.univ
  exact ⟨L', hd, hk, fun i => by rw [hc', if_pos (Finset.mem_univ _)]⟩

end PolygonalLink

end QOU.MathlibExt.PL
