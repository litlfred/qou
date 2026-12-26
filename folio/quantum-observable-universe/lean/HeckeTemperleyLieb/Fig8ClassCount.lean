import HeckeTemperleyLieb.Fig8SeminormalTrace
import HeckeTemperleyLieb.SeminormalCornerTrace
import HeckeTemperleyLieb.NumSYTPos
import HeckeTemperleyLieb.SkewSYT
import MathlibExt.ListSorted

/-!
# `QOU.SchurWeyl.Fig8ClassCount`: the figure-eight classes are skew tableau counts

`Fig8SeminormalTrace.fig8Trace_eq` writes `tr ρ_μ((σ₁σ₂⁻¹)²)` through the numbers of
standard tableaux of shape `μ` whose entries `1, 2, 3` fill the row, the column, or the hook
`(0,0),(0,1),(1,0)`. This file shows that each of these numbers is `f^{μ/ν}`, the number of
standard tableaux of skew shape `μ/ν` for `ν = (3), (1,1,1), (2,1)`, as computed by the
corner recursion `QOU.Archimedean.SkewSYT.skewSYTCount` (Sagan, Prop. 3.7.1).

The argument is the branching rule with the pattern held fixed. For `|μ| ≥ 4` the top entry
sits on a removable corner and re-inserting it moves none of `1, 2, 3`
(`card_patSet_branching`); a corner inside `ν` leaves no tableau
(`patSet_eraseCorner_eq_empty`); on three cells exactly one tableau carries the pattern
(`card_patSet_eq_one`). The list-of-row-lengths side obeys the same recursion
(`CellsRel.removeCorner`, `mem_skewCorners_iff`), so induction on `|μ| - 3` matches the two
(`card_patSet_eq_skewSYTCount`). `fig8Trace_ofRowLens` is the resulting trace formula.

No `Matrix`; generic `CommRing` with `q` and `1 - q⁴` units.

Ref: [hoefsmit1974]; [sagan2001] Proposition 3.7.1.
-/

namespace QOU.SchurWeyl

open QOU.Mathlib (StandardYoungTableau)
open QOU.Mathlib TableauCells

namespace Fig8ClassCount

open Fig8SeminormalTrace SeminormalRep

variable {μ : YoungDiagram}

/-- The standard tableaux of shape `μ` carrying `1, 2, 3` at `(0,0)`, `c₂`, `c₃`. -/
noncomputable def patSet (μ : YoungDiagram) (c₂ c₃ : ℕ × ℕ) : Finset (StandardYoungTableau μ) :=
  Finset.univ.filter fun T => cellOf T 2 = c₂ ∧ cellOf T 3 = c₃

