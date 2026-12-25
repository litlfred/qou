/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Braiding.ThrowLink
import BraidKnotOctonion.Topology.PL.Braiding.Count
import BraidKnotOctonion.PLCollinear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

set_option autoImplicit false

/-!
# Throwing a whole edge across the axis, piece by piece

Let `[y, x]` be the closing edge of component `m` of a polygonal link `L₀` in `ℝ³`, with
`turn y x < 0`. Cut it into `N` equal pieces `[q k, q (k + 1)]`, `q i = y + (i / N) (x - y)`,
and suppose each piece is **clear** in a direction `τ k = ±1`: every point of `L₀` lying over a
point `p` of the piece, other than `p`, is strictly on the side `-τ k` of `p`. Then `L₀` is
Δ-equivalent to a link with one edge fewer of non-positive turn (`exists_deltaEquiv_badCount`).

## The construction

The pieces are thrown one at a time, from the `x` end. When the remaining part of the edge is the
closing edge `[y, q (k + 1)]`:

1. insert `q k` on it (a collinear vertex, `insertCollinear`); the closing edge is now the piece
   `[q k, q (k + 1)]`;
2. throw the piece: by `throw_link_eventually` the triangle with the far point
   `c = throwPt (q k) (q (k + 1)) t` meets the link only in the piece for some `t`, so the Δ-move
   to `[q k, c] ∪ [c, q (k + 1)]` is admissible (`exists_throw`); both new edges turn positively
   (`turn_throwPt_left`, `turn_throwPt_right`);
3. re-index the component so that `[y, q k]` is the closing edge.

The new edges lie over the line of `y x` only at their ends `q k, q (k + 1)`
(`eq_of_mem_segment_of_coll`), so the only points of the link over `[y, x]` other than the edge
itself are points of `L₀` (`Shadowed`), and the later pieces stay clear. Inserting `q k` adds one
edge of negative turn and throwing the piece removes one, so the count only drops at the last
piece, `[y, q 1]`, which is thrown without an insertion.

## What is a THEOREM here

* `PolygonalLink.exists_throw` — **the Δ-move that throws a clear closing edge of negative turn.**
* `PolygonalLink.exists_deltaEquiv_badCount` — **an edge cut into clear pieces can be thrown
  across the axis: one edge of non-positive turn fewer.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

namespace PolygonalLink

/-- **Throwing a clear closing edge of negative turn.** If the closing edge `[a, b]` of component
`m` has `turn a b < 0` and is clear in the direction `σ = ±1`, then for some height `t` the
Δ-move from `[a, b]` to `[a, c] ∪ [c, b]`, `c = throwPt a b t`, is admissible. -/
theorem exists_throw (L : PolygonalLink ℝ R3) (m : Fin L.k) {σ : ℝ} (hσ : σ = 1 ∨ σ = -1)
    (hneg : turn ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) < 0)
    (hclear : ∀ z ∈ L.carrier, ∀ r ∈ segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0),
      pr z = pr r → z ≠ r → σ * (z 2 - r 2) < 0) :
    ∃ t : ℝ,
      ∃ (_ : throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t ≠ (L.comp m).v (Fin.last _))
        (_ : throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t ≠ (L.comp m).v 0)
        (_ : segment ℝ ((L.comp m).v (Fin.last _))
            (throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t) ∩
          segment ℝ (throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t) ((L.comp m).v 0) ⊆
            {throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t})
        (_ : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0,
            throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t} ∩ L.carrier =
          segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0)), True := by
  have hσσ : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
  obtain ⟨t, ht⟩ := (throw_link_eventually L m hσσ hneg.ne hclear).exists
  generalize (L.comp m).v (Fin.last _) = a at hneg ht ⊢
  generalize (L.comp m).v 0 = b at hneg ht ⊢
  set c := throwPt a b (σ * t) with hc
  have hturn0 : ∀ u : R3, turn u u = 0 := fun u => by unfold turn; ring
  have hca : c ≠ a := fun h => by
    have := turn_throwPt_left a b (σ * t)
    rw [← hc, h, hturn0] at this
    linarith
  have hcb : c ≠ b := fun h => by
    have := turn_throwPt_right a b (σ * t)
    rw [← hc, h, hturn0] at this
    linarith
  have hnc : ¬ Coll (pr a) (pr b) (pr c) := by
    show thrD a b c ≠ 0
    rw [hc, thrD_throwPt]
    exact mul_ne_zero three_ne_zero hneg.ne
  have hnc' : ¬ Coll (pr c) (pr a) (pr b) := fun h => hnc h.rot
  have hcb' : pr c ≠ pr b := fun h => hnc' (by
    unfold Coll det2; rw [h]; simp)
  refine ⟨σ * t, hca, hcb, ?_, ht, trivial⟩
  rintro z ⟨hz1, hz2⟩
  have h1 : pr z ∈ segment ℝ (pr c) (pr a) := pr_mem_segment (segment_symm ℝ a c ▸ hz1)
  have h2 : pr z ∈ segment ℝ (pr c) (pr b) := pr_mem_segment hz2
  have hzc := eq_of_mem_segment_of_not_coll hnc' h1 h2
  exact eq_of_pr_eq_of_mem_segment hcb' hz2 (left_mem_segment ℝ c b) hzc

