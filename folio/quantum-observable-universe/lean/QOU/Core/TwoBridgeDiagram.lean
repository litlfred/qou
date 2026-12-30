import QOU.Core.OctahedralReduced
import Mathlib.Data.Finset.Max

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# QOU.Core.TwoBridgeDiagram — the alternating diagrams of 2-bridge links, and their collapse

Garoufalidis–Yoon (arXiv 2411.03801, Figure 11) draw a 2-bridge knot on three vertical strands,
the columns `0, 1, 2`: twist regions on the columns `0, 1` and on the columns `1, 2` alternate
down the page. Listing the crossings from top to bottom gives a word in two letters, `false` for
a crossing of the columns `0, 1` and `true` for one of the columns `1, 2` (`Word`), beginning
with `false` and using both letters. A cap joins the tops of the columns `1` and `2`. The bottom
of the outer column of the last crossing (`Word.free`) stays open, and a cup joins the bottoms of
the other two columns. The segment that joins the open bottom to the top of column `0` closes the
diagram; cutting it gives the open diagram of the paper.

* `Word.diagram`: the closed diagram by its half-edges. The over-strand falls from left to
  right in the columns `0, 1` and from right to left in the columns `1, 2`.
* `Word.diagram_alternating`: it is alternating.
* `Word.reducedAt`: with at least three crossings it is reduced at the closing segment.
* `Word.collapsible`: so the octahedral decomposition can be collapsed there, and
  `Word.collapse_wellFormed`: the result is a well-formed gluing of ideal tetrahedra.

A word whose crossings are all on the columns `0, 1` gives a torus link `T(2, N)`; it is left out,
as these are not hyperbolic. Finite combinatorics; no ring and no field.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing

/-- **The crossings of a 2-bridge diagram**, from top to bottom: `false` on the columns `0, 1`,
`true` on the columns `1, 2`. -/
structure Word (n : ℕ) where
  /-- The letters. -/
  letter : Fin (n + 1) → Bool
  first : letter 0 = false
  both : ∃ i, letter i = true

namespace Word

/-- The columns that a crossing meets. -/
def meets (b : Bool) (p : Fin 3) : Bool := p == 1 || (if b then p == 2 else p == 0)

/-- The half-edge at the top (`t = true`) or bottom of the column `p`. -/
def half (b t : Bool) (p : Fin 3) : Fin 4 :=
  if b then (if t then (if p = 1 then 2 else 1) else (if p = 1 then 3 else 0))
  else (if t then (if p = 1 then 0 else 1) else (if p = 1 then 3 else 2))

/-- The column of a half-edge. -/
def col (b : Bool) (k : Fin 4) : Fin 3 := if b then ![2, 2, 1, 1] k else ![1, 0, 0, 1] k

/-- Whether a half-edge is at the top of its crossing. -/
def isTop (b : Bool) (k : Fin 4) : Bool :=
  if b then ![false, true, true, false] k else ![true, true, false, false] k

theorem half_col : ∀ b k, half b (isTop b k) (col b k) = k := by decide
theorem meets_col : ∀ b k, meets b (col b k) = true := by decide
theorem col_half : ∀ b t p, meets b p = true → col b (half b t p) = p := by decide
theorem isTop_half : ∀ b t p, meets b p = true → isTop b (half b t p) = t := by decide

variable {n : ℕ} (w : Word n)

/-- The crossings on the column `p`. -/
def column (p : Fin 3) : Finset (Fin (n + 1)) :=
  Finset.univ.filter fun i => meets (w.letter i) p = true

theorem mem_column {p : Fin 3} {i : Fin (n + 1)} :
    i ∈ w.column p ↔ meets (w.letter i) p = true := by simp [column]

theorem column_nonempty (p : Fin 3) : (w.column p).Nonempty := by
  obtain ⟨i, hi⟩ := w.both
  have key : ∀ p : Fin 3, meets false p = true ∨ meets true p = true := by decide
  rcases key p with h | h
  · exact ⟨0, w.mem_column.2 (by rw [w.first]; exact h)⟩
  · exact ⟨i, w.mem_column.2 (by rw [hi]; exact h)⟩

