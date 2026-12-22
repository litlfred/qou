import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkConeVEventuallyOf
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 4 of 18: `lk_eq_lkCone`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lk_eq_lkCone`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **`lk` is the cone count at a cone point that is generic for `(P, Q)` itself.** -/
theorem lk_eq_lkCone (h : Disjoint P.carrier Q.carrier) (o : E3)
    (hc : ∀ j i, ConeGen (Q.v j) (Q.v (Q.next j)) o (P.v i) (P.v (P.next i))) :
    lk P Q = lkCone o P Q := by
  obtain ⟨ε, hε, hs⟩ := lk_spec P Q h
  obtain ⟨t, ⟨ht1, ht2⟩, ht⟩ := mem_closure_iff_nhds.1
    (dense_generalPosition (baseConf P Q o)) _
    ((lkConeV_eventually_of P Q (c := baseConf P Q o) hc).and
      ((isOpen_near P Q ε).mem_nhds (baseConf_near P Q o hε)))
  rw [hs t ht ht2, ht1]
  rfl

end QOU.MathlibExt.PL
