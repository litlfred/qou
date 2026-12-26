import QOU.Core.TwoBridgePotential
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Group.Indicator

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Core.TwoBridgeKnot — for a knot, the arc graph is connected

The proof of Garoufalidis–Yoon (arXiv 2411.03801), Lemma 4.8, needs that the graph with the arcs as vertices and the middle
segments as edges is connected. We prove this when the closure of the word is a **knot**, that is,
when one strand runs through all half-edges of the diagram (`Diagram.IsKnot`).

* Going along the strand, one follows the edges of the arc graph and one more edge, the closing
  segment, which joins the over-arc of the crossing `n - 1` to the under-arc of the crossing `1`
  (`Word.arc_step`). So for a knot, the arc graph with this edge is connected.
* With this edge, every vertex has an even number of edge ends (`Word.even_ends`): each arc has two
  ends. In such a graph no edge is a bridge (`eqvGen_of_even`), so the closing edge can be left out.

The condition is needed: for the word of the Whitehead link the arc equations have rank one (computed,
not proved here), and the Hessian has size two.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Finset

/-- **No bridge in an even graph.** If the edges `src j → tgt j` together with one more edge `a → b`
give every vertex an even number of ends, then `a` and `b` are joined without the extra edge. -/
theorem eqvGen_of_even {V E : Type*} [Fintype V] [DecidableEq V] [Fintype E] (src tgt : E → V)
    (a b : V) (heven : ∀ v, (∑ j, ((if src j = v then 1 else 0) + if tgt j = v then 1 else 0) +
      ((if a = v then 1 else 0) + if b = v then 1 else 0) : ZMod 2) = 0) :
    Relation.EqvGen (fun u v => ∃ j, src j = u ∧ tgt j = v) a b := by
  let S : Set V := {v | Relation.EqvGen (fun u v => ∃ j, src j = u ∧ tgt j = v) a v}
  let f : V → ZMod 2 := S.indicator fun _ => 1
  have hin : ∀ v, v ∈ S → f v = 1 := fun v hv => Set.indicator_of_mem hv _
  have hout : ∀ v, v ∉ S → f v = 0 := fun v hv => Set.indicator_of_notMem hv _
  have hedge : ∀ j, f (src j) = f (tgt j) := fun j => by
    have h1 : src j ∈ S ↔ tgt j ∈ S :=
      ⟨fun h => h.trans _ _ _ (.rel _ _ ⟨j, rfl, rfl⟩),
        fun h => h.trans _ _ _ (.symm _ _ (.rel _ _ ⟨j, rfl, rfl⟩))⟩
    by_cases h : src j ∈ S
    · rw [hin _ h, hin _ (h1.1 h)]
    · rw [hout _ h, hout _ fun h' => h (h1.2 h')]
  have hone : ∀ u : V, ∑ v, f v * (if u = v then 1 else 0) = f u := fun u => by simp
  have hsum : ∑ v, f v * (∑ j, ((if src j = v then 1 else 0) + if tgt j = v then 1 else 0) +
      ((if a = v then 1 else 0) + if b = v then 1 else 0)) = f a + f b := by
    simp only [mul_add, sum_add_distrib, mul_sum, hone]
    rw [sum_comm, sum_comm (f := fun v j => f v * if tgt j = v then 1 else 0)]
    simp only [hone, hedge]
    rw [CharTwo.add_self_eq_zero, zero_add]
  rw [sum_eq_zero fun v _ => by rw [heven v, mul_zero]] at hsum
  have ha : f a = 1 := hin _ (Relation.EqvGen.refl a)
  by_contra hb
  have hb : f b = 0 := hout _ hb
  rw [ha, hb, add_zero] at hsum
  exact absurd hsum (by decide)

/-- One step along a strand: to the other end of the segment, or straight through the crossing. -/
def Diagram.StrandStep {N : ℕ} (D : Diagram N) (x y : Fin N × Fin 4) : Prop :=
  y = D.opp x ∨ y = (x.1, x.2 + 2)

/-- **The diagram of a knot**: one strand runs through all half-edges. -/
def Diagram.IsKnot {N : ℕ} (D : Diagram N) : Prop :=
  ∀ x y, Relation.EqvGen D.StrandStep x y

/-- To be a knot it is enough that the walk along the strand from one half-edge meets every
segment. -/
theorem Diagram.isKnot_of_walk {N : ℕ} (D : Diagram N) (x : Fin N × Fin 4) (m : ℕ)
    (h : ∀ y, ∃ k < m, (fun z => ((D.opp z).1, (D.opp z).2 + 2))^[k] x = y ∨
      D.opp ((fun z => ((D.opp z).1, (D.opp z).2 + 2))^[k] x) = y) : D.IsKnot := by
  have hwalk : ∀ k, Relation.EqvGen D.StrandStep x
      ((fun z => ((D.opp z).1, (D.opp z).2 + 2))^[k] x) := fun k => by
    induction k with
    | zero => exact .refl _
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact (ih.trans _ _ _ (.rel _ _ (Or.inl rfl))).trans _ _ _ (.rel _ _ (Or.inr rfl))
  have hall : ∀ y, Relation.EqvGen D.StrandStep x y := fun y => by
    obtain ⟨k, -, hk | hk⟩ := h y
    · exact hk ▸ hwalk k
    · exact hk ▸ (hwalk k).trans _ _ _ (.rel _ _ (Or.inl rfl))
  exact fun y z => (hall y).symm.trans _ _ _ (hall z)

