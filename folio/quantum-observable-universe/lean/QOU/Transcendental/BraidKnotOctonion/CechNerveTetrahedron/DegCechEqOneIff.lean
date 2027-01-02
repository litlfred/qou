import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegCechMap
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechNerveTetrahedron`, step 7 of 9: `degCech_eq_one_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degCech_eq_one_iff
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)
variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

theorem degCech_eq_one_iff (x : CechH2 (contPresheaf X G) (· = tetCover U)) :
    degCech hU x = 1 ↔ x = cechClass (Cov := (· = tetCover U)) (tetCover U) rfl TwoCocycle.one := by
  unfold degCech
  rw [degH2_eq_one_iff]
  constructor
  · intro h
    have := toCech_toCofinal (Cov := (· = tetCover U)) (contPresheaf_comm (X := X)) (tetCover U) rfl tetCover_cof x
    rw [h] at this; exact this.symm
  · rintro rfl
    exact toCofinal_toCech (Cov := (· = tetCover U)) (contPresheaf_comm (X := X)) (tetCover U) rfl tetCover_cof 1
end CentralExtension.Cech
