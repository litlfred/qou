import QOU.Core.TwoBridgeCorners
import QOU.Core.CrushedPaths

/-!
# QOU.Core.TwoBridgeSegments — the segments of a 2-bridge diagram, and its removed corners

The input for reading off the face pairings of the collapsed 2-bridge triangulation.

* Every segment of the diagram of a word, by the crossings at its ends: down the middle column
  from a crossing to the next one (`Word.opp_middle`), down an outer column to the next crossing
  with the same letter (`Word.opp_outer`), the cap (`Word.opp_cap`), the cup (`Word.opp_cup`) and
  the closing segment (`Word.opp_cut`).
* A crushed edge of each removed corner through which a face pairing passes: the equatorial edge of
  an outer corner (`Word.crushed_outer`), and an edge on the over-arc or the under-arc of the closing
  segment at the crossings `0`, `1`, `n - 1`, `n` (`Word.crushed_over`, `Word.crushed_under`).

Finite combinatorics; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

namespace Word

variable {n : ℕ} (w : Word n)

/-- The outer column of a crossing. -/
def outerCol (b : Bool) : Fin 3 := if b then 2 else 0

/-- The segment below `i` on the column `p` leads to `j`, the next crossing on that column. -/
theorem opp_column {i j : Fin (n + 1)} {p : Fin 3} (hi : i ∈ w.column p) (hj : j ∈ w.column p)
    (hij : i < j) (hno : ∀ m ∈ w.column p, i < m → j ≤ m) :
    w.diagram.opp (i, half (w.letter i) false p) = (j, half (w.letter j) true p) := by
  have hpl : w.place (i, half (w.letter i) false p) = (i, false, p) :=
    w.place_toHalf (i, false, p) hi
  have hmem : j ∈ w.below p i := Finset.mem_filter.2 ⟨hj, hij⟩
  have hne : (w.below p i).Nonempty := ⟨_, hmem⟩
  have hmin : (w.below p i).min' hne = j :=
    le_antisymm (Finset.min'_le _ _ hmem) (Finset.le_min' _ _ _ fun m hm =>
      hno m (Finset.mem_filter.1 hm).1 (Finset.mem_filter.1 hm).2)
  have hs : w.step (i, false, p) = (j, true, p) := by
    rw [step, if_neg Bool.false_ne_true]
    exact (dif_pos hne).trans (by rw [hmin])
  change w.toHalf (w.step (w.place _)) = _
  rw [hpl, hs]; rfl

theorem mem_middle (i : Fin (n + 1)) : i ∈ w.column 1 :=
  w.mem_column.2 (by cases w.letter i <;> rfl)

theorem mem_outer (i : Fin (n + 1)) : i ∈ w.column (outerCol (w.letter i)) :=
  w.mem_column.2 (by cases w.letter i <;> rfl)

theorem mem_outerCol {i : Fin (n + 1)} {b : Bool} :
    i ∈ w.column (outerCol b) ↔ w.letter i = b := by
  rw [mem_column]; cases b <;> cases w.letter i <;> decide

/-- **The middle column** joins each crossing to the next one. -/
theorem opp_middle {i j : Fin (n + 1)} (h : i.val + 1 = j.val) :
    w.diagram.opp (i, half (w.letter i) false 1) = (j, half (w.letter j) true 1) :=
  w.opp_column (w.mem_middle i) (w.mem_middle j) (Fin.lt_def.2 (by omega))
    fun m _ hm => Fin.le_def.2 (by have := Fin.lt_def.1 hm; omega)

/-- `j` is the next crossing after `i` with the same letter. -/
def Next (i j : Fin (n + 1)) : Prop :=
  i < j ∧ w.letter j = w.letter i ∧ ∀ m, i < m → w.letter m = w.letter i → j ≤ m

/-- **The outer columns** join each crossing to the next one with the same letter. -/
theorem opp_outer {i j : Fin (n + 1)} (h : w.Next i j) :
    w.diagram.opp (i, half (w.letter i) false (outerCol (w.letter i))) =
      (j, half (w.letter i) true (outerCol (w.letter i))) := by
  obtain ⟨h1, h2, h3⟩ := h
  have := w.opp_column (w.mem_outer i) (w.mem_outerCol.2 h2) h1
    fun m hm hi => h3 m hi (w.mem_outerCol.1 hm)
  rwa [h2] at this