/-- The highest crossing on a column. -/
def top (p : Fin 3) : Fin (n + 1) := (w.column p).min' (w.column_nonempty p)

/-- The lowest crossing on a column. -/
def bot (p : Fin 3) : Fin (n + 1) := (w.column p).max' (w.column_nonempty p)

/-- The crossings on the column `p` above `i`. -/
def above (p : Fin 3) (i : Fin (n + 1)) : Finset (Fin (n + 1)) :=
  (w.column p).filter fun j => j < i

/-- The crossings on the column `p` below `i`. -/
def below (p : Fin 3) (i : Fin (n + 1)) : Finset (Fin (n + 1)) :=
  (w.column p).filter fun j => i < j

/-- The column whose bottom is open: the outer column of the last crossing. -/
def free : Fin 3 := if w.letter (Fin.last n) then 2 else 0

/-- The other column of the cup, when the bottom of `q` is open. -/
def cupMate (q p : Fin 3) : Fin 3 := if q = 0 then ![0, 2, 1] p else ![1, 0, 2] p

/-- Where one arrives from the top of a column. -/
def fromTop (p : Fin 3) : Fin (n + 1) × Bool × Fin 3 :=
  if p = 0 then (w.bot w.free, false, w.free)
  else (w.top (![0, 2, 1] p), true, ![0, 2, 1] p)

/-- Where one arrives from the bottom of a column. -/
def fromBot (p : Fin 3) : Fin (n + 1) × Bool × Fin 3 :=
  if p = w.free then (w.top 0, true, 0) else (w.bot (cupMate w.free p), false, cupMate w.free p)

