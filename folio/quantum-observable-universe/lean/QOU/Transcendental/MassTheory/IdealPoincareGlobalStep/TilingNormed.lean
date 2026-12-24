/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.CoveringOfSections
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.DevelopedSpace
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.UniformSectionsCocompact
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# A periodic family of tiles with local stars tiles a real normed space

This module puts the general steps together for a flat space `X`, such as the plane `ℂ` of a
cusp link. Take tiles `τ j` in a real normed space `X`, glued along a symmetric relation
`R`, with a finite local star at every tile point (`DevelopedSpace`). Suppose a group `G`
acts on the tiles and on `X` by isometries, preserving tiles and gluing, and every tile is
moved by `G` into a finite set `A` of compact tiles. If the developed space is connected and
nonempty, the developing map is a bijection: the tiles cover `X`, and two tile points over
the same point of `X` are glued to each other.

Proof: by `devMap_isLocalHomeomorph_isSeparatedMap`, the developing map is a separated local
homeomorphism. By `uniform_sections_of_cocompact` (with `K` the image of the tiles of `A`), it
has sections over balls of one radius `c`. Balls are convex and `X` is contractible, so
`bijective_of_uniform_sections` applies.

Archimedean step: T3 devMap_bijective_of_cocompact

-- Ref: [ratcliffe] §8.5, §11.2; [epstein-petronio1994]
-/

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology Metric

/-- **Periodic tiles with local stars tile a normed space.** A family of tiles in a real
normed space `X`, glued along a symmetric `R`, with finite local stars, periodic under a
group of isometries with a finite set `A` of compact representatives, and with a connected
nonempty developed space: then the developing map is a bijection. -/
theorem devMap_bijective_of_cocompact {X J G : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [TopologicalSpace J] [DiscreteTopology J] [Group G] [MulAction G J] [MulAction G X]
    (τ : J → Set X) (R : X → J → J → Prop)
    (hRsymm : ∀ y k k', R y k k' → R y k' k)
    (star : ∀ j x, x ∈ τ j → ∃ St : Finset J, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
      (∀ k ∈ St, x ∈ τ k) ∧ (U ⊆ ⋃ k ∈ St, τ k) ∧
      (∀ k ∈ St, ∀ k' ∈ St, ∀ y ∈ U, y ∈ τ k → y ∈ τ k' → R y k k') ∧
      (∀ k ∈ St, ∀ y ∈ U, y ∈ τ k → ∀ k', R y k k' → k' ∈ St) ∧
      (∀ k ∈ St, R x j k))
    (hiso : ∀ (g : G) (x y : X), dist (g • x) (g • y) = dist x y)
    (hτ : ∀ (g : G) j y, g • y ∈ τ (g • j) ↔ y ∈ τ j)
    (hR : ∀ (g : G) y j k, R (g • y) (g • j) (g • k) ↔ R y j k)
    (A : Finset J) (hA : ∀ a ∈ A, IsCompact (τ a)) (hcover : ∀ j, ∃ g : G, g • j ∈ A)
    [PreconnectedSpace (Developed τ R)] [Nonempty (Developed τ R)] :
    Function.Bijective (devMap τ R) := by
  letI : Setoid (TilePt τ) := devSetoid τ R
  obtain ⟨hloc, hsep⟩ := devMap_isLocalHomeomorph_isSeparatedMap τ R hRsymm star
  have hGX : ∀ g : G, Continuous fun x : X => g • x := fun g =>
    (Isometry.of_dist_eq (hiso g)).continuous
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
  -- The compact piece: the tiles of `A`.
  let ι : ∀ a : J, τ a → Developed τ R := fun a y => Quotient.mk _ ⟨(a, y.1), y.2⟩
  have hι : ∀ a, Continuous (ι a) := fun a =>
    continuous_quotient_mk'.comp (Continuous.subtype_mk
      (continuous_const.prodMk continuous_subtype_val) _)
  let K : Set (Developed τ R) := ⋃ a ∈ A, Set.range (ι a)
  have hK : IsCompact K := A.isCompact_biUnion fun a ha => by
    haveI := isCompact_iff_compactSpace.mp (hA a ha)
    exact isCompact_range (hι a)
  have hS : ∀ e ∈ (Set.univ : Set (Developed τ R)), ∃ g : G, g • e ∈ K := by
    intro e _
    induction e using Quotient.ind with
    | _ a =>
      obtain ⟨g, hg⟩ := hcover a.1.1
      exact ⟨g, Set.mem_iUnion₂.mpr ⟨_, hg, ⟨⟨g • a.1.2, (hτ g _ _).2 a.2⟩, rfl⟩⟩⟩
  obtain ⟨c, hc, hsec⟩ := uniform_sections_of_cocompact hGE hGX hloc hpeq
    (fun c x => ball x c) (fun c c' x _ h => ball_subset_ball h)
    (fun x V hV => by
      obtain ⟨r, hr, hrV⟩ := Metric.mem_nhds_iff.mp hV
      refine ⟨r / 2, half_pos hr, ?_⟩
      filter_upwards [ball_mem_nhds x (half_pos hr)] with y hy
      intro z hz
      apply hrV
      rw [mem_ball] at hy hz ⊢
      linarith [dist_triangle z y x])
    (fun c g x y => by simp only [mem_ball, hiso]) hK hS
  exact bijective_of_uniform_sections hloc hsep (fun x => ball x c) (fun _ => isOpen_ball)
    (fun x => mem_ball_self hc) (fun x y h => mem_ball_comm.mp h)
    (fun x y => ((convex_ball x c).inter (convex_ball y c)).isPreconnected)
    (fun e => hsec e (Set.mem_univ e))

end QOU.Archimedean.IdealPoincareGlobalStep
