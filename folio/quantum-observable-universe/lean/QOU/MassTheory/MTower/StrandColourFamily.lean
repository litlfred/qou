import Mathlib.Combinatorics.Young.YoungDiagram
import Mathlib.Data.Finset.Max
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring

/-!
# Which colours are summed: one rule for all degrees leaves two families

**Human statement.** A colour rule gives each shape `λ` a natural number `c λ`, the same for strands of
every degree: the colours of `Y` are `F(Y) = Σ c λ · S_λ Y`. Ask that the rule be additive inside one
strand type, `F(Y ⊕ L) = F(Y) · F(L)`, for a line `L`. This is stronger than independence of two
strands, which are factors of a product and not summands. Comparing the terms of degree one in
`L` gives `c □ · c μ = Σ c ν`, over the shapes `ν` obtained from `μ` by adding one box. Ask also that
`Y` itself is counted once, `c □ = 1`.

`colour_family_cases`: then either `c` is `1` on the shapes with at most one row and `0` on all others,
or the same with columns. So `F` is the symmetric tower `S(Y)` or the exterior tower `Λ(Y)`.
The rule "every shape once" is excluded. `colour_family_row`: if in addition the colour `(2)` is
counted, as it is in the present formula at degree two, then `c` is the one-row tower.

`isColourFamily_row`: the one-row tower satisfies the hypotheses, so they are not vacuous.

The passage from `F(Y ⊕ L) = F(Y) F(L)` to the sum over added boxes is the branching rule for Schur
functors, used here as the form of the hypothesis and not proved.

-- Ref: [leitner2026] docs/audits/2027-01-01-general-binding-cost.md
-/

set_option autoImplicit false

namespace QOU.MTower.StrandColourFamily

open Finset

/-- `ν` is `μ` with one box added. -/
def AddsBox (μ ν : YoungDiagram) : Prop := ∃ b, b ∉ μ.cells ∧ ν.cells = insert b μ.cells

/-- The shape with one row of length `n`. -/
def rowD (n : ℕ) : YoungDiagram where
  cells := {0} ×ˢ range n
  isLowerSet := by
    rintro ⟨a, b⟩ ⟨c, d⟩ h hm
    simp only [coe_product, coe_singleton, coe_range, Set.mem_prod, Set.mem_singleton_iff,
      Set.mem_Iio] at hm ⊢
    have h1 : c ≤ a := h.1
    have h2 : d ≤ b := h.2
    omega

theorem mem_rowD {n : ℕ} {b : ℕ × ℕ} : b ∈ (rowD n).cells ↔ b.1 = 0 ∧ b.2 < n := by
  change b ∈ ({0} ×ˢ range n : Finset (ℕ × ℕ)) ↔ _
  rw [mem_product, mem_singleton, mem_range]

/-- A colour rule that is compatible with adding a line and counts the strand itself once. -/
structure IsColourFamily (c : YoungDiagram → ℕ) : Prop where
  one : c (rowD 1) = 1
  add_line : ∀ μ, ∀ S : Finset YoungDiagram, (∀ ν, ν ∈ S ↔ AddsBox μ ν) → c μ = ∑ ν ∈ S, c ν

local instance : DecidableEq YoungDiagram := fun a b =>
  decidable_of_iff (a.cells = b.cells) ⟨YoungDiagram.ext, congrArg _⟩

/-! ### Shapes -/

