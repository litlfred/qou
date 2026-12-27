import QOU.Transcendental.RadoBridge.FaceLiftRegular
import QOU.Transcendental.RadoBridge.EdgeLiftRegular
import QOU.Transcendental.BringsSurface.RegularLocusCovering

/-!
# Faces and edges of `M / G` lift in `|G|` ways, for a finite holomorphic action

Bean `qou-gu23`, step 5 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

Let a finite group `G` act faithfully by holomorphic maps on a compact connected Hausdorff
Riemann surface `M`, and assume Radó with prescribed vertices on `M / G`
(`MathlibExt.Rado.BranchTriangulable`, no instance given here; the standalone v4.32 package
proves the field as `exists_finiteTriangulation_hasVertices`, qou PR #20552). Then `M / G` has a triangulation
`T` with every branch point a vertex, and every face and every edge of `T`, minus its corners,
lifts to the regular locus of `M` in exactly `|G|` ways.

The hypotheses of the face and edge theorems come from
`QOU.BringsSurface.RegularLocusCovering.regularLocus_covering`: the singular set is closed and
finite, and the orbit map of the regular locus is a covering. The branch set is the image of
the finite singular set, so it is finite and Radó applies to it.

This is the form Bring's surface uses, with `G = S₅`; no Bring-specific fact enters.

Not yet here: the homeomorphism from the lifted realization to `M`.

Archimedean step: T3 MathlibExt.Rado.exists_triangulation_cellLifts

No axiom, no `sorry`.
-/

set_option autoImplicit false

open scoped Manifold
open MathlibExt.SingularSet MathlibExt.Rado.FiniteTriangulation

namespace MathlibExt.Rado

/-- **Faces and edges of `M / G` lift in `|G|` ways**, for a finite faithful holomorphic action
on a compact connected Riemann surface, conditional on Radó with prescribed vertices. -/
theorem exists_triangulation_cellLifts (G : Type*) (M : Type*) [Group G] [MulAction G M]
    [TopologicalSpace M] [ChartedSpace ℂ M] [IsManifold 𝓘(ℂ) 1 M] [Finite G] [T2Space M]
    [ConnectedSpace M] [CompactSpace M] [FaithfulSMul G M]
    [BranchTriangulable (Quotient (MulAction.orbitRel G M))]
    (hhol : ∀ g : G, MDifferentiable 𝓘(ℂ) 𝓘(ℂ) (fun x : M => g • x)) :
    letI := regularAction G M
    ∃ T : FiniteTriangulation (Quotient (MulAction.orbitRel G M)),
      T.HasVertices (branchSet G M) ∧
      (∀ t (ht : t ∈ T.faces),
        ∃ f' : C(punctured t, Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ)),
          regularInclusion G M ∘ f' = T.faceMap ht ∧
          Nat.card {F : C(punctured t, ↥(singularSet G M)ᶜ) // Quotient.mk _ ∘ F = f'} =
            Nat.card G) ∧
      (∀ e (he : e ∈ T.edges),
        ∃ f' : C(punctured e, Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ)),
          regularInclusion G M ∘ f' = T.edgeMap he ∧
          Nat.card {F : C(punctured e, ↥(singularSet G M)ᶜ) // Quotient.mk _ ∘ F = f'} =
            Nat.card G) := by
  obtain ⟨hS, hfin, cov⟩ := QOU.BringsSurface.RegularLocusCovering.regularLocus_covering G M hhol
  haveI : ContinuousConstSMul G M := ⟨fun g => (hhol g).continuous⟩
  obtain ⟨T, hB⟩ := BranchTriangulable.exists_hasVertices (branchSet G M)
    ((hfin inferInstance).image _)
  refine ⟨T, hB, fun t ht => ?_, fun e he => card_edgeLifts_regular hS cov T hB he⟩
  exact card_faceLifts_regular hS cov T hB ht (by rw [T.card_face t ht]; norm_num)

end MathlibExt.Rado
