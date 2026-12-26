import QOU.Transcendental.BraidKnotOctonion.LinkingInvariant.LkSubdivideLast
import QOU.Transcendental.BraidKnotOctonion.LinkingWellDefinedReal

/-!
# `LinkingInvariant`, step 13 of 18: `lkL_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.LinkingInvariant` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file
`QOU.Transcendental.BraidKnotOctonion.LinkingInvariant`. Names and namespaces are unchanged.

Archimedean step: `lkL_eq`
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL
open Finset Polygon Metric Set Filter Topology
local notation "E3" => Fin 3 → ℝ
variable (P Q : Polygon ℝ E3)

lemma lkL_eq (L : PolygonalLink ℝ E3) (h : L.k = 2) (i j : Fin L.k) (hij : i ≠ j) :
    lkL L = lk (L.comp i) (L.comp j) := by
  rw [lkL, dif_pos h]
  have hi := i.2
  have hj := j.2
  have hv : i.val ≠ j.val := fun e => hij (Fin.ext e)
  rcases Nat.lt_or_ge i.val 1 with h1 | h1
  · have ei : i = ⟨0, by omega⟩ := Fin.ext (by simp; omega)
    have ej : j = ⟨1, by omega⟩ := Fin.ext (by simp; omega)
    rw [ei, ej]
  · have ei : i = ⟨1, by omega⟩ := Fin.ext (by simp; omega)
    have ej : j = ⟨0, by omega⟩ := Fin.ext (by simp; omega)
    rw [ei, ej]
    exact lk_symm _ _

end QOU.MathlibExt.PL
