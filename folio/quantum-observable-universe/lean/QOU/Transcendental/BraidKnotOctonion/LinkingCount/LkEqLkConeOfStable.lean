import QOU.Transcendental.BraidKnotOctonion.LinkingCount.LkConeVEventuallyOfStable
import QOU.Transcendental.BraidKnotOctonion.LinkingCount
import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant

/-!
# `LinkingCount`, step 4 of 6: `lk_eq_lkCone_of_stable`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingCount` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 lk_eq_lkCone_of_stable
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

local notation "E3" => Fin 3 → ℝ

open Finset Polygon Metric Set Filter Topology
variable (P Q : Polygon ℝ E3)


/-- **`lk` is the cone count at any cone point where every term is generic or disjoint.** -/
theorem lk_eq_lkCone_of_stable (h : Disjoint P.carrier Q.carrier) (o : E3)
    (hc : ∀ j i, ConeStable (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) :
    lk P Q = lkCone o P Q := by
  obtain ⟨ε, hε, hs⟩ := lk_spec P Q h
  obtain ⟨t, ⟨ht1, ht2⟩, ht⟩ := mem_closure_iff_nhds.1
    (dense_generalPosition (baseConf P Q o)) _
    ((lkConeV_eventually_of_stable P Q (c := baseConf P Q o) hc).and
      ((isOpen_near P Q ε).mem_nhds (baseConf_near P Q o hε)))
  rw [hs t ht ht2, ht1]
  rfl


end QOU.MathlibExt.PL
