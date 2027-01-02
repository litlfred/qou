import HeckeTemperleyLieb.SYTBranchingRule
import HeckeTemperleyLieb.TableauCells
import HeckeTemperleyLieb.RSKBurnsideTarget
import HeckeTemperleyLieb.StandardYoungTableauBot

/-!
# Counting standard tableaux with prescribed axial distances at `1, 3, 5, …`

Let `T` be a standard tableau of size `2m`. The seminormal generator `σ_k` acts diagonally on
the basis vector of `T` exactly when the cells of `k` and `k + 1` are adjacent, that is when the
axial distance `axialDist T k` is `1` (same row) or `-1` (same column). For a list
`ε = [ε_m, …, ε_1]` this file counts the tableaux with `axialDist T (2i - 1) = ε_i` for all `i`.

* `card_pattern_cons`: removing the two largest entries gives a recursion over pairs of corners;
* `card_pattern_eq_count`: the recursion on row lengths, a finite computation;
* `sum_pattern_six`: the eight counts for `m = 3`, over all shapes with six cells.
-/

set_option autoImplicit false

namespace QOU.Mathlib.DominoPattern

open YoungDiagram QOU.Mathlib QOU.SchurWeyl TableauCells

variable {μ : YoungDiagram}

theorem cellOf_insertMax_self (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : StandardYoungTableau (eraseCorner μ c hc)) :
    cellOf (insertMax c hc S) μ.cells.card = c :=
  cellOf_unique _ ((mem_cells _).mpr hc.1) (entry_insertMax_corner c hc S)

theorem cellOf_insertMax_of_lt (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : StandardYoungTableau (eraseCorner μ c hc)) {k : ℕ} (h1 : 1 ≤ k)
    (h2 : k < μ.cells.card) : cellOf (insertMax c hc S) k = cellOf S k := by
  have hcard := card_eraseCorner μ c hc
  have hk : k ∈ Set.Icc 1 (eraseCorner μ c hc).cells.card := ⟨h1, by omega⟩
  have hm := (mem_eraseCorner μ c hc _).mp ((mem_cells _).mp (cellOf_mem S hk))
  refine cellOf_unique _ ((mem_cells _).mpr hm.1) ?_
  change (if ((cellOf S k).1, (cellOf S k).2) = c then μ.cells.card
    else S.entry (cellOf S k).1 (cellOf S k).2) = k
  rw [if_neg hm.2, entry_cellOf S hk]

/-- `T` has axial distances `ε = [ε_m, …, ε_1]` at the entries `2m-1, …, 3, 1`. -/
def HasPattern : List ℤ → {μ : YoungDiagram} → StandardYoungTableau μ → Prop
  | [], _, _ => True
  | e :: l, _, T => axialDist T (2 * l.length + 1) = e ∧ HasPattern l T

theorem hasPattern_insertMax (c : ℕ × ℕ) (hc : IsCornerCell μ c)
    (S : StandardYoungTableau (eraseCorner μ c hc)) :
    ∀ l : List ℤ, 2 * l.length < μ.cells.card →
      (HasPattern l (insertMax c hc S) ↔ HasPattern l S)
  | [], _ => Iff.rfl
  | e :: l, h => by
    simp only [List.length_cons] at h
    simp only [HasPattern, axialDist]
    rw [cellOf_insertMax_of_lt c hc S (by omega) (by omega),
      cellOf_insertMax_of_lt c hc S (by omega) (by omega),
      hasPattern_insertMax c hc S l (by omega)]

