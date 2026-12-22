import QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron.DegH2Surjective
import QOU.Transcendental.BraidKnotOctonion.CechCofinalCover
import QOU.Core.Cech.TetrahedronNerve

/-!
# `CechNerveTetrahedron`, step 9 of 9: `degH2_injective`

Split from `QOU.Transcendental.BraidKnotOctonion.CechNerveTetrahedron` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 degH2_injective
-/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
variable {X : Type} [TopologicalSpace X] {G : Type} [TopologicalSpace G] [CommGroup G]
  [IsTopologicalGroup G] [DiscreteTopology G]
variable {U : Fin 4 → Opens X} (hU : TetCover U)
variable {H : Type} [TopologicalSpace H] [CommGroup H] [IsTopologicalGroup H] [DiscreteTopology H]

theorem degH2_injective : Function.Injective (degH2 (G := G) hU) := by
  intro x y h
  induction x using Quot.ind with
  | mk c₁ =>
    induction y using Quot.ind with
    | mk c₂ => exact Quot.sound (rel_of_deg_eq hU c₁ c₂ h)

/-- **`H²` of the cover is `G`** when no point lies in all four sets. -/
noncomputable def h2EquivOfEmptyQuad (hE : ∀ x : X, ∃ m : Fin 4, x ∉ U m) :
    H2 U (contPresheaf X G) ≃ G :=
  Equiv.ofBijective (degH2 hU) ⟨degH2_injective hU, degH2_surjective hU hE⟩

/-- The cover-level Čech `H²` (admissible covers: `tetCover U` alone) is `G`. -/
noncomputable def cechH2EquivOfEmptyQuad (hE : ∀ x : X, ∃ m : Fin 4, x ∉ U m) :
    CechH2 (contPresheaf X G) (· = tetCover U) ≃ G :=
  (cechH2EquivCofinal (Cov := (· = tetCover U)) (contPresheaf_comm (X := X)) (tetCover U) rfl
    tetCover_cof).trans (h2EquivOfEmptyQuad hU hE)

end CentralExtension.Cech
