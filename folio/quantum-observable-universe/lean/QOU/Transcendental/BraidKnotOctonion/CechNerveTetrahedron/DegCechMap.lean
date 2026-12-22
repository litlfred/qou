import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2EqOneIff
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 6 of 9: `degCech_map`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degCech_map
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)
variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

/-- The degree on the colimit `Ȟ²` when the only admissible cover is the
tetrahedral one. -/
noncomputable def degCech (x : CechH2 (contPresheaf X G) (· = tetCover U)) : G :=
  degH2 (G := G) hU (toCofinal (contPresheaf_comm (X := X)) (tetCover U) tetCover_cof x)

theorem degCech_map (φ : G →* H) (hφ : Continuous φ)
    (x : CechH2 (contPresheaf X G) (· = tetCover U)) :
    degCech hU (CechH2.map (postcomp X φ hφ) x) = φ (degCech hU x) := by
  induction x using Quot.ind with
  | mk y =>
    change degH2 hU (toCofinalAux (tetCover U) tetCover_cof (y.map _)) =
      φ (degH2 hU (toCofinalAux (tetCover U) tetCover_cof y))
    unfold toCofinalAux
    exact deg_map hU φ hφ (y.c.pull (tetCover_cof y.cov y.adm).some.r
      (tetCover_cof y.cov y.adm).some.f)
end CentralExtension.Cech