/-- The other end of the segment at the top or bottom of the crossing `i` in the column `p`. -/
def step (x : Fin (n + 1) × Bool × Fin 3) : Fin (n + 1) × Bool × Fin 3 :=
  if x.2.1 then
    if h : (w.above x.2.2 x.1).Nonempty then ((w.above x.2.2 x.1).max' h, false, x.2.2)
    else w.fromTop x.2.2
  else
    if h : (w.below x.2.2 x.1).Nonempty then ((w.below x.2.2 x.1).min' h, true, x.2.2)
    else w.fromBot x.2.2

theorem free_cases : w.free = 0 ∨ w.free = 2 := by unfold free; split_ifs <;> simp

theorem top_mem (p : Fin 3) : w.top p ∈ w.column p := Finset.min'_mem _ _
theorem bot_mem (p : Fin 3) : w.bot p ∈ w.column p := Finset.max'_mem _ _

theorem above_top (p : Fin 3) : ¬ (w.above p (w.top p)).Nonempty := by
  rintro ⟨j, hj⟩
  obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hj
  exact absurd (Finset.min'_le _ _ h1) (not_le.2 h2)

theorem below_bot (p : Fin 3) : ¬ (w.below p (w.bot p)).Nonempty := by
  rintro ⟨j, hj⟩
  obtain ⟨h1, h2⟩ := Finset.mem_filter.1 hj
  exact absurd (Finset.le_max' _ _ h1) (not_le.2 h2)

theorem eq_top {p : Fin 3} {i : Fin (n + 1)} (hi : i ∈ w.column p)
    (h : ¬ (w.above p i).Nonempty) : i = w.top p := by
  refine le_antisymm (not_lt.1 fun hlt => h ⟨_, Finset.mem_filter.2 ⟨w.top_mem p, hlt⟩⟩) ?_
  exact Finset.min'_le _ _ hi

theorem eq_bot {p : Fin 3} {i : Fin (n + 1)} (hi : i ∈ w.column p)
    (h : ¬ (w.below p i).Nonempty) : i = w.bot p := by
  refine le_antisymm (Finset.le_max' _ _ hi) ?_
  exact not_lt.1 fun hlt => h ⟨_, Finset.mem_filter.2 ⟨w.bot_mem p, hlt⟩⟩

theorem step_top (p : Fin 3) : w.step (w.top p, true, p) = w.fromTop p := by
  simp only [step, if_true, dif_neg (w.above_top p)]

theorem step_bot (p : Fin 3) : w.step (w.bot p, false, p) = w.fromBot p := by
  simp only [step, Bool.false_eq_true, if_false, dif_neg (w.below_bot p)]

/-- The step stays on the column that it names. -/
theorem step_mem (x : Fin (n + 1) × Bool × Fin 3) : (w.step x).1 ∈ w.column (w.step x).2.2 := by
  unfold step fromTop fromBot
  split_ifs with h1 h2 h3 h4 h5
  · exact (Finset.mem_filter.1 (Finset.max'_mem _ h2)).1
  · exact w.bot_mem _
  · exact w.top_mem _
  · exact (Finset.mem_filter.1 (Finset.min'_mem _ h4)).1
  · exact w.top_mem _
  · exact w.bot_mem _

theorem step_step (x : Fin (n + 1) × Bool × Fin 3) (hx : x.1 ∈ w.column x.2.2) :
    w.step (w.step x) = x := by
  obtain ⟨i, t, p⟩ := x
  cases t with
  | true =>
    by_cases h : (w.above p i).Nonempty
    · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 (Finset.max'_mem _ h)
      have hs : w.step (i, true, p) = ((w.above p i).max' h, false, p) := by
        simp only [step, if_true, dif_pos h]
      have hi : i ∈ w.below p ((w.above p i).max' h) := Finset.mem_filter.2 ⟨hx, h2⟩
      have hb : (w.below p ((w.above p i).max' h)).Nonempty := ⟨i, hi⟩
      rw [hs]
      simp only [step, Bool.false_eq_true, if_false, dif_pos hb]
      refine Prod.ext (le_antisymm (Finset.min'_le _ _ hi) (Finset.le_min' _ hb _ ?_)) rfl
      intro j hj
      obtain ⟨h3, h4⟩ := Finset.mem_filter.1 hj
      exact not_lt.1 fun h5 =>
        absurd (Finset.le_max' _ _ (Finset.mem_filter.2 ⟨h3, h5⟩)) (not_le.2 h4)
    · obtain rfl : i = w.top p := w.eq_top hx h
      rw [step_top, fromTop]
      by_cases hp : p = 0
      · subst hp; rw [if_pos rfl, step_bot, fromBot, if_pos rfl]
      · rw [if_neg hp, step_top, fromTop]
        have key : ∀ p : Fin 3, p ≠ 0 → p = 1 ∨ p = 2 := by decide
        rcases key p hp with rfl | rfl <;> rfl
  | false =>
    by_cases h : (w.below p i).Nonempty
    · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 (Finset.min'_mem _ h)
      have hs : w.step (i, false, p) = ((w.below p i).min' h, true, p) := by
        simp only [step, Bool.false_eq_true, if_false, dif_pos h]
      have hi : i ∈ w.above p ((w.below p i).min' h) := Finset.mem_filter.2 ⟨hx, h2⟩
      have hb : (w.above p ((w.below p i).min' h)).Nonempty := ⟨i, hi⟩
      rw [hs]
      simp only [step, if_true, dif_pos hb]
      refine Prod.ext (le_antisymm (Finset.max'_le _ hb _ ?_) (Finset.le_max' _ _ hi)) rfl
      intro j hj
      obtain ⟨h3, h4⟩ := Finset.mem_filter.1 hj
      exact not_lt.1 fun h5 =>
        absurd (Finset.min'_le _ _ (Finset.mem_filter.2 ⟨h3, h5⟩)) (not_le.2 h4)
    · obtain rfl : i = w.bot p := w.eq_bot hx h
      rw [step_bot, fromBot]
      by_cases hp : p = w.free
      · rw [if_pos hp, step_top, fromTop, if_pos rfl, hp]
      · have key : ∀ q p : Fin 3, q = 0 ∨ q = 2 → p ≠ q → cupMate q p ≠ q ∧
            cupMate q (cupMate q p) = p := by decide
        obtain ⟨h1, h2⟩ := key w.free p w.free_cases hp
        rw [if_neg hp, step_bot, fromBot, if_neg h1, h2]

/-- The half-edge at a place of the picture. -/
def toHalf (x : Fin (n + 1) × Bool × Fin 3) : Fin (n + 1) × Fin 4 :=
  (x.1, half (w.letter x.1) x.2.1 x.2.2)

/-- The place of a half-edge in the picture. -/
def place (d : Fin (n + 1) × Fin 4) : Fin (n + 1) × Bool × Fin 3 :=
  (d.1, isTop (w.letter d.1) d.2, col (w.letter d.1) d.2)

theorem toHalf_place (d : Fin (n + 1) × Fin 4) : w.toHalf (w.place d) = d :=
  Prod.ext rfl (half_col _ _)

theorem place_toHalf (x : Fin (n + 1) × Bool × Fin 3) (hx : x.1 ∈ w.column x.2.2) :
    w.place (w.toHalf x) = x := by
  have h := w.mem_column.1 hx
  exact Prod.ext rfl (Prod.ext (isTop_half _ _ _ h) (col_half _ _ _ h))

/-- **The 2-bridge diagram of a word**, closed up along the segment to be cut. -/
def diagram : Diagram (n + 1) where
  opp d := w.toHalf (w.step (w.place d))
  opp_opp d := by
    rw [w.place_toHalf _ (w.step_mem _), w.step_step _ (w.mem_column.2 (meets_col _ _)),
      toHalf_place]

/-! ## Alternation -/

/-- The parity of a half-edge depends only on its column and side. -/
def isOver (t : Bool) (p : Fin 3) : Bool := if p = 1 then !t else t

theorem half_parity : ∀ b t p, meets b p = true →
    (half b t p).val % 2 = (isOver t p).toNat := by decide

/-- One end of every segment is over and the other is under. -/
theorem isOver_step (x : Fin (n + 1) × Bool × Fin 3) :
    isOver (w.step x).2.1 (w.step x).2.2 = !isOver x.2.1 x.2.2 := by
  obtain ⟨i, t, p⟩ := x
  have hf := w.free_cases
  have k1 : ∀ p, isOver false p = !isOver true p := by decide
  have k2 : ∀ p, isOver true p = !isOver false p := by decide
  have k3 : ∀ q : Fin 3, q = 0 ∨ q = 2 → isOver false q = !isOver true 0 := by decide
  have k4 : ∀ p : Fin 3, p ≠ 0 → isOver true (![0, 2, 1] p) = !isOver true p := by decide
  have k5 : ∀ q p : Fin 3, q = 0 ∨ q = 2 → p ≠ q →
      isOver false (cupMate q p) = !isOver false p := by decide
  have k6 : ∀ q : Fin 3, q = 0 ∨ q = 2 → isOver true 0 = !isOver false q := by decide
  unfold step fromTop fromBot
  split_ifs with h1 h2 h3 h4 h5
  · simp only at h1; subst h1; exact k1 p
  · simp only at h1 h3; subst h1 h3; exact k3 _ hf
  · simp only at h1 h3; subst h1; exact k4 p h3
  · simp only [Bool.not_eq_true] at h1; subst h1; exact k2 p
  · simp only [Bool.not_eq_true] at h1 h5; subst h1; rw [h5]; exact k6 _ hf
  · simp only [Bool.not_eq_true] at h1 h5; subst h1; exact k5 _ p hf h5

/-- **The diagram of a word is alternating.** -/
theorem diagram_alternating : w.diagram.Alternating := by
  intro d
  have h1 := half_parity _ (w.step (w.place d)).2.1 _ (w.mem_column.1 (w.step_mem (w.place d)))
  have h2 := half_parity _ (w.place d).2.1 _ (meets_col (w.letter d.1) d.2)
  rw [w.isOver_step] at h1
  have h3 : half (w.letter d.1) (w.place d).2.1 (col (w.letter d.1) d.2) = d.2 := half_col _ _
  rw [h3] at h2
  change (half _ _ _).val % 2 ≠ _
  rw [h1, h2]
  change (!isOver (w.place d).2.1 (w.place d).2.2).toNat ≠
    (isOver (w.place d).2.1 (w.place d).2.2).toNat
  cases isOver (w.place d).2.1 (w.place d).2.2 <;> decide

/-! ## The two regions beside the closing segment -/

theorem top_eq_zero {p : Fin 3} (hp : meets false p = true) : w.top p = 0 :=
  le_antisymm (Finset.min'_le _ _ (w.mem_column.2 (by rw [w.first]; exact hp))) (Fin.zero_le _)

theorem bot_eq_last {p : Fin 3} (hp : meets (w.letter (Fin.last n)) p = true) :
    w.bot p = Fin.last n :=
  le_antisymm (Fin.le_last _) (Finset.le_max' _ _ (w.mem_column.2 hp))

theorem meets_free : meets (w.letter (Fin.last n)) w.free = true := by
  unfold free; cases w.letter (Fin.last n) <;> rfl

/-- The over-end of the closing segment: the top of column `0`, at the first crossing. -/
def cut : Fin (n + 1) × Fin 4 := (0, 1)

theorem place_cut : w.place cut = (w.top 0, true, 0) := by
  rw [w.top_eq_zero rfl, place, cut, w.first]; rfl

theorem opp_cut : w.diagram.opp cut =
    (Fin.last n, half (w.letter (Fin.last n)) false w.free) := by
  change w.toHalf (w.step (w.place cut)) = _
  rw [place_cut, step_top, fromTop, if_pos rfl, toHalf, w.bot_eq_last w.meets_free]

/-- The corners in the two regions beside the closing segment: the west corners on the columns
`0, 1`, the east corners on the columns `1, 2`, the north corner of the first crossing and the
south corner of the last. Here `z`, `l` say whether the crossing is the first, the last. -/
def outer (b z l : Bool) (k : Fin 4) : Bool :=
  if b then k == 0 || (k == 3 && l) else k == 1 || (k == 0 && z) || (k == 2 && l)

/-- `outer` for the corner `x` of the diagram. -/
def Outer (x : Fin (n + 1) × Fin 4) : Prop :=
  outer (w.letter x.1) (decide (x.1 = 0)) (decide (x.1 = Fin.last n)) x.2 = true

theorem outer_source : ∀ b z l k, outer b z l k = true →
    (isTop b k = true ∧ col b k = 0) ∨ (isTop b k = false ∧ col b k = 2) ∨
    (z = true ∧ isTop b k = true ∧ col b k = 1) ∨
    (l = true ∧ isTop b k = false ∧ col b k = if b then 1 else 0) := by decide

theorem outer_target : ∀ b z l t p, meets b p = true →
    (t = true ∧ p = 2 ∨ z = true ∧ t = true ∧ p = 0 ∨ t = false ∧ p = 0 ∨
      l = true ∧ t = false ∧ p = if b then 2 else 1) →
    outer b z l (half b t p - 1) = true := by decide

/-- Along the region walk one stays in the two regions. -/
theorem outer_regionNext (x : Fin (n + 1) × Fin 4) (hx : w.Outer x) :
    w.Outer (w.diagram.regionNext x) := by
  suffices h : ((w.step (w.place x)).2.1 = true ∧ (w.step (w.place x)).2.2 = 2 ∨
      (w.step (w.place x)).1 = 0 ∧ (w.step (w.place x)).2.1 = true ∧
        (w.step (w.place x)).2.2 = 0 ∨
      (w.step (w.place x)).2.1 = false ∧ (w.step (w.place x)).2.2 = 0 ∨
      (w.step (w.place x)).1 = Fin.last n ∧ (w.step (w.place x)).2.1 = false ∧
        (w.step (w.place x)).2.2 = if w.letter (Fin.last n) then 2 else 1) by
    refine outer_target _ _ _ _ _ (w.mem_column.1 (w.step_mem (w.place x))) ?_
    rcases h with h | ⟨h, h'⟩ | h | ⟨h, h'⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl ⟨decide_eq_true h, h'⟩)
    · exact Or.inr (Or.inr (Or.inl h))
    · refine Or.inr (Or.inr (Or.inr ⟨decide_eq_true h, ?_⟩))
      rw [show (w.diagram.regionNext x).1 = Fin.last n from h]; exact h'
  have hmem : (w.place x).1 ∈ w.column (w.place x).2.2 := w.mem_column.2 (meets_col _ _)
  have hsrc := outer_source _ _ _ _ hx
  rcases hpl : w.place x with ⟨i, t, p⟩
  have e1 : x.1 = i := congrArg Prod.fst hpl
  have e2 : isTop (w.letter x.1) x.2 = t := congrArg (fun y => y.2.1) hpl
  have e3 : col (w.letter x.1) x.2 = p := congrArg (fun y => y.2.2) hpl
  rw [e2, e3, e1] at hsrc
  rw [hpl] at hmem
  have hL : w.free = if w.letter (Fin.last n) then 2 else 0 := rfl
  rcases hsrc with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨h0, rfl, rfl⟩ | ⟨h0, rfl, hp⟩
  · by_cases h : (w.above 0 i).Nonempty
    · simp [step, h]
    · obtain rfl : i = w.top 0 := w.eq_top hmem h
      rw [step_top, fromTop, if_pos rfl, w.bot_eq_last w.meets_free, hL]
      cases w.letter (Fin.last n) <;> simp
  · by_cases h : (w.below 2 i).Nonempty
    · simp [step, h]
    · obtain rfl : i = w.bot 2 := w.eq_bot hmem h
      rw [step_bot, fromBot, hL]
      cases hl : w.letter (Fin.last n) with
      | true => simp [w.top_eq_zero (p := 0) rfl]
      | false =>
        have hb : w.bot 1 = Fin.last n := w.bot_eq_last (by rw [hl]; rfl)
        simp [cupMate, hb]
  · obtain rfl : i = w.top 1 := by rw [w.top_eq_zero rfl]; exact of_decide_eq_true h0
    rw [step_top, fromTop]
    simp
  · obtain rfl : i = Fin.last n := of_decide_eq_true h0
    cases hl : w.letter (Fin.last n) with
    | true =>
      rw [hl] at hp
      obtain rfl : p = 1 := hp
      have hb : w.bot 1 = Fin.last n := w.bot_eq_last (by rw [hl]; rfl)
      rw [← hb, step_bot, fromBot, hL, hl]
      simp [cupMate]
    | false =>
      rw [hl] at hp
      obtain rfl : p = 0 := hp
      have hb : w.bot 0 = Fin.last n := w.bot_eq_last (by rw [hl]; rfl)
      rw [← hb, step_bot, fromBot, hL, hl]
      simp [w.top_eq_zero (p := 0) rfl]

/-- **The regions beside the closing segment** contain only the corners listed by `outer`. -/
theorem outer_of_crushedRegion (x : Fin (n + 1) × Fin 4)
    (h : w.diagram.CrushedRegion cut x) : w.Outer x := by
  have hit : ∀ m y, w.Outer y → w.Outer (w.diagram.regionNext^[m] y) := by
    intro m y hy
    induction m with
    | zero => exact hy
    | succ m ih => rw [Function.iterate_succ_apply']; exact w.outer_regionNext _ ih
  have hwalk : ∀ y, w.Outer y → w.diagram.SameRegion x y → w.Outer x := by
    intro y hy hxy
    obtain ⟨m, -, rfl⟩ := (w.diagram.sameRegion_iff y x).1 (hxy.symm _ _)
    exact hit m y hy
  have h0 : w.Outer cut := by
    change outer (w.letter 0) _ _ 1 = true
    rw [w.first]; rfl
  refine h.elim (hwalk _ h0) (hwalk _ ?_)
  rw [opp_cut, Outer, free]
  cases w.letter (Fin.last n) <;> simp [outer, half]

/-! ## Reducedness and the collapse -/

theorem letter_of_two {i : Fin (n + 1)} (h : i ∈ w.column 2) : w.letter i = true := by
  have h1 := w.mem_column.1 h
  cases hl : w.letter i with
  | true => rfl
  | false => rw [hl] at h1; exact absurd h1 (by decide)

theorem letter_of_zero {i : Fin (n + 1)} (h : i ∈ w.column 0) : w.letter i = false := by
  have h1 := w.mem_column.1 h
  cases hl : w.letter i with
  | false => rfl
  | true => rw [hl] at h1; exact absurd h1 (by decide)

/-- **No segment joins a crossing to itself.** -/
theorem step_ne (x : Fin (n + 1) × Bool × Fin 3) (hx : x.1 ∈ w.column x.2.2) :
    (w.step x).1 ≠ x.1 := by
  have hne : ∀ {i j}, w.letter i = false → w.letter j = true → i ≠ j := by
    rintro i j hi hj rfl; rw [hi] at hj; exact absurd hj (by decide)
  have h0l : (0 : Fin (n + 1)) ≠ Fin.last n := by
    obtain ⟨j, hj⟩ := w.both
    intro h
    have h1 : j = 0 := le_antisymm (h ▸ Fin.le_last j) (Fin.zero_le _)
    rw [h1, w.first] at hj; exact absurd hj (by decide)
  have h1 : w.top 1 = 0 := w.top_eq_zero rfl
  have h3 : w.bot 1 = Fin.last n := w.bot_eq_last (by cases w.letter (Fin.last n) <;> rfl)
  have ht2 := w.letter_of_two (w.top_mem 2)
  have hb2 := w.letter_of_two (w.bot_mem 2)
  have hb0 := w.letter_of_zero (w.bot_mem 0)
  have kp : ∀ p : Fin 3, p = 0 ∨ p = 1 ∨ p = 2 := by decide
  obtain ⟨i, t, p⟩ := x
  cases t with
  | true =>
    by_cases h : (w.above p i).Nonempty
    · simp only [step, if_true, dif_pos h]
      exact (Finset.mem_filter.1 (Finset.max'_mem _ h)).2.ne
    · obtain rfl : i = w.top p := w.eq_top hx h
      rw [step_top, fromTop]
      rcases kp p with rfl | rfl | rfl
      · rw [if_pos rfl, w.bot_eq_last w.meets_free, w.top_eq_zero rfl]; exact h0l.symm
      · change w.top 2 ≠ w.top 1
        rw [h1]; exact (hne w.first ht2).symm
      · change w.top 1 ≠ w.top 2
        rw [h1]; exact hne w.first ht2
  | false =>
    by_cases h : (w.below p i).Nonempty
    · simp only [step, Bool.false_eq_true, if_false, dif_pos h]
      exact (Finset.mem_filter.1 (Finset.min'_mem _ h)).2.ne'
    · obtain rfl : i = w.bot p := w.eq_bot hx h
      rw [step_bot, fromBot]
      by_cases hp : p = w.free
      · rw [if_pos hp, hp, w.bot_eq_last w.meets_free, w.top_eq_zero rfl]; exact h0l
      · rw [if_neg hp]
        cases hl : w.letter (Fin.last n) with
        | true =>
          have hfr : w.free = 2 := by rw [free, hl]; rfl
          rw [hfr] at hp ⊢
          rcases kp p with rfl | rfl | rfl
          · change w.bot 1 ≠ w.bot 0
            rw [h3]; exact (hne hb0 hl).symm
          · change w.bot 0 ≠ w.bot 1
            rw [h3]; exact hne hb0 hl
          · exact absurd rfl hp
        | false =>
          have hfr : w.free = 0 := by rw [free, hl]; rfl
          rw [hfr] at hp ⊢
          rcases kp p with rfl | rfl | rfl
          · exact absurd rfl hp
          · change w.bot 2 ≠ w.bot 1
            rw [h3]; exact (hne hl hb2).symm
          · change w.bot 1 ≠ w.bot 2
            rw [h3]; exact hne hl hb2

theorem opp_ne (c : Fin (n + 1)) (j : Fin 4) : (w.diagram.opp (c, j)).1 ≠ c :=
  w.step_ne (w.place (c, j)) (w.mem_column.2 (meets_col _ _))

/-- **A 2-bridge diagram with at least three crossings is reduced at the closing segment.** -/
theorem reducedAt (hn : 2 ≤ n) : w.diagram.ReducedAt cut := by
  have hl0 : decide (Fin.last n = 0) = false :=
    decide_eq_false fun h => by have := congrArg Fin.val h; simp at this; omega
  have hl0' : decide ((0 : Fin (n + 1)) = Fin.last n) = false :=
    decide_eq_false fun h => by have := congrArg Fin.val h; simp at this; omega
  refine ⟨rfl, w.opp_ne _, w.opp_ne _, ?_, ?_, ?_, ?_, ?_⟩
  · rw [opp_cut]
    have hpl : w.place ((cut : Fin (n + 1) × Fin 4).1, (cut : Fin (n + 1) × Fin 4).2 + 2) =
        (0, false, 1) := by
      change (_, isTop (w.letter 0) 3, col (w.letter 0) 3) = _
      rw [w.first]; rfl
    have hmem : (⟨1, by omega⟩ : Fin (n + 1)) ∈ w.below 1 0 := by
      refine Finset.mem_filter.2 ⟨w.mem_column.2 ?_, ?_⟩
      · cases w.letter _ <;> rfl
      · exact Fin.mk_lt_mk.2 Nat.one_pos
    change (w.step (w.place ((cut : Fin (n + 1) × Fin 4).1,
      (cut : Fin (n + 1) × Fin 4).2 + 2))).1 ≠ Fin.last n
    have hne : (w.below 1 0).Nonempty := ⟨_, hmem⟩
    have hst : w.step (0, false, 1) = ((w.below 1 0).min' hne, true, 1) := by
      rw [step, if_neg Bool.false_ne_true]; exact dif_pos hne
    rw [hpl, hst]
    intro h
    have h1 := Finset.min'_le _ _ hmem
    rw [show (w.below 1 0).min' _ = Fin.last n from h] at h1
    have h2 : n ≤ 1 := h1
    omega
  · intro h
    have h1 := w.outer_of_crushedRegion _ h
    change outer (w.letter 0) _ (decide ((0 : Fin (n + 1)) = Fin.last n)) 2 = true at h1
    rw [w.first, hl0'] at h1; exact absurd h1 (by simp [outer])
  · intro h
    have h1 := w.outer_of_crushedRegion _ h
    change outer (w.letter 0) _ (decide ((0 : Fin (n + 1)) = Fin.last n)) 3 = true at h1
    rw [w.first, hl0'] at h1; exact absurd h1 (by simp [outer])
  · intro h
    have h1 := w.outer_of_crushedRegion _ h
    rw [opp_cut] at h1
    simp only [Outer, hl0, free] at h1
    revert h1; cases w.letter (Fin.last n) <;> simp [outer, half]
  · intro h
    have h1 := w.outer_of_crushedRegion _ h
    rw [opp_cut] at h1
    simp only [Outer, hl0, free] at h1
    revert h1; cases w.letter (Fin.last n) <;> simp [outer, half]

/-- **Every 2-bridge diagram with at least three crossings can be collapsed.** -/
theorem collapsible (hn : 2 ≤ n) : w.diagram.Collapsible cut :=
  (w.reducedAt hn).collapsible w.diagram_alternating

/-- **The collapsed triangulation of a 2-bridge diagram** is a well-formed gluing: the kept
tetrahedra, in any numbering `e`, are glued in pairs of faces, with orientation. -/
theorem collapse_wellFormed [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)] (hn : 2 ≤ n)
    {n' : ℕ} (e : Fin n' ≃ {t // (w.collapsible hn).crushing.kept t = true}) :
    ((w.collapsible hn).crushing.glue w.diagram.octGluing_wellFormed e).WellFormed :=
  w.diagram.collapse_wellFormed cut (w.collapsible hn) e

/-- The word `0 0 1 0`: a diagram of the figure-eight knot. -/
def figureEight : Word 3 where
  letter := ![false, false, true, false]
  first := rfl
  both := ⟨2, rfl⟩

end Word

end QOU.Core.OctahedralGluing
