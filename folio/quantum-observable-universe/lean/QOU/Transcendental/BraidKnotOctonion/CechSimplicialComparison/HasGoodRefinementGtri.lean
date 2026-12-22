import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarCoverIsOpenCover
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.ReachSelfGtri
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison.StarH2EquivSimplicialH2One
import QOU.Transcendental.BraidKnotOctonion.CechSubdivMesh.DistLtOfMemFam
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison.SphereEquivMap
import Mathlib.GroupTheory.QuotientGroup.Basic
import QOU.Core.Cech.SimplicialCohomology

/-!
# `CechSimplicialComparison`, step 5 of 9: `hasGoodRefinement_gtri`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasGoodRefinement_gtri
-/

set_option autoImplicit false
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe
section GTriComparison
variable {m : ℕ} {Ω : Set (Fin m → ℝ)} (S₀ : PL.GTri Ω)
variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

variable [Nonempty Ω]

/-- **Every open cover of `Ω` admits a good refinement relative to the star cover `starCover S₀.T`.** -/
theorem hasGoodRefinement_gtri (𝒱 : Cover.{0} (⊤ : Opens Ω)) (h𝒱 : SupForm.IsOpenCover 𝒱) :
    HasGoodRefinement (SupForm.IsOpenCover (X := Ω)) (starCover S₀.T) (contPresheaf Ω G) 𝒱 := by
  letI : CompactSpace Ω := S₀.T.H.compactSpace
  have hcov : (Set.univ : Set Ω) ⊆ ⋃ i, ((𝒱.obj i : Opens Ω) : Set Ω) := by
    intro x _
    obtain ⟨i, hi⟩ := Opens.mem_iSup.1 (h𝒱 (Set.mem_univ x))
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i => (𝒱.obj i).isOpen) hcov
  have hne : Nonempty 𝒱.ι := by
    obtain ⟨x₀⟩ := ‹Nonempty Ω›
    obtain ⟨i, -⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ x₀))
    exact ⟨i⟩
  obtain ⟨S, hB, r, hr, hbij⟩ :=
    S₀.exists_fine (G := G) (gtriBound S₀) (gtri_bounded S₀) (reach_self_gtri S₀ G)
      (show 0 < (δ / 4) ^ 2 by positivity)
  have hsub : ∀ j, ∃ i, S.T.fam j ≤ 𝒱.obj i := by
    intro j
    by_cases hj : ∃ p, p ∈ S.T.fam j
    · obtain ⟨p, hp⟩ := hj
      obtain ⟨i, hi⟩ := hleb p (Set.mem_univ p)
      refine ⟨i, fun q hq => hi ?_⟩
      rw [Metric.mem_ball]
      exact S.dist_lt_of_mem_fam (by positivity) hB (by linarith) hq hp
    · push_neg at hj
      exact ⟨hne.some, fun q hq => absurd hq (hj q)⟩
  choose ρ hρ using hsub
  let W : Cover.{0} (⊤ : Opens Ω) := starCover S.T
  have hW : SupForm.IsOpenCover W := starCover_isOpenCover S.T
  exact ⟨W, hW, ⟨⟨ρ, fun j => homOfLE (hρ j), fun _ => Subsingleton.elim _ _⟩⟩,
    ⟨r, fun j => homOfLE (hr j), fun _ => Subsingleton.elim _ _⟩, hbij⟩
end GTriComparison
end CentralExtension.Cech
