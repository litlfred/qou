import QOU.Transcendental.RadoBridge.PuncturedLift
import QOU.Transcendental.RadoBridge.EdgeMap
import QOU.Transcendental.RadoBridge.RegularFactor

/-!
# Each edge of a triangulation of `M / G` lifts to the regular locus in `|G|` ways

Bean `qou-gu23`, step 4 of the Riemann–Hurwitz bridge over Radó (owner card 2026-12-27).

The edge companion of `card_faceLifts_regular`, under the same hypotheses: `G` acts on `M` by
homeomorphisms with closed singular set and the orbit map of the regular locus is a covering;
`T` triangulates `M / G` with every branch point a vertex. An open edge misses the branch
points (`edgeMap_not_mem`), so it factors through the quotient of the regular locus
(`exists_lift_regularInclusion`), and there it lifts in exactly `|G|` ways (`card_faceLifts`,
which needs only that the cell has at least two vertices; an edge has two, `edge_card`).

Not yet here: the vertex lifts and the homeomorphism from the lifted realization to `M`.

Archimedean step: T3 MathlibExt.Rado.FiniteTriangulation.card_edgeLifts_regular

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado.FiniteTriangulation

open MathlibExt.SingularSet

/-- **Each edge of a triangulation of `M / G` lifts to the regular locus in `|G|` ways.** -/
theorem card_edgeLifts_regular {G M : Type*} [Group G] [MulAction G M] [TopologicalSpace M]
    [ContinuousConstSMul G M] (hS : IsClosed (singularSet G M))
    (cov : letI := regularAction G M
      IsCoveringMap (Quotient.mk (MulAction.orbitRel G ↥(singularSet G M)ᶜ)))
    (T : FiniteTriangulation (Quotient (MulAction.orbitRel G M)))
    (hB : T.HasVertices (branchSet G M)) {e : Finset T.V} (he : e ∈ T.edges) :
    letI := regularAction G M
    ∃ f' : C(punctured e, Quotient (MulAction.orbitRel G ↥(singularSet G M)ᶜ)),
      regularInclusion G M ∘ f' = T.edgeMap he ∧
      Nat.card {F : C(punctured e, ↥(singularSet G M)ᶜ) // Quotient.mk _ ∘ F = f'} = Nat.card G := by
  letI := regularAction G M
  obtain ⟨f', hf'⟩ := exists_lift_regularInclusion G M hS (T.edgeMap he) (T.edgeMap_not_mem hB he)
  exact ⟨f', hf', card_faceLifts e (T.edge_card e he).ge (regular_free G M) cov f'⟩

end MathlibExt.Rado.FiniteTriangulation
