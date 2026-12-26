/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BraidsAndKnots.Braiding.Chain
import QOU.Transcendental.BraidKnotOctonion.Braiding.GenPosNear
import QOU.Transcendental.BraidKnotOctonion.Braiding.TurnPosNear
import BraidKnotOctonion.Topology.PL.Braiding.Pieces

set_option autoImplicit false

/-!
# Alexander's theorem, geometric part: every link is Δ-equivalent to a braided one

**Every polygonal link in `ℝ³` is Δ-equivalent to a braided one** (`exists_braided`): a link all
of whose edges turn strictly positively about the vertical axis (`PolygonalLink.IsBraided`).
This is the geometric heart of Alexander's theorem (Alexander 1923; Burde–Zieschang, *Knots*,
Prop. 2.12; Prasolov–Sossinsky, *Knots, Links, Braids and 3-Manifolds*, Ch. 2).

## The proof

Induction on the number of edges whose turn is not positive (`PolygonalLink.badCount`).

1. **General position.** Move the vertices, by a Δ-equivalence and as little as needed to keep
   every positive turn positive (`Shape.eventually_turn_pos`), into general position for the
   vertical projection with no edge of turn zero (`Shape.exists_genPos_near`). The count does
   not go up (`Shape.badCount_link_le`). If it is now zero, the link is braided
   (`PolygonalLink.isBraided_of_badCount_eq_zero`).
2. **Cutting.** Otherwise pick an edge `[y, x]` of negative turn. In general position its
   crossings are finitely many and lie over distinct points, so it cuts into `N` equal pieces,
   each lying over or under at most one crossing: each piece is clear in some direction
   (`Shape.GenPos.exists_clear_pieces`).
3. **Throwing.** Re-index its component so that `[y, x]` is the closing edge and throw the pieces
   across the axis one by one (`PolygonalLink.exists_deltaEquiv_badCount`): each piece `[a, b]`
   becomes `[a, c] ∪ [c, b]` with `c` high above or deep below the point `-(a + b)` of the
   plane, by one Δ-move whose triangle meets the link only in `[a, b]`. The new edges turn
   positively, so the count drops by one.

## What is a THEOREM here

* `Shape.badCount_link_le` — keeping positive turns positive does not raise the count.
* `PolygonalLink.exists_bad_edge` — a positive count has an edge of non-positive turn.
* `PolygonalLink.exists_deltaEquiv_braided_or_lt` — one step: a braided link, or one with a
  smaller count, Δ-equivalent to `L`.
* `PolygonalLink.exists_braided` — **every polygonal link in `ℝ³` is Δ-equivalent to a braided
  one.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Topology

namespace Shape

variable {σ : Shape}

/-- **Keeping positive turns positive does not raise the count.** -/
theorem badCount_link_le {W W' : σ.Slot → R3} (hW : Simple ℝ W) (hW' : Simple ℝ W')
    (h : ∀ e, 0 < turn (W e) (W (nx e)) → 0 < turn (W' e) (W' (nx e))) :
    (link ℝ W' hW').badCount ≤ (link ℝ W hW).badCount := by
  refine Finset.sum_le_sum fun i _ => Finset.card_le_card fun j => ?_
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_filter_univ]
  intro hj
  by_contra hc
  exact (not_lt.mpr hj) (h ⟨i, j⟩ (lt_of_not_ge fun h' => hc (Finset.mem_filter.2 ⟨Finset.mem_univ _, h'⟩)))

end Shape

namespace PolygonalLink

/-- A link with a positive count has an edge of non-positive turn. -/
theorem exists_bad_edge (L : PolygonalLink ℝ R3) (h : L.badCount ≠ 0) :
    ∃ i j, turn ((L.comp i).v j) ((L.comp i).v ((L.comp i).next j)) ≤ 0 := by
  obtain ⟨i, -, hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero h
  obtain ⟨j, hj⟩ := Finset.card_pos.mp (Nat.pos_of_ne_zero hi)
  exact ⟨i, j, (Finset.mem_filter.mp hj).2⟩

