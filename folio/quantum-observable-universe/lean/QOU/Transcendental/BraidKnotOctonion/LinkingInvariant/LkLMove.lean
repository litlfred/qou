import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.ExistsOther
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 15 of 18: `lkL_move`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lkL_move`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

/-- **`lkL` is invariant under one move.** -/
theorem lkL_move {L L' : PolygonalLink ℝ E3} (hm : Move L L') : lkL L = lkL L' := by
  cases hm with
  | relabel e r h =>
    have hk : L.k = L'.k := by simpa using Fintype.card_congr e
    by_cases h2 : L.k = 2
    swap
    · rw [lkL, lkL, dif_neg h2, dif_neg (by rw [← hk]; exact h2)]
    obtain ⟨m', hm'⟩ := exists_other h2 ⟨0, by omega⟩
    rw [lkL_eq L h2 _ _ hm'.symm, lkL_eq L' (hk ▸ h2) _ _ (e.injective.ne hm'.symm), h, h,
      lk_rotateBy_left, lk_rotateBy_right]
  | delta e m c hother hmm htri =>
    have hk : L.k = L'.k := by simpa using Fintype.card_congr e
    by_cases h2 : L.k = 2
    swap
    · rw [lkL, lkL, dif_neg h2, dif_neg (by rw [← hk]; exact h2)]
    obtain ⟨m', hm'⟩ := exists_other h2 m
    have hd : Disjoint (L.comp m).carrier (L.comp m').carrier := L.disjoint hm'.symm
    have hd' : Disjoint (L'.comp (e m)).carrier (L'.comp (e m')).carrier :=
      L'.disjoint (e.injective.ne hm'.symm)
    rw [hmm, hother m' hm'] at hd'
    rw [lkL_eq L h2 _ _ hm'.symm, lkL_eq L' (hk ▸ h2) _ _ (e.injective.ne hm'.symm), hmm,
      hother m' hm']
    exact (lk_subdivideLast _ _ c hd hd' (deltaTriangle_disjoint_comp L m c htri m' hm')).symm

end QOU.MathlibExt.PL
