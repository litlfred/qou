import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarCoverIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.CechH2EquivSimplicialH2CechClass
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

/-!
# `CechSimplicialComparison`, step 8 of 9: `cechH2EquivSimplicialH2_eq_one_iff`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cechH2EquivSimplicialH2_eq_one_iff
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

theorem cechH2EquivSimplicialH2_eq_one_iff (𝒰 : Cover.{0} (⊤ : Opens Ω)) (h𝒰 : SupForm.IsOpenCover 𝒰)
    (x : CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))) :
    cechH2EquivSimplicialH2 S₀ x = 1 ↔ x = cechClass 𝒰 h𝒰 TwoCocycle.one := by
  rw [cechClass_one_eq 𝒰 (starCover S₀.T) h𝒰 (starCover_isOpenCover S₀.T)]
  have h1 : cechH2EquivSimplicialH2 S₀
      (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T)
        (TwoCocycle.one : TwoCocycle S₀.T.fam (contPresheaf Ω G))) = 1 := by
    rw [cechH2EquivSimplicialH2_cechClass]
    exact starH2EquivSimplicialH2_one S₀.T
  rw [← h1]
  exact (cechH2EquivSimplicialH2 S₀).injective.eq_iff
end GTriComparison
end CentralExtension.Cech