/-- **One step of the induction.** Every link is Δ-equivalent to a braided link, or to a link
with fewer edges of non-positive turn. -/
theorem exists_deltaEquiv_braided_or_lt (L : PolygonalLink ℝ R3) :
    (∃ L', DeltaEquiv L L' ∧ L'.IsBraided) ∨
      ∃ L', DeltaEquiv L L' ∧ L'.badCount < L.badCount := by
  -- 1. general position, keeping positive turns positive
  obtain ⟨W₁, hU, h₁, hΔ₁, hG, hnz⟩ :=
    Shape.exists_genPos_near L.simple_posOf _ (Shape.eventually_turn_pos L.posOf)
  set L₁ := Shape.link ℝ W₁ h₁ with hL₁
  have hle : L₁.badCount ≤ L.badCount := Shape.badCount_link_le L.simple_posOf h₁ hU
  by_cases h0 : L₁.badCount = 0
  · exact Or.inl ⟨L₁, hΔ₁, L₁.isBraided_of_badCount_eq_zero h0⟩
  refine Or.inr ?_
  -- 2. an edge of negative turn, cut into clear pieces
  obtain ⟨i, j, hij⟩ := L₁.exists_bad_edge h0
  set s : L.shape.Slot := ⟨i, j⟩
  have hneg : turn (W₁ s) (W₁ (Shape.nx s)) < 0 := lt_of_le_of_ne hij (hnz s)
  obtain ⟨N, hN, hsig⟩ := hG.exists_clear_pieces h₁ s
  -- 3. make it the closing edge, then throw it
  set L₂ := L₁.rotateComp i (j.val + 1) with hL₂
  have hL₂i : L₂.comp i = (L₁.comp i).rotateBy (j.val + 1) := by
    show Function.update L₁.comp i _ i = _
    rw [Function.update_self]
  have hy : (L₂.comp i).v (Fin.last _) = W₁ s := by
    rw [hL₂i, Polygon.rotateBy_v_val]
    refine (congrArg (L₁.comp i).v (Fin.ext ?_)).trans rfl
    simp only [Fin.val_last]
    rw [Polygon.rotateBy_n', show (L₁.comp i).n + (j.val + 1) = j.val + ((L₁.comp i).n + 1) by ring,
      Nat.add_mod_right]
    exact Nat.mod_eq_of_lt j.isLt
  have hx : (L₂.comp i).v 0 = W₁ (Shape.nx s) := by
    rw [hL₂i, Polygon.rotateBy_v_val]
    refine (congrArg (L₁.comp i).v (Fin.ext ?_)).trans rfl
    simp only [Fin.val_zero, zero_add]
    rw [coe_finRotate]
    split_ifs with hl
    · have : j.val = (L₁.comp i).n := congrArg Fin.val hl
      rw [this, Nat.mod_self]
    · have hlt : j.val + 1 < (L₁.comp i).n + 1 := by
        have h1 := j.isLt
        have h2 : j.val ≠ (L₁.comp i).n := fun e => hl (Fin.ext e)
        omega
      exact Nat.mod_eq_of_lt hlt
  have hsig' : ∀ k < N, ∃ τ : ℝ, (τ = 1 ∨ τ = -1) ∧ ∀ z ∈ L₂.carrier,
      ∀ p ∈ segment ℝ (W₁ s + ((k : ℝ) / N) • (W₁ (Shape.nx s) - W₁ s))
        (W₁ s + (((k + 1 : ℕ) : ℝ) / N) • (W₁ (Shape.nx s) - W₁ s)),
        pr z = pr p → z ≠ p → τ * (z 2 - p 2) < 0 := by
    intro k hk
    obtain ⟨τ, hτ, hc⟩ := hsig k hk
    exact ⟨τ, hτ, fun z hz => hc z (by rw [hL₂, rotateComp_carrier] at hz; exact hz)⟩
  obtain ⟨L₃, hΔ₃, hcount⟩ := exists_deltaEquiv_badCount L₂ (W₁ s) (W₁ (Shape.nx s)) N
    (fun k => W₁ s + ((k : ℝ) / N) • (W₁ (Shape.nx s) - W₁ s)) i hy hx (fun _ => rfl) hneg hN
    hsig'
  refine ⟨L₃, ?_, ?_⟩
  · refine Relation.EqvGen.trans _ _ _ hΔ₁ ?_
    exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ (L₁.move_rotateComp i _)) hΔ₃
  · have : L₂.badCount = L₁.badCount := L₁.badCount_rotateComp i _
    omega

/-- **Alexander's theorem, geometric part.** Every polygonal link in `ℝ³` is Δ-equivalent to a
braided one: a link all of whose edges turn strictly positively about the vertical axis. -/
theorem exists_braided (L : PolygonalLink ℝ R3) : ∃ L', DeltaEquiv L L' ∧ L'.IsBraided := by
  suffices H : ∀ n, ∀ L : PolygonalLink ℝ R3, L.badCount ≤ n →
      ∃ L', DeltaEquiv L L' ∧ L'.IsBraided from H _ L le_rfl
  intro n
  induction n with
  | zero =>
    intro L hL
    exact ⟨L, Relation.EqvGen.refl _, L.isBraided_of_badCount_eq_zero (Nat.le_zero.mp hL)⟩
  | succ n ih =>
    intro L hL
    rcases L.exists_deltaEquiv_braided_or_lt with h | ⟨L', hΔ, hlt⟩
    · exact h
    · obtain ⟨L'', hΔ', hb⟩ := ih L' (by omega)
      exact ⟨L'', Relation.EqvGen.trans _ _ _ hΔ hΔ', hb⟩

end PolygonalLink

end QOU.MathlibExt.PL
