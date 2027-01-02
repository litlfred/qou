/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.CoveringOfSections
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.DevelopedSpace
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.UniformSectionsCocompact

/-!
# A tiling with a thick part that is compact up to symmetry and given sections elsewhere

This is the global step for tiles that are not compact, such as ideal tetrahedra in `ℍ³`.
Take tiles `τ j` in a simply connected space `X`, glued along a symmetric relation `R`, with
a finite local star at every tile point (`DevelopedSpace`). A group `G` acts on the tiles
and on `X` by continuous maps, preserving tiles and gluing. A family of neighbourhoods
`N c x` (open, symmetric, with preconnected pairwise intersections, shrinking as `c → 0`)
is invariant under `G`.

Split the tile points into two kinds:

* **thick** points: a symmetry moves them into one of finitely many compact pieces
  `K a ⊆ τ a`;
* **thin** points: a symmetry moves them to a point through which a continuous section of the
  developing map, over `N c₁` of it, is given, for one size `c₁ > 0`.

If the developed space is connected and nonempty, the developing map is a bijection.

For ideal tetrahedra, the thick part is a tetrahedron with its four cusps cut off, `G` is the
group of the closed walks, and the thin sections are read off the cusp-link tilings.

Proof: the developing map is a separated local homeomorphism
(`devMap_isLocalHomeomorph_isSeparatedMap`). On the thick points,
`uniform_sections_of_cocompact` gives sections of one size `c₀`. With `c = min c₀ c₁`, every
point has a section over `N c`, and `bijective_of_uniform_sections` applies.

Archimedean step: T3 devMap_bijective_of_thick_thin