theorem coord_lt (ν : YoungDiagram) {b : ℕ × ℕ} (hb : b ∈ ν.cells) :
    b.1 < ν.cells.card ∧ b.2 < ν.cells.card := by
  have hb' : (b.1, b.2) ∈ ν := hb
  constructor
  · have h := YoungDiagram.mem_iff_lt_colLen.mp (ν.up_left_mem le_rfl (Nat.zero_le _) hb')
    rw [YoungDiagram.colLen_eq_card] at h
    exact h.trans_le (card_le_card (filter_subset _ _))
  · have h := YoungDiagram.mem_iff_lt_rowLen.mp (ν.up_left_mem (Nat.zero_le _) le_rfl hb')
    rw [YoungDiagram.rowLen_eq_card] at h
    exact h.trans_le (card_le_card (filter_subset _ _))

/-- The shapes with one more box than `μ` form a finite set. So `add_line` is never empty. -/
theorem exists_covers (μ : YoungDiagram) :
    ∃ S : Finset YoungDiagram, ∀ ν, ν ∈ S ↔ AddsBox μ ν := by
  have hinj : Function.Injective YoungDiagram.cells := fun a b h => YoungDiagram.ext h
  have hfin : {ν | AddsBox μ ν}.Finite := by
    refine Set.Finite.of_finite_image (f := YoungDiagram.cells) ?_ hinj.injOn
    refine (range (μ.cells.card + 1) ×ˢ range (μ.cells.card + 1)).powerset.finite_toSet.subset ?_
    rintro _ ⟨ν, ⟨b, hb, hν⟩, rfl⟩
    rw [mem_coe, mem_powerset]
    intro a ha
    have h := coord_lt ν ha
    rw [hν, card_insert_of_notMem hb] at h
    rw [mem_product, mem_range, mem_range]
    exact h
  exact ⟨hfin.toFinset, fun ν => by simp⟩

theorem AddsBox.transpose {μ ν : YoungDiagram} (h : AddsBox μ ν) :
    AddsBox μ.transpose ν.transpose := by
  obtain ⟨b, hb, hν⟩ := h
  have hm : ∀ a, a ∈ ν.cells ↔ a = b ∨ a ∈ μ.cells := fun a => by rw [hν, mem_insert]
  refine ⟨b.swap, ?_, ?_⟩
  · rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, Prod.swap_swap]
    exact hb
  · ext a
    rw [mem_insert, YoungDiagram.mem_cells, YoungDiagram.mem_cells, YoungDiagram.mem_transpose,
      YoungDiagram.mem_transpose]
    have h1 := hm a.swap
    rw [YoungDiagram.mem_cells, YoungDiagram.mem_cells] at h1
    rw [h1, Prod.swap_eq_iff_eq_swap]

theorem addsBox_transpose_iff {μ ν : YoungDiagram} :
    AddsBox μ.transpose ν ↔ AddsBox μ ν.transpose :=
  ⟨fun h => by simpa using h.transpose, fun h => by simpa using h.transpose⟩

variable {c : YoungDiagram → ℕ}

theorem le_of_addsBox (H : IsColourFamily c) {μ ν : YoungDiagram} (h : AddsBox μ ν) :
    c ν ≤ c μ := by
  obtain ⟨S, hS⟩ := exists_covers μ
  rw [H.add_line μ S hS]
  exact single_le_sum (fun _ _ => Nat.zero_le _) ((hS ν).mpr h)

/-- Between two shapes there is a shape with one more box than the smaller. -/
theorem exists_step {μ ν : YoungDiagram} (hle : μ ≤ ν) (hne : (ν.cells \ μ.cells).Nonempty) :
    ∃ ρ, AddsBox μ ρ ∧ ρ ≤ ν ∧ (ν.cells \ ρ.cells).card < (ν.cells \ μ.cells).card := by
  obtain ⟨b, hb, hmin⟩ := exists_min_image _ (fun a : ℕ × ℕ => a.1 + a.2) hne
  obtain ⟨hbν, hbμ⟩ := mem_sdiff.mp hb
  let ρ : YoungDiagram := ⟨insert b μ.cells, by
    intro x a hax hx
    rw [mem_coe, mem_insert] at hx ⊢
    rcases hx with rfl | hx
    · by_cases ha : a ∈ μ.cells
      · exact Or.inr ha
      · have haν : a ∈ ν.cells := ν.isLowerSet hax hbν
        have h1 := hmin a (mem_sdiff.mpr ⟨haν, ha⟩)
        have h2 : a.1 ≤ x.1 := hax.1
        have h3 : a.2 ≤ x.2 := hax.2
        exact Or.inl (Prod.ext (by omega) (by omega))
    · exact Or.inr (μ.isLowerSet hax hx)⟩
  refine ⟨ρ, ⟨b, hbμ, rfl⟩, ?_, ?_⟩
  · rw [← YoungDiagram.cells_subset_iff]
    exact insert_subset hbν (YoungDiagram.cells_subset_iff.mpr hle)
  · refine card_lt_card ⟨sdiff_subset_sdiff le_rfl (subset_insert _ _), fun h => ?_⟩
    exact (mem_sdiff.mp (h hb)).2 (mem_insert_self _ _)

/-- A larger shape is counted at most as often. -/
theorem anti (H : IsColourFamily c) : ∀ (n : ℕ) {μ ν : YoungDiagram},
    (ν.cells \ μ.cells).card = n → μ ≤ ν → c ν ≤ c μ := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro μ ν hn hle
    rcases (ν.cells \ μ.cells).eq_empty_or_nonempty with h | h
    · have h1 : ν ≤ μ := YoungDiagram.cells_subset_iff.mp (sdiff_eq_empty_iff_subset.mp h)
      rw [le_antisymm hle h1]
    · obtain ⟨ρ, h1, h2, h3⟩ := exists_step hle h
      exact (ih _ (hn ▸ h3) rfl h2).trans (le_of_addsBox H h1)

/-! ### One row -/

theorem addsBox_rowD (n : ℕ) : AddsBox (rowD n) (rowD (n + 1)) := by
  refine ⟨(0, n), fun h => lt_irrefl n (mem_rowD.mp h).2, ?_⟩
  ext ⟨a, b⟩
  rw [mem_insert, mem_rowD, mem_rowD, Prod.mk.injEq]
  omega

/-- Adding a box to one row gives a longer row or a shape with a second row. -/
theorem addsBox_rowD_cases {n : ℕ} {ν : YoungDiagram} (h : AddsBox (rowD n) ν) :
    ν = rowD (n + 1) ∨ (1, 0) ∈ ν.cells := by
  obtain ⟨b, hb, hν⟩ := h
  have hbν : b ∈ ν.cells := by rw [hν]; exact mem_insert_self _ _
  rcases Nat.eq_zero_or_pos b.1 with h0 | h0
  · left
    have hn : n ≤ b.2 := by
      by_contra hlt
      exact hb (mem_rowD.mpr ⟨h0, by omega⟩)
    have h1 : ((0, n) : ℕ × ℕ) ∈ ν.cells := ν.isLowerSet (Prod.mk_le_mk.mpr ⟨Nat.zero_le _, hn⟩) hbν
    rw [hν, mem_insert] at h1
    rcases h1 with h1 | h1
    · obtain ⟨b', hb', hr⟩ := addsBox_rowD n
      refine YoungDiagram.ext ?_
      rw [hν, ← h1]
      ext ⟨a, d⟩
      rw [mem_insert, mem_rowD, mem_rowD, Prod.mk.injEq]
      omega
    · exact absurd (mem_rowD.mp h1).2 (lt_irrefl _)
  · right
    exact ν.isLowerSet (Prod.mk_le_mk.mpr ⟨h0, Nat.zero_le _⟩) hbν

theorem eq_rowD {μ : YoungDiagram} (h : (1, 0) ∉ μ.cells) : ∃ n, μ = rowD n := by
  refine ⟨μ.rowLen 0, YoungDiagram.ext ?_⟩
  ext ⟨a, b⟩
  rw [mem_rowD, YoungDiagram.mem_cells]
  constructor
  · intro hm
    have h0 : a = 0 := by
      by_contra ha
      exact h (μ.isLowerSet (Prod.mk_le_mk.mpr ⟨Nat.one_le_iff_ne_zero.mpr ha, Nat.zero_le _⟩) hm)
    subst h0
    exact ⟨rfl, YoungDiagram.mem_iff_lt_rowLen.mp hm⟩
  · rintro ⟨h0, hb⟩
    dsimp only at h0 hb
    subst h0
    exact YoungDiagram.mem_iff_lt_rowLen.mpr hb

theorem rowD_notMem (n : ℕ) : ((1, 0) : ℕ × ℕ) ∉ (rowD n).cells := fun h =>
  absurd (mem_rowD.mp h).1 Nat.one_ne_zero

/-- The shape with one column of length two. -/
def colTwo : YoungDiagram := (rowD 2).transpose

theorem mem_colTwo {b : ℕ × ℕ} : b ∈ colTwo.cells ↔ b.2 = 0 ∧ b.1 < 2 := by
  rw [colTwo, YoungDiagram.mem_cells, YoungDiagram.mem_transpose, ← YoungDiagram.mem_cells, mem_rowD]
  rfl

theorem colTwo_le {μ : YoungDiagram} (h : (1, 0) ∈ μ.cells) : colTwo ≤ μ := by
  rw [← YoungDiagram.cells_subset_iff]
  rintro ⟨a, b⟩ hb
  obtain ⟨h1, h2⟩ := mem_colTwo.mp hb
  exact μ.isLowerSet (Prod.mk_le_mk.mpr ⟨Nat.le_of_lt_succ h2, h1.le⟩) h

theorem row_of_colTwo (H : IsColourFamily c) (h0 : c colTwo = 0) (μ : YoungDiagram) :
    c μ = if (1, 0) ∈ μ.cells then 0 else 1 := by
  have hz : ∀ ν : YoungDiagram, (1, 0) ∈ ν.cells → c ν = 0 := fun ν hν =>
    Nat.le_zero.mp (h0 ▸ anti H _ rfl (colTwo_le hν))
  have hstep : ∀ n, c (rowD n) = c (rowD (n + 1)) := fun n => by
    obtain ⟨S, hS⟩ := exists_covers (rowD n)
    rw [H.add_line _ S hS]
    refine sum_eq_single _ (fun ν hν hne => ?_) fun h => absurd ((hS _).mpr (addsBox_rowD n)) h
    exact hz ν ((addsBox_rowD_cases ((hS ν).mp hν)).resolve_left hne)
  have hrow : ∀ n, c (rowD n) = 1 := fun n => by
    induction n with
    | zero => rw [hstep 0, H.one]
    | succ n ih => rw [← hstep n, ih]
  split_ifs with h
  · exact hz μ h
  · obtain ⟨n, rfl⟩ := eq_rowD h
    exact hrow n

theorem addsBox_colTwo : AddsBox (rowD 1) colTwo := by
  refine ⟨(1, 0), rowD_notMem 1, ?_⟩
  ext ⟨a, b⟩
  rw [mem_insert, mem_colTwo, mem_rowD, Prod.mk.injEq]
  omega

theorem row_two_add_colTwo (H : IsColourFamily c) : c (rowD 2) + c colTwo = 1 := by
  obtain ⟨S, hS⟩ := exists_covers (rowD 1)
  have hne : rowD 2 ≠ colTwo := fun h =>
    rowD_notMem 2 (h ▸ mem_colTwo.mpr ⟨rfl, Nat.one_lt_two⟩)
  have hS' : S = {rowD 2, colTwo} := by
    ext ν
    rw [hS, mem_insert, mem_singleton]
    constructor
    · intro h
      refine (addsBox_rowD_cases h).imp id fun h1 => ?_
      have h2 := YoungDiagram.cells_subset_iff.mpr (colTwo_le h1)
      obtain ⟨b, hb, hν⟩ := h
      obtain ⟨b', hb', hc⟩ := addsBox_colTwo
      refine YoungDiagram.ext (eq_of_subset_of_card_le h2 ?_).symm
      rw [hν, hc, card_insert_of_notMem hb, card_insert_of_notMem hb']
    · rintro (rfl | rfl)
      · exact addsBox_rowD 1
      · exact addsBox_colTwo
  rw [← H.one, H.add_line _ S hS, hS', sum_pair hne]

/-- Exchanging rows and columns preserves the hypotheses. -/
theorem IsColourFamily.transpose (H : IsColourFamily c) :
    IsColourFamily fun μ => c μ.transpose where
  one := by
    have h : (rowD 1).transpose = rowD 1 := by
      refine YoungDiagram.ext ?_
      ext ⟨a, b⟩
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, ← YoungDiagram.mem_cells, mem_rowD,
        mem_rowD]
      simp only [Prod.swap_prod_mk]
      omega
    rw [h, H.one]
  add_line μ S hS := by
    have hinj : Function.Injective YoungDiagram.transpose := fun a b h => by
      rw [← a.transpose_transpose, h, b.transpose_transpose]
    have h := H.add_line μ.transpose (S.map ⟨YoungDiagram.transpose, hinj⟩) fun ν => by
      rw [mem_map, addsBox_transpose_iff, ← hS]
      constructor
      · rintro ⟨ρ, hρ, rfl⟩
        simpa using hρ
      · exact fun h => ⟨ν.transpose, h, ν.transpose_transpose⟩
    rw [h, sum_map]
    rfl

/-- **Two families.** A colour rule compatible with adding a line, counting the strand once, is the
one-row tower or the one-column tower. -/
theorem colour_family_cases (H : IsColourFamily c) :
    (∀ μ : YoungDiagram, c μ = if (1, 0) ∈ μ.cells then 0 else 1) ∨
      ∀ μ : YoungDiagram, c μ = if (0, 1) ∈ μ.cells then 0 else 1 := by
  have h := row_two_add_colTwo H
  rcases Nat.eq_zero_or_pos (c colTwo) with h0 | h0
  · exact Or.inl (row_of_colTwo H h0)
  · right
    intro μ
    have h2 : c colTwo.transpose = 0 := by
      rw [colTwo, YoungDiagram.transpose_transpose]; omega
    have h3 := row_of_colTwo H.transpose h2 μ.transpose
    beta_reduce at h3
    rw [YoungDiagram.transpose_transpose] at h3
    have h4 : ((1, 0) : ℕ × ℕ) ∈ μ.transpose.cells ↔ ((0, 1) : ℕ × ℕ) ∈ μ.cells := by
      rw [YoungDiagram.mem_cells, YoungDiagram.mem_transpose, YoungDiagram.mem_cells]
      rfl
    rw [h3]
    exact if_congr h4 rfl rfl

/-- If the colour `(2)` is counted, the rule is the one-row tower. -/
theorem colour_family_row (H : IsColourFamily c) (h2 : c (rowD 2) ≠ 0) (μ : YoungDiagram) :
    c μ = if (1, 0) ∈ μ.cells then 0 else 1 :=
  row_of_colTwo H (by have h := row_two_add_colTwo H; omega) μ

/-- Non-vacuity: the one-row tower satisfies the hypotheses. -/
theorem isColourFamily_row :
    IsColourFamily fun μ : YoungDiagram => if (1, 0) ∈ μ.cells then 0 else 1 where
  one := if_neg (rowD_notMem 1)
  add_line μ S hS := by
    beta_reduce
    by_cases h : (1, 0) ∈ μ.cells
    · rw [if_pos h]
      refine (sum_eq_zero fun ν hν => if_pos ?_).symm
      obtain ⟨b, -, hb⟩ := (hS ν).mp hν
      rw [hb]
      exact mem_insert_of_mem h
    · obtain ⟨n, rfl⟩ := eq_rowD h
      rw [if_neg h, sum_eq_single (rowD (n + 1)), if_neg (rowD_notMem _)]
      · exact fun ν hν hne => if_pos ((addsBox_rowD_cases ((hS ν).mp hν)).resolve_left hne)
      · exact fun h' => absurd ((hS _).mpr (addsBox_rowD n)) h'

end QOU.MTower.StrandColourFamily
