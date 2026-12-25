import QOU.Transcendental.BraidKnotOctonion.CechSphereGood.DistLtOfMemBox
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereFine.ExistsFine
import QOU.Transcendental.BraidKnotOctonion.CechSphereComparison

/-!
# `CechSphereGood`, step 8 of 8: `hasGoodRefinement_sphere`

Split from `QOU.Transcendental.BraidKnotOctonion.CechSphereGood` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 hasGoodRefinement_sphere
-/

open CategoryTheory TopologicalSpace
namespace CentralExtension.Cech
local notation "E3" => EuclideanSpace ℝ (Fin 3)
open CechGerbe

/-! ### Good refinements and the instance -/

variable (G : Type) [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G] [DiscreteTopology G]

/-- **Every open cover of `S²` has a good refinement** relative to the hemispheres. -/
theorem hasGoodRefinement_sphere (𝒱 : Cover.{0} (⊤ : Opens S2)) (h𝒱 : SupForm.IsOpenCover 𝒱) :
    HasGoodRefinement (SupForm.IsOpenCover (X := S2)) (tetCover hemi) (contPresheaf S2 G) 𝒱 := by
  have hcov : (Set.univ : Set S2) ⊆ ⋃ i, ((𝒱.obj i : Opens S2) : Set S2) := by
    intro x _
    obtain ⟨i, hi⟩ := Opens.mem_iSup.1 (h𝒱 (Set.mem_univ x))
    exact Set.mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun i => (𝒱.obj i).isOpen) hcov
  have hne : Nonempty 𝒱.ι := by
    obtain ⟨i, -⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ (vpt 0)))
    exact ⟨i⟩
  obtain ⟨κ, _, D, ⟨r, hr, hbij⟩, hc, hL, hM⟩ :=
    exists_fine (G := G) (show 0 < δ / 24 by positivity)
  -- each box lies in some member of `𝒱`
  have hsub : ∀ j, ∃ i, D.fam j ≤ 𝒱.obj i := by
    intro j
    by_cases hj : ∃ p, p ∈ D.fam j
    · obtain ⟨p, hp⟩ := hj
      obtain ⟨i, hi⟩ := hleb p (Set.mem_univ p)
      refine ⟨i, fun q hq => hi ?_⟩
      rw [Metric.mem_ball]
      have := dist_lt_of_mem_box (D.hab j) (hL j) (hM j) hq hp
      linarith
    · push_neg at hj
      exact ⟨hne.some, fun q hq => absurd hq (hj q)⟩
  choose ρ hρ using hsub
  let W : Cover.{0} (⊤ : Opens S2) := ⟨κ, D.fam, fun _ => homOfLE le_top⟩
  have hW : SupForm.IsOpenCover W := by
    intro x _
    obtain ⟨j, hj⟩ := hc x
    exact Opens.mem_iSup.2 ⟨j, hj⟩
  refine ⟨W, hW, ⟨⟨ρ, fun j => homOfLE (hρ j), fun _ => Subsingleton.elim _ _⟩⟩,
    ⟨r, fun j => homOfLE (hr j), fun _ => Subsingleton.elim _ _⟩, ?_⟩
  exact hbij

/-- **C2: the four-hemisphere cover computes `Ȟ²(S², G)`.** -/
instance hemiComputesCech_inst : HemiComputesCech G :=
  hemiComputesCech_of_good G (hasGoodRefinement_sphere G)

/-- **C3, now unconditional.** The 2-sphere carries `KummerSurfaceData` over all
open covers. -/
noncomputable def kummerSurfaceData_sphere' (n : ℕ) [NeZero n] :
    KummerSurfaceData S2 n (SupForm.IsOpenCover (X := S2)) :=
  kummerSurfaceData_sphere n

end CentralExtension.Cech
