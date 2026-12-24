/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.LiftingDescent.CechH2ContinuousBand.ContinuousOnAverage

/-!
# Čech `H²` with a continuous abelian band vanishes on a cover of dimension two

Let `X` be a normal paracompact space with an open cover `U` such that any four distinct members
have empty intersection. Let `G` be a commutative topological group with a continuous homomorphism
`e : E → G` from a real topological vector space, and suppose that every continuous `G`-valued
function on a triple intersection of distinct members has a continuous logarithm along `e`. Then
the Čech group `H²(U, C(-, G))` is trivial (`class_eq_one`).

With `e = exp : ℂ → ℂˣ` this is the vanishing used in `prf:yekutieli-lifting` for the band of
nowhere-zero continuous functions on a closed surface, computed on a cover. The proof replaces the
two inputs of the exponential sequence: `Ȟ³(U, ℤ) = 0` by the absence of quadruple intersections,
and `Ȟ²(U, 𝒪) = 0` by averaging with a partition of unity. That a closed surface has such a cover
is a hypothesis here.

Archimedean step: T3 class_eq_one

## References
- [yekutieli2010] Theorem 4.17
- [leitner2026] lifting-and-descent/yekutieli-lifting
-/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace NerveNormalize CentralExtension CentralExtension.Cech

namespace QOU.Transcendental.LiftingDescent.CechBand

variable {X I : Type} [TopologicalSpace X] {U : I → Opens X}
  {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]

