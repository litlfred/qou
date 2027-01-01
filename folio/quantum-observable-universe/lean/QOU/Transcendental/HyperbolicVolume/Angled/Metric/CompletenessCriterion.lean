import QOU.Transcendental.HyperbolicVolume.Angled.EdgeAtlas
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.CompleteAtlasSolves
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.DevelopedCover
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.PlacedIsIdealTet
import QOU.Transcendental.MassTheory.IdealTetSimplex.IsHyperbolicCoverOfHomeomorph
import QOU.Transcendental.MassTheory.IdealTetSimplex.GluedTetsHomeomorphOfEdge

/-!
# Futer–Guéritaud, Proposition 2.5

If the shapes of an angle structure solve the edge equations, then the glued tetrahedra without their
vertices have a hyperbolic structure in which each simplex is an ideal tetrahedron with these angles. The
structure is complete exactly when the shapes solve the completeness equations.

Archimedean step: T3 exists_atlas_complete_iff

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic
--   structures, Definition 2.4, Proposition 2.5.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.SimplexGluing
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincareGlobalStep QOU.FluidDynamics Topology
open QOU.Archimedean.IdealPoincare.PlacedIdealGluing

/-- **Futer–Guéritaud, Proposition 2.5.** Let the shapes of an angle structure `p` on a connected gluing `G`
of ideal tetrahedra solve the edge equations. Then the glued tetrahedra without their vertices have a
hyperbolic structure `A`, in whose charts each simplex is an ideal tetrahedron with the angles given by
`p`; and `A` is complete if and only if the shapes solve the completeness equations.
Cited result: angled-survey#proposition:2.5 (part; missing: shapes that are not given by angles, and the
completeness equations on spanning curves; both are in `futer_gueritaud_proposition_2_5`) -/
theorem exists_atlas_complete_iff {n : ℕ} [NeZero n] {G : Gluing n} (h : G.WellFormed)
    (hc : ∀ i j : Fin n, Relation.ReflTransGen (fun a b => ∃ k, (G.partner a k).1 = b) i j)
    (hr : NoReversedEdge G) {p : Fin n × Fin 3 → ℝ} (hp : IsAngled G Real.pi p)
    (hE : EdgeEquations G (shape p)) :
    ∃ A : Set (OpenPartialHomeomorph (Glue.Space (Glue.ofGluing G) ℝ 2) H3), IsHyperbolicAtlas A ∧
      (∃ φ : Fin n → Point (Fin 4) ℝ 2 → H3, (∀ i, IsIdealTet (fun j => p (i, j)) (φ i)) ∧
        ∀ e ∈ A, ∀ i x, Glue.pt _ i x ∈ e.source →
          ∃ g : H3 → H3, Isometry g ∧ ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (φ i y)) ∧
      (IsCompleteAtlas A ↔ CompletenessEquations G (shape p)) := by
  obtain ⟨M, hM⟩ := exists_isPairing h hr hp hE
  obtain ⟨D, rfl, rfl, hC⟩ := edgeConditions_of_pairing h hc hp hM
  obtain ⟨E, φ, hEφ, hφ⟩ := gluedTets_homeomorph_of_edge D hC
  let F := E.toOpenPartialHomeomorph
  have hB := isHyperbolicAtlas_devAtlas hC
  -- the structure of the glued ideal tetrahedra, on the glued simplices
  have hA : IsHyperbolicAtlas ((F.trans ·) '' devAtlas hC) := by
    constructor
    · intro x
      obtain ⟨e, he, hx⟩ := hB.cover (E x)
      exact ⟨_, ⟨e, he, rfl⟩, by simpa [F] using hx⟩
    · rintro _ ⟨e, he, rfl⟩ _ ⟨e', he', rfl⟩ x hx hx'
      obtain ⟨g, hg, hgs, h1⟩ := hB.transition e he e' he' (E x) (by simpa [F] using hx)
        (by simpa [F] using hx')
      exact ⟨g, hg, hgs, E.continuous.continuousAt.eventually h1⟩
  have hφA : ∀ e ∈ (F.trans ·) '' devAtlas hC, ∀ i x, Glue.pt _ i x ∈ e.source →
      ∃ g : H3 → H3, Isometry g ∧
        ∀ᶠ y in 𝓝 x, e (Glue.pt _ i y) = g (vecHomeo.symm (φ i y).1) := by
    rintro _ ⟨e, he, rfl⟩ i x hx
    have hx : E (Glue.pt _ i x) ∈ e.source := by simpa [F] using hx
    rw [hEφ] at hx
    obtain ⟨g, hg, h1⟩ := devAtlas_isometry hC he i (φ i x) hx
    refine ⟨g, hg, ?_⟩
    filter_upwards [(φ i).continuous.continuousAt.eventually h1] with y hy
    change e (E (Glue.pt _ i y)) = _
    rw [hEφ, hy]
  have hT : ∀ i, IsIdealTet (fun j => D.angleOf (i, j)) fun x => vecHomeo.symm (φ i x).1 := fun i =>
    isIdealTet_of_placed D hC.faces hp i (φ i) (hφ i)
  refine ⟨_, hA, ⟨_, hT, hφA⟩, completenessEquations_of_completeAtlas h hp.pos hp.tet hA.cover hT hφA, fun hH => ?_⟩
  obtain ⟨q, hq, hqA⟩ := isCompleteAtlas_devAtlas (conditions_of_completenessEquations D hC hH)
  refine ⟨E.symm ∘ q, hq.of_homeomorph E.symm, ?_⟩
  rintro _ ⟨e, he, rfl⟩ y hy
  have hy : E (E.symm (q y)) ∈ e.source := by simpa [F] using hy
  rw [E.apply_symm_apply] at hy
  obtain ⟨g, hg, h1⟩ := hqA e he y hy
  refine ⟨g, hg, ?_⟩
  filter_upwards [h1] with z hz
  change e (E (E.symm (q z))) = _
  rw [E.apply_symm_apply, hz]

end QOU.HyperbolicVolume.Angled
