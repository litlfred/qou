import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

/-!
# `CechSimplicialComparison`, step 1 of 9: `starCover_isOpenCover`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 starCover_isOpenCover
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech

open CechGerbe

/-! ## §2. Nerve Comparison `H2 T.fam (contPresheaf X G) ≃ SimplicialH2 T.F G` on Any `PL.Tri X` -/

instance decIsSimplexLocal {V : Type} [DecidableEq V] (F : Finset (Finset V))
    (S : Finset V) : Decidable (IsSimplex F S) := by
  unfold IsSimplex; infer_instance
section TriComparison
variable {X : Type} [TopologicalSpace X] (T : PL.Tri X)
variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

end TriComparison

/-! ## §3. Colimit Comparison `cechH2EquivSimplicialH2` on Any Linear Triangulation `PL.GTri Ω` -/

section GTriComparison

variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)

/-- Open-star cover of `S₀.T` packaged as a `Cover.{0} (⊤ : Opens Ω)`. -/
def starCover (T : PL.Tri Ω) : Cover.{0} (⊤ : Opens Ω) :=
  ⟨T.V, T.fam, fun _ => homOfLE le_top⟩

theorem starCover_isOpenCover (T : PL.Tri Ω) : SupForm.IsOpenCover (starCover T) := by
  intro x _
  obtain ⟨v, hv⟩ := T.fam_covers x
  exact Opens.mem_iSup.2 ⟨v, hv⟩
end GTriComparison
end CentralExtension.Cech
