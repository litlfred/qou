import QOU.Core.Fan
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.Compact

/-!
# SimplexGluing: the two identifications of a surface cut into strips are closed

* `IsFan.isClosed_relations`: for a surface cut into finitely many strips, the relation that folds the strips and the
  relation that collapses the curves are closed.

Archimedean step: T3 `IsFan.isClosed_relations`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The folding and the collapse are closed relations.** -/
theorem IsFan.isClosed_relations {A I : Type*} [TopologicalSpace A] [T2Space A] [Finite I] {C : A → Prop}
    {E : I → ℝ → ℝ → A} {b : I → I} {dead : I → ℝ → Prop} (h : IsFan C E b dead) (hC : IsClosed {z | C z})
    (hE : ∀ i, Continuous fun p : ℝ × ℝ => E i p.1 p.2) :
    IsClosed {p : A × A | h.fold p.1 p.2} ∧ IsClosed {p : A × A | h.collapse p.1 p.2} := by
  have cI : IsCompact (Icc (0 : ℝ) 1) := isCompact_Icc
  constructor
  · let K : I → I → Set (ℝ × ℝ) := fun i i' => (Icc 0 1 ×ˢ Icc 0 1) ∩ {p | p.2 = 1 ∨ Pair E b i i' p.1}
    have same : ∀ i i', IsClosed {p : ℝ × ℝ | SameStrip E i i' p.1} := fun i i' => by
      have : {p : ℝ × ℝ | SameStrip E i i' p.1} =
          ⋂ X : ℝ, ⋂ _ : 0 ≤ X, ⋂ _ : X ≤ 1, {p : ℝ × ℝ | E i p.1 X = E i' p.1 X} := by
        ext p; simp only [mem_iInter]; rfl
      rw [this]
      exact isClosed_iInter fun X => isClosed_iInter fun _ => isClosed_iInter fun _ =>
        isClosed_eq ((hE i).comp (continuous_fst.prodMk continuous_const))
          ((hE i').comp (continuous_fst.prodMk continuous_const))
    have cK : ∀ i i', IsCompact (K i i') := fun i i' => (cI.prod cI).inter_right
      ((isClosed_eq continuous_snd continuous_const).union ((same i i').union (same (b i) i')))
    have e : {p : A × A | h.fold p.1 p.2} = ({z | C z} ×ˢ {z | C z}) ∪
        ⋃ i, ⋃ i', (fun p : ℝ × ℝ => (E i p.1 p.2, E i' p.1 p.2)) '' K i i' := by
      ext ⟨z, z'⟩
      refine or_congr Iff.rfl ?_
      simp only [mem_iUnion]
      constructor
      · rintro ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩
        exact ⟨i, i', (u, X), ⟨⟨⟨h0, h1⟩, x0, x1⟩, p⟩, Prod.ext e e'⟩
      · rintro ⟨i, i', ⟨u, X⟩, ⟨⟨⟨h0, h1⟩, x0, x1⟩, p⟩, e⟩
        obtain ⟨e, e'⟩ := Prod.mk.inj e
        exact ⟨i, i', u, X, h0, h1, x0, x1, e, e', p⟩
    rw [e]
    exact (hC.prod hC).union (isClosed_iUnion_of_finite fun i => isClosed_iUnion_of_finite fun i' =>
      ((cK i i').image ((hE i).prodMk (hE i'))).isClosed)
  · let K : Set ((ℝ × ℝ) × ℝ × ℝ) := ((Icc 0 1 ×ˢ Icc 0 1) ×ˢ (Icc 0 1 ×ˢ Icc 0 1)) ∩
      {p | p.1.1 = p.2.1 ∨ ((p.1.1 = 0 ∨ p.1.1 = 1) ∧ (p.2.1 = 0 ∨ p.2.1 = 1))}
    have a : Continuous fun p : (ℝ × ℝ) × ℝ × ℝ => p.1.1 := continuous_fst.comp continuous_fst
    have a' : Continuous fun p : (ℝ × ℝ) × ℝ × ℝ => p.2.1 := continuous_fst.comp continuous_snd
    have cK : IsCompact K := ((cI.prod cI).prod (cI.prod cI)).inter_right ((isClosed_eq a a').union
      (((isClosed_eq a continuous_const).union (isClosed_eq a continuous_const)).inter
        ((isClosed_eq a' continuous_const).union (isClosed_eq a' continuous_const))))
    have e : {p : A × A | h.collapse p.1 p.2} =
        ⋃ i, ⋃ i', (fun p : (ℝ × ℝ) × ℝ × ℝ => (E i p.1.1 p.1.2, E i' p.2.1 p.2.2)) '' K := by
      ext ⟨z, z'⟩
      simp only [mem_iUnion]
      constructor
      · rintro ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', e, e', p⟩
        exact ⟨i, i', ((u, X), u', X'), ⟨⟨⟨⟨a, b⟩, c, d⟩, ⟨a', b'⟩, c', d'⟩, p⟩, Prod.ext e e'⟩
      · rintro ⟨i, i', ⟨⟨u, X⟩, u', X'⟩, ⟨⟨⟨⟨a, b⟩, c, d⟩, ⟨a', b'⟩, c', d'⟩, p⟩, e⟩
        obtain ⟨e, e'⟩ := Prod.mk.inj e
        exact ⟨i, i', u, u', X, X', a, b, c, d, a', b', c', d', e, e', p⟩
    rw [e]
    exact isClosed_iUnion_of_finite fun i => isClosed_iUnion_of_finite fun i' =>
      (cK.image (((hE i).comp continuous_fst).prodMk ((hE i').comp continuous_snd))).isClosed

end QOU.Core.SimplexGluing