/-- **Branching for a fixed pattern.** For `|μ| ≥ 4` the top entry sits on a corner, and
re-inserting it moves none of `1, 2, 3`, so the pattern count of `μ` is the sum over corners
`c` of the pattern counts of `μ ∖ c`. -/
theorem card_patSet_branching (c₂ c₃ : ℕ × ℕ) (hμ : 4 ≤ μ.cells.card) :
    (patSet μ c₂ c₃).card
      = ∑ c : {c : ℕ × ℕ // IsCornerCell μ c}, (patSet (eraseCorner μ c.1 c.2) c₂ c₃).card := by
  simp only [patSet, Finset.card_filter]
  rw [← (branchEquiv (μ := μ) (by omega)).sum_comp, Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun S _ => ?_
  have hc := card_eraseCorner μ c.1 c.2
  rw [branchEquiv_apply, cellOf_insertMax c.1 c.2 S ⟨by norm_num, by omega⟩,
    cellOf_insertMax c.1 c.2 S ⟨by norm_num, by omega⟩]

/-- On a three-cell diagram a tableau is fixed by where `1, 2, 3` sit. -/
theorem eq_of_pattern (hcard : μ.cells.card = 3) {T₁ T₂ : StandardYoungTableau μ}
    (h2 : cellOf T₁ 2 = cellOf T₂ 2) (h3 : cellOf T₁ 3 = cellOf T₂ 3) : T₁ = T₂ := by
  refine syt_ext_on_cells fun i j hij => ?_
  have he : T₁.entry i j ∈ Set.Icc 1 μ.cells.card :=
    T₁.mapsTo_cells (StandardYoungTableau.mem_coe_cells hij)
  have hc : cellOf T₁ (T₁.entry i j) = (i, j) :=
    cellOf_unique T₁ ((YoungDiagram.mem_cells _).mpr hij) rfl
  have hk : cellOf T₂ (T₁.entry i j) = (i, j) := by
    rw [← hc]
    obtain ⟨he1, he3⟩ := he
    rw [hcard] at he3
    interval_cases h : T₁.entry i j
    · rw [cellOf_one T₁ (by omega), cellOf_one T₂ (by omega)]
    · exact h2.symm
    · exact h3.symm
  have := entry_cellOf T₂ he
  rw [hk] at this
  exact this.symm

/-- **Base case.** On a three-cell diagram that realises the pattern, exactly one tableau does. -/
theorem card_patSet_eq_one (c₂ c₃ : ℕ × ℕ) (hcard : μ.cells.card = 3)
    (hex : ∃ T : StandardYoungTableau μ, cellOf T 2 = c₂ ∧ cellOf T 3 = c₃) :
    (patSet μ c₂ c₃).card = 1 := by
  obtain ⟨T, hT⟩ := hex
  refine Finset.card_eq_one.mpr ⟨T, Finset.eq_singleton_iff_unique_mem.mpr ⟨?_, ?_⟩⟩
  · simpa [patSet] using hT
  · intro U hU
    simp only [patSet, Finset.mem_filter, Finset.mem_univ, true_and] at hU
    exact eq_of_pattern hcard (hU.1.trans hT.1.symm) (hU.2.trans hT.2.symm)

/-- **A corner inside the pattern leaves no tableau.** If the removed corner is one of the cells
of `1, 2, 3`, no tableau of `μ ∖ c` can carry the pattern. -/
theorem patSet_eraseCorner_eq_empty (c₂ c₃ : ℕ × ℕ) {c : ℕ × ℕ} (hc : IsCornerCell μ c)
    (hcard : 3 ≤ (eraseCorner μ c hc).cells.card) (hcν : c = (0, 0) ∨ c = c₂ ∨ c = c₃) :
    patSet (eraseCorner μ c hc) c₂ c₃ = ∅ := by
  refine Finset.eq_empty_of_forall_notMem fun T hT => ?_
  simp only [patSet, Finset.mem_filter, Finset.mem_univ, true_and] at hT
  have hmem : ∀ k ∈ Set.Icc 1 (eraseCorner μ c hc).cells.card, cellOf T k ≠ c := fun k hk h =>
    ((mem_eraseCorner μ c hc _).mp ((YoungDiagram.mem_cells _).mp (cellOf_mem T hk))).2 h
  rcases hcν with rfl | rfl | rfl
  · exact hmem 1 ⟨le_rfl, by omega⟩ (cellOf_one T (by omega))
  · exact hmem 2 ⟨by norm_num, by omega⟩ hT.1
  · exact hmem 3 ⟨by norm_num, by omega⟩ hT.2

/-! ## Lists of row lengths and Young diagrams -/

section Bridge

open QOU.Archimedean.SkewSYT

/-- `P` and `μ` have the same cells. -/
def CellsRel (P : Archimedean.SkewSYT.Partition) (μ : YoungDiagram) : Prop :=
  ∀ i j, (⟨i, j⟩ : Cell) ∈ P.cells ↔ (i, j) ∈ μ

theorem mem_cells_iff_part (P : Archimedean.SkewSYT.Partition) (i j : ℕ) :
    (⟨i, j⟩ : Cell) ∈ P.cells ↔ j < P.part i := by
  rw [mem_cells]
  refine ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  by_contra hi
  push_neg at hi
  have : P.part i = 0 := by
    simp only [Archimedean.SkewSYT.Partition.part, Partition.length] at hi ⊢
    rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none hi, Option.getD_none]
  omega

theorem CellsRel.mem_iff {P : Archimedean.SkewSYT.Partition} (h : CellsRel P μ) (i j : ℕ) :
    (i, j) ∈ μ ↔ j < P.part i := (h i j).symm.trans (mem_cells_iff_part P i j)

theorem CellsRel.size_eq {P : Archimedean.SkewSYT.Partition} (h : CellsRel P μ) :
    P.size = μ.cells.card := by
  rw [← Archimedean.SkewSYT.Partition.cells_card_eq_size_proved]
  refine Finset.card_bij (fun c _ => (c.row, c.col)) (fun c hc => ?_) (fun a _ b _ hab => ?_)
    (fun x hx => ⟨⟨x.1, x.2⟩, (h x.1 x.2).mpr ((YoungDiagram.mem_cells _).mp hx), rfl⟩)
  · obtain ⟨i, j⟩ := c
    exact (YoungDiagram.mem_cells _).mpr ((h i j).mp hc)
  · obtain ⟨a1, a2⟩ := a; obtain ⟨b1, b2⟩ := b
    simp only [Prod.mk.injEq] at hab
    rw [hab.1, hab.2]

/-- The skew corners of `P / N` are the removable corners of `μ` outside `ν`. -/
theorem mem_skewCorners_iff {P N : Archimedean.SkewSYT.Partition} {ν : YoungDiagram}
    (hP : CellsRel P μ) (hN : CellsRel N ν) (i j : ℕ) :
    (⟨i, j⟩ : Cell) ∈ skewCorners P N ↔ IsCornerCell μ (i, j) ∧ (i, j) ∉ ν := by
  simp only [skewCorners, skewCells, Finset.mem_filter, Finset.mem_sdiff, IsCornerCell]
  rw [hP, hN, hP, hN, hP, hN]
  have hr : (i, j + 1) ∈ ν → (i, j) ∈ ν := ν.up_left_mem le_rfl (Nat.le_succ j)
  have hd : (i + 1, j) ∈ ν → (i, j) ∈ ν := ν.up_left_mem (Nat.le_succ i) le_rfl
  tauto

/-- Removing a corner of `μ` from the row lengths removes that cell. -/
theorem CellsRel.removeCorner {P : Archimedean.SkewSYT.Partition} (hP : CellsRel P μ) {i₀ j₀ : ℕ}
    (hc : IsCornerCell μ (i₀, j₀)) :
    CellsRel (P.removeCorner i₀) (eraseCorner μ (i₀, j₀) hc) := by
  obtain ⟨h0, h1, h2⟩ := hc
  rw [hP.mem_iff] at h0 h1 h2
  dsimp only at h0 h1 h2
  have hpart : P.part i₀ = j₀ + 1 := by omega
  have hnext : P.part (i₀ + 1) ≤ j₀ := by omega
  set M := P.parts.mapIdx fun i p => if i = i₀ then p - 1 else p with hM
  have hMd : ∀ i, M.getD i 0 = if i = i₀ then P.part i - 1 else P.part i := by
    intro i
    simp only [hM, Partition.part, List.getD_eq_getElem?_getD, List.getElem?_mapIdx]
    cases P.parts[i]? <;> simp
  have hlen : M.length = P.parts.length := by simp [hM]
  have hsorted : M.Pairwise (· ≥ ·) := by
    rw [List.pairwise_iff_getElem]
    intro a b ha hb hab
    have ea : M[a] = M.getD a 0 := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem ha, Option.getD_some]
    have eb : M[b] = M.getD b 0 := by
      rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hb, Option.getD_some]
    rw [ea, eb, hMd, hMd]
    have hab' := P.part_antitone hab.le
    split_ifs with h3 h4 h4
    · omega
    · subst h3; have := P.part_antitone (show a + 1 ≤ b by omega); omega
    · omega
    · exact hab'
  have hparts : (P.removeCorner i₀).parts = M := by
    show M.insertionSort (· ≥ ·) = M
    exact List.Sorted.insertionSort_eq hsorted
  intro i j
  rw [mem_cells_iff_part, mem_eraseCorner, hP.mem_iff]
  have : (P.removeCorner i₀).part i = M.getD i 0 := by
    simp only [Archimedean.SkewSYT.Partition.part, hparts]
  rw [this, hMd]
  split_ifs with h
  · subst h; simp only [ne_eq, Prod.mk.injEq, true_and]; omega
  · simp [h]

