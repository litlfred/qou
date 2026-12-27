import Mathlib.Topology.Algebra.ConstMulAction
import Mathlib.GroupTheory.GroupAction.Basic

/-!
# Slice neighbourhoods for a finite group of homeomorphisms

Bean `qou-gu23`, gluing step of the Riemann–Hurwitz bridge over Radó (owner card
2026-12-27).

Let a finite group `G` act by homeomorphisms on a Hausdorff space `M`. Every point `x` has
arbitrarily small open neighbourhoods `U` that are slices (`exists_slice_nhd`):

* `U` is carried into itself by every `g` in the stabilizer of `x`;
* a `g` that moves `x` moves `U` off itself: if `y ∈ U` and `g • y ∈ U` then `g • x = x`.

So over a small neighbourhood of a point of `M / G`, the preimage in `M` splits into disjoint
pieces, one around each point of the fibre. This is what makes a face lift extend to the
corners of the face and what makes the extended lifts glue.

The proof separates `x` from each point `g • x ≠ x` of its orbit, intersects the finitely many
resulting conditions, and then intersects over the stabilizer to get invariance.

Archimedean step: T3 MathlibExt.Rado.exists_slice_nhd

No axiom, no `sorry`.
-/

set_option autoImplicit false

namespace MathlibExt.Rado

open Set

/-- **Slice neighbourhoods.** For a finite group of homeomorphisms of a Hausdorff space, every
neighbourhood of `x` contains an open neighbourhood of `x` that the stabilizer of `x` keeps and
every other element moves off itself. -/
theorem exists_slice_nhd {G M : Type*} [Group G] [Finite G] [MulAction G M] [TopologicalSpace M]
    [T2Space M] [ContinuousConstSMul G M] (x : M) {V : Set M} (hV : V ∈ nhds x) :
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ U ⊆ V ∧
      (∀ g ∈ MulAction.stabilizer G x, ∀ y ∈ U, g • y ∈ U) ∧
      (∀ g : G, ∀ y ∈ U, g • y ∈ U → g • x = x) := by
  classical
  haveI := Fintype.ofFinite G
  obtain ⟨V₀, hV₀V, hV₀o, hxV₀⟩ := mem_nhds_iff.1 hV
  have hsep : ∀ g : G, ∃ A B : Set M, IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ g • x ∈ B ∧
      (g • x ≠ x → Disjoint A B) := by
    intro g
    by_cases hg : g • x = x
    · exact ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun h => (h hg).elim⟩
    · obtain ⟨A, B, hA, hB, hxA, hgB, hAB⟩ := t2_separation (Ne.symm hg)
      exact ⟨A, B, hA, hB, hxA, hgB, fun _ => hAB⟩
  choose A B hA hB hxA hgB hAB using hsep
  let W : Set M := V₀ ∩ ⋂ g : G, (A g ∩ (fun y => g • y) ⁻¹' B g)
  have hWo : IsOpen W := hV₀o.inter (isOpen_iInter_of_finite fun g =>
    (hA g).inter ((hB g).preimage (continuous_const_smul g)))
  have hxW : x ∈ W := ⟨hxV₀, mem_iInter.2 fun g => ⟨hxA g, hgB g⟩⟩
  let U : Set M := ⋂ h : MulAction.stabilizer G x, (fun y => (h : G) • y) ⁻¹' W
  have hUW : U ⊆ W := fun y hy => by simpa using mem_iInter.1 hy 1
  refine ⟨U, isOpen_iInter_of_finite fun h => hWo.preimage (continuous_const_smul (h : G)),
    mem_iInter.2 fun h => by simpa [MulAction.mem_stabilizer_iff.1 h.2] using hxW,
    fun y hy => hV₀V (hUW hy).1, ?_, ?_⟩
  · intro g hg y hy
    refine mem_iInter.2 fun h => ?_
    have := mem_iInter.1 hy ⟨(h : G) * g, mul_mem h.2 hg⟩
    simpa [mul_smul] using this
  · intro g y hy hgy
    by_contra hne
    have h1 := (mem_iInter.1 (hUW hy).2 g)
    have h2 := (mem_iInter.1 (hUW hgy).2 g).1
    exact (hAB g hne).le_bot ⟨h2, h1.2⟩

end MathlibExt.Rado
