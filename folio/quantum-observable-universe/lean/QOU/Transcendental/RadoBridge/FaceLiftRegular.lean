import QOU.Transcendental.RadoBridge.PuncturedLift
import QOU.Transcendental.RadoBridge.FaceMap
import QOU.Transcendental.RadoBridge.RegularFactor

/-!
# Each face of a triangulation of `M / G` lifts to the regular locus in `|G|` ways

Bean `qou-gu23`, step 3 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

Let `G` act on `M` by homeomorphisms with closed singular set, and suppose the orbit map of the
regular locus is a covering (`QOU.BringsSurface.regularLocus_covering` proves both for a finite
faithful holomorphic action on a connected Riemann surface). Let `T` triangulate `M / G` with
every branch point a vertex (the class `MathlibExt.Rado.BranchTriangulable` supplies such a
`T`). A face of `T` minus its corners misses the branch points (`faceMap_not_mem`), so it
factors through the quotient of the regular locus (`exists_lift_regularInclusion`), and there
it lifts in exactly `|G|` ways (`card_faceLifts`).

Not yet here: the edge and vertex lifts, and the homeomorphism from the lifted realization to `M`.

Archimedean step: T3 MathlibExt.Rado.FiniteTriangulation.card_faceLifts_regular

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado.FiniteTriangulation

open MathlibExt.SingularSet

/-- **Each face of a triangulation of `M / G` lifts to the regular locus in `|G|` ways.** -/
theorem card_faceLifts_regular {G M : Type*} [Group G] [MulAction G M] [TopologicalSpace M]
    [ContinuousConstSMul G M] (hS : IsClosed (singularSet G M))
    (cov : letI := regularAction G M
      IsCoveringMap (Quotient.mk (MulAction.orbitRel G ↥(singularSet G M)ᶜ)))
    (T : FiniteTriangulation (Quotient (MulAction.orbitRel G M)))
    (hB : T.HasVertices (branchSet G M)) {t : Finset T.V} (ht : t ∈ T.faces) (h2 : 2 ≤ t.card) :
    letI := regularAction G M
    ∃ f' : C(punctured t, Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ)),
      regularInclusion G M ∘ f' = T.faceMap ht ∧
      Nat.card {F : C(punctured t, ↥(singularSet G M)ᶜ) // Quotient.mk _ ∘ F = f'} = Nat.card G := by
  letI := regularAction G M
  obtain ⟨f', hf'⟩ := exists_lift_regularInclusion G M hS (T.faceMap ht) (T.faceMap_not_mem hB ht)
  exact ⟨f', hf', card_faceLifts t h2 (regular_free G M) cov f'⟩

end MathlibExt.Rado.FiniteTriangulation