/-- **The pattern count is a skew tableau count.** If `ν` is the three-cell diagram of the
pattern `(0,0), c₂, c₃` and every three-cell diagram containing `ν` realises the pattern, then
for every `μ ⊇ ν` the tableaux of shape `μ` with `1, 2, 3` on that pattern are counted by
`f^{μ/ν}`, the corner-recursion count of `SkewSYT`. -/
theorem card_patSet_eq_skewSYTCount (c₂ c₃ : ℕ × ℕ) {ν : YoungDiagram}
    {N : Archimedean.SkewSYT.Partition}
    (hν : ∀ x, x ∈ ν ↔ x = (0, 0) ∨ x = c₂ ∨ x = c₃) (hN : CellsRel N ν)
    (hνcard : ν.cells.card = 3)
    (hex : ∀ μ : YoungDiagram, μ.cells.card = 3 → (∀ x, x ∈ ν → x ∈ μ) →
      ∃ T : StandardYoungTableau μ, cellOf T 2 = c₂ ∧ cellOf T 3 = c₃) :
    ∀ (n : ℕ) (μ : YoungDiagram) (P : Archimedean.SkewSYT.Partition),
      μ.cells.card = n + 3 → CellsRel P μ → P.contains N →
      (patSet μ c₂ c₃).card = skewSYTCount P N := by
  have hNs : N.size = 3 := hN.size_eq.trans hνcard
  intro n
  induction n with
  | zero =>
    intro μ P hμ hP hcont
    have hsub : ∀ x, x ∈ ν → x ∈ μ := fun x hx =>
      (hP x.1 x.2).mp (cells_subset_of_contains P N hcont ((hN x.1 x.2).mpr hx))
    rw [card_patSet_eq_one c₂ c₃ hμ (hex μ hμ hsub), skewSYTCount,
      dif_pos (by rw [hP.size_eq, hNs, hμ])]
  | succ n ih =>
    intro μ P hμ hP hcont
    rw [card_patSet_branching c₂ c₃ (by omega), skewSYTCount,
      dif_neg (by rw [hP.size_eq, hNs, hμ]; omega)]
    have hzero : ∀ c : {c : ℕ × ℕ // IsCornerCell μ c}, c.1 ∈ ν →
        (patSet (eraseCorner μ c.1 c.2) c₂ c₃).card = 0 := by
      intro c hcν
      have := card_eraseCorner μ c.1 c.2
      rw [patSet_eraseCorner_eq_empty c₂ c₃ c.2 (by omega) ((hν _).mp hcν), Finset.card_empty]
    rw [← Finset.sum_filter_of_ne (p := fun c => c.1 ∉ ν) (fun c _ h hc => h (hzero c hc))]
    rw [Finset.sum_attach (skewCorners P N) (fun c => skewSYTCount (P.removeCorner c.row) N)]
    refine Finset.sum_bij' (fun c _ => (⟨c.1.1, c.1.2⟩ : Archimedean.SkewSYT.Cell))
      (fun x hx => ⟨(x.row, x.col), ((mem_skewCorners_iff hP hN x.row x.col).mp hx).1⟩)
      (fun c hc => ?_) (fun x hx => ?_) (fun c _ => rfl) (fun x _ => rfl) (fun c hc => ?_)
    · exact (mem_skewCorners_iff hP hN _ _).mpr ⟨c.2, (Finset.mem_filter.mp hc).2⟩
    · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, ((mem_skewCorners_iff hP hN _ _).mp hx).2⟩
    · obtain ⟨⟨i₀, j₀⟩, hc0⟩ := c
      have hcν : (i₀, j₀) ∉ ν := (Finset.mem_filter.mp hc).2
      have hskew : (⟨i₀, j₀⟩ : Archimedean.SkewSYT.Cell) ∈ skewCells P N :=
        (Finset.mem_filter.mp ((mem_skewCorners_iff hP hN i₀ j₀).mpr ⟨hc0, hcν⟩)).1
      have hcard := card_eraseCorner μ (i₀, j₀) hc0
      have hcard' : (eraseCorner μ (i₀, j₀) hc0).cells.card = n + 3 := by omega
      exact ih _ _ hcard' (hP.removeCorner hc0)
        (removeCorner_preserves_containment_proved P N hcont hskew)

theorem cellsRel_ofRowLens (lam : List ℕ) (hlam : lam.Pairwise (· ≥ ·)) :
    CellsRel ⟨lam, hlam⟩ (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)) := by
  intro i j
  rw [mem_cells_iff_part, YoungDiagram.mem_ofRowLens]
  simp only [Archimedean.SkewSYT.Partition.part]
  by_cases hi : i < lam.length
  · rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some]
    exact ⟨fun h => ⟨hi, h⟩, fun ⟨_, h⟩ => h⟩
  · rw [List.getD_eq_getElem?_getD, List.getElem?_eq_none (by omega), Option.getD_none]
    exact ⟨fun h => absurd h (Nat.not_lt_zero _), fun ⟨h, _⟩ => absurd h hi⟩