/-- **`Ȟ²(U, C(-, G)) = 0` on a cover of dimension two.** -/
-- Ref: [leitner2026] lifting-and-descent/yekutieli-lifting
theorem class_eq_one [LinearOrder I] [NormalSpace X] [ParacompactSpace X] (hU : ∀ x, ∃ i, x ∈ U i)
    (h4 : ∀ m i j k x, x ∈ U m → x ∈ U i → x ∈ U j → x ∈ U k →
      m = i ∨ m = j ∨ m = k ∨ i = j ∨ j = k ∨ i = k)
    {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E] [IsTopologicalAddGroup E]
    [ContinuousSMul ℝ E] (e : E →+ Additive G) (he : Continuous e)
    (hlog : ∀ i j k, i ≠ j → j ≠ k → i ≠ k → ∀ f : X → Additive G,
      ContinuousOn f {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} →
      ∃ L : X → E, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
        ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → e (L x) = f x)
    (c : CechGerbe.TwoCocycle U (contPresheaf X G)) : c.class = 1 := by
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ (fun i => (U i : Set X))
    (fun i => (U i).isOpen) fun x _ => Set.mem_iUnion.mpr (hU x)
  obtain ⟨V, hV⟩ := exists_isValue c
  let W : I → I → X → Additive G := fun i j x =>
    w1 (fun a b d => V a b d x) i j + w2 (fun a b d => V a b d x) i j
  have hVc : ∀ i j k, ContinuousOn (V i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} :=
    hV.continuousOn
  have hVs : ∀ (s : Set X) i j k, (∀ x ∈ s, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k) →
      ContinuousOn (V i j k) s := fun s i j k hs => (hVc i j k).mono hs
  have hWc : ∀ i j, ContinuousOn (W i j) {x | x ∈ U i ∧ x ∈ U j} := by
    intro i j
    refine (hVs _ i i j fun x hx => ⟨hx.1, hx.1, hx.2⟩).add ?_
    unfold w2
    split_ifs
    · exact continuousOn_const
    · unfold V1 cob w1
      exact (hVs _ j i j fun x hx => ⟨hx.2, hx.1, hx.2⟩).sub
        (((hVs _ j j i fun x hx => ⟨hx.2, hx.2, hx.1⟩).add
          (hVs _ i i j fun x hx => ⟨hx.1, hx.1, hx.2⟩)).sub
          (hVs _ j j j fun x hx => ⟨hx.2, hx.2, hx.2⟩))
  let N : I → I → I → X → Additive G := fun i j k x => V2 (fun a b d => V a b d x) i j k
  have hN : ∀ i j k x, N i j k x = V i j k x - cob (fun a b => W a b x) i j k := fun i j k x =>
    V2_eq_sub_cob i j k
  have hNc : ∀ i j k, ContinuousOn (N i j k) {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} := by
    intro i j k
    refine ContinuousOn.congr ?_ fun x _ => hN i j k x
    exact (hVc i j k).sub ((((hWc i j).mono fun x hx => ⟨hx.1, hx.2.1⟩).add
      ((hWc j k).mono fun x hx => ⟨hx.2.1, hx.2.2⟩)).sub
      ((hWc i k).mono fun x hx => ⟨hx.1, hx.2.2⟩))
  have hl : ∀ i j k, ∃ L : X → E, ContinuousOn L {x | x ∈ U i ∧ x ∈ U j ∧ x ∈ U k} ∧
      (i ≠ j → j ≠ k → i ≠ k → ∀ x, x ∈ U i ∧ x ∈ U j ∧ x ∈ U k → e (L x) = N i j k x) := by
    intro i j k
    by_cases h : i ≠ j ∧ j ≠ k ∧ i ≠ k
    · obtain ⟨L, h1, h2⟩ := hlog i j k h.1 h.2.1 h.2.2 (N i j k) (hNc i j k)
      exact ⟨L, h1, fun _ _ _ => h2⟩
    · exact ⟨0, continuousOn_const, fun h1 h2 h3 => absurd ⟨h1, h2, h3⟩ h⟩
  choose l hlc hle using hl
  let g : I → I → X → Additive G := fun i j x => e (average ρ l i j x) + W i j x
  have hgc : ∀ i j, ContinuousOn (g i j) {x | x ∈ U i ∧ x ∈ U j} := fun i j =>
    (he.comp_continuousOn (continuousOn_average ρ hρ hlc i j)).add (hWc i j)
  have key : ∀ i j k x, x ∈ U i → x ∈ U j → x ∈ U k →
      V i j k x = g i j x + g j k x - g i k x := by
    intro i j k x hi hj hk
    have h1 := cob_average ρ hρ h4 l hi hj hk
    have hQ : Simplicial fun s : Finset I => ∀ i ∈ s, x ∈ U i :=
      ⟨fun hts hs i hi => hs i (hts hi)⟩
    have h2 : e (altExtend (fun a b d => l a b d x) i j k) = N i j k x := by
      refine map_altExtend e _ (fun a b d => N a b d x) (fun a => x ∈ U a)
        (fun a b d ha hb hd h h' h'' => hle a b d h h' h'' x ⟨ha, hb, hd⟩)
        (fun a b d ha hb hd => ?_) hi hj hk
      refine V2_alt hQ (hV.isCocycle x) (x := a) (y := b) (z := d) ?_
        (by simp) (by simp) (by simp)
      intro t ht
      simp only [Finset.mem_insert, Finset.mem_singleton] at ht
      rcases ht with rfl | rfl | rfl <;> assumption
    rw [← h1, hN] at h2
    simp only [cob, map_add, map_sub] at h2
    simp only [g]
    linear_combination (norm := abel) -h2
  rw [CechGerbe.TwoCocycle.class_eq_one_iff fun T x y => contPresheaf_comm T x y]
  refine ⟨{ ev := fun i j T a b => (⟨fun x => Additive.toMul (g i j x), ?_⟩ : C(T, G))
            ev_precomp := fun i j T T' φ a b => rfl }, fun i j k T a b d => ?_⟩
  · exact continuous_toMul.comp ((hgc i j).comp_continuous continuous_subtype_val fun x =>
      ⟨leOfHom a x.2, leOfHom b x.2⟩)
  · refine ContinuousMap.ext fun x => ?_
    have h := key i j k x (leOfHom a x.2) (leOfHom b x.2) (leOfHom d x.2)
    rw [show V i j k x = _ from hV i j k a b d x, sub_eq_add_neg] at h
    exact congrArg Additive.toMul h

end QOU.Transcendental.LiftingDescent.CechBand