-- Ref: [ratcliffe] §8.5, §11.2; [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology

/-- **Thick part compact up to symmetry, sections on the thin part: the tiles tile `X`.** -/
theorem devMap_bijective_of_thick_thin {X J G : Type*} [TopologicalSpace X]
    [SimplyConnectedSpace X] [LocallyPathConnectedSpace X]
    [TopologicalSpace J] [DiscreteTopology J] [Group G] [MulAction G J] [MulAction G X]
    (τ : J → Set X) (R : X → J → J → Prop)
    (hRsymm : ∀ y k k', R y k k' → R y k' k)
    (star : ∀ j x, x ∈ τ j → ∃ St : Finset J, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      (∀ k ∈ St, x ∈ τ k) ∧ (U ⊆ ⋃ k ∈ St, τ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ U, y ∈ τ k → y ∈ τ k' → R y k k') ∧
      (∀ k ∈ St, ∀ y ∈ U, y ∈ τ k → ∀ k', R y k k' → k' ∈ St) ∧
      (∀ k ∈ St, R x j k))
    (hGX : ∀ g : G, Continuous fun x : X => g • x)
    (hτ : ∀ (g : G) j y, g • y ∈ τ (g • j) ↔ y ∈ τ j)
    (hR : ∀ (g : G) y j k, R (g • y) (g • j) (g • k) ↔ R y j k)
    (N : ℝ → X → Set X) (hmono : ∀ c c' x, 0 < c → c ≤ c' → N c x ⊆ N c' x)
    (hshrink : ∀ x, ∀ V ∈ 𝓝 x, ∃ c, 0 < c ∧ ∀ᶠ y in 𝓝 x, N c y ⊆ V)
    (hNinv : ∀ c (g : G) x y, g • y ∈ N c (g • x) ↔ y ∈ N c x)
    (hNo : ∀ c, 0 < c → ∀ x, IsOpen (N c x)) (hNx : ∀ c, 0 < c → ∀ x, x ∈ N c x)
    (hNsymm : ∀ c, 0 < c → ∀ x y, y ∈ N c x → x ∈ N c y)
    (hNconn : ∀ c, 0 < c → ∀ x y, IsPreconnected (N c x ∩ N c y))
    (A : Finset J) (K : J → Set X) (hK : ∀ a ∈ A, IsCompact (K a)) (hKτ : ∀ a ∈ A, K a ⊆ τ a)
    (c₁ : ℝ) (hc₁ : 0 < c₁)
    (hthin : ∀ j y, y ∈ τ j → ∃ g : G, (g • j ∈ A ∧ g • y ∈ K (g • j)) ∨
      ∃ s : X → Developed τ R, ContinuousOn s (N c₁ (g • y)) ∧
        (∃ hy : g • y ∈ τ (g • j), s (g • y) = Quotient.mk (devSetoid τ R) ⟨(g • j, g • y), hy⟩) ∧
        ∀ y' ∈ N c₁ (g • y), devMap τ R (s y') = y')
    [PreconnectedSpace (Developed τ R)] [Nonempty (Developed τ R)] :
    Function.Bijective (devMap τ R) := by
  letI : Setoid (TilePt τ) := devSetoid τ R
  obtain ⟨hloc, hsep⟩ := devMap_isLocalHomeomorph_isSeparatedMap τ R hRsymm star
  -- The action on tile points and on the developed space.
  let act : G → TilePt τ → TilePt τ := fun g a => ⟨(g • a.1.1, g • a.1.2), (hτ g _ _).2 a.2⟩
  have hact_rel : ∀ g a b, a ≈ b → act g a ≈ act g b := by
    intro g a b h
    change Relation.EqvGen (tileRel τ R) a b at h
    change Relation.EqvGen (tileRel τ R) (act g a) (act g b)
    induction h with
    | rel a b h => exact .rel _ _ ⟨by simp [act, h.1], (hR g _ _ _).2 h.2⟩
    | refl => exact .refl _
    | symm _ _ _ ih => exact .symm _ _ ih
    | trans _ _ _ _ _ ih₁ ih₂ => exact .trans _ _ _ ih₁ ih₂
  have hact_one : ∀ a, act 1 a = a := fun a => by
    apply Subtype.ext; simp [act]
  have hact_mul : ∀ g h a, act (g * h) a = act g (act h a) := fun g h a => by
    apply Subtype.ext; simp [act, mul_smul]
  letI : MulAction G (Developed τ R) :=
    { smul := fun g => Quotient.map (act g) (hact_rel g)
      one_smul := fun e => by
        induction e using Quotient.ind with
        | _ a => exact congrArg (Quotient.mk _) (hact_one a)
      mul_smul := fun g h e => by
        induction e using Quotient.ind with
        | _ a => exact congrArg (Quotient.mk _) (hact_mul g h a) }
  have hact_cont : ∀ g : G, Continuous (act g) := fun g =>
    Continuous.subtype_mk (Continuous.prodMk (continuous_of_discreteTopology.comp
      (continuous_fst.comp continuous_subtype_val))
      ((hGX g).comp (continuous_snd.comp continuous_subtype_val))) _
  have hGE : ∀ g : G, Continuous fun e : Developed τ R => g • e := fun g =>
    (hact_cont g).quotient_map' (hact_rel g)
  have hpeq : ∀ (g : G) (e : Developed τ R), devMap τ R (g • e) = g • devMap τ R e := by
    intro g e
    induction e using Quotient.ind with
    | _ a => rfl
  -- The compact piece: the thick parts of the tiles of `A`.
  let K' : Set (Developed τ R) := ⋃ a ∈ A,
    {e | ∃ y, ∃ hy : y ∈ τ a, y ∈ K a ∧ Quotient.mk (devSetoid τ R) ⟨(a, y), hy⟩ = e}
  have hK' : IsCompact K' := A.isCompact_biUnion fun a ha => by
    haveI := isCompact_iff_compactSpace.mp (hK a ha)
    have he : {e | ∃ y, ∃ hy : y ∈ τ a, y ∈ K a ∧
        Quotient.mk (devSetoid τ R) ⟨(a, y), hy⟩ = e} =
        Set.range fun y : K a => Quotient.mk (devSetoid τ R) ⟨(a, y.1), hKτ a ha y.2⟩ := by
      ext e
      exact ⟨fun ⟨y, hy, hyK, h⟩ => ⟨⟨y, hyK⟩, h⟩, fun ⟨y, h⟩ => ⟨y.1, _, y.2, h⟩⟩
    rw [he]
    exact isCompact_range (continuous_quotient_mk'.comp (Continuous.subtype_mk
      (continuous_const.prodMk continuous_subtype_val) _))
  let S : Set (Developed τ R) := {e | ∃ g : G, g • e ∈ K'}
  obtain ⟨c₀, hc₀, hsec₀⟩ := uniform_sections_of_cocompact hGE hGX hloc hpeq N hmono hshrink
    hNinv hK' (S := S) fun e he => he
  set c := min c₀ c₁
  have hc : 0 < c := lt_min hc₀ hc₁
  have hsec : ∀ e : Developed τ R, ∃ s : X → Developed τ R, ContinuousOn s (N c (devMap τ R e)) ∧
      s (devMap τ R e) = e ∧ ∀ y ∈ N c (devMap τ R e), devMap τ R (s y) = y := by
    intro e
    induction e using Quotient.ind with
    | _ a =>
      obtain ⟨⟨j, y⟩, hy⟩ := a
      obtain ⟨g, hg⟩ := hthin j y hy
      rcases hg with ⟨hgA, hgK⟩ | ⟨s, hs, ⟨hy', hse⟩, hsp⟩
      · obtain ⟨s, hs, hse, hsp⟩ := hsec₀ (Quotient.mk _ ⟨(j, y), hy⟩)
          ⟨g, Set.mem_iUnion₂.mpr ⟨_, hgA, g • y, (hτ g j y).2 hy, hgK, rfl⟩⟩
        exact ⟨s, hs.mono (hmono _ _ _ hc (min_le_left _ _)), hse,
          fun y' hy' => hsp y' (hmono _ _ _ hc (min_le_left _ _) hy')⟩
      · -- the section through the moved point, moved back
        have hmaps : ∀ y' ∈ N c y, g • y' ∈ N c₁ (g • y) := fun y' hy' =>
          hmono _ _ _ hc (min_le_right _ _) ((hNinv c g y y').2 hy')
        refine ⟨fun y' => g⁻¹ • s (g • y'), ?_, ?_, fun y' hy' => ?_⟩
        · exact (hGE g⁻¹).comp_continuousOn (hs.comp (hGX g).continuousOn hmaps)
        · change g⁻¹ • s (g • y) = _
          rw [hse]
          exact congrArg (Quotient.mk _) (by apply Subtype.ext; simp [act])
        · change devMap τ R (g⁻¹ • s (g • y')) = y'
          rw [hpeq, hsp _ (hmaps y' hy'), inv_smul_smul]
  exact bijective_of_uniform_sections hloc hsep (N c) (hNo c hc) (hNx c hc) (hNsymm c hc)
    (hNconn c hc) hsec

end QOU.Archimedean.IdealPoincareGlobalStep
