/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Glue.ContinuousOnRealization

/-!
# `MathlibExt.Rado.Glue` — gluing triangulated pieces

Bean `qou-0nr6`, issue #16026: Radó's theorem in Lean, step S4.

A map `F : (V → ℝ) → X` into a Hausdorff space that is continuous on each closed triangle of a
finite family `K`, injective on the realization of `K` and onto `X` gives a finite triangulation
of `X`. Continuity on each closed triangle is enough because the triangles are finitely many
closed sets; bijectivity is enough because the realization is compact and `X` is Hausdorff.

This is the form in which triangulations of the pieces of a surface are glued: one defines `F`
piece by piece, and the only checks left are that the pieces agree on shared edges (which is
injectivity) and that they cover (which is surjectivity).

No axiom, no `sorry`.

The earlier results, one per module, are in `Glue/`.

Archimedean step: T3 `FiniteTriangulation.ofPieces_homeo_apply`
-/

namespace MathlibExt.Rado

open Set

variable {V : Type} [Fintype V] [DecidableEq V]

/-- **Gluing.** Triangles `K` together with a map `F` into a Hausdorff space that is continuous
on each triangle, injective on the realization and onto `X` form a finite triangulation of
`X` whose homeomorphism is `F`. -/
noncomputable def FiniteTriangulation.ofPieces {X : Type*} [TopologicalSpace X] [T2Space X]
    (K : Finset (Finset V)) (hcard : ∀ t ∈ K, t.card = 3) (hcov : ∀ v : V, ∃ t ∈ K, v ∈ t)
    (F : (V → ℝ) → X) (hcont : ∀ s ∈ K, ContinuousOn F (simplex s))
    (hinj : InjOn F (realization K)) (hsurj : SurjOn F (realization K) univ) :
    FiniteTriangulation X where
  V := V
  faces := K
  card_face := hcard
  vertex_mem := hcov
  homeo :=
    haveI : CompactSpace (realization K) :=
      isCompact_iff_compactSpace.mp (isCompact_realization K)
    let f : realization K → X := fun x => F x
    have hf : Function.Bijective f := by
      refine ⟨fun x y h => Subtype.ext (hinj x.2 y.2 h), fun y => ?_⟩
      obtain ⟨x, hx, rfl⟩ := hsurj (mem_univ y)
      exact ⟨⟨x, hx⟩, rfl⟩
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f hf)
      ((continuousOn_realization K hcont).restrict)

theorem FiniteTriangulation.ofPieces_homeo_apply {X : Type*} [TopologicalSpace X] [T2Space X]
    (K : Finset (Finset V)) (hcard : ∀ t ∈ K, t.card = 3) (hcov : ∀ v : V, ∃ t ∈ K, v ∈ t)
    (F : (V → ℝ) → X) (hcont : ∀ s ∈ K, ContinuousOn F (simplex s))
    (hinj : InjOn F (realization K)) (hsurj : SurjOn F (realization K) univ)
    (x : realization K) :
    (FiniteTriangulation.ofPieces K hcard hcov F hcont hinj hsurj).homeo x = F x := rfl

end MathlibExt.Rado