namespace Word

/-- A word with five crossings whose closure is a knot. -/
def fiveTwo : Word 4 := ⟨![false, false, false, true, true], rfl, ⟨3, rfl⟩⟩

theorem fiveTwo_mixed : fiveTwo.Mixed 1 3 := ⟨rfl, rfl, 3, by decide, by decide, by decide⟩

/-- The condition of being a knot is met by examples. -/
theorem fiveTwo_isKnot : fiveTwo.diagram.IsKnot :=
  Diagram.isKnot_of_walk _ (0, 1) 10 (by decide)

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

section Ends

variable (h : w.Mixed one p)
include h

/-- After the last turn, all letters are the letter of `p`. -/
theorem letter_after_turn {m : Fin (n + 1)} (d : w.turn p < m) (e : m ≤ p) :
    w.letter m = w.letter p := by
  rcases e.eq_or_lt with rfl | e
  · rfl
  rcases w.before_cases (!w.letter p) p with ⟨h1, -⟩ | ⟨-, -, -, h4⟩
  · exact absurd h1 h.turn_pos.ne'
  · have := h4 m d e
    revert this; cases w.letter m <;> cases w.letter p <;> decide

/-- The next crossing exists before `p`, except after the last turn. -/
theorem exists_next {v : Fin (n + 1)} (hv : v < p) (ht : v ≠ w.turn p) :
    ∃ j, w.Next v j ∧ j ≤ p := by
  have hne : (univ.filter fun m => v < m ∧ w.letter m = w.letter v).Nonempty ∧
      ∃ m, m ≤ p ∧ v < m ∧ w.letter m = w.letter v := by
    by_cases hl : w.letter p = w.letter v
    · exact ⟨⟨p, mem_filter.2 ⟨mem_univ _, hv, hl⟩⟩, p, le_rfl, hv, hl⟩
    · obtain ⟨a, b, -⟩ := h.turn_spec
      have hl' : w.letter (w.turn p) = w.letter v := by
        rw [b]; exact (Bool.eq_not.2 (Ne.symm hl)).symm
      have hlt : v < w.turn p := by
        refine lt_of_le_of_ne (not_lt.1 fun hc => hl ?_) ht
        exact (letter_after_turn h hc hv.le).symm
      exact ⟨⟨_, mem_filter.2 ⟨mem_univ _, hlt, hl'⟩⟩, _, a.le, hlt, hl'⟩
  obtain ⟨hne, m, h1, h2, h3⟩ := hne
  obtain ⟨-, a, c⟩ := mem_filter.1 (min'_mem _ hne)
  have hmin : ∀ m, v < m → w.letter m = w.letter v → min' _ hne ≤ m :=
    fun m d e => min'_le _ _ (mem_filter.2 ⟨mem_univ _, d, e⟩)
  exact ⟨_, ⟨a, c, hmin⟩, (hmin m h2 h3).trans h1⟩

omit h in
/-- The over-arc at the next crossing. -/
theorem overAt_next {v j : Fin (n + 1)} (h0 : 0 < v) (hj : w.Next v j) : w.overAt j = v :=
  w.before_eq h0 hj.1 hj.2.1.symm fun m a b c =>
    absurd (hj.2.2 m a (c.trans hj.2.1)) (not_le.2 b)

omit h in
theorem next_of_overAt {v j : Fin (n + 1)} (h0 : 0 < v) (hj : w.overAt j = v) : w.Next v j := by
  rcases w.before_cases (w.letter j) j with ⟨h1, -⟩ | ⟨-, h2, h3, h4⟩
  · exact absurd (h1.symm.trans hj) h0.ne
  · have e : w.before (w.letter j) j = v := hj
    rw [e] at h2 h3 h4
    exact ⟨h2, h3.symm, fun m a b => not_lt.1 fun hc => h4 m a hc (b.trans h3)⟩

/-- **Every arc has two ends**: counted over the crossings `1, …, p`, as under- and over-arc. -/
theorem arc_ends {v : Fin (n + 1)} (hv : v < p) :
    ((∑ j ∈ Icc one p, if w.overAt j = v then 1 else 0) +
      ∑ j ∈ Icc one p, if w.underAt p j = v then 1 else 0 : ℕ) = 2 := by
  have h01 := h.zero_lt_one
  have hp1 := h.one_lt
  obtain ⟨a, b, c⟩ := h.turn_spec
  have ht0 := h.turn_pos
  have single : ∀ (P : Fin (n + 1) → Prop) [DecidablePred P] (r : Fin (n + 1)), r ∈ Icc one p →
      (∀ j ∈ Icc one p, P j ↔ j = r) → (∑ j ∈ Icc one p, if P j then 1 else 0 : ℕ) = 1 :=
    fun P _ r hr hP => by
      rw [sum_congr rfl fun j hj => if_congr (hP j hj) rfl rfl, sum_ite_eq', if_pos hr]
  have pair : ∀ (P : Fin (n + 1) → Prop) [DecidablePred P] (r r' : Fin (n + 1)), r ∈ Icc one p →
      r' ∈ Icc one p → r ≠ r' → (∀ j ∈ Icc one p, P j ↔ j = r ∨ j = r') →
      (∑ j ∈ Icc one p, if P j then 1 else 0 : ℕ) = 2 := fun P _ r r' hr hr' hne hP => by
    have e : ∀ j ∈ Icc one p, (if P j then 1 else 0 : ℕ) =
        (if j = r then 1 else 0) + if j = r' then 1 else 0 := fun j hj => by
      rw [if_congr (hP j hj) rfl rfl]
      by_cases h1 : j = r
      · rw [if_pos (Or.inl h1), if_pos h1, if_neg fun h2 => hne (h1.symm.trans h2), add_zero]
      · by_cases h2 : j = r'
        · rw [if_pos (Or.inr h2), if_neg h1, if_pos h2, zero_add]
        · rw [if_neg (not_or.2 ⟨h1, h2⟩), if_neg h1, if_neg h2, add_zero]
    rw [sum_congr rfl e, sum_add_distrib, sum_ite_eq', sum_ite_eq', if_pos hr, if_pos hr']
  have none : ∀ (P : Fin (n + 1) → Prop) [DecidablePred P], (∀ j ∈ Icc one p, ¬ P j) →
      (∑ j ∈ Icc one p, if P j then 1 else 0 : ℕ) = 0 := fun P _ hP =>
    sum_eq_zero fun j hj => if_neg (hP j hj)
  have hun : ∀ j, w.underAt p j = v ↔ (j = p ∧ w.turn p = v) ∨ (j ≠ p ∧ j = v) := fun j => by
    unfold underAt; split_ifs with hj <;> simp [hj]
  rcases eq_or_ne v 0 with rfl | hv0
  · obtain ⟨t, ht, htp⟩ := h.exists_first
    rw [pair (fun j => w.overAt j = 0) one t (mem_Icc.2 ⟨le_rfl, hp1.le⟩)
      (mem_Icc.2 ⟨ht.1.le, htp⟩) ht.1.ne fun j hj => ?_,
      none (fun j => w.underAt p j = 0) fun j hj => ?_, add_zero]
    · refine (not_congr (hun j)).2 ?_
      rintro (⟨-, e⟩ | ⟨-, e⟩)
      · exact ht0.ne' e
      · exact absurd (e ▸ (mem_Icc.1 hj).1) (not_le.2 h01)
    · constructor
      · intro e
        rcases (mem_Icc.1 hj).1.eq_or_lt with e1 | e1
        · exact Or.inl e1.symm
        · obtain ⟨x, y⟩ := edges_first_outer' h e1 e
          exact Or.inr (le_antisymm (y t ht.1 ht.2.1) (ht.2.2 j e1 x))
      · rintro (rfl | rfl)
        · exact w.before_eq_zero fun m x y => by
            have := Fin.lt_def.1 x; have := Fin.lt_def.1 y
            have := h.one_val; rw [Fin.val_zero] at *; omega
        · exact w.before_eq_zero fun m x y e => by
            have hm : one ≤ m := Fin.le_def.2 (by
              have := Fin.lt_def.1 x; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
            rcases hm.eq_or_lt with rfl | hm
            · exact ht.2.1 e.symm
            · exact absurd (ht.2.2 m hm fun e' => ht.2.1 (e.symm.trans e')) (not_le.2 y)
  · have hv0 : 0 < v := Fin.pos_iff_ne_zero.2 hv0
    have hv1 : one ≤ v := Fin.le_def.2 (by
      have := Fin.lt_def.1 hv0; rw [Fin.val_zero] at this; rw [h.one_val]; exact this)
    by_cases ht : v = w.turn p
    · rw [none (fun j => w.overAt j = v) fun j hj e => ?_,
        pair (fun j => w.underAt p j = v) v p (mem_Icc.2 ⟨hv1, hv.le⟩)
          (mem_Icc.2 ⟨hp1.le, le_rfl⟩) hv.ne fun j _ => ?_, zero_add]
      · refine (hun _).trans ?_
        constructor
        · rintro (⟨e, -⟩ | ⟨-, e⟩)
          · exact Or.inr e
          · exact Or.inl e
        · rintro (e | e)
          · exact Or.inr ⟨fun e' => hv.ne (e.symm.trans e'), e⟩
          · exact Or.inl ⟨e, ht.symm⟩
      · have hn := next_of_overAt hv0 e
        have := letter_after_turn h (ht ▸ hn.1) (mem_Icc.1 hj).2
        rw [hn.2.1, ht, b] at this
        revert this; cases w.letter p <;> decide
    · obtain ⟨j, hj, hjp⟩ := exists_next h hv ht
      rw [single (fun j => w.overAt j = v) j (mem_Icc.2 ⟨hv1.trans hj.1.le, hjp⟩) fun i _ => ?_,
        single (fun j => w.underAt p j = v) v (mem_Icc.2 ⟨hv1, hv.le⟩) fun i _ => ?_]
      · refine (hun _).trans ?_
        constructor
        · rintro (⟨-, e⟩ | ⟨-, e⟩)
          · exact absurd e.symm ht
          · exact e
        · intro e; exact Or.inr ⟨fun e' => hv.ne (e.symm.trans e'), e⟩
      · constructor
        · intro e
          have hi := next_of_overAt hv0 e
          exact le_antisymm (hi.2.2 j hj.1 hj.2.1) (hj.2.2 i hi.1 hi.2.1)
        · rintro rfl; exact overAt_next hv0 hj

/-- The same count modulo two. -/
theorem even_arc {v : Fin (n + 1)} (hv : v < p) :
    ((∑ j ∈ Icc one p, if w.overAt j = v then 1 else 0) +
      ∑ j ∈ Icc one p, if w.underAt p j = v then 1 else 0 : ZMod 2) = 0 := by
  have := congrArg (Nat.cast (R := ZMod 2)) (arc_ends h hv)
  push_cast at this
  exact this.trans (by decide)

end Ends

section Walk

variable (h : w.Mixed one p)
include h

omit h in
/-- A crossing before `p` as an arc; the others are sent to `0`. -/
def toArc (h : w.Mixed one p) (v : Fin (n + 1)) : Arc p :=
  if hv : v < p then ⟨v, hv⟩ else ⟨0, h.zero_lt⟩

omit h in
theorem toArc_of_lt (h : w.Mixed one p) {v : Fin (n + 1)} (hv : v < p) : toArc h v = ⟨v, hv⟩ :=
  dif_pos hv

/-- The arc that the strand follows at a half-edge. -/
def strandArc (w : Word n) (one p : Fin (n + 1)) (i : Fin (n + 1)) (o : Bool) : Fin (n + 1) :=
  if i = 0 then (if o then one else 0)
  else if i = Fin.last n then (if o then w.turn p else w.overAt p)
  else if o then w.overAt i else w.underAt p i

/-- The arc graph with the closing segment. -/
def ArcStep (h : w.Mixed one p) (a b : Arc p) : Prop :=
  (∃ j, src h j = a ∧ tgt h j = b) ∨ (a = toArc h (w.overAt p) ∧ b = toArc h one)

/-- The two ends of a segment lie on joined arcs. -/
def Joined (h : w.Mixed one p) (x : Fin (n + 1) × Fin 4) : Prop :=
  Relation.EqvGen (ArcStep h)
    (toArc h (w.strandArc one p x.1 (decide (x.2.val % 2 = 1))))
    (toArc h (w.strandArc one p (w.diagram.opp x).1 (decide ((w.diagram.opp x).2.val % 2 = 1))))

theorem Joined.opp {x y : Fin (n + 1) × Fin 4} (hx : Joined h x) (hy : w.diagram.opp x = y) :
    Joined h y := by
  subst hy
  unfold Joined
  rw [w.diagram.opp_opp]
  exact hx.symm

theorem joined_of_eq {i j : Fin (n + 1)} {k l : Fin 4} (ho : w.diagram.opp (i, k) = (j, l))
    (he : w.strandArc one p i (decide (k.val % 2 = 1)) =
      w.strandArc one p j (decide (l.val % 2 = 1))) : Joined h (i, k) := by
  unfold Joined
  rw [ho]; simp only; rw [he]; exact .refl _

omit h in
theorem half_odd : ∀ b, decide ((half b false 1).val % 2 = 1) = true ∧
    decide ((half b true 1).val % 2 = 1) = false ∧
    decide ((half b false (outerCol b)).val % 2 = 1) = false ∧
    decide ((half b true (outerCol b)).val % 2 = 1) = true := by decide

omit h in
theorem strandArc_zero (o : Bool) : w.strandArc one p 0 o = if o then one else 0 := if_pos rfl

omit h in
theorem strandArc_last (h0 : (0 : Fin (n + 1)) ≠ Fin.last n) (o : Bool) :
    w.strandArc one p (Fin.last n) o = if o then w.turn p else w.overAt p :=
  (if_neg h0.symm).trans (if_pos rfl)

omit h in
theorem strandArc_of {i : Fin (n + 1)} (h0 : i ≠ 0) (hn : i ≠ Fin.last n) (o : Bool) :
    w.strandArc one p i o = if o then w.overAt i else w.underAt p i :=
  (if_neg h0).trans (if_neg hn)

theorem last_facts : (0 : Fin (n + 1)) ≠ Fin.last n ∧ p < Fin.last n ∧
    ∀ i : Fin (n + 1), i ≠ Fin.last n → i ≤ p := by
  have h1 := h.one_val
  have h2 := h.p_val
  have h3 := Fin.lt_def.1 h.one_lt
  refine ⟨fun e => ?_, Fin.lt_def.2 (by rw [Fin.val_last]; omega), fun i hi => ?_⟩
  · have := congrArg Fin.val e; rw [Fin.val_zero, Fin.val_last] at this; omega
  · have : i.val ≠ n := fun e => hi (Fin.ext (by rw [Fin.val_last]; exact e))
    exact Fin.le_def.2 (by have := i.isLt; omega)

/-- **The segments of the middle column.** -/
theorem joined_middle {i : Fin (n + 1)} (hi : i ≠ Fin.last n) :
    Joined h (i, half (w.letter i) false 1) := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  have h1 := h.one_val
  have h2 := h.p_val
  have hip := hle i hi
  have hij : i.val + 1 = (su i).val := by
    have := Fin.le_def.1 hip; simp only [su]; omega
  have ho := w.opp_middle hij
  have o1 := (half_odd (w.letter i)).1
  have o2 := (half_odd (w.letter (su i))).2.1
  rcases eq_or_ne i 0 with rfl | hi0
  · refine joined_of_eq h ho ?_
    have e : su (0 : Fin (n + 1)) = one := Fin.ext (by rw [← hij, h1, Fin.val_zero])
    have e1 : one ≠ Fin.last n := (h.one_lt.trans hp).ne
    rw [o1, o2, e, strandArc_zero, strandArc_of h.zero_lt_one.ne' e1]
    simp [underAt, h.one_lt.ne]
  · rcases hip.eq_or_lt with rfl | hip
    · refine joined_of_eq h ho ?_
      have e : su i = Fin.last n := Fin.ext (by rw [← hij, h2, Fin.val_last])
      rw [o1, o2, e, strandArc_of hi0 hi, strandArc_last h0]
      simp
    · have hs : i ∈ Ico one p := mem_Ico.2 ⟨Fin.le_def.2 (by
        have := Fin.lt_def.1 (Fin.pos_iff_ne_zero.2 hi0)
        rw [Fin.val_zero] at this; omega), hip⟩
      have hsl : su i ≠ Fin.last n := fun e => by
        have := congrArg Fin.val e; rw [Fin.val_last] at this
        have := Fin.lt_def.1 hip; omega
      have hs0 : su i ≠ 0 := fun e => by
        have := congrArg Fin.val e; rw [Fin.val_zero] at this; omega
      refine .rel _ _ (Or.inl ⟨⟨i, hs⟩, ?_, ?_⟩)
      · rw [o1, strandArc_of hi0 hi]
        exact (toArc_of_lt h (src h ⟨i, hs⟩).2).symm
      · rw [ho, o2, strandArc_of hs0 hsl]
        exact (toArc_of_lt h (tgt h ⟨i, hs⟩).2).symm

/-- Both letters occur between the first and the last crossing. -/
theorem exists_letter (b : Bool) : ∃ m, one ≤ m ∧ m ≤ p ∧ w.letter m = b := by
  obtain ⟨m, a, c, e⟩ := h.exists_ne
  by_cases hb : w.letter one = b
  · exact ⟨one, le_rfl, h.one_lt.le, hb⟩
  · refine ⟨m, a.le, c, ?_⟩
    revert e hb; cases w.letter m <;> cases w.letter one <;> cases b <;> decide

omit h in
/-- A crossing after which its letter does not come back before `n` is the last turn or `p`. -/
theorem underAt_last {i : Fin (n + 1)} (h0 : 0 < i) (hi : i ≤ p)
    (hlast : ∀ m, i < m → m ≤ p → w.letter m ≠ w.letter i) : w.underAt p i = w.turn p := by
  unfold underAt
  split_ifs with hip
  · rfl
  · have hip := lt_of_le_of_ne hi hip
    have hl := hlast p hip le_rfl
    refine (w.before_eq h0 hip ?_ fun m a b e => hlast m a b.le ?_).symm
    · exact Bool.eq_not.2 (Ne.symm hl)
    · rw [e]; exact (Bool.eq_not.2 (Ne.symm hl)).symm

/-- **The segments of the outer columns.** -/
theorem joined_outer {i j : Fin (n + 1)} (hij : w.Next i j) :
    Joined h (i, half (w.letter i) false (outerCol (w.letter i))) := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  have o1 := (half_odd (w.letter i)).2.2.1
  have o2 := (half_odd (w.letter i)).2.2.2
  refine joined_of_eq h (w.opp_outer hij) ?_
  have hil : i ≠ Fin.last n := (hij.1.trans_le (Fin.le_last _)).ne
  have hj0 : j ≠ 0 := ((Fin.zero_le _).trans_lt hij.1).ne'
  rw [o1, o2]
  rcases eq_or_ne i 0 with rfl | hi0
  · obtain ⟨m, a, b, c⟩ := exists_letter h (w.letter 0)
    have hjl : j ≠ Fin.last n := ((hij.2.2 m (h.zero_lt_one.trans_le a) c).trans_lt
      (b.trans_lt hp)).ne
    rw [strandArc_zero, strandArc_of hj0 hjl]
    have : w.overAt j = 0 := w.before_eq_zero fun m a b e =>
      absurd (hij.2.2 m a (e.trans hij.2.1)) (not_le.2 b)
    simp [this]
  · have hi0' := Fin.pos_iff_ne_zero.2 hi0
    rw [strandArc_of hi0 hil]
    by_cases hjl : j = Fin.last n
    · subst hjl
      rw [strandArc_last h0]
      exact underAt_last hi0' (hle i hil) fun m a b e =>
        absurd (hij.2.2 m a e) (not_le.2 (b.trans_lt hp))
    · rw [strandArc_of hj0 hjl]
      have : i ≠ p := (hij.1.trans_le (hle j hjl)).ne
      simp [underAt, this, overAt_next hi0' hij]

/-- **The cap.** -/
theorem joined_cap : Joined h (0, 0) := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  have hne : (univ.filter fun m => w.letter m = true).Nonempty := by
    obtain ⟨m, hm⟩ := w.both; exact ⟨m, mem_filter.2 ⟨mem_univ _, hm⟩⟩
  obtain ⟨-, a⟩ := mem_filter.1 (min'_mem _ hne)
  have hmin : ∀ m, w.letter m = true → min' _ hne ≤ m :=
    fun m d => min'_le _ m (mem_filter.2 ⟨mem_univ m, d⟩)
  generalize (univ.filter fun m => w.letter m = true).min' hne = t at *
  refine joined_of_eq h (w.opp_cap a hmin) ?_
  have ht0 : t ≠ 0 := fun e => by rw [e, w.first] at a; exact Bool.false_ne_true a
  obtain ⟨m, -, b, c⟩ := exists_letter h true
  have htl : t ≠ Fin.last n := ((hmin m c).trans_lt (b.trans_lt hp)).ne
  have : w.overAt t = 0 := w.before_eq_zero fun m _ b e =>
    absurd (hmin m (e.trans a)) (not_le.2 b)
  simp [strandArc, ht0, htl, this]

/-- **The cup.** -/
theorem joined_cup : ∃ t, w.letter t = (!w.letter (Fin.last n)) ∧
    (∀ m, w.letter m = (!w.letter (Fin.last n)) → m ≤ t) ∧ Joined h (Fin.last n, 3) ∧
      w.diagram.opp (Fin.last n, 3) =
        (t, half (w.letter t) false (outerCol (w.letter t))) := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  obtain ⟨m, a, b, c⟩ := exists_letter h (!w.letter (Fin.last n))
  have hne : (univ.filter fun m => w.letter m = !w.letter (Fin.last n)).Nonempty :=
    ⟨m, mem_filter.2 ⟨mem_univ _, c⟩⟩
  obtain ⟨-, d⟩ := mem_filter.1 (max'_mem _ hne)
  have hmax : ∀ m, w.letter m = (!w.letter (Fin.last n)) → m ≤ max' _ hne :=
    fun m d => le_max' _ m (mem_filter.2 ⟨mem_univ m, d⟩)
  generalize (univ.filter fun m => w.letter m = !w.letter (Fin.last n)).max' hne = t at *
  have ho := w.opp_cup d hmax
  refine ⟨t, d, hmax, joined_of_eq h ho ?_, ho⟩
  have ht0 : 0 < t := (h.zero_lt_one.trans_le a).trans_le (hmax m c)
  have htl : t ≠ Fin.last n := fun e => by
    rw [e] at d; revert d; cases w.letter (Fin.last n) <;> decide
  have o1 := (half_odd (w.letter t)).2.2.1
  have hu : w.underAt p t = w.turn p := underAt_last ht0 (hle t htl) fun m a _ e =>
    absurd (hmax m (e.trans d)) (not_le.2 a)
  rw [o1, strandArc_last h0, strandArc_of ht0.ne' htl]
  simp [hu]

/-- **The closing segment.** -/
theorem joined_cut : Joined h cut := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  have hfree : w.free = outerCol (w.letter (Fin.last n)) := rfl
  have o1 := (half_odd (w.letter (Fin.last n))).2.2.1
  refine .symm _ _ (.rel _ _ (Or.inr ⟨?_, ?_⟩))
  · rw [w.opp_cut, hfree, o1, strandArc_last h0]
    simp
  · simp [strandArc, cut]

/-- **Going along a segment, one stays on joined arcs.** -/
theorem arc_step (x : Fin (n + 1) × Fin 4) : Joined h x := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  have hbo : ∀ i, Joined h (i, half (w.letter i) false (outerCol (w.letter i))) := fun i => by
    by_cases hne : (univ.filter fun m => i < m ∧ w.letter m = w.letter i).Nonempty
    · obtain ⟨-, a, c⟩ := mem_filter.1 (min'_mem _ hne)
      exact joined_outer h ⟨a, c, fun m d e => min'_le _ _ (mem_filter.2 ⟨mem_univ _, d, e⟩)⟩
    · have hno : ∀ m, i < m → w.letter m ≠ w.letter i := fun m a e =>
        hne ⟨m, mem_filter.2 ⟨mem_univ _, a, e⟩⟩
      by_cases hil : i = Fin.last n
      · subst hil
        exact (joined_cut h).opp h (w.opp_cut)
      · obtain ⟨t, a, b, c, d⟩ := joined_cup h
        have hl := hno _ (lt_of_le_of_ne (Fin.le_last _) hil)
        have hl' : w.letter i = !w.letter (Fin.last n) := Bool.eq_not.2 (Ne.symm hl)
        have hit : i = t := by
          refine le_antisymm (b i hl') (not_lt.1 fun hc => hno t hc (a.trans hl'.symm))
        rw [hit]
        exact c.opp h d
  have hbm : ∀ i, Joined h (i, half (w.letter i) false 1) := fun i => by
    by_cases hil : i = Fin.last n
    · subst hil
      obtain ⟨t, -, -, c, -⟩ := joined_cup h
      rwa [show half (w.letter (Fin.last n)) false 1 = 3 by
        cases w.letter (Fin.last n) <;> rfl]
    · exact joined_middle h hil
  have htm : ∀ i, Joined h (i, half (w.letter i) true 1) := fun i => by
    rcases eq_or_ne i 0 with rfl | hi0
    · rw [w.first]; exact joined_cap h
    · have : 0 < i.val := by
        have := Fin.lt_def.1 (Fin.pos_iff_ne_zero.2 hi0); rwa [Fin.val_zero] at this
      exact (hbm (pr i)).opp h (w.opp_middle (by change i.val - 1 + 1 = _; omega))
  have hto : ∀ i, Joined h (i, half (w.letter i) true (outerCol (w.letter i))) := fun i => by
    by_cases hne : (univ.filter fun m => m < i ∧ w.letter m = w.letter i).Nonempty
    · obtain ⟨-, a, c⟩ := mem_filter.1 (max'_mem _ hne)
      have hn : w.Next (max' _ hne) i := ⟨a, c.symm, fun m d e => not_lt.1 fun hc =>
        absurd (le_max' _ _ (mem_filter.2 ⟨mem_univ _, hc, e.trans c⟩)) (not_le.2 d)⟩
      have := (hbo _).opp h (w.opp_outer hn)
      rwa [c] at this
    · have hno : ∀ m, m < i → w.letter m ≠ w.letter i := fun m a e =>
        hne ⟨m, mem_filter.2 ⟨mem_univ _, a, e⟩⟩
      cases hl : w.letter i with
      | true =>
        refine (joined_cap h).opp h (w.opp_cap hl fun m hm => not_lt.1 fun hc =>
          hno m hc (hm.trans hl.symm))
      | false =>
        have : i = 0 := by
          by_contra hi0
          exact hno 0 (Fin.pos_iff_ne_zero.2 hi0) (w.first.trans hl.symm)
        subst this
        exact joined_cut h
  obtain ⟨i, k⟩ := x
  have key : ∀ b k, k = half b false (outerCol b) ∨ k = half b false 1 ∨ k = half b true 1 ∨
      k = half b true (outerCol b) := by decide
  rcases key (w.letter i) k with e | e | e | e <;> rw [e]
  · exact hbo i
  · exact hbm i
  · exact htm i
  · exact hto i

/-- **For a knot, the arc graph is connected.** -/
theorem arc_connected (hk : w.diagram.IsKnot) (r a : Arc p) :
    Relation.EqvGen (fun a b => ∃ j, src h j = a ∧ tgt h j = b) r a := by
  obtain ⟨h0, hp, hle⟩ := last_facts h
  -- the closing segment is not a bridge
  have hclose : Relation.EqvGen (fun a b => ∃ j, src h j = a ∧ tgt h j = b)
      (toArc h (w.overAt p)) (toArc h one) := by
    have hop : w.overAt p < p := before_lt _ h.zero_lt
    refine eqvGen_of_even _ _ _ _ fun v => ?_
    have e := even_arc h v.2
    have e1 : ∑ j ∈ Icc one p, (if w.overAt j = v.1 then 1 else 0 : ZMod 2) =
        (∑ j : Seg one p, if src h j = v then 1 else 0) +
          if toArc h (w.overAt p) = v then 1 else 0 := by
      rw [toArc_of_lt h hop, ← Ico_insert_right h.one_lt.le, sum_insert right_notMem_Ico,
        ← sum_coe_sort (Ico one p), add_comm]
      simp only [src, Subtype.ext_iff]
    have e2 : ∑ j ∈ Icc one p, (if w.underAt p j = v.1 then 1 else 0 : ZMod 2) =
        (∑ j : Seg one p, if tgt h j = v then 1 else 0) +
          if toArc h one = v then 1 else 0 := by
      have hio : Icc one p = insert one ((Ico one p).image su) := by
        ext j
        simp only [mem_Icc, mem_insert, mem_image, mem_Ico]
        have h1 := h.one_val
        have h2 := h.p_val
        have h3 := Fin.lt_def.1 h.one_lt
        constructor
        · rintro ⟨a, b⟩
          rcases a.eq_or_lt with a | a
          · exact Or.inl a.symm
          · have a' := Fin.lt_def.1 a; have b' := Fin.le_def.1 b
            refine Or.inr ⟨pr j, ⟨Fin.le_def.2 ?_, Fin.lt_def.2 ?_⟩, su_of ?_⟩ <;>
              simp only [pr] <;> omega
        · rintro (rfl | ⟨i, ⟨a, b⟩, rfl⟩)
          · exact ⟨le_rfl, h.one_lt.le⟩
          · have a' := Fin.le_def.1 a; have b' := Fin.lt_def.1 b
            refine ⟨Fin.le_def.2 ?_, Fin.le_def.2 ?_⟩ <;> simp only [su] <;> omega
      have hsv : ∀ i ∈ Ico one p, (su i).val = i.val + 1 := fun i hi => by
        have := Fin.lt_def.1 (mem_Ico.1 hi).2; have := h.p_val; simp only [su]; omega
      rw [hio, sum_insert, sum_image, ← sum_coe_sort (Ico one p), add_comm,
        toArc_of_lt h h.one_lt]
      · simp only [tgt, Subtype.ext_iff, underAt, if_neg h.one_lt.ne]
      · intro i hi j hj e
        have := congrArg Fin.val e
        rw [hsv i hi, hsv j hj] at this
        exact Fin.ext (by omega)
      · intro hc
        obtain ⟨i, hi, e⟩ := mem_image.1 hc
        have := congrArg Fin.val e
        rw [hsv i hi] at this
        have := Fin.le_def.1 (mem_Ico.1 hi).1; omega
    rw [e1, e2] at e
    rw [sum_add_distrib]
    refine Eq.trans ?_ e
    abel
  have hstep : ∀ a b, Relation.EqvGen (ArcStep h) a b →
      Relation.EqvGen (fun a b => ∃ j, src h j = a ∧ tgt h j = b) a b := fun a b hab => by
    induction hab with
    | rel a b hr =>
      rcases hr with hr | ⟨rfl, rfl⟩
      · exact .rel _ _ hr
      · exact hclose
    | refl => exact .refl _
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans _ _ _ ih2
  have hwalk : ∀ x y, Relation.EqvGen w.diagram.StrandStep x y → Relation.EqvGen (ArcStep h)
      (toArc h (w.strandArc one p x.1 (decide (x.2.val % 2 = 1))))
      (toArc h (w.strandArc one p y.1 (decide (y.2.val % 2 = 1)))) := fun x y hxy => by
    induction hxy with
    | rel x y hr =>
      rcases hr with rfl | rfl
      · exact arc_step h x
      · have : ∀ k : Fin 4, decide ((k + 2).val % 2 = 1) = decide (k.val % 2 = 1) := by decide
        rw [this]; exact .refl _
    | refl => exact .refl _
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans _ _ _ ih2
  have hlab : ∀ a : Arc p, toArc h (w.strandArc one p a.1 false) = a := fun a => by
    have hal : a.1 ≠ Fin.last n := (a.2.trans hp).ne
    have : w.strandArc one p a.1 false = a.1 := by
      rcases eq_or_ne a.1 0 with e | e
      · rw [e, strandArc_zero]; rfl
      · rw [strandArc_of e hal]; simp [underAt, a.2.ne]
    rw [this, toArc_of_lt h a.2]
  have := hstep _ _ (hwalk (r.1, 0) (a.1, 0) (hk _ _))
  have e : decide ((0 : Fin 4).val % 2 = 1) = false := by decide
  simp only [e] at this
  rwa [hlab, hlab] at this

end Walk

end Word

end QOU.Core.OctahedralGluing