/-- The number of standard tableaux of shape `μ` with pattern `l`. -/
noncomputable def card (l : List ℤ) (μ : YoungDiagram) : ℕ :=
  Nat.card {T : StandardYoungTableau μ // HasPattern l T}

instance (μ : YoungDiagram) : Finite (StandardYoungTableau μ) := inferInstance

/-- Tableaux of shape `μ` are pairs of a corner and a tableau of the smaller shape. -/
noncomputable def branch (hμ : 0 < μ.cells.card) :
    (Σ c : {c : ℕ × ℕ // IsCornerCell μ c}, StandardYoungTableau (eraseCorner μ c.1 c.2)) ≃
      StandardYoungTableau μ :=
  Equiv.ofBijective branchInv ⟨branchInv_injective, branchInv_surjective hμ⟩

theorem card_subtype_branch (hμ : 0 < μ.cells.card) (P : StandardYoungTableau μ → Prop) :
    Nat.card {T // P T} = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c},
      Nat.card {S : StandardYoungTableau (eraseCorner μ c.1 c.2) // P (insertMax c.1 c.2 S)} := by
  rw [← Nat.card_sigma]
  refine (Nat.card_congr ?_).symm
  exact { toFun := fun x => ⟨⟨x.1, x.2.1⟩, x.2.2⟩
          invFun := fun x => ⟨x.1.1, x.1.2, x.2⟩
          left_inv := fun _ => rfl
          right_inv := fun _ => rfl : _ ≃ {x : Σ c : {c : ℕ × ℕ // IsCornerCell μ c},
            StandardYoungTableau (eraseCorner μ c.1 c.2) // P (branchInv x)} }.trans
    ((branch hμ).subtypeEquiv fun _ => Iff.rfl)

/-- **Removing the two largest entries.** -/
theorem card_pattern_cons (e : ℤ) (l : List ℤ) (hμ : μ.cells.card = 2 * l.length + 2) :
    card (e :: l) μ = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c},
      ∑ d : {d : ℕ × ℕ // IsCornerCell (eraseCorner μ c.1 c.2) d},
        if axialDistance d.1 c.1 = e then card l (eraseCorner (eraseCorner μ c.1 c.2) d.1 d.2)
        else 0 := by
  rw [card, card_subtype_branch (by omega)]
  refine Finset.sum_congr rfl fun c _ => ?_
  have hc := card_eraseCorner μ c.1 c.2
  rw [card_subtype_branch (by omega)]
  refine Finset.sum_congr rfl fun d _ => ?_
  have hd := card_eraseCorner _ d.1 d.2
  have key : ∀ S : StandardYoungTableau (eraseCorner (eraseCorner μ c.1 c.2) d.1 d.2),
      HasPattern (e :: l) (insertMax c.1 c.2 (insertMax d.1 d.2 S)) ↔
        axialDistance d.1 c.1 = e ∧ HasPattern l S := fun S => by
    have h1 : cellOf (insertMax c.1 c.2 (insertMax d.1 d.2 S)) (2 * l.length + 1) = d.1 := by
      rw [cellOf_insertMax_of_lt _ _ _ (by omega) (by omega)]
      have := cellOf_insertMax_self d.1 d.2 S
      rwa [show (eraseCorner μ c.1 c.2).cells.card = 2 * l.length + 1 by omega] at this
    have h2 : cellOf (insertMax c.1 c.2 (insertMax d.1 d.2 S)) (2 * l.length + 1 + 1) = c.1 := by
      have := cellOf_insertMax_self c.1 c.2 (insertMax d.1 d.2 S)
      rwa [hμ] at this
    rw [HasPattern, axialDist, h1, h2, hasPattern_insertMax _ _ _ l (by omega),
      hasPattern_insertMax _ _ _ l (by omega)]
  split_ifs with h
  · exact Nat.card_congr (Equiv.subtypeEquivRight fun S => (key S).trans (and_iff_right h))
  · rw [Nat.card_eq_zero]
    exact Or.inl ⟨fun S => h ((key S.1).mp S.2).1⟩

/-! ## Row lengths -/

/-- Row `i` of the row-length function `r` ends in a corner. -/
def IsC (r : ℕ → ℕ) (i : ℕ) : Prop := r (i + 1) < r i

instance (r : ℕ → ℕ) (i : ℕ) : Decidable (IsC r i) := inferInstanceAs (Decidable (_ < _))

/-- Remove the last cell of row `i`. -/
def dec (r : ℕ → ℕ) (i : ℕ) : ℕ → ℕ := fun k => if k = i then r k - 1 else r k

theorem isCornerCell_iff (c : ℕ × ℕ) :
    IsCornerCell μ c ↔ IsC μ.rowLen c.1 ∧ c.2 = μ.rowLen c.1 - 1 := by
  obtain ⟨a, b⟩ := c
  simp only [IsCornerCell, IsC, mem_iff_lt_rowLen]
  have := μ.rowLen_anti a (a + 1) (Nat.le_succ _)
  omega

theorem rowLen_eraseCorner (c : ℕ × ℕ) (hc : IsCornerCell μ c) :
    (eraseCorner μ c hc).rowLen = dec μ.rowLen c.1 := by
  have h := (isCornerCell_iff c).mp hc
  have hlt := h.1
  unfold IsC at hlt
  funext i
  refine eq_of_forall_lt_iff fun j => ?_
  rw [← mem_iff_lt_rowLen, mem_eraseCorner, mem_iff_lt_rowLen, dec]
  obtain ⟨a, b⟩ := c
  simp only [ne_eq, Prod.mk.injEq] at h hlt ⊢
  split_ifs with hi
  · subst hi; omega
  · constructor
    · exact fun h => h.1
    · exact fun h => ⟨h, fun h' => hi h'.1⟩

theorem row_lt_card {c : ℕ × ℕ} (hc : c ∈ μ) : c.1 < μ.cells.card := by
  have hsub : (Finset.range (c.1 + 1)).image (fun i => (i, 0)) ⊆ μ.cells := fun x hx => by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hx
    exact (mem_cells _).mpr (μ.up_left_mem (Nat.lt_succ_iff.mp (Finset.mem_range.mp hi))
      (Nat.zero_le _) hc)
  have := Finset.card_le_card hsub
  rw [Finset.card_image_of_injective _ (fun a b h => (Prod.mk.inj h).1), Finset.card_range] at this
  omega

/-- A sum over corners is a sum over rows. -/
theorem sum_corners {K : ℕ} (hK : μ.cells.card ≤ K) (F : ℕ × ℕ → ℕ) :
    ∑ c : {c : ℕ × ℕ // IsCornerCell μ c}, F c.1 =
      ∑ i ∈ Finset.range K, if IsC μ.rowLen i then F (i, μ.rowLen i - 1) else 0 := by
  rw [← Finset.sum_filter]
  refine Finset.sum_bij (fun c _ => c.1.1) (fun c _ => ?_) (fun c _ d _ h => ?_) (fun i hi => ?_)
    (fun c _ => ?_)
  · exact Finset.mem_filter.mpr ⟨Finset.mem_range.mpr ((row_lt_card c.2.1).trans_le hK),
      ((isCornerCell_iff _).mp c.2).1⟩
  · have h : c.1.1 = d.1.1 := h
    refine Subtype.ext (Prod.ext h ?_)
    rw [((isCornerCell_iff _).mp c.2).2, ((isCornerCell_iff _).mp d.2).2, h]
  · exact ⟨⟨(i, μ.rowLen i - 1), (isCornerCell_iff _).mpr ⟨(Finset.mem_filter.mp hi).2, rfl⟩⟩,
      Finset.mem_univ _, rfl⟩
  · rw [← ((isCornerCell_iff _).mp c.2).2]

/-- The recursion on row lengths: `K` bounds the number of rows. -/
def count (K : ℕ) : List ℤ → (ℕ → ℕ) → ℕ
  | [], _ => 1
  | e :: l, r => ∑ i ∈ Finset.range K, if IsC r i then
      ∑ j ∈ Finset.range K, if IsC (dec r i) j then
        if axialDistance (j, dec r i j - 1) (i, r i - 1) = e then count K l (dec (dec r i) j)
        else 0 else 0 else 0

theorem card_pattern_eq_count (K : ℕ) : ∀ (l : List ℤ) (μ : YoungDiagram),
    μ.cells.card = 2 * l.length → μ.cells.card ≤ K → card l μ = count K l μ.rowLen
  | [], μ, h, _ => by
    have h0 : μ.cells = ∅ := Finset.card_eq_zero.mp (by simpa using h)
    have h1 : μ = ⊥ := YoungDiagram.ext (by rw [h0]; rfl)
    subst h1
    rw [count, ← numStandardYoungTableaux_bot, numStandardYoungTableaux_eq_natCard]
    exact Nat.card_congr (Equiv.subtypeUnivEquiv fun _ => trivial)
  | e :: l, μ, h, hK => by
    rw [List.length_cons] at h
    rw [card_pattern_cons e l (by omega), count]
    have hin : ∀ c : {c : ℕ × ℕ // IsCornerCell μ c},
        (∑ d : {d : ℕ × ℕ // IsCornerCell (eraseCorner μ c.1 c.2) d},
          if axialDistance d.1 c.1 = e then
            card l (eraseCorner (eraseCorner μ c.1 c.2) d.1 d.2) else 0) =
        ∑ j ∈ Finset.range K, if IsC (dec μ.rowLen c.1.1) j then
          if axialDistance (j, dec μ.rowLen c.1.1 j - 1) c.1 = e then
            count K l (dec (dec μ.rowLen c.1.1) j) else 0 else 0 := fun c => by
      have hc := card_eraseCorner μ c.1 c.2
      rw [← rowLen_eraseCorner c.1 c.2, ← sum_corners (by omega) (fun d =>
        if axialDistance d c.1 = e then
          count K l (dec (eraseCorner μ c.1 c.2).rowLen d.1) else 0)]
      refine Finset.sum_congr rfl fun d _ => ?_
      have hd := card_eraseCorner _ d.1 d.2
      rw [card_pattern_eq_count K l _ (by omega) (by omega), rowLen_eraseCorner]
    rw [Finset.sum_congr rfl fun c _ => hin c]
    exact sum_corners hK (fun c => ∑ j ∈ Finset.range K, if IsC (dec μ.rowLen c.1) j then
          if axialDistance (j, dec μ.rowLen c.1 j - 1) c = e then
            count K l (dec (dec μ.rowLen c.1) j) else 0 else 0)

/-! ## Summing over partitions -/

/-- Row lengths read from the list of parts. -/
def rows (w : List ℕ) (i : ℕ) : ℕ := w.getD i 0

theorem rowLen_partitionShape {n : ℕ} (p : Nat.Partition n) :
    (partitionShape p).rowLen = rows (p.parts.sort (· ≥ ·)) := by
  funext i
  refine eq_of_forall_lt_iff fun j => ?_
  rw [← mem_iff_lt_rowLen, partitionShape, mem_ofRowLens, rows, List.getD_eq_getElem?_getD]
  constructor
  · rintro ⟨h1, h2⟩
    simpa [List.getElem?_eq_getElem h1] using h2
  · intro h
    by_cases h1 : i < (p.parts.sort (· ≥ ·)).length
    · exact ⟨h1, by simpa [List.getElem?_eq_getElem h1] using h⟩
    · simp [List.getElem?_eq_none (not_lt.mp h1)] at h

/-- The weakly decreasing lists of positive integers `≤ m` with sum `n` (`f` is a bound on the
length). -/
def lists : ℕ → ℕ → ℕ → List (List ℕ)
  | 0, n, _ => if n = 0 then [[]] else []
  | f + 1, n, m => (if n = 0 then [[]] else []) ++ (List.range m).flatMap fun a =>
      if a + 1 ≤ n then (lists f (n - (a + 1)) (a + 1)).map (List.cons (a + 1)) else []

theorem mem_lists : ∀ (f n m : ℕ) (w : List ℕ), w.Pairwise (· ≥ ·) → (∀ a ∈ w, 0 < a ∧ a ≤ m) →
    w.sum = n → w.length ≤ f → w ∈ lists f n m
  | 0, n, m, w, _, _, h3, h4 => by
    obtain rfl := List.length_eq_zero_iff.mp (Nat.le_zero.mp h4)
    simp only [List.sum_nil] at h3
    simp [lists, ← h3]
  | f + 1, n, m, [], _, _, h3, _ => by
    simp only [List.sum_nil] at h3
    simp [lists, ← h3]
  | f + 1, n, m, a :: t, h1, h2, h3, h4 => by
    obtain ⟨h11, h12⟩ := List.pairwise_cons.mp h1
    have ha := h2 a List.mem_cons_self
    rw [List.sum_cons] at h3
    rw [List.length_cons] at h4
    refine List.mem_append_right _ (List.mem_flatMap.mpr
      ⟨a - 1, List.mem_range.mpr (by omega), ?_⟩)
    rw [Nat.sub_add_cancel ha.1, if_pos (by omega)]
    exact List.mem_map.mpr ⟨t, mem_lists f _ _ t h12
      (fun b hb => ⟨(h2 b (List.mem_cons_of_mem _ hb)).1, h11 b hb⟩) (by omega) (by omega), rfl⟩

/-- A sum over the partitions of `n` is a sum over the list `lists n n n`. -/
theorem sum_partition {n : ℕ} (F : List ℕ → ℕ)
    (hs : ∀ w ∈ (lists n n n).toFinset, w.Pairwise (· ≥ ·) ∧ (∀ a ∈ w, 0 < a) ∧ w.sum = n) :
    ∑ p : Nat.Partition n, F (p.parts.sort (· ≥ ·)) = ∑ w ∈ (lists n n n).toFinset, F w := by
  refine Finset.sum_bij (fun p _ => p.parts.sort (· ≥ ·)) (fun p _ => ?_) (fun p _ p' _ h => ?_)
    (fun w hw => ?_) (fun _ _ => rfl)
  · have hsum : (p.parts.sort (· ≥ ·)).sum = n := by
      rw [← Multiset.sum_coe, Multiset.sort_eq, p.parts_sum]
    have hpos : ∀ a ∈ p.parts.sort (· ≥ ·), 0 < a := fun a ha =>
      p.parts_pos ((Multiset.mem_sort _).mp ha)
    refine List.mem_toFinset.mpr (mem_lists _ _ _ _ (Multiset.pairwise_sort _ _)
      (fun a ha => ⟨hpos a ha, hsum ▸ List.single_le_sum (fun _ _ => Nat.zero_le _) a ha⟩)
      hsum ?_)
    conv_rhs => rw [← hsum]
    exact List.length_le_sum_of_one_le _ hpos
  · have h' := congrArg (fun w : List ℕ => (w : Multiset ℕ)) h
    simp only [Multiset.sort_eq] at h'
    exact Nat.Partition.ext h'
  · obtain ⟨h1, h2, h3⟩ := hs w hw
    refine ⟨⟨w, fun {a} ha => h2 a (Multiset.mem_coe.mp ha), by rw [Multiset.sum_coe, h3]⟩,
      Finset.mem_univ _, ?_⟩
    exact List.Perm.eq_of_pairwise (fun _ _ _ _ h₁ h₂ => antisymm h₁ h₂) (Multiset.pairwise_sort _ _) h1 (Multiset.coe_eq_coe.mp (Multiset.sort_eq _ _))

/-- The number of tableaux with a given pattern, over all shapes with `n = 2m` cells. -/
theorem sum_card (l : List ℤ) {n : ℕ} (hn : n = 2 * l.length)
    (hcard : ∀ p : Nat.Partition n, (partitionShape p).cells.card = n)
    (hs : ∀ w ∈ (lists n n n).toFinset, w.Pairwise (· ≥ ·) ∧ (∀ a ∈ w, 0 < a) ∧ w.sum = n) :
    ∑ p : Nat.Partition n, card l (partitionShape p) =
      ∑ w ∈ (lists n n n).toFinset, count n l (rows w) := by
  rw [← sum_partition (fun w => count n l (rows w)) hs]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [← rowLen_partitionShape]
  exact card_pattern_eq_count _ l _ ((hcard p).trans hn) (hcard p).le

theorem lists_six : ∀ w ∈ (lists 6 6 6).toFinset,
    w.Pairwise (· ≥ ·) ∧ (∀ a ∈ w, 0 < a) ∧ w.sum = 6 := by
  decide +kernel

/-- The number of times the pattern `(d₁, d₃, d₅)` occurs among the tableaux with six cells. -/
@[irreducible] def multiplicity (d : ℤ × ℤ × ℤ) : ℕ :=
  ∑ w ∈ (lists 6 6 6).toFinset, count 6 [d.2.2, d.2.1, d.1] (rows w)

/-- **The eight counts for six cells.** -/
theorem multiplicity_six :
    multiplicity (1, 1, 1) = 4 ∧ multiplicity (-1, 1, 1) = 2 ∧ multiplicity (1, -1, 1) = 1 ∧
    multiplicity (1, 1, -1) = 3 ∧ multiplicity (-1, -1, 1) = 3 ∧ multiplicity (-1, 1, -1) = 1 ∧
    multiplicity (1, -1, -1) = 2 ∧ multiplicity (-1, -1, -1) = 4 := by
  unfold multiplicity
  decide +kernel

/-- **Diagonal means adjacent.** The entries `k`, `k + 1` cannot be exchanged exactly when
their axial distance is `1` or `-1`. -/
theorem not_swapAdmissible_iff (T : StandardYoungTableau μ) {k : ℕ}
    (hk : k ∈ Set.Icc 1 μ.cells.card) (hk' : k + 1 ∈ Set.Icc 1 μ.cells.card) :
    ¬ SwapAdmissible T k ↔ axialDist T k = 1 ∨ axialDist T k = -1 := by
  constructor
  · intro h
    rcases axialDist_trichotomy T hk hk' with h1 | h1 | h1
    exacts [Or.inl h1, Or.inr h1, absurd h1 h]
  · rintro h ⟨h1, h2⟩
    have hm₁ : ((cellOf T k).1, (cellOf T k).2) ∈ μ := (mem_cells _).mp (cellOf_mem T hk)
    have hm₂ : ((cellOf T (k + 1)).1, (cellOf T (k + 1)).2) ∈ μ :=
      (mem_cells _).mp (cellOf_mem T hk')
    have he₁ : T.entry (cellOf T k).1 (cellOf T k).2 = k := entry_cellOf T hk
    have he₂ : T.entry (cellOf T (k + 1)).1 (cellOf T (k + 1)).2 = k + 1 := entry_cellOf T hk'
    rw [axialDist] at h
    generalize cellOf T k = c at *
    generalize cellOf T (k + 1) = d at *
    obtain ⟨a, b⟩ := c
    obtain ⟨a', b'⟩ := d
    simp only [axialDistance, cellContent] at *
    rcases lt_or_gt_of_ne h1 with ha | ha <;> rcases lt_or_gt_of_ne h2 with hb | hb
    · have hm := μ.up_left_mem ha.le (le_refl b') hm₂
      have e1 := T.row_strict hb hm
      have e2 : T.entry a b' < T.entry a' b' := T.toSsyt.col_strict ha hm₂
      omega
    · omega
    · omega
    · have hm := μ.up_left_mem ha.le (le_refl b) hm₁
      have e1 := T.row_strict hb hm
      have e2 : T.entry a' b < T.entry a b := T.toSsyt.col_strict ha hm₁
      omega

end QOU.Mathlib.DominoPattern
