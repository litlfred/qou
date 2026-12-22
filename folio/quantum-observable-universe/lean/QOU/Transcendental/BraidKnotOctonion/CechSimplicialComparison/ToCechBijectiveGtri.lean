import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarCoverIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.HasGoodRefinementGtri
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

/-!
# `CechSimplicialComparison`, step 6 of 9: `toCech_bijective_gtri`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 toCech_bijective_gtri
-/

set_option autoImplicit false
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
section GTriComparison
variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]
variable [Nonempty Ω]

/-- **General star-cover colimit theorem (`toCech_bijective_gtri`):**
on any nonempty linearly triangulated space `S₀ : PL.GTri Ω`, the star cover `starCover S₀.T`
computes the full open-cover Čech colimit `Ȟ²(Ω; G)`. -/
theorem toCech_bijective_gtri :
    Function.Bijective (H2.toCech (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T)
      (starCover_isOpenCover S₀.T) :
      H2 S₀.T.fam (contPresheaf Ω G) → CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω))) :=
  toCech_bijective_of_good (contPresheaf_comm (X := Ω)) isCoverDirected_isOpenCover
    (starCover S₀.T) (starCover_isOpenCover S₀.T) (hasGoodRefinement_gtri S₀ G)
end GTriComparison
end CentralExtension.Cech