/-- The only points of `L` lying over the segment `[y, x]`, other than the points of the
segment above which they lie, are points of `L₀`. -/
def Shadowed (L₀ : PolygonalLink ℝ R3) (y x : R3) (L : PolygonalLink ℝ R3) : Prop :=
  ∀ z ∈ L.carrier, ∀ p ∈ segment ℝ y x, pr z = pr p → z ≠ p → z ∈ L₀.carrier

section chain

variable (L₀ : PolygonalLink ℝ R3) (y x : R3) (N : ℕ) (q : ℕ → R3)

/-- **One piece.** If the closing edge of component `m` of `L` is the piece `[q k, q (k + 1)]`
and only points of `L₀` lie over `[y, x]`, throwing the piece lowers the count by one and keeps
the shadow. -/
theorem throw_piece (hq : ∀ i, q i = y + ((i : ℝ) / N) • (x - y)) (hyx : turn y x < 0)
    (hsig : ∀ k < N, ∃ τ : ℝ, (τ = 1 ∨ τ = -1) ∧ ∀ z ∈ L₀.carrier,
      ∀ p ∈ segment ℝ (q k) (q (k + 1)), pr z = pr p → z ≠ p → τ * (z 2 - p 2) < 0)
    {k : ℕ} (hk : k < N) (L : PolygonalLink ℝ R3) (m : Fin L.k)
    (h0 : (L.comp m).v 0 = q (k + 1)) (hl : (L.comp m).v (Fin.last _) = q k)
    (hsh : Shadowed L₀ y x L) :
    ∃ (c : R3) (hca : c ≠ (L.comp m).v (Fin.last _)) (hcb : c ≠ (L.comp m).v 0)
      (hseg : segment ℝ ((L.comp m).v (Fin.last _)) c ∩ segment ℝ c ((L.comp m).v 0) ⊆ {c})
      (htri : convexHull ℝ {(L.comp m).v (Fin.last _), (L.comp m).v 0, c} ∩ L.carrier =
        segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0)),
      (L.deltaMove m c hca hcb hseg htri).badCount + 1 = L.badCount ∧
        Shadowed L₀ y x (L.deltaMove m c hca hcb hseg htri) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (Nat.zero_lt_of_lt hk)
  have hpyx : pr y ≠ pr x := fun h => by
    have h0 : y 0 = x 0 := congrArg Prod.fst h
    have h1 : y 1 = x 1 := congrArg Prod.snd h
    have : turn y x = 0 := by unfold turn; rw [h0, h1]; ring
    linarith
  have hqE : ∀ i, i ≤ N → q i ∈ segment ℝ y x := fun i hi => by
    rw [hq, segment_eq_image']
    refine ⟨(i : ℝ) / N, ⟨div_nonneg (Nat.cast_nonneg _) hNpos.le, ?_⟩, rfl⟩
    rw [div_le_one hNpos]; exact_mod_cast hi
  have hpiece : segment ℝ (q k) (q (k + 1)) ⊆ segment ℝ y x :=
    (convex_segment (𝕜 := ℝ) y x).segment_subset (hqE k hk.le) (hqE (k + 1) hk)
  obtain ⟨τ, hτ, hτc⟩ := hsig k hk
  have hneg : turn ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) < 0 := by
    rw [hl, h0, hq, hq, turn_lerp]
    refine mul_neg_of_pos_of_neg ?_ hyx
    rw [← sub_div]; push_cast; rw [add_sub_cancel_left]; positivity
  have hclear : ∀ z ∈ L.carrier,
      ∀ r ∈ segment ℝ ((L.comp m).v (Fin.last _)) ((L.comp m).v 0),
        pr z = pr r → z ≠ r → τ * (z 2 - r 2) < 0 := by
    intro z hz r hr hzr hne
    rw [hl, h0] at hr
    exact hτc z (hsh z hz r (hpiece hr) hzr hne) r hr hzr hne
  obtain ⟨t, hca, hcb, hseg, htri, -⟩ := exists_throw L m hτ hneg hclear
  refine ⟨_, hca, hcb, hseg, htri, ?_, ?_⟩
  · -- the count
    have h1 := L.badCount_deltaMove m _ hca hcb hseg htri
    have h2 := (L.comp m).badCount_subdivideLast
      (throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t)
    rw [if_pos hneg.le, if_neg (not_le.mpr (by rw [turn_throwPt_left]; linarith)),
      if_neg (not_le.mpr (by rw [turn_throwPt_right]; linarith))] at h2
    omega
  · -- the shadow
    have hline : det2 (pr x - pr y)
        (pr (throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t) - pr y) ≠ 0 := by
      rw [hl, h0, hq, hq, det_throwPt_of_mem_line]
      exact mul_ne_zero three_ne_zero hyx.ne
    have hon : ∀ a ∈ segment ℝ y x, ∀ z ∈ segment ℝ a
        (throwPt ((L.comp m).v (Fin.last _)) ((L.comp m).v 0) t), ∀ p ∈ segment ℝ y x,
          pr z = pr p → z ≠ p → False := by
      intro a ha z hz p hp hzp hne
      have hcol : det2 (pr x - pr y) (pr z - pr y) = 0 := by
        rw [hzp]; exact coll_of_mem_segment (pr_mem_segment hp)
      have hza := eq_of_mem_segment_of_coll hline ha hz hcol
      exact hne (eq_of_pr_eq_of_mem_segment hpyx (hza ▸ ha) hp hzp)
    intro z hz p hp hzp hne
    rcases L.carrier_deltaMove_subset m _ hca hcb hseg htri hz with (hz | hz) | hz
    · exact hsh z hz p hp hzp hne
    · exact (hon _ (hl ▸ hqE k hk.le) z hz p hp hzp hne).elim
    · exact (hon _ (h0 ▸ hqE (k + 1) hk) z (by rwa [segment_symm] at hz) p hp hzp hne).elim

