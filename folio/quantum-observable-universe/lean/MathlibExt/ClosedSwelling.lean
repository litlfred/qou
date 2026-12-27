import Mathlib.Tactic.FinCases
import Mathlib.Topology.ShrinkingLemma

/-!
# Swelling a finite closed family without new intersections

Let `F i ⊆ U i` be finitely many closed sets inside open sets of a normal space, and `N` a finite
type. If no `N` distinct members of `F` have a common point, there are open sets `F i ⊆ V i ⊆ U i`
with the same property. For one choice of `N` members this is the shrinking lemma for their
complements; then intersect over the finitely many choices.

## References
- [leitner2026] lifting-and-descent/yekutieli-archimedean-band
-/

set_option autoImplicit false

open Set

namespace MathlibExt

/-- **Swelling.** -/
theorem exists_open_swelling {X J N : Type*} [TopologicalSpace X] [NormalSpace X] [Finite J]
    [Finite N] {F U : J → Set X} (hF : ∀ i, IsClosed (F i)) (hU : ∀ i, IsOpen (U i))
    (hFU : ∀ i, F i ⊆ U i) (hN : ∀ (q : N ↪ J) x, ∃ k, x ∉ F (q k)) :
    ∃ V : J → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, F i ⊆ V i) ∧ (∀ i, V i ⊆ U i) ∧
      ∀ (q : N ↪ J) x, ∃ k, x ∉ V (q k) := by
  have h : ∀ q : N ↪ J, ∃ W : N → Set X, (∀ k, IsOpen (W k)) ∧ (∀ k, F (q k) ⊆ W k) ∧
      ∀ x, ∃ k, x ∉ W k := by
    intro q
    obtain ⟨v, hv, -, hvF⟩ := exists_iUnion_eq_closure_subset
      (u := fun k => (F (q k))ᶜ) (fun k => (hF _).isOpen_compl) (fun x => Set.toFinite _)
      (iUnion_eq_univ_iff.2 fun x => hN q x)
    refine ⟨fun k => (closure (v k))ᶜ, fun k => isClosed_closure.isOpen_compl,
      fun k => subset_compl_comm.1 (hvF k), fun x => ?_⟩
    obtain ⟨k, hk⟩ := iUnion_eq_univ_iff.1 hv x
    exact ⟨k, fun h => h (subset_closure hk)⟩
  choose W hWo hFW hW using h
  refine ⟨fun i => U i ∩ ⋂ (q : N ↪ J) (k : N) (_ : q k = i), W q k, fun i => ?_, fun i x hx => ?_,
    fun i => inter_subset_left, fun q x => ?_⟩
  · refine (hU i).inter (isOpen_iInter_of_finite fun q => isOpen_iInter_of_finite fun k =>
      isOpen_iInter_of_finite fun _ => hWo q k)
  · refine ⟨hFU i hx, ?_⟩
    simp only [mem_iInter]
    rintro q k rfl
    exact hFW q k hx
  · obtain ⟨k, hk⟩ := hW q x
    refine ⟨k, fun h => hk ?_⟩
    have := h.2
    simp only [mem_iInter] at this
    exact this q k rfl

/-- **Refining over a closed set.** Let `U` be a finite open cover of a normal space and `F i ⊆ U i`
closed sets with union `A`, no `N` distinct of which meet. Then `U` can be shrunk to an open cover
such that no `N` distinct members meet at a point of `A`. -/
theorem exists_shrinking_on_closed {X J N : Type*} [TopologicalSpace X] [NormalSpace X] [Finite J]
    [Finite N] {F U : J → Set X} (hF : ∀ i, IsClosed (F i)) (hU : ∀ i, IsOpen (U i))
    (hFU : ∀ i, F i ⊆ U i) (hcov : ⋃ i, U i = univ) (hN : ∀ (q : N ↪ J) x, ∃ k, x ∉ F (q k)) :
    ∃ V : J → Set X, (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i) ∧ ⋃ i, V i = univ ∧
      ∀ (q : N ↪ J), ∀ x ∈ ⋃ i, F i, ∃ k, x ∉ V (q k) := by
  obtain ⟨V, hV, hFV, hVU, hVN⟩ := exists_open_swelling hF hU hFU hN
  have hA : IsClosed (⋃ i, F i) := isClosed_iUnion_of_finite hF
  refine ⟨fun i => (U i \ ⋃ i, F i) ∪ V i, fun i => ((hU i).sdiff hA).union (hV i),
    fun i => union_subset diff_subset (hVU i), iUnion_eq_univ_iff.2 fun x => ?_, fun q x hx => ?_⟩
  · by_cases hx : x ∈ ⋃ i, F i
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      exact ⟨i, .inr (hFV i hi)⟩
    · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.1 hcov x
      exact ⟨i, .inl ⟨hi, hx⟩⟩
  · obtain ⟨k, hk⟩ := hVN q x
    exact ⟨k, fun h => h.elim (fun h => h.2 hx) hk⟩

/-- If no four distinct indices satisfy `P`, then among four indices that do two are equal. -/
theorem eq_of_no_four {J : Type*} {P : J → Prop} (h : ∀ q : Fin 4 ↪ J, ∃ k, ¬P (q k)) {a b c d : J}
    (ha : P a) (hb : P b) (hc : P c) (hd : P d) :
    a = b ∨ a = c ∨ a = d ∨ b = c ∨ c = d ∨ b = d := by
  by_contra hne
  push_neg at hne
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hne
  have hinj : Function.Injective ![a, b, c, d] := by
    simp [Function.Injective, Fin.forall_fin_succ, h1, h2, h3, h4, h5, h6, h1.symm, h2.symm,
      h3.symm, h4.symm, h5.symm, h6.symm]
  obtain ⟨k, hk⟩ := h ⟨_, hinj⟩
  refine hk ?_
  fin_cases k <;> assumption

end MathlibExt