/-- **The cap** joins the first crossing to the first one on the columns `1, 2`. -/
theorem opp_cap {t : Fin (n + 1)} (ht : w.letter t = true)
    (hmin : ∀ m, w.letter m = true → t ≤ m) : w.diagram.opp (0, 0) = (t, 1) := by
  have hpl : w.place (0, 0) = (w.top 1, true, 1) := by
    rw [w.top_eq_zero (p := 1) rfl]; simp only [place, w.first]; rfl
  have htop : w.top 2 = t :=
    le_antisymm (Finset.min'_le _ _ (w.mem_column.2 (by rw [ht]; rfl)))
      (hmin _ (w.letter_of_two (w.top_mem 2)))
  have hs : w.step (w.top 1, true, 1) = (t, true, 2) := by
    rw [step_top, fromTop, if_neg (by decide)]
    exact Prod.ext htop rfl
  change w.toHalf (w.step (w.place _)) = _
  rw [hpl, hs, toHalf, ht]; rfl

/-- **The cup** joins the last crossing to the last one with the other letter. -/
theorem opp_cup {t : Fin (n + 1)} (ht : w.letter t = !w.letter (Fin.last n))
    (hmax : ∀ m, w.letter m = !w.letter (Fin.last n) → m ≤ t) :
    w.diagram.opp (Fin.last n, 3) =
      (t, half (w.letter t) false (outerCol (w.letter t))) := by
  have hb1 : w.bot 1 = Fin.last n :=
    w.bot_eq_last (by cases w.letter (Fin.last n) <;> rfl)
  have hpl : w.place (Fin.last n, 3) = (w.bot 1, false, 1) := by
    rw [hb1, place]
    cases w.letter (Fin.last n) <;> rfl
  have hbot : w.bot (outerCol (w.letter t)) = t :=
    le_antisymm (hmax _ ((w.mem_outerCol.1 (w.bot_mem _)).trans ht))
      (Finset.le_max' _ _ (w.mem_outer t))
  have hs : w.step (w.bot 1, false, 1) = (t, false, outerCol (w.letter t)) := by
    rw [step_bot, fromBot]
    cases hL : w.letter (Fin.last n) with
    | true =>
      rw [hL] at ht
      have hfr : w.free = 2 := by rw [free, hL]; rfl
      rw [ht] at hbot ⊢
      rw [hfr, if_neg (by decide)]
      exact Prod.ext hbot rfl
    | false =>
      rw [hL] at ht
      have hfr : w.free = 0 := by rw [free, hL]; rfl
      rw [ht] at hbot ⊢
      rw [hfr, if_neg (by decide)]
      exact Prod.ext hbot rfl
  change w.toHalf (w.step (w.place _)) = _
  rw [hpl, hs]; rfl

/-! ## Crushed edges -/

/-- **An outer corner** has its equatorial edge crushed. -/
theorem crushed_outer {i : Fin (n + 1)} (h0 : i ≠ 0) (hn : i ≠ Fin.last n) :
    w.diagram.CrushedEdge cut (i, outerCorner (w.letter i)) 2 3 :=
  Or.inr (Or.inr ⟨Or.inl ⟨rfl, rfl⟩, (w.crushedRegion_iff h0 hn _).2 rfl⟩)

/-- The edges on the over-arc of the closing segment: at the first crossing those from the top
vertex `1` to an equatorial vertex on the under-strand, and at the end of an under-strand that
leads to the first crossing those from the bottom vertex `0`. -/
theorem crushed_over {i : Fin (n + 1)} {k v : Fin 4} (hv : v = 2 ∨ v = 3)
    (he : (equator k v).val % 2 = 0) :
    (i = 0 → w.diagram.CrushedEdge cut (i, k) 1 v) ∧
      ((w.diagram.opp (i, equator k v)).1 = 0 → w.diagram.CrushedEdge cut (i, k) 0 v) := by
  have hA := w.diagram_alternating
  have hodd : ¬ (equator k v).val % 2 = 1 := by omega
  constructor
  · rintro rfl
    refine Or.inl ⟨Or.inr rfl, hv, fun _ => ?_, fun h => absurd h hodd⟩
    rw [Diagram.sameOver_iff hA, arcEnd, arcIdx, if_pos he, if_pos rfl]
    rfl
  · intro h
    refine Or.inl ⟨Or.inl rfl, hv, fun _ => ?_, fun h => absurd h hodd⟩
    rw [Diagram.sameOver_iff hA, arcEnd, arcIdx, if_pos he, if_neg (by decide), overAt,
      if_neg hodd, h]
    rfl

/-- The same for the under-arc of the closing segment and the last crossing. -/
theorem crushed_under {i : Fin (n + 1)} {k v : Fin 4} (hv : v = 2 ∨ v = 3)
    (he : (equator k v).val % 2 = 1) :
    (i = Fin.last n → w.diagram.CrushedEdge cut (i, k) 0 v) ∧
      ((w.diagram.opp (i, equator k v)).1 = Fin.last n →
        w.diagram.CrushedEdge cut (i, k) 1 v) := by
  have hA := w.diagram_alternating
  have hs : w.diagram.underAt cut = Fin.last n := by
    change (w.diagram.opp cut).1 = _
    rw [opp_cut]
  have heven : ¬ (equator k v).val % 2 = 0 := by omega
  constructor
  · rintro rfl
    refine Or.inl ⟨Or.inl rfl, hv, fun h => absurd h heven, fun _ => ?_⟩
    rw [Diagram.sameUnder_iff hA, hs, arcEnd, arcIdx, if_neg heven, if_pos rfl]
    rfl
  · intro h
    refine Or.inl ⟨Or.inr rfl, hv, fun h => absurd h heven, fun _ => ?_⟩
    rw [Diagram.sameUnder_iff hA, hs, arcEnd, arcIdx, if_neg heven, if_neg (by decide), underAt,
      if_neg heven, h]

end Word

end QOU.Core.OctahedralGluing