/-- **An edge cut into clear pieces is thrown across the axis.** If the closing edge of
component `m` of `L` is `[y, q k]` (`1 ≤ k ≤ N`), only points of `L₀` lie over `[y, x]`, and
every piece is clear, then `L` is Δ-equivalent to a link with one edge fewer of non-positive
turn. -/
theorem exists_deltaEquiv_badCount_of (hq : ∀ i, q i = y + ((i : ℝ) / N) • (x - y))
    (hyx : turn y x < 0)
    (hsig : ∀ k < N, ∃ τ : ℝ, (τ = 1 ∨ τ = -1) ∧ ∀ z ∈ L₀.carrier,
      ∀ p ∈ segment ℝ (q k) (q (k + 1)), pr z = pr p → z ≠ p → τ * (z 2 - p 2) < 0) :
    ∀ k, 1 ≤ k → k ≤ N → ∀ (L : PolygonalLink ℝ R3) (m : Fin L.k),
      (L.comp m).v 0 = q k → (L.comp m).v (Fin.last _) = y → Shadowed L₀ y x L →
        ∃ L' : PolygonalLink ℝ R3, DeltaEquiv L L' ∧ L'.badCount + 1 = L.badCount := by
  have hq0 : q 0 = y := by rw [hq]; simp
  intro k hk1
  induction k, hk1 using Nat.le_induction with
  | base =>
    intro hN L m h0 hl hsh
    obtain ⟨c, hca, hcb, hseg, htri, hcount, -⟩ :=
      throw_piece L₀ y x N q hq hyx hsig (k := 0) hN L m h0 (hl.trans hq0.symm) hsh
    exact ⟨_, Relation.EqvGen.rel _ _ (L.move_deltaMove m c hca hcb hseg htri), hcount⟩
  | succ k hk ih =>
    intro hkN L m h0 hl hsh
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (show 0 < N by omega)
    have hpyx : pr y ≠ pr x := fun h => by
      have e0 : y 0 = x 0 := congrArg Prod.fst h
      have e1 : y 1 = x 1 := congrArg Prod.snd h
      have : turn y x = 0 := by unfold turn; rw [e0, e1]; ring
      linarith
    have hqE : ∀ i, i ≤ N → q i ∈ segment ℝ y x := fun i hi => by
      rw [hq, segment_eq_image']
      refine ⟨(i : ℝ) / N, ⟨div_nonneg (Nat.cast_nonneg _) hNpos.le, ?_⟩, rfl⟩
      rw [div_le_one hNpos]; exact_mod_cast hi
    set P := L.comp m with hP
    -- 1. insert `q k`
    have hkpos : (0 : ℝ) < k := by exact_mod_cast (show 0 < k by omega)
    have hc : q k ∈ openSegment ℝ (P.v (Fin.last _)) (P.v 0) := by
      rw [h0, hl, openSegment_eq_image']
      refine ⟨(k : ℝ) / (k + 1), ⟨by positivity, by rw [div_lt_one (by positivity)]; linarith⟩, ?_⟩
      simp only [hq]
      rw [add_sub_cancel_left, smul_smul]
      congr 2
      push_cast
      rw [div_mul_div_comm, mul_comm (k : ℝ), mul_div_mul_left _ _ (by positivity)]
    have hca₁ := insertCollinear_hca hc
    have hcb₁ := insertCollinear_hcb hc
    have hseg₁ := segment_inter_segment_subset_of_mem_openSegment (L.simple m).v_last_ne_v_zero hc
    have htri₁ := insertCollinear_htri hc
    set L₁ := L.insertCollinear m (q k) hc with hL₁
    have hL₁m : L₁.comp m = P.subdivideLast (q k) := by
      show (L.insertCollinear m (q k) hc).comp m = _
      rw [insertCollinear_comp, Function.update_self]
    have hneg : ∀ i j : ℕ, i < j → turn (q i) (q j) < 0 := fun i j hij => by
      rw [hq, hq, turn_lerp]
      refine mul_neg_of_pos_of_neg ?_ hyx
      rw [← sub_div]
      exact div_pos (by rw [sub_pos]; exact_mod_cast hij) hNpos
    have hcount₁ : L₁.badCount = L.badCount + 1 := by
      have h1 := L.badCount_deltaMove m (q k) hca₁ hcb₁ hseg₁ htri₁
      have h2 := P.badCount_subdivideLast (q k)
      rw [h0, hl, ← hq0, if_pos (hneg 0 (k + 1) (by omega)).le,
        if_pos (hneg 0 k (by omega)).le, if_pos (hneg k (k + 1) (by omega)).le] at h2
      change L₁.badCount + P.badCount = L.badCount + (P.subdivideLast (q k)).badCount at h1
      omega
    have hsh₁ : Shadowed L₀ y x L₁ := by
      intro z hz p hp hzp hne
      rcases L.carrier_deltaMove_subset m (q k) hca₁ hcb₁ hseg₁ htri₁ hz with
        (hz | hz) | hz
      · exact hsh z hz p hp hzp hne
      · exfalso
        rw [hl] at hz
        exact hne (eq_of_pr_eq_of_mem_segment hpyx
          ((convex_segment (𝕜 := ℝ) y x).segment_subset (left_mem_segment ℝ y x) (hqE k (by omega)) hz)
          hp hzp)
      · exfalso
        rw [h0] at hz
        exact hne (eq_of_pr_eq_of_mem_segment hpyx
          ((convex_segment (𝕜 := ℝ) y x).segment_subset (hqE k (by omega)) (hqE (k + 1) hkN) hz)
          hp hzp)
    -- 2. throw the piece `[q k, q (k + 1)]`
    have h0₁ : (L₁.comp m).v 0 = q (k + 1) := by
      rw [hL₁m]; exact (P.subdivideLast_v_castSucc (q k) 0).trans h0
    have hl₁ : (L₁.comp m).v (Fin.last _) = q k := by
      rw [hL₁m]; exact P.subdivideLast_v_last (q k)
    obtain ⟨c, hca, hcb, hseg, htri, hcount₂, hsh₂⟩ :=
      throw_piece L₀ y x N q hq hyx hsig (k := k) (by omega) L₁ m h0₁ hl₁ hsh₁
    set L₂ := L₁.deltaMove m c hca hcb hseg htri with hL₂
    have hL₂m : L₂.comp m = (P.subdivideLast (q k)).subdivideLast c := by
      show Function.update L₁.comp m _ m = _
      rw [Function.update_self, hL₁m]
    -- 3. re-index so that `[y, q k]` is the closing edge
    set L₃ := L₂.rotateComp m (P.n + 1) with hL₃
    have hL₃m : L₃.comp m = ((P.subdivideLast (q k)).subdivideLast c).rotateBy (P.n + 1) := by
      show Function.update L₂.comp m _ m = _
      rw [Function.update_self, hL₂m]
    have h0₃ : (L₃.comp m).v 0 = q k := by
      rw [hL₃m, Polygon.rotateBy_v_val]
      refine (congrArg _ (Fin.ext ?_)).trans
        (((P.subdivideLast (q k)).subdivideLast_v_castSucc c (Fin.last (P.n + 1))).trans
          (P.subdivideLast_v_last (q k)))
      simp only [Fin.coe_castSucc, Fin.val_last, Fin.val_zero, zero_add]
      exact Nat.mod_eq_of_lt (show P.n + 1 < P.n + 1 + 1 + 1 by omega)
    have hl₃ : (L₃.comp m).v (Fin.last _) = y := by
      rw [hL₃m, Polygon.rotateBy_v_val]
      refine (congrArg _ (Fin.ext ?_)).trans
        (((P.subdivideLast (q k)).subdivideLast_v_castSucc c (Fin.last P.n).castSucc).trans
          ((P.subdivideLast_v_castSucc (q k) (Fin.last P.n)).trans hl))
      simp only [Fin.coe_castSucc, Fin.val_last]
      rw [Polygon.rotateBy_n']
      show (P.n + 1 + 1 + (P.n + 1)) % (P.n + 1 + 1 + 1) = P.n
      rw [show P.n + 1 + 1 + (P.n + 1) = P.n + (P.n + 1 + 1 + 1) by ring, Nat.add_mod_right]
      exact Nat.mod_eq_of_lt (by omega)
    have hsh₃ : Shadowed L₀ y x L₃ := by
      intro z hz; rw [hL₃, rotateComp_carrier] at hz; exact hsh₂ z hz
    have hcount₃ : L₃.badCount = L₂.badCount := L₂.badCount_rotateComp m _
    obtain ⟨L', hΔ', hcount'⟩ := ih (by omega) L₃ m h0₃ hl₃ hsh₃
    refine ⟨L', ?_, by omega⟩
    refine Relation.EqvGen.trans _ _ _ (L.deltaEquiv_insertCollinear m (q k) hc) ?_
    refine Relation.EqvGen.trans _ _ _
      (Relation.EqvGen.rel _ _ (L₁.move_deltaMove m c hca hcb hseg htri)) ?_
    exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.rel _ _ (L₂.move_rotateComp m _)) hΔ'

/-- **Throwing an edge cut into clear pieces.** If the closing edge `[y, x]` of component `m` of
`L₀` has `turn y x < 0` and its `N ≥ 1` equal pieces are each clear, `L₀` is Δ-equivalent to a
link with one edge fewer of non-positive turn. -/
theorem exists_deltaEquiv_badCount (m : Fin L₀.k) (hy : (L₀.comp m).v (Fin.last _) = y)
    (hx : (L₀.comp m).v 0 = x) (hq : ∀ i, q i = y + ((i : ℝ) / N) • (x - y))
    (hyx : turn y x < 0) (hN : 1 ≤ N)
    (hsig : ∀ k < N, ∃ τ : ℝ, (τ = 1 ∨ τ = -1) ∧ ∀ z ∈ L₀.carrier,
      ∀ p ∈ segment ℝ (q k) (q (k + 1)), pr z = pr p → z ≠ p → τ * (z 2 - p 2) < 0) :
    ∃ L' : PolygonalLink ℝ R3, DeltaEquiv L₀ L' ∧ L'.badCount + 1 = L₀.badCount := by
  have hqN : q N = x := by
    rw [hq, div_self (by exact_mod_cast (show N ≠ 0 by omega)), one_smul, add_sub_cancel]
  exact exists_deltaEquiv_badCount_of L₀ y x N q hq hyx hsig N hN le_rfl L₀ m (hx.trans hqN.symm)
    hy (fun z hz _ _ _ _ => hz)

end chain

end PolygonalLink

end QOU.MathlibExt.PL
