import MathlibExt.LRSymmetry.Defs

/-!
# Bender–Knuth involutions on a reading suffix

`bk k x T` applies the Bender–Knuth involution `σ_k` (swap the free `k`s and
free `(k+1)`s in each row) to the cells of `T` read strictly after the cell `x`
in the reverse reading order (rows top to bottom, each row right to left), or to
every cell when `x = none`. Freeness is measured in the whole of `T`: an entry
`k` is free if the cell directly below does not hold `k+1`; an entry `k+1` is
free if the cell directly above does not hold `k`.

Implementation: a moved cell (`BKMove`: after `x` and free) in row `r` becomes
`k` iff fewer than `bkUp r` (the number of moved `(k+1)`s of row `r`) moved
cells of row `r` lie to its left (`bkRank`). The moved cells are the same for
`T` and `bk k x T` (`bkMove_bk`), and in each row the moved `k`s precede the
moved `(k+1)`s (`bk_down_iff`), which gives the involution; the non-free `k`s
after `x` pair with the non-free `(k+1)`s directly below them (`bk_pair_card`),
which gives the weight swap.

Ref: Bender–Knuth (1972); Stembridge (2002), N5.
-/

namespace LittlewoodRichardson

open Finset

variable {n : ℕ} {nu la : YoungDiagram}

/-- Cell `d` is read strictly after `x` (every cell when `x = none`). -/
def After (x : Option (ℕ × ℕ)) (d : ℕ × ℕ) : Prop := ∀ y, x = some y → ¬ readLE d y