theorem contains_of_subset {P N : Archimedean.SkewSYT.Partition} {ν : YoungDiagram}
    (hP : CellsRel P μ) (hN : CellsRel N ν) (hsub : ∀ x, x ∈ ν → x ∈ μ) : P.contains N := by
  intro i
  by_contra h
  push_neg at h
  have : (i, P.part i) ∈ ν := (hN.mem_iff i _).mpr h
  have := (hP.mem_iff i _).mp (hsub _ this)
  omega

/-- The pattern count on the diagram of a list of row lengths, with the containment guard. -/
theorem card_patSet_ofRowLens (c₂ c₃ : ℕ × ℕ) {ν : YoungDiagram}
    {N : Archimedean.SkewSYT.Partition}
    (hν : ∀ x, x ∈ ν ↔ x = (0, 0) ∨ x = c₂ ∨ x = c₃) (hN : CellsRel N ν)
    (hνcard : ν.cells.card = 3)
    (hex : ∀ μ : YoungDiagram, μ.cells.card = 3 → (∀ x, x ∈ ν → x ∈ μ) →
      ∃ T : StandardYoungTableau μ, cellOf T 2 = c₂ ∧ cellOf T 3 = c₃)
    (lam : List ℕ) (hlam : lam.Pairwise (· ≥ ·))
    (h3 : 3 ≤ (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    (patSet (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)) c₂ c₃).card
      = if (⟨lam, hlam⟩ : Archimedean.SkewSYT.Partition).contains N
        then skewSYTCount ⟨lam, hlam⟩ N else 0 := by
  have hP := cellsRel_ofRowLens lam hlam
  split_ifs with hc
  · exact card_patSet_eq_skewSYTCount c₂ c₃ hν hN hνcard hex
      ((YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card - 3) _ _ (by omega) hP hc
  · rw [Finset.card_eq_zero]
    refine Finset.eq_empty_of_forall_notMem fun T hT => hc (contains_of_subset hP hN ?_)
    simp only [patSet, Finset.mem_filter, Finset.mem_univ, true_and] at hT
    have hm : ∀ k ∈ Set.Icc 1 (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card,
        cellOf T k ∈ YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam) := fun k hk =>
      (YoungDiagram.mem_cells _).mp (cellOf_mem T hk)
    intro x hx
    rcases (hν x).mp hx with rfl | rfl | rfl
    · rw [← cellOf_one T (by omega)]; exact hm 1 ⟨le_rfl, by omega⟩
    · rw [← hT.1]; exact hm 2 ⟨by norm_num, by omega⟩
    · rw [← hT.2]; exact hm 3 ⟨by norm_num, by omega⟩

end Bridge

/-! ## The three patterns of `H_3` -/

section Patterns

open QOU.Archimedean.SkewSYT

/-- Row shape `(3)`. -/
def nuRow : YoungDiagram := YoungDiagram.ofRowLens [3] (by decide)
/-- Column shape `(1,1,1)`. -/
def nuCol : YoungDiagram := YoungDiagram.ofRowLens [1, 1, 1] (by decide)
/-- Hook shape `(2,1)`. -/
def nuHook : YoungDiagram := YoungDiagram.ofRowLens [2, 1] (by decide)

theorem mem_nuRow (x : ℕ × ℕ) : x ∈ nuRow ↔ x = (0, 0) ∨ x = (0, 1) ∨ x = (0, 2) := by
  obtain ⟨i, j⟩ := x
  simp only [nuRow, YoungDiagram.mem_ofRowLens, Prod.mk.injEq]
  constructor
  · rintro ⟨hi, hj⟩
    simp only [List.length_cons, List.length_nil] at hi
    obtain rfl : i = 0 := by omega
    simp only [List.getElem_cons_zero] at hj
    omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by simp, by simp⟩

theorem mem_nuCol (x : ℕ × ℕ) : x ∈ nuCol ↔ x = (0, 0) ∨ x = (1, 0) ∨ x = (2, 0) := by
  obtain ⟨i, j⟩ := x
  simp only [nuCol, YoungDiagram.mem_ofRowLens, Prod.mk.injEq]
  constructor
  · rintro ⟨hi, hj⟩
    simp only [List.length_cons, List.length_nil] at hi
    interval_cases i <;> simp at hj <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by simp, by simp⟩

theorem mem_nuHook (x : ℕ × ℕ) : x ∈ nuHook ↔ x = (0, 0) ∨ x = (0, 1) ∨ x = (1, 0) := by
  obtain ⟨i, j⟩ := x
  simp only [nuHook, YoungDiagram.mem_ofRowLens, Prod.mk.injEq]
  constructor
  · rintro ⟨hi, hj⟩
    simp only [List.length_cons, List.length_nil] at hi
    interval_cases i <;> simp at hj <;> omega
  · rintro (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> exact ⟨by simp, by simp⟩

theorem card_nuRow : nuRow.cells.card = 3 := (cellsRel_ofRowLens [3] (by decide)).size_eq.symm
theorem card_nuCol : nuCol.cells.card = 3 :=
  (cellsRel_ofRowLens [1, 1, 1] (by decide)).size_eq.symm
theorem card_nuHook : nuHook.cells.card = 3 :=
  (cellsRel_ofRowLens [2, 1] (by decide)).size_eq.symm

/-- A three-cell diagram containing three given cells has no others. -/
theorem mem_of_three {a b c : ℕ × ℕ} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c)
    (hμ : μ.cells.card = 3) (ha : a ∈ μ) (hb : b ∈ μ) (hc : c ∈ μ) {x : ℕ × ℕ} (hx : x ∈ μ) :
    x = a ∨ x = b ∨ x = c := by
  have hsub : ({a, b, c} : Finset (ℕ × ℕ)) ⊆ μ.cells := by
    intro y hy
    simp only [Finset.mem_insert, Finset.mem_singleton] at hy
    rcases hy with rfl | rfl | rfl <;> simpa
  have hcard : ({a, b, c} : Finset (ℕ × ℕ)).card = 3 := by
    rw [Finset.card_insert_of_notMem (by simp [hab, hac]),
      Finset.card_insert_of_notMem (by simp [hbc]), Finset.card_singleton]
  have heq := Finset.eq_of_subset_of_card_le hsub (by omega)
  have : x ∈ ({a, b, c} : Finset (ℕ × ℕ)) := by rw [heq]; simpa
  simpa using this

theorem exists_pattern (c₂ c₃ : ℕ × ℕ) (hμ : μ.cells.card = 3)
    (hcase : ∀ T : StandardYoungTableau μ, (cellOf T 2 = c₂ ∧ cellOf T 3 = c₃) ∨
      (cellOf T 2 = c₃ ∧ cellOf T 3 = c₂ ∧ SwapAdmissible T 2)) :
    ∃ T : StandardYoungTableau μ, cellOf T 2 = c₂ ∧ cellOf T 3 = c₃ := by
  obtain ⟨T⟩ := (inferInstance : Nonempty (StandardYoungTableau μ))
  rcases hcase T with h | ⟨h2', h3', hadm⟩
  · exact ⟨T, h⟩
  · obtain ⟨s2, s3⟩ := swap_cells (by omega) T hadm
    exact ⟨_, s2.trans h3', s3.trans h2'⟩

theorem cellOf_mem_of_three (hμ : μ.cells.card = 3) (T : StandardYoungTableau μ) {k : ℕ}
    (hk : k ∈ Set.Icc 1 3) : cellOf T k ∈ μ := by
  rw [← hμ] at hk; exact (YoungDiagram.mem_cells _).mp (cellOf_mem T hk)

theorem hex_row (μ : YoungDiagram) (hμ : μ.cells.card = 3) (hsub : ∀ x, x ∈ nuRow → x ∈ μ) :
    ∃ T : StandardYoungTableau μ, cellOf T 2 = (0, 1) ∧ cellOf T 3 = (0, 2) := by
  have hon := fun {x} => mem_of_three (μ := μ) (by decide) (by decide) (by decide) hμ
    (hsub _ ((mem_nuRow _).mpr (Or.inl rfl))) (hsub _ ((mem_nuRow _).mpr (Or.inr (Or.inl rfl))))
    (hsub _ ((mem_nuRow _).mpr (Or.inr (Or.inr rfl)))) (x := x)
  refine exists_pattern _ _ hμ fun T => ?_
  have m2 := hon (cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩ : cellOf T 2 ∈ μ)
  have m3 := hon (cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩ : cellOf T 3 ∈ μ)
  rcases cellOf_three T (by omega) with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
  · exact Or.inl ⟨h2, h3⟩
  all_goals (rw [h2] at m2; rw [h3] at m3; simp at m2 m3)

theorem hex_col (μ : YoungDiagram) (hμ : μ.cells.card = 3) (hsub : ∀ x, x ∈ nuCol → x ∈ μ) :
    ∃ T : StandardYoungTableau μ, cellOf T 2 = (1, 0) ∧ cellOf T 3 = (2, 0) := by
  have hon := fun {x} => mem_of_three (μ := μ) (by decide) (by decide) (by decide) hμ
    (hsub _ ((mem_nuCol _).mpr (Or.inl rfl))) (hsub _ ((mem_nuCol _).mpr (Or.inr (Or.inl rfl))))
    (hsub _ ((mem_nuCol _).mpr (Or.inr (Or.inr rfl)))) (x := x)
  refine exists_pattern _ _ hμ fun T => ?_
  have m2 := hon (cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩ : cellOf T 2 ∈ μ)
  have m3 := hon (cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩ : cellOf T 3 ∈ μ)
  rcases cellOf_three T (by omega) with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
  · rw [h2] at m2; rw [h3] at m3; simp at m2 m3
  · exact Or.inl ⟨h2, h3⟩
  all_goals (rw [h2] at m2; rw [h3] at m3; simp at m2 m3)

theorem hex_hook (μ : YoungDiagram) (hμ : μ.cells.card = 3) (hsub : ∀ x, x ∈ nuHook → x ∈ μ) :
    ∃ T : StandardYoungTableau μ, cellOf T 2 = (0, 1) ∧ cellOf T 3 = (1, 0) := by
  have hon := fun {x} => mem_of_three (μ := μ) (by decide) (by decide) (by decide) hμ
    (hsub _ ((mem_nuHook _).mpr (Or.inl rfl))) (hsub _ ((mem_nuHook _).mpr (Or.inr (Or.inl rfl))))
    (hsub _ ((mem_nuHook _).mpr (Or.inr (Or.inr rfl)))) (x := x)
  refine exists_pattern _ _ hμ fun T => ?_
  have m2 := hon (cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩ : cellOf T 2 ∈ μ)
  have m3 := hon (cellOf_mem_of_three hμ T ⟨by norm_num, by norm_num⟩ : cellOf T 3 ∈ μ)
  rcases cellOf_three T (by omega) with ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩ | ⟨h2, h3⟩
  · rw [h2] at m2; rw [h3] at m3; simp at m2 m3
  · rw [h2] at m2; rw [h3] at m3; simp at m2 m3
  · exact Or.inl ⟨h2, h3⟩
  · exact Or.inr ⟨h2, h3, admissible_of_Y h2 h3⟩

end Patterns

/-! ## The three class counts, and the trace in skew tableau counts -/

section Counts

open QOU.Archimedean.SkewSYT

/-- `f^{λ/ν}` for the list of row lengths `λ`, with the containment guard. -/
noncomputable def skewCount (lam : List ℕ) (hlam : lam.Pairwise (· ≥ ·))
    (N : Archimedean.SkewSYT.Partition) : ℕ :=
  if (⟨lam, hlam⟩ : Archimedean.SkewSYT.Partition).contains N
  then skewSYTCount ⟨lam, hlam⟩ N else 0

/-- The partition `(3)`. -/
def pRow : Archimedean.SkewSYT.Partition := ⟨[3], by decide⟩
/-- The partition `(1,1,1)`. -/
def pCol : Archimedean.SkewSYT.Partition := ⟨[1, 1, 1], by decide⟩
/-- The partition `(2,1)`. -/
def pHook : Archimedean.SkewSYT.Partition := ⟨[2, 1], by decide⟩

variable (lam : List ℕ) (hlam : lam.Pairwise (· ≥ ·))

theorem card_classR (h3 : 3 ≤ (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    (classR (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam))).card = skewCount lam hlam pRow :=
  card_patSet_ofRowLens (0, 1) (0, 2) mem_nuRow (cellsRel_ofRowLens [3] (by decide)) card_nuRow
    hex_row lam hlam h3

theorem card_classC (h3 : 3 ≤ (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    (classC (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam))).card = skewCount lam hlam pCol :=
  card_patSet_ofRowLens (1, 0) (2, 0) mem_nuCol (cellsRel_ofRowLens [1, 1, 1] (by decide))
    card_nuCol hex_col lam hlam h3

theorem card_classX (h3 : 3 ≤ (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    (classX (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam))).card = skewCount lam hlam pHook :=
  card_patSet_ofRowLens (0, 1) (1, 0) mem_nuHook (cellsRel_ofRowLens [2, 1] (by decide))
    card_nuHook hex_hook lam hlam h3

theorem card_ofRowLens : (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card = lam.sum :=
  (cellsRel_ofRowLens lam hlam).size_eq.symm

/-- **The figure-eight character in skew tableau counts.** For a partition `λ` of at least
three, over a commutative ring with `q` and `1 - q⁴` units,

`tr ρ_λ((σ₁σ₂⁻¹)²) = f^{λ/(3)} + f^{λ/(1,1,1)} + f^{λ/(2,1)}·(-1 + 2h² + h⁴)`,

`h = q - q⁻¹`, where `ρ_λ` is given by Hoefsmit's seminormal formulas for `σ₁, σ₂` (a
representation of `H₃` under these hypotheses, and of `H_n` for generic `q`) and `f^{λ/ν}` is the
corner-recursion count of standard tableaux of skew shape `λ/ν`. No branching hypothesis. -/
theorem fig8Trace_ofRowLens {K : Type*} [CommRing K] {q : K} (hq : IsUnit q)
    (h4 : IsUnit (1 - q ^ 4)) (hn : 3 ≤ (YoungDiagram.ofRowLens lam (List.sortedGE_iff_pairwise.mpr hlam)).cells.card) :
    fig8Trace q hn = ((skewCount lam hlam pRow + skewCount lam hlam pCol : ℕ) : K)
      + (skewCount lam hlam pHook : K)
        * (-1 + 2 * (q - Ring.inverse q) ^ 2 + (q - Ring.inverse q) ^ 4) := by
  rw [fig8Trace_eq hq h4 hn, card_classR lam hlam hn, card_classC lam hlam hn,
    card_classX lam hlam hn]
  push_cast; ring

end Counts

end Fig8ClassCount

end QOU.SchurWeyl
