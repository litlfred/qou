import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarCoverIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarH2EquivSimplicialH2One
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.ToCechBijectiveGtri
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `CechSimplicialComparison`, step 7 of 9: `cechH2EquivSimplicialH2_cechClass`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cechH2EquivSimplicialH2_cechClass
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

/-- **Čech–Simplicial $\check{H}^2$ Comparison (`cechH2EquivSimplicialH2`, Bean `qou-bvxd`):**
for any nonempty linearly triangulated space `S₀ : PL.GTri Ω` and any discrete commutative
topological group `G`, the open-cover colimit `Ȟ²(Ω; C(-, G))` is in canonical bijection with
the simplicial cohomology group `SimplicialH2 S₀.T.F G`. -/
noncomputable def cechH2EquivSimplicialH2 :
    CechH2 (contPresheaf Ω G) (SupForm.IsOpenCover (X := Ω)) ≃ SimplicialH2 S₀.T.F G :=
  (Equiv.ofBijective _ (toCech_bijective_gtri S₀ G)).symm.trans (starH2EquivSimplicialH2 S₀.T)

theorem cechH2EquivSimplicialH2_cechClass (c : TwoCocycle S₀.T.fam (contPresheaf Ω G)) :
    cechH2EquivSimplicialH2 S₀
        (cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (starCover_isOpenCover S₀.T) c) =
      simplicialH2Mk S₀.T.F G (twoCocycleToSimplicialZ2 S₀.T c) := by
  have heq : cechClass (Cov := SupForm.IsOpenCover (X := Ω)) (starCover S₀.T)
      (starCover_isOpenCover S₀.T) c =
      H2.toCech (starCover S₀.T) (starCover_isOpenCover S₀.T) c.class := rfl
  rw [heq]
  simp only [cechH2EquivSimplicialH2, Equiv.trans_apply]
  rw [Equiv.ofBijective_symm_apply_apply]
  rfl
end GTriComparison
end CentralExtension.Cech
