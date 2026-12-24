import QOU.Core.TwoBridgeDehn

/-!
# QOU.Core.TwoBridgeRegions — Dehn's presentation read off from the diagram

For any link diagram given by its half-edges, a **region labelling** (`Diagram.IsDehn`) is a function
on the corners of the crossings that

* has the same value at two corners of the same region, that is, at the two corners on one side of a
  segment;
* satisfies Dehn's relation at each crossing: going down through the corner `0` and up through the
  corner `1`, then down through `2` and up through `3`, passes twice under the over-strand, in
  opposite directions, and gives `1`.

`Word.isDehn_iff`: for the 2-bridge diagram of a word these are exactly the labellings of
`Word.Dehn`, with the regions named as in `Word.RegionLabels`. Any group; no ring.
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.IdealGluingCombinatorics QOU.Core.CrushedGluing Diagram

/-- **Dehn's relations of a link diagram**, for a labelling of the corners. -/
structure Diagram.IsDehn {N : ℕ} (D : Diagram N) {Γ : Type*} [Group Γ] (lam : Fin N × Fin 4 → Γ) :
    Prop where
  /-- The two corners on one side of a segment have the same label. -/
  seg : ∀ d : Fin N × Fin 4, lam d = lam ((D.opp d).1, (D.opp d).2 - 1)
  /-- The relation at a crossing. -/
  cross : ∀ c, (lam (c, 0))⁻¹ * lam (c, 1) * ((lam (c, 2))⁻¹ * lam (c, 3)) = 1

namespace Word

variable {n : ℕ} {w : Word n} {Γ : Type*} [Group Γ]

/-! ## All segments of the diagram -/

