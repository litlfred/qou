import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarCoverIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

/-!
# `CechSimplicialComparison`, step 2 of 9: `reach_self_gtri`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 reach_self_gtri
-/

set_option autoImplicit false
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
section GTriComparison
variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)

/-- Automatic finite upper bound on squared edge lengths of any `S₀ : PL.GTri Ω`. -/
noncomputable def gtriBound : ℝ :=
  ∑ uv : S₀.T.V × S₀.T.V, PL.e2 (S₀.P uv.1 - S₀.P uv.2)

variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

theorem reach_self_gtri : PL.Reach G S₀.T.fam S₀.T.fam :=
  ⟨Equiv.refl S₀.T.V, fun _ => le_rfl,
    reindex_pull_bijective (Equiv.refl S₀.T.V) (fun _ => rfl) S₀.T.connFamily_fam⟩
end GTriComparison
end CentralExtension.Cech
