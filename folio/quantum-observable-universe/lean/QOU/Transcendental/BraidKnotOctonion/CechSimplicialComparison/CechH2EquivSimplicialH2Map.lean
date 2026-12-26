import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarCoverIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.CechH2EquivSimplicialH2CechClass
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.CechH2EquivSimplicialH2EqOneIff
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechSimplicialComparison`, step 9 of 9: `cechH2EquivSimplicialH2_map`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cechH2EquivSimplicialH2_map
-/

set_option autoImplicit false
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
section GTriComparison
variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable [Nonempty Ω]
variable {G}

theorem cechH2EquivSimplicialH2_map {H : Type} [TopologicalSpace H] [CommGroup H]
    [IsTopologicalGroup H] [DiscreteTopology H] (φ : G →* H)
    (x : CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))) :
    cechH2EquivSimplicialH2 S₀ (CechH2.map (postcomp Ω φ continuous_of_discreteTopology) x) =
      SimplicialH2.map S₀.T.F G φ (cechH2EquivSimplicialH2 S₀ x) := by
  obtain ⟨z, rfl⟩ := (toCech_bijective_gtri S₀ G).2 x
  induction z using Quot.ind with
  | mk c =>
    change cechH2EquivSimplicialH2 S₀
        (CechH2.map (postcomp Ω φ continuous_of_discreteTopology)
          (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T) c)) =
      SimplicialH2.map S₀.T.F G φ
        (cechH2EquivSimplicialH2 S₀
          (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T) c))
    rw [CechH2.map_cechClass, cechH2EquivSimplicialH2_cechClass, cechH2EquivSimplicialH2_cechClass]
    change simplicialH2Mk S₀.T.F H _ = simplicialH2Mk S₀.T.F H _
    apply congrArg (simplicialH2Mk S₀.T.F H)
    ext t
    change nval (c.map (postcomp Ω φ continuous_of_discreteTopology)).toTwoCochain
        t.1.1 t.1.2.1 t.1.2.2 =
      φ (nval c.toTwoCochain t.1.1 t.1.2.1 t.1.2.2)
    unfold nval
    split_ifs
    · rfl
    · exact (map_one φ).symm

end GTriComparison

end CentralExtension.Cech