instance (x : Option (ℕ × ℕ)) (d : ℕ × ℕ) : Decidable (After x d) := by
  unfold After
  cases x with
  | none => exact isTrue (fun _ h => by cases h)
  | some y =>
    exact if h : readLE d y then isFalse (fun H => H y rfl h)
      else isTrue (fun y' hy => by cases hy; exact h)

/-- The hypotheses under which `bk k x T` is a semistandard involution swapping
    the weight of the suffix: `T` is semistandard; `x`, if given, is a cell of
    `T` holding `k+1`; and no cell after `x` holding `k+1` sits directly below a
    cell not after `x` holding `k`. -/
def BKAdmissible (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) : Prop :=
  k + 1 < n ∧ IsSSYT T ∧
  (∀ y, x = some y → ∃ c : SkewCell nu la, c.1 = y ∧ (T c : ℕ) = k + 1) ∧
  (∀ c d : SkewCell nu la, ¬ After x c.1 → After x d.1 → d.1 = (c.1.1 + 1, c.1.2) →
    (T c : ℕ) = k → (T d : ℕ) ≠ k + 1)

/-! ### Auxiliary order facts -/

theorem readLE_trans {a b c : ℕ × ℕ} (h1 : readLE a b) (h2 : readLE b c) : readLE a c := by
  unfold readLE at *; omega

theorem After.mono {x : Option (ℕ × ℕ)} {a b : ℕ × ℕ} (ha : After x a) (hab : readLE a b) :
    After x b :=
  fun y hy hb => ha y hy (readLE_trans hab hb)

theorem after_none (d : ℕ × ℕ) : After none d := fun _ h => by cases h

/-- A skew shape is convex: a cell between two skew cells (componentwise) is a
    skew cell. -/
theorem mem_skewCells_between {p q m : ℕ × ℕ} (hp : p ∈ skewCells nu la)
    (hq : q ∈ skewCells nu la) (h1 : p.1 ≤ m.1) (h2 : p.2 ≤ m.2) (h3 : m.1 ≤ q.1)
    (h4 : m.2 ≤ q.2) : m ∈ skewCells nu la := by
  simp only [skewCells, mem_sdiff, YoungDiagram.mem_cells] at hp hq ⊢
  exact ⟨nu.up_left_mem h3 h4 hq.1, fun hm => hp.2 (la.up_left_mem h1 h2 hm)⟩

/-! ### Free entries -/

/-- `c` holds a free `k` (no `k+1` directly below) or a free `k+1` (no `k`
    directly above) in `T`. -/
def BKFree (k : ℕ) (T : Filling n nu la) (c : SkewCell nu la) : Prop :=
  ((T c : ℕ) = k ∧ ∀ d : SkewCell nu la, d.1 = (c.1.1 + 1, c.1.2) → (T d : ℕ) ≠ k + 1) ∨
  ((T c : ℕ) = k + 1 ∧ ∀ d : SkewCell nu la, c.1 = (d.1.1 + 1, d.1.2) → (T d : ℕ) ≠ k)

instance (k : ℕ) (T : Filling n nu la) (c : SkewCell nu la) : Decidable (BKFree k T c) := by
  unfold BKFree; infer_instance

/-- The cells moved by `bk k x`: free entries read after `x`. -/
def BKMove (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) (c : SkewCell nu la) : Prop :=
  After x c.1 ∧ BKFree k T c

instance (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) (c : SkewCell nu la) :
    Decidable (BKMove k x T c) := by
  unfold BKMove; infer_instance

/-- The moved cells of row `r`. -/
def bkRow (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) (r : ℕ) :
    Finset (SkewCell nu la) :=
  univ.filter fun d => BKMove k x T d ∧ d.1.1 = r

/-- The number of moved cells of the row of `c` strictly to the left of `c`. -/
def bkRank (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) (c : SkewCell nu la) : ℕ :=
  ((bkRow k x T c.1.1).filter fun d => d.1.2 < c.1.2).card

/-- The number of moved `(k+1)`s in row `r`. -/
def bkUp (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) (r : ℕ) : ℕ :=
  ((bkRow k x T r).filter fun d => (T d : ℕ) = k + 1).card

/-- The number of moved `k`s in row `r`. -/
def bkDown (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) (r : ℕ) : ℕ :=
  ((bkRow k x T r).filter fun d => (T d : ℕ) = k).card

/-- The Bender–Knuth involution `σ_k` on the cells after `x`. -/
def bk (k : ℕ) (x : Option (ℕ × ℕ)) (T : Filling n nu la) : Filling n nu la := fun c =>
  if h : k + 1 < n ∧ BKMove k x T c then
    (if bkRank k x T c < bkUp k x T c.1.1 then ⟨k, Nat.lt_of_succ_lt h.1⟩ else ⟨k + 1, h.1⟩)
  else T c

section helpers

variable {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}

theorem BKFree.val {c : SkewCell nu la} (h : BKFree k T c) :
    (T c : ℕ) = k ∨ (T c : ℕ) = k + 1 := by
  rcases h with h | h
  · exact Or.inl h.1
  · exact Or.inr h.1

theorem BKFree.below {c : SkewCell nu la} (h : BKFree k T c) (hc : (T c : ℕ) = k)
    (d : SkewCell nu la) (hd : d.1 = (c.1.1 + 1, c.1.2)) : (T d : ℕ) ≠ k + 1 := by
  rcases h with h | h
  · exact h.2 d hd
  · omega

theorem BKFree.above {c : SkewCell nu la} (h : BKFree k T c) (hc : (T c : ℕ) = k + 1)
    (d : SkewCell nu la) (hd : c.1 = (d.1.1 + 1, d.1.2)) : (T d : ℕ) ≠ k := by
  rcases h with h | h
  · omega
  · exact h.2 d hd

theorem exists_below_of_not_free {c : SkewCell nu la} (hnf : ¬ BKFree k T c)
    (hc : (T c : ℕ) = k) :
    ∃ d : SkewCell nu la, d.1 = (c.1.1 + 1, c.1.2) ∧ (T d : ℕ) = k + 1 := by
  by_contra hne
  push_neg at hne
  exact hnf (Or.inl ⟨hc, hne⟩)

theorem exists_above_of_not_free {c : SkewCell nu la} (hnf : ¬ BKFree k T c)
    (hc : (T c : ℕ) = k + 1) :
    ∃ d : SkewCell nu la, c.1 = (d.1.1 + 1, d.1.2) ∧ (T d : ℕ) = k := by
  by_contra hne
  push_neg at hne
  exact hnf (Or.inr ⟨hc, hne⟩)

theorem bk_of_not {c : SkewCell nu la} (hc : ¬ BKMove k x T c) : bk k x T c = T c := by
  unfold bk; rw [dif_neg (fun h => hc h.2)]

theorem bk_val (hn : k + 1 < n) {c : SkewCell nu la} (hc : BKMove k x T c) :
    (bk k x T c : ℕ) = if bkRank k x T c < bkUp k x T c.1.1 then k else k + 1 := by
  unfold bk; rw [dif_pos ⟨hn, hc⟩]; split_ifs <;> rfl

theorem bk_val' (hn : k + 1 < n) {c : SkewCell nu la} (hc : BKMove k x T c) :
    (bk k x T c : ℕ) = k ∨ (bk k x T c : ℕ) = k + 1 := by
  rw [bk_val hn hc]; split_ifs
  · exact Or.inl rfl
  · exact Or.inr rfl

/-- In a column, a `k` above a `k+1` forces a `k+1` directly below the `k`. -/
theorem below_of_col (hT : IsSSYT T) {c d : SkewCell nu la} (h1 : c.1.2 = d.1.2)
    (h2 : c.1.1 < d.1.1) (hc : (T c : ℕ) = k) (hd : (T d : ℕ) = k + 1) :
    ∃ e : SkewCell nu la, e.1 = (c.1.1 + 1, c.1.2) ∧ (T e : ℕ) = k + 1 := by
  have hm : (c.1.1 + 1, c.1.2) ∈ skewCells nu la :=
    mem_skewCells_between c.2 d.2 (by simp) (by simp) (by simp; omega) (by simp; omega)
  refine ⟨⟨_, hm⟩, rfl, ?_⟩
  have h3 : (T c : ℕ) < T ⟨_, hm⟩ := hT.2 c ⟨_, hm⟩ rfl (by simp)
  have h4 : (T ⟨_, hm⟩ : ℕ) ≤ T d := by
    rcases Nat.lt_or_ge (c.1.1 + 1) d.1.1 with h | h
    · exact le_of_lt (hT.2 ⟨_, hm⟩ d h1 h)
    · have : (⟨_, hm⟩ : SkewCell nu la) = d :=
        Subtype.ext (Prod.ext (by simp; omega) (by simp [h1]))
      rw [this]
  omega

/-- In a column, a `k` above a `k+1` forces a `k` directly above the `k+1`. -/
theorem above_of_col (hT : IsSSYT T) {c d : SkewCell nu la} (h1 : c.1.2 = d.1.2)
    (h2 : c.1.1 < d.1.1) (hc : (T c : ℕ) = k) (hd : (T d : ℕ) = k + 1) :
    ∃ e : SkewCell nu la, d.1 = (e.1.1 + 1, e.1.2) ∧ (T e : ℕ) = k := by
  have hm : (d.1.1 - 1, d.1.2) ∈ skewCells nu la :=
    mem_skewCells_between c.2 d.2 (by simp; omega) (by simp; omega) (by simp) (by simp)
  refine ⟨⟨_, hm⟩, Prod.ext (by simp; omega) rfl, ?_⟩
  have h3 : (T ⟨_, hm⟩ : ℕ) < T d := hT.2 ⟨_, hm⟩ d rfl (by simp; omega)
  have h4 : (T c : ℕ) ≤ T ⟨_, hm⟩ := by
    rcases Nat.lt_or_ge c.1.1 (d.1.1 - 1) with h | h
    · exact le_of_lt (hT.2 c ⟨_, hm⟩ h1 h)
    · have : c = (⟨_, hm⟩ : SkewCell nu la) :=
        Subtype.ext (Prod.ext (by simp; omega) (by simp [h1]))
      rw [← this]
  omega

/-- The moved cells of `bk k x T` are those of `T`. -/
theorem bkMove_bk (hn : k + 1 < n) (hT : IsSSYT T) (c : SkewCell nu la) :
    BKMove k x (bk k x T) c ↔ BKMove k x T c := by
  constructor
  · rintro ⟨hA, hF⟩
    by_contra hc
    have hUc : bk k x T c = T c := bk_of_not hc
    apply hc
    refine ⟨hA, ?_⟩
    rcases hF with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [hUc] at h1
      refine Or.inl ⟨h1, fun d hd hTd => ?_⟩
      have hdM : ¬ BKMove k x T d := by
        rintro ⟨_, hdF⟩
        exact hdF.above hTd c hd h1
      exact h2 d hd (by rw [bk_of_not hdM]; exact hTd)
    · rw [hUc] at h1
      refine Or.inr ⟨h1, fun d hd hTd => ?_⟩
      have hdM : ¬ BKMove k x T d := by
        rintro ⟨_, hdF⟩
        exact hdF.below hTd c hd h1
      exact h2 d hd (by rw [bk_of_not hdM]; exact hTd)
  · rintro ⟨hA, hF⟩
    refine ⟨hA, ?_⟩
    have hv := hF.val
    rcases bk_val' hn ⟨hA, hF⟩ with hU | hU
    · refine Or.inl ⟨hU, fun d hd => ?_⟩
      have hlt : (T c : ℕ) < T d := hT.2 c d (by simp [hd]) (by simp [hd])
      have hdM : ¬ BKMove k x T d := by
        rintro ⟨_, hdF⟩
        have := hdF.val
        exact hF.below (by omega) d hd (by omega)
      rw [bk_of_not hdM]
      rcases hv with h | h
      · exact hF.below h d hd
      · omega
    · refine Or.inr ⟨hU, fun d hd => ?_⟩
      have hlt : (T d : ℕ) < T c := hT.2 d c (by simp [hd]) (by simp [hd])
      have hdM : ¬ BKMove k x T d := by
        rintro ⟨_, hdF⟩
        have := hdF.val
        exact hF.above (by omega) d hd (by omega)
      rw [bk_of_not hdM]
      rcases hv with h | h
      · omega
      · exact hF.above h d hd

theorem bkRow_bk (hn : k + 1 < n) (hT : IsSSYT T) (r : ℕ) :
    bkRow k x (bk k x T) r = bkRow k x T r := by
  ext d
  simp only [bkRow, mem_filter, mem_univ, true_and, bkMove_bk hn hT]

theorem bkRank_bk (hn : k + 1 < n) (hT : IsSSYT T) (c : SkewCell nu la) :
    bkRank k x (bk k x T) c = bkRank k x T c := by
  unfold bkRank; rw [bkRow_bk hn hT]

theorem bkRank_of_row {c : SkewCell nu la} {r : ℕ} (hc : c.1.1 = r) :
    bkRank k x T c = ((bkRow k x T r).filter fun e => e.1.2 < c.1.2).card := by
  unfold bkRank; rw [hc]

/-- Ranks in a finite set ordered by an injective key: exactly `min t |S|`
    elements have fewer than `t` predecessors. -/
theorem card_filter_rank_lt {α : Type*} [DecidableEq α] (S : Finset α) (g : α → ℕ)
    (hg : Set.InjOn g S) (t : ℕ) :
    (S.filter fun d => (S.filter fun e => g e < g d).card < t).card = min t S.card := by
  set φ : α → ℕ := fun d => (S.filter fun e => g e < g d).card with hφ
  have hmono : ∀ d ∈ S, ∀ d' ∈ S, g d < g d' → φ d < φ d' := by
    intro d hd d' hd' h
    apply Finset.card_lt_card
    rw [Finset.ssubset_iff_of_subset]
    · exact ⟨d, by simp [hd, h], by simp⟩
    · intro e he
      simp only [mem_filter] at he ⊢
      exact ⟨he.1, lt_trans he.2 h⟩
  have hinj : Set.InjOn φ S := by
    intro d hd d' hd' h
    rcases lt_trichotomy (g d) (g d') with h1 | h1 | h1
    · exact absurd h (hmono d hd d' hd' h1).ne
    · exact hg hd hd' h1
    · exact absurd h (hmono d' hd' d hd h1).ne'
  have himg : S.image φ = range S.card := by
    apply Finset.eq_of_subset_of_card_le
    · intro i hi
      simp only [mem_image] at hi
      obtain ⟨d, hd, rfl⟩ := hi
      simp only [mem_range]
      apply Finset.card_lt_card
      rw [Finset.ssubset_iff_of_subset (filter_subset _ _)]
      exact ⟨d, hd, by simp⟩
    · rw [card_range, card_image_of_injOn hinj]
  have h1 : (S.filter fun d => φ d < t).card = ((S.filter fun d => φ d < t).image φ).card :=
    (card_image_of_injOn (hinj.mono (by intro a ha; exact (mem_filter.1 ha).1))).symm
  have h2 : (S.filter fun d => φ d < t).image φ = (range S.card).filter fun i => i < t := by
    rw [← himg, filter_image]
  have h3 : (range S.card).filter (fun i => i < t) = range (min t S.card) := by
    ext i; simp only [mem_filter, mem_range]; omega
  rw [h1, h2, h3, card_range]

theorem card_rank_lt (r t : ℕ) :
    ((bkRow k x T r).filter fun d => bkRank k x T d < t).card = min t (bkRow k x T r).card := by
  have hinj : Set.InjOn (fun d : SkewCell nu la => d.1.2) (bkRow k x T r) := by
    intro d hd e he h
    simp only [Finset.mem_coe, bkRow, mem_filter, mem_univ, true_and] at hd he
    exact Subtype.ext (Prod.ext (hd.2.trans he.2.symm) h)
  rw [← card_filter_rank_lt _ _ hinj t]
  congr 1
  apply filter_congr
  intro d hd
  rw [bkRank_of_row (mem_filter.1 hd).2.2]

/-- Among the moved cells of a row, the `k`s come before the `(k+1)`s. -/
theorem bk_down_iff (hT : IsSSYT T) {c : SkewCell nu la} (hc : BKMove k x T c) :
    (T c : ℕ) = k ↔ bkRank k x T c < bkDown k x T c.1.1 := by
  constructor
  · intro hck
    have hmem : c ∈ (bkRow k x T c.1.1).filter fun d => (T d : ℕ) = k := by
      simp [bkRow, hc, hck]
    have hsub : ((bkRow k x T c.1.1).filter fun d => d.1.2 < c.1.2) ⊆
        ((bkRow k x T c.1.1).filter fun d => (T d : ℕ) = k).erase c := by
      intro d hd
      simp only [bkRow, mem_filter, mem_univ, true_and, mem_erase] at hd ⊢
      obtain ⟨⟨hdM, hdr⟩, hdc⟩ := hd
      refine ⟨fun h => by rw [h] at hdc; exact lt_irrefl _ hdc, ⟨hdM, hdr⟩, ?_⟩
      have h1 : (T d : ℕ) ≤ T c := hT.1 d c hdr hdc.le
      have h2 := hdM.2.val
      omega
    unfold bkRank bkDown
    calc _ ≤ _ := card_le_card hsub
      _ < _ := card_erase_lt_of_mem hmem
  · intro hlt
    rcases hc.2.val with h | h
    · exact h
    exfalso
    have hsub : ((bkRow k x T c.1.1).filter fun d => (T d : ℕ) = k) ⊆
        ((bkRow k x T c.1.1).filter fun d => d.1.2 < c.1.2) := by
      intro d hd
      simp only [bkRow, mem_filter, mem_univ, true_and] at hd ⊢
      refine ⟨hd.1, ?_⟩
      by_contra hcol
      have : (T c : ℕ) ≤ T d := hT.1 c d hd.1.2.symm (by omega)
      omega
    have := card_le_card hsub
    unfold bkRank at hlt
    unfold bkDown at hlt
    omega

theorem bkDown_add_bkUp (r : ℕ) :
    bkDown k x T r + bkUp k x T r = (bkRow k x T r).card := by
  have : (bkRow k x T r).filter (fun d => (T d : ℕ) = k + 1) =
      (bkRow k x T r).filter (fun d => ¬ (T d : ℕ) = k) := by
    apply filter_congr
    intro d hd
    simp only [bkRow, mem_filter, mem_univ, true_and] at hd
    have := hd.1.2.val
    omega
  unfold bkDown bkUp
  rw [this]
  exact filter_card_add_filter_neg_card_eq_card _

theorem bkUp_bk (hn : k + 1 < n) (hT : IsSSYT T) (r : ℕ) :
    bkUp k x (bk k x T) r = bkDown k x T r := by
  have hB : bkUp k x T r ≤ (bkRow k x T r).card := card_filter_le _ _
  have key := card_rank_lt (k := k) (x := x) (T := T) r (bkUp k x T r)
  have hsplit := filter_card_add_filter_neg_card_eq_card (s := bkRow k x T r)
    (fun d => bkRank k x T d < bkUp k x T r)
  have hsum := bkDown_add_bkUp (k := k) (x := x) (T := T) r
  have e : bkUp k x (bk k x T) r =
      ((bkRow k x T r).filter fun d => ¬ bkRank k x T d < bkUp k x T r).card := by
    conv_lhs => unfold bkUp
    rw [bkRow_bk hn hT]
    congr 1
    apply filter_congr
    intro d hd
    simp only [bkRow, mem_filter, mem_univ, true_and] at hd
    rw [bk_val hn hd.1, hd.2]
    by_cases h : bkRank k x T d < bkUp k x T r <;> simp [h]
  rw [e]
  rw [key, min_eq_left hB] at hsplit
  omega

/-- Counting by rows. -/
theorem card_eq_of_row {s t : Finset (SkewCell nu la)}
    (h : ∀ r, (s.filter fun c => c.1.1 = r).card = (t.filter fun c => c.1.1 = r).card) :
    s.card = t.card := by
  have hm : ∀ u : Finset (SkewCell nu la), Set.MapsTo (fun c : SkewCell nu la => c.1.1) ↑u
      ↑(univ.image fun c : SkewCell nu la => c.1.1) :=
    fun u c _ => Finset.mem_coe.2 (mem_image_of_mem _ (mem_univ c))
  rw [card_eq_sum_card_fiberwise (hm s), card_eq_sum_card_fiberwise (hm t)]
  exact sum_congr rfl fun r _ => h r

theorem bk_move_k (hn : k + 1 < n) :
    (univ.filter fun c => BKMove k x T c ∧ (bk k x T c : ℕ) = k).card =
      (univ.filter fun c => BKMove k x T c ∧ (T c : ℕ) = k + 1).card := by
  apply card_eq_of_row
  intro r
  have e1 : ((univ.filter fun c => BKMove k x T c ∧ (bk k x T c : ℕ) = k).filter
      fun c => c.1.1 = r) = (bkRow k x T r).filter fun c => bkRank k x T c < bkUp k x T r := by
    ext c
    simp only [mem_filter, mem_univ, true_and, bkRow]
    constructor
    · rintro ⟨⟨hM, hU⟩, hr⟩
      refine ⟨⟨hM, hr⟩, ?_⟩
      rw [bk_val hn hM, hr] at hU
      split_ifs at hU with h
      · exact h
      · omega
    · rintro ⟨⟨hM, hr⟩, hlt⟩
      refine ⟨⟨hM, ?_⟩, hr⟩
      rw [bk_val hn hM, hr, if_pos hlt]
  have e2 : ((univ.filter fun c => BKMove k x T c ∧ (T c : ℕ) = k + 1).filter
      fun c => c.1.1 = r) = (bkRow k x T r).filter fun c => (T c : ℕ) = k + 1 := by
    ext c; simp only [mem_filter, mem_univ, true_and, bkRow]; tauto
  rw [e1, e2, card_rank_lt]
  exact min_eq_left (card_filter_le _ _)

theorem bk_move_k1 (hn : k + 1 < n) :
    (univ.filter fun c => BKMove k x T c ∧ (bk k x T c : ℕ) = k + 1).card =
      (univ.filter fun c => BKMove k x T c ∧ (T c : ℕ) = k).card := by
  apply card_eq_of_row
  intro r
  have e1 : ((univ.filter fun c => BKMove k x T c ∧ (bk k x T c : ℕ) = k + 1).filter
      fun c => c.1.1 = r) =
        (bkRow k x T r).filter fun c => ¬ bkRank k x T c < bkUp k x T r := by
    ext c
    simp only [mem_filter, mem_univ, true_and, bkRow]
    constructor
    · rintro ⟨⟨hM, hU⟩, hr⟩
      refine ⟨⟨hM, hr⟩, ?_⟩
      rw [bk_val hn hM, hr] at hU
      split_ifs at hU with h
      · omega
      · exact h
    · rintro ⟨⟨hM, hr⟩, hlt⟩
      refine ⟨⟨hM, ?_⟩, hr⟩
      rw [bk_val hn hM, hr, if_neg hlt]
  have e2 : ((univ.filter fun c => BKMove k x T c ∧ (T c : ℕ) = k).filter
      fun c => c.1.1 = r) = (bkRow k x T r).filter fun c => (T c : ℕ) = k := by
    ext c; simp only [mem_filter, mem_univ, true_and, bkRow]; tauto
  rw [e1, e2]
  have hsplit := filter_card_add_filter_neg_card_eq_card (s := bkRow k x T r)
    (fun d => bkRank k x T d < bkUp k x T r)
  rw [card_rank_lt, min_eq_left (show bkUp k x T r ≤ _ from card_filter_le _ _)] at hsplit
  have hsum := bkDown_add_bkUp (k := k) (x := x) (T := T) r
  show _ = bkDown k x T r
  omega

/-- The cell directly below `c` (or `c` itself if there is none). -/
def cellBelow (c : SkewCell nu la) : SkewCell nu la :=
  if h : (c.1.1 + 1, c.1.2) ∈ skewCells nu la then ⟨_, h⟩ else c

/-- The cell directly above `c` (or `c` itself if there is none). -/
def cellAbove (c : SkewCell nu la) : SkewCell nu la :=
  if h : (c.1.1 - 1, c.1.2) ∈ skewCells nu la ∧ 1 ≤ c.1.1 then ⟨_, h.1⟩ else c

theorem cellBelow_eq {c d : SkewCell nu la} (hd : d.1 = (c.1.1 + 1, c.1.2)) :
    cellBelow c = d := by
  have hm : (c.1.1 + 1, c.1.2) ∈ skewCells nu la := by rw [← hd]; exact d.2
  unfold cellBelow; rw [dif_pos hm]; exact Subtype.ext hd.symm

theorem cellAbove_eq {c d : SkewCell nu la} (hd : d.1 = (c.1.1 + 1, c.1.2)) :
    cellAbove d = c := by
  have h1 : d.1.1 = c.1.1 + 1 := by rw [hd]
  have h2 : d.1.2 = c.1.2 := by rw [hd]
  have he : (d.1.1 - 1, d.1.2) = c.1 := Prod.ext (by simp; omega) (by simp [h2])
  have hm : (d.1.1 - 1, d.1.2) ∈ skewCells nu la := by rw [he]; exact c.2
  unfold cellAbove; rw [dif_pos ⟨hm, by omega⟩]; exact Subtype.ext he

/-- Non-free `k`s after `x` pair off with the non-free `(k+1)`s after `x`
    directly below them. -/
theorem bk_pair_card (h : BKAdmissible k x T) :
    (univ.filter fun c => After x c.1 ∧ ¬ BKMove k x T c ∧ (T c : ℕ) = k).card =
      (univ.filter fun c => After x c.1 ∧ ¬ BKMove k x T c ∧ (T c : ℕ) = k + 1).card := by
  obtain ⟨hn, hT, -, h4⟩ := h
  have fwd : ∀ c : SkewCell nu la, After x c.1 → ¬ BKMove k x T c → (T c : ℕ) = k →
      ∃ d : SkewCell nu la, d.1 = (c.1.1 + 1, c.1.2) ∧ (T d : ℕ) = k + 1 :=
    fun c hA hM hc => exists_below_of_not_free (fun hf => hM ⟨hA, hf⟩) hc
  have bwd : ∀ d : SkewCell nu la, After x d.1 → ¬ BKMove k x T d → (T d : ℕ) = k + 1 →
      ∃ c : SkewCell nu la, d.1 = (c.1.1 + 1, c.1.2) ∧ (T c : ℕ) = k :=
    fun d hA hM hd => exists_above_of_not_free (fun hf => hM ⟨hA, hf⟩) hd
  apply card_nbij' cellBelow cellAbove
  · intro c hc
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hc ⊢
    obtain ⟨hA, hM, hTc⟩ := hc
    obtain ⟨d, hd, hTd⟩ := fwd c hA hM hTc
    rw [cellBelow_eq hd]
    refine ⟨hA.mono (by unfold readLE; rw [hd]; simp), fun hdM => ?_, hTd⟩
    exact hdM.2.above hTd c hd hTc
  · intro d hd
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hd ⊢
    obtain ⟨hA, hM, hTd⟩ := hd
    obtain ⟨c, hc, hTc⟩ := bwd d hA hM hTd
    rw [cellAbove_eq hc]
    have hAc : After x c.1 := by
      by_contra hAc
      exact h4 c d hAc hA hc hTc hTd
    refine ⟨hAc, fun hcM => ?_, hTc⟩
    exact hcM.2.below hTc d hc hTd
  · intro c hc
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hc
    obtain ⟨hA, hM, hTc⟩ := hc
    obtain ⟨d, hd, -⟩ := fwd c hA hM hTc
    rw [cellBelow_eq hd, cellAbove_eq hd]
  · intro d hd
    simp only [coe_filter, mem_univ, true_and, Set.mem_setOf_eq] at hd
    obtain ⟨hA, hM, hTd⟩ := hd
    obtain ⟨c, hc, -⟩ := bwd d hA hM hTd
    rw [cellAbove_eq hc, cellBelow_eq hc]

end helpers



section helpers2

variable {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}

theorem bk_row_le (hn : k + 1 < n) (hT : IsSSYT T)
    (hx : ∀ y, x = some y → ∃ c : SkewCell nu la, c.1 = y ∧ (T c : ℕ) = k + 1)
    (c d : SkewCell nu la) (hr : c.1.1 = d.1.1) (hcol : c.1.2 ≤ d.1.2) :
    bk k x T c ≤ bk k x T d := by
  show (bk k x T c : ℕ) ≤ bk k x T d
  have hTcd : (T c : ℕ) ≤ T d := hT.1 c d hr hcol
  by_cases hc : BKMove k x T c <;> by_cases hd : BKMove k x T d
  · rw [bk_val hn hc, bk_val hn hd, ← hr]
    have : bkRank k x T c ≤ bkRank k x T d := by
      unfold bkRank; rw [hr]
      apply card_le_card
      intro e he
      simp only [mem_filter] at he ⊢
      exact ⟨he.1, by omega⟩
    split_ifs <;> omega
  · rw [bk_of_not hd]
    have hUc := bk_val' hn hc
    have hTc := hc.2.val
    by_contra hlt
    have hTd : (T d : ℕ) = k := by omega
    have hTck : (T c : ℕ) = k := by omega
    by_cases hAd : After x d.1
    · obtain ⟨e, he, hTe⟩ := exists_below_of_not_free (fun hf => hd ⟨hAd, hf⟩) hTd
      have he1 : e.1.1 = d.1.1 + 1 := by rw [he]
      have he2 : e.1.2 = d.1.2 := by rw [he]
      have hf : (c.1.1 + 1, c.1.2) ∈ skewCells nu la :=
        mem_skewCells_between c.2 e.2 (by simp) (by simp) (by simp; omega) (by simp; omega)
      have h1 : (T c : ℕ) < T ⟨_, hf⟩ := hT.2 c ⟨_, hf⟩ rfl (by simp)
      have h2 : (T ⟨_, hf⟩ : ℕ) ≤ T e := hT.1 ⟨_, hf⟩ e (by simp; omega) (by simp; omega)
      exact hc.2.below hTck ⟨_, hf⟩ rfl (by omega)
    · unfold After at hAd
      push_neg at hAd
      obtain ⟨y, hy, hdy⟩ := hAd
      obtain ⟨z, hz, hTz⟩ := hx y hy
      have hcy : ¬ readLE c.1 y := hc.1 y hy
      unfold readLE at hdy hcy
      have h3 : (T z : ℕ) ≤ T d := hT.1 z d (by rw [hz]; omega) (by rw [hz]; omega)
      omega
  · rw [bk_of_not hc]
    have hUd := bk_val' hn hd
    have hTd := hd.2.val
    by_contra hlt
    have hTc : (T c : ℕ) = k + 1 := by omega
    have hTdk : (T d : ℕ) = k + 1 := by omega
    have hAc : After x c.1 := hd.1.mono (by unfold readLE; omega)
    obtain ⟨e, he, hTe⟩ := exists_above_of_not_free (fun hf => hc ⟨hAc, hf⟩) hTc
    have he1 : c.1.1 = e.1.1 + 1 := by rw [he]
    have he2 : c.1.2 = e.1.2 := by rw [he]
    have hf : (e.1.1, d.1.2) ∈ skewCells nu la :=
      mem_skewCells_between e.2 d.2 (by simp) (by simp; omega) (by simp; omega) (by simp)
    have h1 : (T e : ℕ) ≤ T ⟨_, hf⟩ := hT.1 e ⟨_, hf⟩ rfl (by simp; omega)
    have h2 : (T ⟨_, hf⟩ : ℕ) < T d := hT.2 ⟨_, hf⟩ d rfl (by simp; omega)
    exact hd.2.above hTdk ⟨_, hf⟩ (Prod.ext (by simp; omega) rfl) (by omega)
  · rw [bk_of_not hc, bk_of_not hd]; exact hTcd

theorem bk_col_lt (hn : k + 1 < n) (hT : IsSSYT T)
    (c d : SkewCell nu la) (hcol : c.1.2 = d.1.2) (hr : c.1.1 < d.1.1) :
    bk k x T c < bk k x T d := by
  show (bk k x T c : ℕ) < bk k x T d
  have hTcd : (T c : ℕ) < T d := hT.2 c d hcol hr
  by_cases hc : BKMove k x T c <;> by_cases hd : BKMove k x T d
  · exfalso
    have := hc.2.val
    have := hd.2.val
    obtain ⟨e, he, hTe⟩ := below_of_col (k := k) hT hcol hr (by omega) (by omega)
    exact hc.2.below (by omega) e he hTe
  · rw [bk_of_not hd]
    have := bk_val' hn hc
    have := hc.2.val
    by_contra hlt
    obtain ⟨e, he, hTe⟩ := below_of_col (k := k) hT hcol hr (by omega) (by omega)
    exact hc.2.below (by omega) e he hTe
  · rw [bk_of_not hc]
    have := bk_val' hn hd
    have := hd.2.val
    by_contra hlt
    obtain ⟨e, he, hTe⟩ := above_of_col (k := k) hT hcol hr (by omega) (by omega)
    exact hd.2.above (by omega) e he hTe
  · rw [bk_of_not hc, bk_of_not hd]; exact hTcd

theorem bk_wt_k (h : BKAdmissible k x T) :
    (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (bk k x T c : ℕ) = k).card =
      (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k + 1).card := by
  have hn := h.1
  have s1 := filter_card_add_filter_neg_card_eq_card
    (s := univ.filter fun c : SkewCell nu la => After x c.1 ∧ (bk k x T c : ℕ) = k)
    (BKMove k x T)
  have s2 := filter_card_add_filter_neg_card_eq_card
    (s := univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k + 1)
    (BKMove k x T)
  have e1 : (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (bk k x T c : ℕ) = k).filter
      (BKMove k x T) = univ.filter fun c => BKMove k x T c ∧ (bk k x T c : ℕ) = k := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun ⟨⟨_, h2⟩, h3⟩ => ⟨h3, h2⟩, fun ⟨h3, h2⟩ => ⟨⟨h3.1, h2⟩, h3⟩⟩
  have e2 : (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k + 1).filter
      (BKMove k x T) = univ.filter fun c => BKMove k x T c ∧ (T c : ℕ) = k + 1 := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun ⟨⟨_, h2⟩, h3⟩ => ⟨h3, h2⟩, fun ⟨h3, h2⟩ => ⟨⟨h3.1, h2⟩, h3⟩⟩
  have e3 : (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (bk k x T c : ℕ) = k).filter
      (fun c => ¬ BKMove k x T c) =
        univ.filter fun c => After x c.1 ∧ ¬ BKMove k x T c ∧ (T c : ℕ) = k := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩; rw [bk_of_not h3] at h2; exact ⟨h1, h3, h2⟩
    · rintro ⟨h1, h3, h2⟩; rw [← bk_of_not (x := x) h3] at h2; exact ⟨⟨h1, h2⟩, h3⟩
  have e4 : (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k + 1).filter
      (fun c => ¬ BKMove k x T c) =
        univ.filter fun c => After x c.1 ∧ ¬ BKMove k x T c ∧ (T c : ℕ) = k + 1 := by
    ext c; simp only [mem_filter, mem_univ, true_and]; tauto
  rw [e1, e3] at s1
  rw [e2, e4] at s2
  have := bk_move_k (x := x) (T := T) hn
  have := bk_pair_card h
  omega

theorem bk_wt_k1 (h : BKAdmissible k x T) :
    (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (bk k x T c : ℕ) = k + 1).card =
      (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k).card := by
  have hn := h.1
  have s1 := filter_card_add_filter_neg_card_eq_card
    (s := univ.filter fun c : SkewCell nu la => After x c.1 ∧ (bk k x T c : ℕ) = k + 1)
    (BKMove k x T)
  have s2 := filter_card_add_filter_neg_card_eq_card
    (s := univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k)
    (BKMove k x T)
  have e1 : (univ.filter fun c : SkewCell nu la =>
      After x c.1 ∧ (bk k x T c : ℕ) = k + 1).filter (BKMove k x T) =
        univ.filter fun c => BKMove k x T c ∧ (bk k x T c : ℕ) = k + 1 := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun ⟨⟨_, h2⟩, h3⟩ => ⟨h3, h2⟩, fun ⟨h3, h2⟩ => ⟨⟨h3.1, h2⟩, h3⟩⟩
  have e2 : (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k).filter
      (BKMove k x T) = univ.filter fun c => BKMove k x T c ∧ (T c : ℕ) = k := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun ⟨⟨_, h2⟩, h3⟩ => ⟨h3, h2⟩, fun ⟨h3, h2⟩ => ⟨⟨h3.1, h2⟩, h3⟩⟩
  have e3 : (univ.filter fun c : SkewCell nu la =>
      After x c.1 ∧ (bk k x T c : ℕ) = k + 1).filter (fun c => ¬ BKMove k x T c) =
        univ.filter fun c => After x c.1 ∧ ¬ BKMove k x T c ∧ (T c : ℕ) = k + 1 := by
    ext c; simp only [mem_filter, mem_univ, true_and]
    constructor
    · rintro ⟨⟨h1, h2⟩, h3⟩; rw [bk_of_not h3] at h2; exact ⟨h1, h3, h2⟩
    · rintro ⟨h1, h3, h2⟩; rw [← bk_of_not (x := x) h3] at h2; exact ⟨⟨h1, h2⟩, h3⟩
  have e4 : (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (T c : ℕ) = k).filter
      (fun c => ¬ BKMove k x T c) =
        univ.filter fun c => After x c.1 ∧ ¬ BKMove k x T c ∧ (T c : ℕ) = k := by
    ext c; simp only [mem_filter, mem_univ, true_and]; tauto
  rw [e1, e3] at s1
  rw [e2, e4] at s2
  have := bk_move_k1 (x := x) (T := T) hn
  have := bk_pair_card h
  omega

end helpers2

theorem bk_isSSYT {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) : IsSSYT (bk k x T) := by
  obtain ⟨hn, hT, hx, -⟩ := h
  exact ⟨fun c d hr hcol => bk_row_le hn hT hx c d hr hcol,
    fun c d hcol hr => bk_col_lt hn hT c d hcol hr⟩

theorem bk_eq_of_not_after {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (c : SkewCell nu la) (hc : ¬ After x c.1) : bk k x T c = T c :=
  bk_of_not (fun h => hc h.1)

theorem bk_admissible {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) : BKAdmissible k x (bk k x T) := by
  refine ⟨h.1, bk_isSSYT h, ?_, ?_⟩
  · intro y hy
    obtain ⟨c, hc, hTc⟩ := h.2.2.1 y hy
    refine ⟨c, hc, ?_⟩
    have hnA : ¬ After x c.1 := fun hA => hA y hy (by rw [hc]; exact Or.inr ⟨rfl, le_rfl⟩)
    rw [bk_eq_of_not_after c hnA]; exact hTc
  · intro c d hc hd hcd hUc hUd
    rw [bk_eq_of_not_after c hc] at hUc
    have h4 := h.2.2.2 c d hc hd hcd hUc
    by_cases hdM : BKMove k x T d
    · have := hdM.2.val
      have : (T c : ℕ) < T d := h.2.1.2 c d (by simp [hcd]) (by simp [hcd])
      omega
    · rw [bk_of_not hdM] at hUd; exact h4 hUd

theorem bk_bk {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) : bk k x (bk k x T) = T := by
  obtain ⟨hn, hT, -, -⟩ := h
  funext c
  by_cases hc : BKMove k x T c
  · have hc' : BKMove k x (bk k x T) c := (bkMove_bk hn hT c).2 hc
    apply Fin.ext
    rw [bk_val hn hc', bkRank_bk hn hT, bkUp_bk hn hT]
    have h1 := bk_down_iff hT hc
    have h3 := hc.2.val
    split_ifs with h4
    · exact (h1.2 h4).symm
    · rcases h3 with h3 | h3
      · exact absurd (h1.1 h3) h4
      · exact h3.symm
  · rw [bk_of_not (mt (bkMove_bk hn hT c).1 hc), bk_of_not hc]

/-- On the suffix, `bk` swaps the number of `k`s and `(k+1)`s. -/
theorem bk_wt_after {k : ℕ} {x : Option (ℕ × ℕ)} {T : Filling n nu la}
    (h : BKAdmissible k x T) (i : Fin n) :
    (univ.filter fun c : SkewCell nu la => After x c.1 ∧ bk k x T c = i).card =
      (univ.filter fun c : SkewCell nu la => After x c.1 ∧
        T c = Equiv.swap (⟨k, by have := h.1; omega⟩ : Fin n) ⟨k + 1, h.1⟩ i).card := by
  have hn := h.1
  have conv : ∀ (U : Filling n nu la) (j : Fin n),
      (univ.filter fun c : SkewCell nu la => After x c.1 ∧ U c = j).card =
        (univ.filter fun c : SkewCell nu la => After x c.1 ∧ (U c : ℕ) = j).card := by
    intro U j; congr 1; ext c; simp [Fin.ext_iff]
  rw [Equiv.swap_apply_def]
  split_ifs with h1 h2
  · rw [conv, conv, h1]; exact bk_wt_k h
  · rw [conv, conv, h2]; exact bk_wt_k1 h
  · rw [conv, conv]
    congr 1
    apply filter_congr
    intro c _
    have h1' : (i : ℕ) ≠ k := fun e => h1 (Fin.ext e)
    have h2' : (i : ℕ) ≠ k + 1 := fun e => h2 (Fin.ext e)
    by_cases hM : BKMove k x T c
    · have := bk_val' hn hM
      have := hM.2.val
      constructor <;> rintro ⟨_, _⟩ <;> omega
    · rw [bk_of_not hM]

theorem wt_bk_none {k : ℕ} (hn : k + 1 < n) {T : Filling n nu la} (hT : IsSSYT T) :
    wt (bk k none T) = wt T ∘ Equiv.swap (⟨k, by omega⟩ : Fin n) ⟨k + 1, hn⟩ := by
  have hadm : BKAdmissible k none T :=
    ⟨hn, hT, (fun y hy => by cases hy), fun c _ hc _ _ _ => absurd (after_none c.1) hc⟩
  funext i
  have := bk_wt_after hadm i
  simp only [after_none, true_and] at this
  exact this

theorem ssytSum_comp_swap {R : Type*} [AddCommMonoid R] (nu la : YoungDiagram) (k : ℕ)
    (hn : k + 1 < n) (f : (Fin n → ℕ) → R) :
    ssytSum n nu la (fun w => f (w ∘ Equiv.swap (⟨k, by omega⟩ : Fin n) ⟨k + 1, hn⟩)) =
      ssytSum n nu la f := by
  have hadm : ∀ T : Filling n nu la, IsSSYT T → BKAdmissible k none T :=
    fun T hT => ⟨hn, hT, (fun y hy => by cases hy), fun c _ hc _ _ _ => absurd (after_none c.1) hc⟩
  unfold ssytSum
  apply Finset.sum_nbij' (bk k none) (bk k none)
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT ⊢
    exact bk_isSSYT (hadm T hT)
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT ⊢
    exact bk_isSSYT (hadm T hT)
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    exact bk_bk (hadm T hT)
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    exact bk_bk (hadm T hT)
  · intro T hT
    simp only [mem_filter, mem_univ, true_and] at hT
    rw [wt_bk_none hn hT]

/-- **Symmetry of the weight distribution**: the multiset of weights of the
    semistandard fillings of `ν / λ` is invariant under every permutation of the
    alphabet. (From `bk _ none` for adjacent transpositions, which generate
    `S_n`.) -/
theorem ssytSum_comp_perm {R : Type*} [AddCommMonoid R] (nu la : YoungDiagram)
    (σ : Equiv.Perm (Fin n)) (f : (Fin n → ℕ) → R) :
    ssytSum n nu la (fun w => f (w ∘ σ)) = ssytSum n nu la f := by
  cases n with
  | zero =>
    have : σ = 1 := Subsingleton.elim _ _
    subst this
    rfl
  | succ m =>
    let S : Submonoid (Equiv.Perm (Fin (m + 1))) :=
      { carrier := {σ | ∀ f : (Fin (m + 1) → ℕ) → R,
          ssytSum (m + 1) nu la (fun w => f (w ∘ σ)) = ssytSum (m + 1) nu la f}
        one_mem' := by
          simp only [Set.mem_setOf_eq]
          intro f
          rfl
        mul_mem' := by
          intro σ τ hσ hτ
          simp only [Set.mem_setOf_eq] at hσ hτ ⊢
          intro f
          rw [Equiv.Perm.coe_mul]
          exact (hσ (fun v => f (v ∘ τ))).trans (hτ f) }
    have hle : Submonoid.closure
        (Set.range fun i : Fin m => Equiv.swap i.castSucc i.succ) ≤ S := by
      rw [Submonoid.closure_le]
      rintro _ ⟨i, rfl⟩
      change ∀ f : (Fin (m + 1) → ℕ) → R, _
      intro f
      dsimp only
      have e1 : i.castSucc = ⟨i, by omega⟩ := Fin.ext rfl
      have e2 : i.succ = ⟨i + 1, by omega⟩ := Fin.ext rfl
      rw [e1, e2]
      exact ssytSum_comp_swap nu la (i : ℕ) (by omega) f
    have hσ : σ ∈ S := hle (by rw [Equiv.Perm.mclosure_swap_castSucc_succ]; trivial)
    exact hσ f

end LittlewoodRichardson