/-- **Every segment** of the diagram of a word is in the middle column, in an outer column, the cap,
the cup or the closing segment. -/
theorem forall_segments (w : Word n) {P : Fin (n + 1) × Fin 4 → Fin (n + 1) × Fin 4 → Prop}
    (symm : ∀ d e, P d e → P e d)
    (middle : ∀ i j : Fin (n + 1), i.val + 1 = j.val →
      P (i, half (w.letter i) false 1) (j, half (w.letter j) true 1))
    (outer : ∀ i j, w.Next i j → P (i, half (w.letter i) false (outerCol (w.letter i)))
      (j, half (w.letter i) true (outerCol (w.letter i))))
    (cap : ∀ t, w.letter t = true → (∀ m, w.letter m = true → t ≤ m) → P (0, 0) (t, 1))
    (cup : ∀ t, w.letter t = (!w.letter (Fin.last n)) →
      (∀ m, w.letter m = (!w.letter (Fin.last n)) → m ≤ t) →
      P (Fin.last n, 3) (t, half (w.letter t) false (outerCol (w.letter t))))
    (cut : P Word.cut (Fin.last n, half (w.letter (Fin.last n)) false w.free))
    (d : Fin (n + 1) × Fin 4) : P d (w.diagram.opp d) := by
  -- The last crossing with the other letter and the first with the letter `1`.
  have hbot : ∀ i b, w.letter i = b → ¬ (w.below (outerCol b) i).Nonempty →
      ∀ m, w.letter m = b → m ≤ i := fun i b hi hno m hm => by
    by_contra hc
    exact hno ⟨m, Finset.mem_filter.2 ⟨w.mem_outerCol.2 hm, not_le.1 hc⟩⟩
  have hd : ∀ d : Fin (n + 1) × Fin 4, d = (d.1, half (w.letter d.1) (isTop (w.letter d.1) d.2)
      (col (w.letter d.1) d.2)) := fun d => Prod.ext rfl (half_col _ _).symm
  have hcol : ∀ b k, col b k = 1 ∨ col b k = outerCol b := by decide
  -- The lower ends.
  have low : ∀ (i : Fin (n + 1)) (p : Fin 3), p = 1 ∨ p = outerCol (w.letter i) →
      P (i, half (w.letter i) false p) (w.diagram.opp (i, half (w.letter i) false p)) := by
    rintro i p (rfl | rfl)
    · rcases lt_or_ge i.val n with hi | hi
      · have hij : i.val + 1 = (⟨i.val + 1, by omega⟩ : Fin (n + 1)).val := rfl
        rw [w.opp_middle hij]; exact middle _ _ hij
      · obtain rfl : i = Fin.last n := Fin.ext (by have := i.isLt; rw [Fin.val_last]; omega)
        have h3 : ∀ b, half b false 1 = 3 := by decide
        have hne : (Finset.univ.filter fun m => w.letter m = !w.letter (Fin.last n)).Nonempty := by
          cases hl : w.letter (Fin.last n) with
          | true => exact ⟨0, Finset.mem_filter.2 ⟨Finset.mem_univ _, w.first⟩⟩
          | false =>
            obtain ⟨m, hm⟩ := w.both
            exact ⟨m, Finset.mem_filter.2 ⟨Finset.mem_univ _, hm⟩⟩
        have h1 := (Finset.mem_filter.1 (Finset.max'_mem _ hne)).2
        have h2 : ∀ m, w.letter m = (!w.letter (Fin.last n)) →
            m ≤ (Finset.univ.filter fun m => w.letter m = !w.letter (Fin.last n)).max' hne :=
          fun m hm => Finset.le_max' _ m (Finset.mem_filter.2 ⟨Finset.mem_univ _, hm⟩)
        rw [h3, w.opp_cup h1 h2]
        exact cup _ h1 h2
    · by_cases hne : (w.below (outerCol (w.letter i)) i).Nonempty
      · obtain ⟨h1, h2⟩ := Finset.mem_filter.1 (Finset.min'_mem _ hne)
        have hnext : w.Next i ((w.below (outerCol (w.letter i)) i).min' hne) :=
          ⟨h2, w.mem_outerCol.1 h1, fun m hm hl => Finset.min'_le _ _
            (Finset.mem_filter.2 ⟨w.mem_outerCol.2 hl, hm⟩)⟩
        rw [w.opp_outer hnext]; exact outer _ _ hnext
      · have hb := hbot i _ rfl hne
        by_cases hl : w.letter i = w.letter (Fin.last n)
        · obtain rfl : i = Fin.last n := le_antisymm (Fin.le_last _) (hb _ hl.symm)
          have hf : outerCol (w.letter (Fin.last n)) = w.free := by
            unfold outerCol free; rfl
          have e : w.diagram.opp (Fin.last n, half (w.letter (Fin.last n)) false w.free) =
              Word.cut := by rw [← w.opp_cut, w.diagram.opp_opp]
          rw [hf, e]
          exact symm _ _ cut
        · have hl' : w.letter i = !w.letter (Fin.last n) := Bool.eq_not.2 hl
          have e := w.opp_cup hl' (by rw [← hl']; exact hb)
          rw [← e, w.diagram.opp_opp, e]
          exact symm _ _ (cup i hl' (by rw [← hl']; exact hb))
  -- The upper ends: either the other end is a lower one, or it is the cap or the closing segment.
  have high : ∀ (i : Fin (n + 1)) (p : Fin 3), p = 1 ∨ p = outerCol (w.letter i) →
      P (i, half (w.letter i) true p) (w.diagram.opp (i, half (w.letter i) true p)) := by
    intro i p hp
    have key : ∀ j, w.diagram.opp (j, half (w.letter j) false p) = (i, half (w.letter i) true p) →
        (p = 1 ∨ p = outerCol (w.letter j)) →
        P (i, half (w.letter i) true p) (w.diagram.opp (i, half (w.letter i) true p)) := by
      intro j hj hp'
      have := low j p hp'
      rw [← hj, w.diagram.opp_opp]
      exact symm _ _ this
    rcases hp with rfl | rfl
    · rcases Nat.eq_zero_or_pos i.val with hi | hi
      · obtain rfl : i = 0 := Fin.ext hi
        have h0 : half (w.letter 0) true 1 = 0 := by rw [w.first]; rfl
        have hne : (Finset.univ.filter fun m => w.letter m = true).Nonempty := by
          obtain ⟨m, hm⟩ := w.both
          exact ⟨m, Finset.mem_filter.2 ⟨Finset.mem_univ _, hm⟩⟩
        have h1 := (Finset.mem_filter.1 (Finset.min'_mem _ hne)).2
        have h2 : ∀ m, w.letter m = true →
            (Finset.univ.filter fun m => w.letter m = true).min' hne ≤ m :=
          fun m hm => Finset.min'_le _ m (Finset.mem_filter.2 ⟨Finset.mem_univ _, hm⟩)
        rw [h0, w.opp_cap h1 h2]
        exact cap _ h1 h2
      · have := i.isLt
        exact key ⟨i.val - 1, by omega⟩ (w.opp_middle (by change i.val - 1 + 1 = _; omega))
          (Or.inl rfl)
    · by_cases hne : (w.above (outerCol (w.letter i)) i).Nonempty
      · obtain ⟨j, h2, hl, hmax⟩ : ∃ j, j < i ∧ w.letter j = w.letter i ∧
            ∀ m, m < i → w.letter m = w.letter i → m ≤ j := by
          obtain ⟨h1, h2⟩ := Finset.mem_filter.1 (Finset.max'_mem _ hne)
          exact ⟨_, h2, w.mem_outerCol.1 h1, fun m hm hlm => Finset.le_max' _ m
            (Finset.mem_filter.2 ⟨w.mem_outerCol.2 hlm, hm⟩)⟩
        have hnext : w.Next j i := ⟨h2, hl.symm, fun m hm hlm => by
          by_contra hc
          exact absurd (hmax m (not_le.1 hc) (hlm.trans hl)) (not_le.2 hm)⟩
        have e := w.opp_outer hnext
        refine key j ?_ (Or.inr (by rw [hl]))
        rw [hl] at e ⊢; exact e
      · have hmin : ∀ m, w.letter m = w.letter i → i ≤ m := fun m hm => by
          by_contra hc
          exact hne ⟨m, Finset.mem_filter.2 ⟨w.mem_outerCol.2 hm, not_le.1 hc⟩⟩
        cases hl : w.letter i with
        | false =>
          obtain rfl : i = 0 := le_antisymm (hmin 0 (by rw [w.first, hl])) (Fin.zero_le _)
          have e := w.opp_cut
          change P Word.cut (w.diagram.opp Word.cut)
          rw [e]; exact cut
        | true =>
          have hm : ∀ m, w.letter m = true → i ≤ m := fun m hm => hmin m (by rw [hm, hl])
          have e := w.opp_cap hl hm
          change P (i, 1) (w.diagram.opp (i, 1))
          rw [← e, w.diagram.opp_opp]
          rw [e]; exact symm _ _ (cap i hl hm)
  have hdd := hd d
  have hc := hcol (w.letter d.1) d.2
  rw [hdd]
  cases isTop (w.letter d.1) d.2 with
  | true => exact high d.1 _ hc
  | false => exact low d.1 _ hc

/-! ## The labels of the corners -/

/-- The label of a corner, by the region it lies in: `N`, `S`, `I` and `O` are the corners above, below,
towards the other column pair, and outside. -/
def cornerLab (w : Word n) (r : RegionLabels n Γ) (x : Fin (n + 1) × Fin 4) : Γ :=
  if x.1 = 0 then ![r.outer true, r.outer false, r.top false, r.top true] x.2
  else if w.letter x.1 then
    ![r.outer true, r.above w true x.1, r.above w false x.1, r.reg x.1] x.2
  else ![r.above w false x.1, r.outer false, r.reg x.1, r.above w true x.1] x.2

omit [Group Γ] in
theorem cornerLab_zero (r : RegionLabels n Γ) (k : Fin 4) : cornerLab w r (0, k) =
    ![r.outer true, r.outer false, r.top false, r.top true] k := if_pos rfl

omit [Group Γ] in
theorem cornerLab_true (r : RegionLabels n Γ) {i : Fin (n + 1)} (h0 : 0 < i)
    (hl : w.letter i = true) (k : Fin 4) : cornerLab w r (i, k) =
      ![r.outer true, r.above w true i, r.above w false i, r.reg i] k :=
  (if_neg h0.ne').trans (if_pos hl)

omit [Group Γ] in
theorem cornerLab_false (r : RegionLabels n Γ) {i : Fin (n + 1)} (h0 : 0 < i)
    (hl : w.letter i = false) (k : Fin 4) : cornerLab w r (i, k) =
      ![r.above w false i, r.outer false, r.reg i, r.above w true i] k :=
  (if_neg h0.ne').trans (if_neg (by rw [hl]; decide))

/-- A crossing with the letter `1` is not the first. -/
theorem pos_of_letter {i : Fin (n + 1)} (h : w.letter i = true) : 0 < i :=
  Fin.pos_iff_ne_zero.2 (by rintro rfl; rw [w.first] at h; exact absurd h (by decide))

theorem last_pos (w : Word n) : 0 < Fin.last n := by
  obtain ⟨i, hi⟩ := w.both; exact (pos_of_letter hi).trans_le (Fin.le_last i)

omit [Group Γ] in
/-- The two strips beside the middle column, just below the crossing `i`. -/
theorem cornerLab_below (r : RegionLabels n Γ) {i j : Fin (n + 1)} (hij : i.val + 1 = j.val) :
    cornerLab w r (i, 3) = r.above w true j ∧ cornerLab w r (i, 2) = r.above w false j := by
  rcases (Fin.zero_le i).eq_or_lt with rfl | h0
  · have hb : ∀ b, w.before b j = 0 := fun b => w.before_eq_zero fun m h1 h2 => by
      have := Fin.lt_def.1 h1; have := Fin.lt_def.1 h2; rw [Fin.val_zero] at *; omega
    rw [cornerLab_zero, cornerLab_zero, r.above_zero (hb _), r.above_zero (hb _)]
    exact ⟨rfl, rfl⟩
  · have e1 := above_self (w := w) (r := r) hij h0
    have e2 := above_ne (w := w) (r := r) hij
    cases hl : w.letter i with
    | true =>
      rw [hl] at e1 e2
      rw [cornerLab_true r h0 hl, cornerLab_true r h0 hl, e1]
      exact ⟨rfl, e2.symm⟩
    | false =>
      rw [hl] at e1 e2
      rw [cornerLab_false r h0 hl, cornerLab_false r h0 hl, e1]
      exact ⟨e2.symm, rfl⟩

omit [Group Γ] in
/-- The region above a crossing whose last predecessor with the letter `b` is `m`. -/
theorem above_last (r : RegionLabels n Γ) {b : Bool} {i m : Fin (n + 1)} (hm : m < i)
    (hb : w.letter m = b) (h : ∀ m', m < m' → m' < i → w.letter m' ≠ b) :
    r.above w b i = if m = 0 then r.top b else r.reg m := by
  rcases (Fin.zero_le m).eq_or_lt with rfl | h0
  · rw [if_pos rfl, r.above_zero (w.before_eq_zero h)]
  · have e := w.before_eq h0 hm hb h
    rw [if_neg h0.ne', r.above_pos (by rw [e]; exact h0), e]

theorem cut_sub_one : ((Word.cut (n := n)).1, (Word.cut (n := n)).2 - 1) = (0, 0) :=
  Prod.ext rfl (show (1 : Fin 4) - 1 = 0 by decide)

/-- **The labels of the corners satisfy Dehn's relations of the diagram.** -/
theorem isDehn_cornerLab {r : RegionLabels n Γ} (hr : w.Dehn r) :
    w.diagram.IsDehn (cornerLab w r) := by
  have hln := w.last_pos
  refine ⟨fun d => ?_, fun c => ?_⟩
  · suffices h : cornerLab w r d = cornerLab w r ((w.diagram.opp d).1, (w.diagram.opp d).2 - 1) ∧
        cornerLab w r (w.diagram.opp d) = cornerLab w r (d.1, d.2 - 1) from h.1
    refine w.forall_segments (P := fun d e => cornerLab w r d = cornerLab w r (e.1, e.2 - 1) ∧
      cornerLab w r e = cornerLab w r (d.1, d.2 - 1)) (fun d e h => h.symm) (fun i j hij => ?_)
      (fun i j hij => ?_) (fun t ht hmin => ?_) (fun t ht hmax => ?_) ?_ d
    · -- The middle column.
      have h3 : ∀ b, half b false 1 = 3 := by decide
      have hj : 0 < j := Fin.lt_def.2 (by rw [Fin.val_zero]; omega)
      obtain ⟨e1, e2⟩ := cornerLab_below (w := w) r hij
      rw [h3]
      change cornerLab w r (i, 3) = _ ∧ _ = cornerLab w r (i, 2)
      rw [e1, e2]
      cases hl : w.letter j with
      | true => rw [cornerLab_true r hj hl, cornerLab_true r hj hl]; exact ⟨rfl, rfl⟩
      | false => rw [cornerLab_false r hj hl, cornerLab_false r hj hl]; exact ⟨rfl, rfl⟩
    · -- An outer column.
      obtain ⟨h1, h2, h4⟩ := hij
      have hj : 0 < j := (Fin.zero_le i).trans_lt h1
      have ha := above_last r h1 rfl fun m a b e => absurd (h4 m a e) (not_le.2 b)
      cases hl : w.letter i with
      | true =>
        have h0 := pos_of_letter hl
        rw [hl, if_neg h0.ne'] at ha
        change cornerLab w r (i, 0) = cornerLab w r (j, 0) ∧
          cornerLab w r (j, 1) = cornerLab w r (i, 3)
        rw [cornerLab_true r h0 hl, cornerLab_true r h0 hl, cornerLab_true r hj (h2.trans hl),
          cornerLab_true r hj (h2.trans hl)]
        exact ⟨rfl, ha⟩
      | false =>
        rw [hl] at ha
        change cornerLab w r (i, 2) = cornerLab w r (j, 0) ∧
          cornerLab w r (j, 1) = cornerLab w r (i, 1)
        rw [cornerLab_false r hj (h2.trans hl), cornerLab_false r hj (h2.trans hl)]
        rcases (Fin.zero_le i).eq_or_lt with rfl | h0
        · rw [if_pos rfl] at ha
          rw [cornerLab_zero, cornerLab_zero]; exact ⟨ha.symm, rfl⟩
        · rw [if_neg h0.ne'] at ha
          rw [cornerLab_false r h0 hl, cornerLab_false r h0 hl]; exact ⟨ha.symm, rfl⟩
    · -- The cap.
      have h0 := pos_of_letter ht
      change cornerLab w r (0, 0) = cornerLab w r (t, 0) ∧
        cornerLab w r (t, 1) = cornerLab w r (0, 3)
      rw [cornerLab_zero, cornerLab_zero, cornerLab_true r h0 ht, cornerLab_true r h0 ht]
      exact ⟨rfl, r.above_zero (w.before_eq_zero fun m _ h2 h3 =>
        absurd (hmin m h3) (not_le.2 h2))⟩
    · -- The cup.
      have hne : t ≠ Fin.last n := by
        rintro rfl; revert ht; cases w.letter (Fin.last n) <;> decide
      have ha := above_last r ((Fin.le_last t).lt_of_ne hne) ht fun m a _ e =>
        absurd (hmax m e) (not_le.2 a)
      have hcl := hr.closed
      cases hl : w.letter (Fin.last n) with
      | false =>
        rw [hl] at ha ht hcl
        have h0 := pos_of_letter ht
        rw [if_neg h0.ne'] at ha
        rw [ht]
        change cornerLab w r (Fin.last n, 3) = cornerLab w r (t, 3) ∧
          cornerLab w r (t, 0) = cornerLab w r (Fin.last n, 2)
        rw [cornerLab_true r h0 ht, cornerLab_true r h0 ht, cornerLab_false r hln hl,
          cornerLab_false r hln hl]
        exact ⟨ha, hcl.symm⟩
      | true =>
        rw [hl] at ha ht hcl
        rw [ht]
        change cornerLab w r (Fin.last n, 3) = cornerLab w r (t, 1) ∧
          cornerLab w r (t, 2) = cornerLab w r (Fin.last n, 2)
        rw [cornerLab_true r hln hl, cornerLab_true r hln hl]
        rcases (Fin.zero_le t).eq_or_lt with rfl | h0
        · rw [if_pos rfl] at ha
          rw [cornerLab_zero, cornerLab_zero]; exact ⟨hcl, ha.symm⟩
        · rw [if_neg h0.ne'] at ha
          rw [cornerLab_false r h0 ht, cornerLab_false r h0 ht]; exact ⟨hcl, ha.symm⟩
    · -- The closing segment.
      have hcl := hr.closed
      cases hl : w.letter (Fin.last n) with
      | false =>
        have hf : w.free = 0 := by rw [free, hl]; rfl
        rw [hl] at hcl
        rw [hf, show half false false 0 = 2 by decide]
        dsimp only
        rw [cut_sub_one]
        change cornerLab w r (0, 1) = cornerLab w r (Fin.last n, 1) ∧
          cornerLab w r (Fin.last n, 2) = cornerLab w r (0, 0)
        rw [cornerLab_zero, cornerLab_zero, cornerLab_false r hln hl, cornerLab_false r hln hl]
        exact ⟨rfl, hcl⟩
      | true =>
        have hf : w.free = 2 := by rw [free, hl]; rfl
        rw [hl] at hcl
        rw [hf, show half true false 2 = 0 by decide]
        dsimp only
        rw [cut_sub_one]
        change cornerLab w r (0, 1) = cornerLab w r (Fin.last n, 3) ∧
          cornerLab w r (Fin.last n, 0) = cornerLab w r (0, 0)
        rw [cornerLab_zero, cornerLab_zero, cornerLab_true r hln hl, cornerLab_true r hln hl]
        exact ⟨hcl.symm, rfl⟩
  · rcases (Fin.zero_le c).eq_or_lt with rfl | h0
    · simp only [cornerLab_zero]; exact hr.first
    · have hc := hr.cross c h0
      cases hl : w.letter c with
      | false => simp only [cornerLab_false r h0 hl]; rw [hl] at hc; exact hc
      | true =>
        simp only [cornerLab_true r h0 hl]
        rw [hl] at hc
        change (r.outer true)⁻¹ * r.above w true c * ((r.above w false c)⁻¹ * r.reg c) = 1
        have e : (r.reg c)⁻¹ * r.above w false c = ((r.above w true c)⁻¹ * r.outer true)⁻¹ :=
          eq_inv_of_mul_eq_one_right hc
        have e' : (r.above w false c)⁻¹ * r.reg c = (r.above w true c)⁻¹ * r.outer true := by
          rw [← inv_inj, ← e]; group
        rw [e']; group

/-- The labels of the regions, read off at the corners. -/
def regionsOf (w : Word n) (lam : Fin (n + 1) × Fin 4 → Γ) : RegionLabels n Γ where
  outer b := if b then lam (0, 0) else lam (0, 1)
  top b := if b then lam (0, 3) else lam (0, 2)
  reg i := lam (w.S i)

/-- **Dehn's presentation of the diagram**: the region labellings of the diagram of a word are the
labellings `Word.Dehn`. -/
theorem isDehn_iff (lam : Fin (n + 1) × Fin 4 → Γ) :
    w.diagram.IsDehn lam ↔ ∃ r : RegionLabels n Γ, w.Dehn r ∧ lam = cornerLab w r := by
  refine ⟨fun h => ?_, fun ⟨r, hr, e⟩ => e ▸ isDehn_cornerLab hr⟩
  have hln := w.last_pos
  set r := regionsOf w lam with hrdef
  -- Both sides of a segment.
  have sides : ∀ {d e}, w.diagram.opp d = e → lam d = lam (e.1, e.2 - 1) ∧
      lam e = lam (d.1, d.2 - 1) := by
    rintro d _ rfl
    refine ⟨h.seg d, ?_⟩
    have := h.seg (w.diagram.opp d)
    rwa [w.diagram.opp_opp] at this
  -- The corners towards the middle, going down.
  have mid : ∀ (d : ℕ) (j : Fin (n + 1)), j.val = d + 1 →
      (w.letter j = true → lam (j, 1) = r.above w true j ∧ lam (j, 2) = r.above w false j) ∧
      (w.letter j = false → lam (j, 0) = r.above w false j ∧ lam (j, 3) = r.above w true j) := by
    -- The strips below a crossing.
    have pass : ∀ i j : Fin (n + 1), i.val + 1 = j.val →
        lam (i, 3) = r.above w true j → lam (i, 2) = r.above w false j →
        (w.letter j = true → lam (j, 1) = r.above w true j ∧ lam (j, 2) = r.above w false j) ∧
        (w.letter j = false → lam (j, 0) = r.above w false j ∧ lam (j, 3) = r.above w true j) := by
      intro i j hij e1 e2
      have h3 : ∀ b, half b false 1 = 3 := by decide
      have q := sides (w.opp_middle hij)
      rw [h3] at q
      change lam (i, 3) = _ ∧ _ = lam (i, 2) at q
      rw [e1, e2] at q
      constructor
      · intro hl; rw [hl] at q; exact ⟨q.1.symm, q.2⟩
      · intro hl; rw [hl] at q; exact ⟨q.2, q.1.symm⟩
    intro d
    induction d with
    | zero =>
      intro j hj
      have hb : ∀ b, w.before b j = 0 := fun b => w.before_eq_zero fun m h1 h2 => by
        have := Fin.lt_def.1 h1; have := Fin.lt_def.1 h2; rw [Fin.val_zero] at *; omega
      exact pass 0 j (by rw [Fin.val_zero]; omega) (r.above_zero (hb true)).symm
        (r.above_zero (hb false)).symm
    | succ d ih =>
      intro j hj
      have hjn := j.isLt
      obtain ⟨i, hi, hij⟩ : ∃ i : Fin (n + 1), i.val = d + 1 ∧ i.val + 1 = j.val :=
        ⟨⟨d + 1, by omega⟩, rfl, hj.symm⟩
      have h0 : 0 < i := Fin.lt_def.2 (by rw [Fin.val_zero]; omega)
      have q := ih i hi
      have e1 := above_self (w := w) (r := r) hij h0
      have e2 := above_ne (w := w) (r := r) hij
      refine pass i j hij ?_ ?_
      · cases hl : w.letter i with
        | true => rw [hl] at e1; rw [e1]; change _ = lam (w.S i); rw [S, hl]; rfl
        | false => rw [hl] at e2; exact (q.2 hl).2.trans e2.symm
      · cases hl : w.letter i with
        | true => rw [hl] at e2; exact (q.1 hl).2.trans e2.symm
        | false => rw [hl] at e1; rw [e1]; change _ = lam (w.S i); rw [S, hl]; rfl
  -- The outer corners.
  have out : ∀ (d : ℕ) (j : Fin (n + 1)), j.val = d →
      (w.letter j = true → lam (j, 0) = lam (0, 0)) ∧
      (w.letter j = false → lam (j, 1) = lam (0, 1)) := by
    intro d
    induction d using Nat.strong_induction_on with
    | _ d ih =>
      intro j hj
      by_cases hex : ∃ i, i < j ∧ w.letter i = w.letter j ∧
          ∀ m, i < m → w.letter m = w.letter i → j ≤ m
      · obtain ⟨i, h1, h2, h4⟩ := hex
        have q := sides (w.opp_outer ⟨h1, h2.symm, h4⟩)
        have p := ih i.val (by have := Fin.lt_def.1 h1; omega) i rfl
        constructor
        · intro hl
          rw [h2, hl] at q
          exact q.1.symm.trans (p.1 (h2.trans hl))
        · intro hl
          rw [h2, hl] at q
          exact q.2.trans (p.2 (h2.trans hl))
      · -- No crossing before `j` has its letter.
        have hno : ∀ i, w.letter i = w.letter j → j ≤ i := by
          intro i hi
          by_contra hc
          have hne : (Finset.univ.filter fun m => m < j ∧ w.letter m = w.letter j).Nonempty :=
            ⟨i, Finset.mem_filter.2 ⟨Finset.mem_univ _, not_le.1 hc, hi⟩⟩
          obtain ⟨-, a, b⟩ := Finset.mem_filter.1 (Finset.max'_mem _ hne)
          refine hex ⟨_, a, b, fun m hm hlm => ?_⟩
          by_contra hc'
          exact absurd (Finset.le_max' _ m (Finset.mem_filter.2
            ⟨Finset.mem_univ _, not_le.1 hc', hlm.trans b⟩)) (not_le.2 hm)
        constructor
        · intro hl
          exact (sides (w.opp_cap hl fun m hm => hno m (hm.trans hl.symm))).1.symm
        · intro hl
          obtain rfl : j = 0 := le_antisymm (hno 0 (w.first.trans hl.symm)) (Fin.zero_le _)
          rfl
  have hlam : lam = cornerLab w r := by
    funext ⟨i, k⟩
    rcases (Fin.zero_le i).eq_or_lt with rfl | h0
    · rw [cornerLab_zero]; fin_cases k <;> rfl
    · have hv : i.val = (i.val - 1) + 1 := by
        have := Fin.lt_def.1 h0; rw [Fin.val_zero] at this; omega
      have q := mid (i.val - 1) i hv
      have p := out i.val i rfl
      cases hl : w.letter i with
      | true =>
        have hS : r.reg i = lam (i, 3) := by change lam (w.S i) = _; rw [S, hl]; rfl
        rw [cornerLab_true r h0 hl]
        fin_cases k
        · exact p.1 hl
        · exact (q.1 hl).1
        · exact (q.1 hl).2
        · exact hS.symm
      | false =>
        have hS : r.reg i = lam (i, 2) := by change lam (w.S i) = _; rw [S, hl]; rfl
        rw [cornerLab_false r h0 hl]
        fin_cases k
        · exact (q.2 hl).1
        · exact p.2 hl
        · exact hS.symm
        · exact (q.2 hl).2
  refine ⟨r, ⟨h.cross 0, fun i h0 => ?_, ?_⟩, hlam⟩
  · have hc := h.cross i
    rw [hlam] at hc
    cases hl : w.letter i with
    | false => simp only [cornerLab_false r h0 hl] at hc; exact hc
    | true =>
      simp only [cornerLab_true r h0 hl] at hc
      change (r.outer true)⁻¹ * r.above w true i * ((r.above w false i)⁻¹ * r.reg i) = 1 at hc
      change (r.above w true i)⁻¹ * r.outer true * ((r.reg i)⁻¹ * r.above w false i) = 1
      have e : (r.above w false i)⁻¹ * r.reg i = ((r.outer true)⁻¹ * r.above w true i)⁻¹ :=
        eq_inv_of_mul_eq_one_right hc
      have e' : (r.reg i)⁻¹ * r.above w false i = (r.outer true)⁻¹ * r.above w true i := by
        rw [← inv_inj, ← e]; group
      rw [e']; group
  · have q := sides w.opp_cut
    rw [cut_sub_one] at q
    change lam (w.S (Fin.last n)) = _
    cases hl : w.letter (Fin.last n) with
    | false =>
      have hf : w.free = 0 := by rw [free, hl]; rfl
      rw [hl, hf, show half false false 0 = 2 by decide] at q
      rw [S, hl]; exact q.2
    | true =>
      have hf : w.free = 2 := by rw [free, hl]; rfl
      rw [hl, hf, show half true false 2 = 0 by decide] at q
      rw [S, hl]; exact q.1.symm

end Word

end QOU.Core.OctahedralGluing
