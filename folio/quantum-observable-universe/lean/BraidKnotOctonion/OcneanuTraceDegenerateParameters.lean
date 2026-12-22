/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.OcneanuTraceFaithful
import BraidKnotOctonion.SchenstedPartitionShape
import BraidKnotOctonion.CentralIdempotentSignTwist

/-!
# The exact Markov parameters at which the Ocneanu trace on `H_{n+1}(q)` is degenerate

`OcneanuTraceFaithful.ocneanuTrace_faithful_iff` reduces faithfulness of the Ocneanu trace at
parameter `z` to the non-vanishing of every weight of size `n + 1`, and
`ocneanuTrace_faithful_off_finite` says the bad set is finite. This file names the bad set.

**Theorem** (`ocneanuTrace_faithful_iff_params`). Let `K` be a field, `q ≠ 0` with `q` and
`q²` not roots of unity, and `z ∈ K`. The Ocneanu trace on `H_{n+1}(q)` (the corpus's
`Hecke K q q⁻¹ n`) has zero radical iff, for every `1 ≤ m ≤ n`,

    q (q^{2m} − 1) z ≠ q^{2m} (q² − 1)     and     q (q^{2m} − 1) z ≠ −(q² − 1).

Since `q^{2m} ≠ 1`, these exclude exactly the `2n` values
`z⁻_m = q^{2m−1}(q² − 1)/(q^{2m} − 1)` and `z⁺_m = −(q² − 1)/(q (q^{2m} − 1))`.
The value `z⁻_m` is the level-`m` Wenzl point (`z⁻_1 = q`, `z⁻_2 = q³/(q² + 1)`, convention D).

## Why

The weight of `ν` vanishes iff some cell factor `f_{(i,j)}(z) = q^{2i}(q²−1) + q z (q^{2j} − q^{2i})`
does (`ocneanuWeight_ne_zero_iff`). The factor depends on the cell only through its content, up to
a unit: `f_{(i,j)} = q^{2i} f_{(0,j−i)}` for `i ≤ j` and `f_{(i,j)} = q^{2j} f_{(i−j,0)}` for `j ≤ i`
(`cellFactor_shift_row`, `cellFactor_shift_col`), and `f_{(0,0)} = q² − 1 ≠ 0`. A cell `(i, j)` of a
diagram with `n + 1` cells has `i + j ≤ n` (the hook from `(0,0)` to `(i,j)` lies in the diagram,
`add_le_of_mem`); conversely the one-row diagram `(n + 1)` contains `(0, m)` and the one-column
diagram `(1^{n+1})` contains `(m, 0)` for every `m ≤ n`. So the contents that occur are exactly
`−n, …, n`.

Pure algebra over any field; no empirical input; no ordering.

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987), §5; [wenzl1988] H. Wenzl,
--   Invent. Math. 92 (1988), Thm 3.6 (faithfulness off the Wenzl points)
-/

namespace QOU.SchurWeyl.OcneanuDegenerate

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep

variable {K : Type*} [Field K]

/-- The numerator factor of the Ocneanu weight at the cell `(i, j)`. -/
def cellFactor (q z : K) (i j : ℕ) : K :=
  q ^ (2 * i) * (q ^ 2 - 1 - q * z) + q ^ (2 * j + 1) * z

theorem cellFactor_shift_row (q z : K) (i m : ℕ) :
    cellFactor q z i (i + m) = q ^ (2 * i) * cellFactor q z 0 m := by
  unfold cellFactor; ring

theorem cellFactor_shift_col (q z : K) (j m : ℕ) :
    cellFactor q z (j + m) j = q ^ (2 * j) * cellFactor q z m 0 := by
  unfold cellFactor; ring

theorem cellFactor_zero_zero (q z : K) : cellFactor q z 0 0 = q ^ 2 - 1 := by
  unfold cellFactor; ring

/-- `f_{(m,0)} = 0` in division-free form. -/
theorem cellFactor_col_eq_zero_iff (q z : K) (m : ℕ) :
    cellFactor q z m 0 = 0 ↔ q * (q ^ (2 * m) - 1) * z = q ^ (2 * m) * (q ^ 2 - 1) := by
  unfold cellFactor
  constructor <;> intro h <;> linear_combination (-1 : K) * h

/-- `f_{(0,m)} = 0` in division-free form. -/
theorem cellFactor_row_eq_zero_iff (q z : K) (m : ℕ) :
    cellFactor q z 0 m = 0 ↔ q * (q ^ (2 * m) - 1) * z = -(q ^ 2 - 1) := by
  unfold cellFactor
  constructor <;> intro h <;> linear_combination h

/-- Every cell `(i, j)` of a Young diagram satisfies `i + j + 1 ≤ |ν|`: the hook
`{(k,0) : k < i} ∪ {(i,l) : l ≤ j}` lies in `ν`. -/
theorem add_le_of_mem (ν : YoungDiagram) {i j : ℕ} (h : (i, j) ∈ ν) :
    i + j + 1 ≤ ν.cells.card := by
  classical
  let A : Finset (ℕ × ℕ) := (Finset.range i).image fun k => (k, 0)
  let B : Finset (ℕ × ℕ) := (Finset.range (j + 1)).image fun l => (i, l)
  have hA : A.card = i := by
    rw [Finset.card_image_of_injective _ (fun a b hab => by simpa using hab), Finset.card_range]
  have hB : B.card = j + 1 := by
    rw [Finset.card_image_of_injective _ (fun a b hab => by simpa using hab), Finset.card_range]
  have hdisj : Disjoint A B := by
    rw [Finset.disjoint_left]
    intro x hxA hxB
    simp only [A, B, Finset.mem_image, Finset.mem_range] at hxA hxB
    obtain ⟨k, hk, rfl⟩ := hxA
    obtain ⟨l, _, hl⟩ := hxB
    have := congrArg Prod.fst hl
    simp at this
    omega
  have hsub : A ∪ B ⊆ ν.cells := by
    intro x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · simp only [A, Finset.mem_image, Finset.mem_range] at hx
      obtain ⟨k, hk, rfl⟩ := hx
      exact ν.up_left_mem (by omega) (Nat.zero_le _) h
    · simp only [B, Finset.mem_image, Finset.mem_range] at hx
      obtain ⟨l, hl, rfl⟩ := hx
      exact ν.up_left_mem le_rfl (by omega) h
  have := Finset.card_le_card hsub
  rw [Finset.card_union_of_disjoint hdisj, hA, hB] at this
  omega

/-- The one-row diagram `(n + 1)`. -/
def rowDiagram (n : ℕ) : YoungDiagram :=
  YoungDiagram.ofRowLens [n + 1] (by simp)

theorem rowDiagram_card (n : ℕ) : (rowDiagram n).cells.card = n + 1 := by
  rw [rowDiagram, QOU.Mathlib.card_cells_ofRowLens]; simp

theorem mem_rowDiagram {n m : ℕ} (hm : m ≤ n) : (0, m) ∈ rowDiagram n := by
  rw [rowDiagram, YoungDiagram.mem_ofRowLens]
  exact ⟨by simp, by simp; omega⟩

/-- The one-column diagram `(1^{n+1})`, the transpose of the one-row diagram. -/
def colDiagram (n : ℕ) : YoungDiagram := (rowDiagram n).transpose

theorem colDiagram_card (n : ℕ) : (colDiagram n).cells.card = n + 1 := by
  rw [colDiagram, QOU.BraidKnot.CentralIdempotentInvolution.card_cells_transpose, rowDiagram_card]

theorem mem_colDiagram {n m : ℕ} (hm : m ≤ n) : (m, 0) ∈ colDiagram n := by
  rw [colDiagram, YoungDiagram.mem_transpose]
  exact mem_rowDiagram hm

/-- **A weight of size `n + 1` vanishes iff some content `±m`, `1 ≤ m ≤ n`, is a root.** The
numerator of `ocneanuWeight q z ν` is `∏_{c ∈ ν} cellFactor`. -/
theorem prod_cellFactor_ne_zero_iff {q : K} (hq0 : q ≠ 0) (hq21 : q ^ 2 ≠ 1) (z : K) (n : ℕ) :
    (∀ ν : YoungDiagram, ν.cells.card = n + 1 →
        ∏ c ∈ ν.cells, cellFactor q z c.1 c.2 ≠ 0)
      ↔ ∀ m : ℕ, 1 ≤ m → m ≤ n → cellFactor q z m 0 ≠ 0 ∧ cellFactor q z 0 m ≠ 0 := by
  constructor
  · intro h m _ hmn
    refine ⟨fun h0 => ?_, fun h0 => ?_⟩
    · exact Finset.prod_ne_zero_iff.mp (h _ (colDiagram_card n)) (m, 0)
        ((YoungDiagram.mem_cells _).mpr (mem_colDiagram hmn)) h0
    · exact Finset.prod_ne_zero_iff.mp (h _ (rowDiagram_card n)) (0, m)
        ((YoungDiagram.mem_cells _).mpr (mem_rowDiagram hmn)) h0
  · intro h ν hν
    rw [Finset.prod_ne_zero_iff]
    rintro ⟨i, j⟩ hc
    have hle := add_le_of_mem ν ((YoungDiagram.mem_cells _).mp hc)
    rw [hν] at hle
    rcases le_total i j with hij | hji
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hij
      show cellFactor q z i (i + m) ≠ 0
      rw [cellFactor_shift_row]
      refine mul_ne_zero (pow_ne_zero _ hq0) ?_
      rcases Nat.eq_zero_or_pos m with rfl | hm
      · rw [cellFactor_zero_zero]; exact sub_ne_zero.mpr hq21
      · exact (h m hm (by omega)).2
    · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hji
      show cellFactor q z (j + m) j ≠ 0
      rw [cellFactor_shift_col]
      refine mul_ne_zero (pow_ne_zero _ hq0) ?_
      rcases Nat.eq_zero_or_pos m with rfl | hm
      · rw [cellFactor_zero_zero]; exact sub_ne_zero.mpr hq21
      · exact (h m hm (by omega)).1

/-- **The Ocneanu trace on `H_{n+1}(q)` is faithful exactly off `2n` explicit parameters.**
Division-free: for each `1 ≤ m ≤ n`, `z` solves neither `q(q^{2m} − 1)z = q^{2m}(q² − 1)`
(content `−m`, the level-`m` Wenzl point) nor `q(q^{2m} − 1)z = −(q² − 1)` (content `+m`). -/
theorem ocneanuTrace_faithful_iff_params (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q)
    (hgen : ∀ k : ℤ, k ≠ 0 → ((q ^ 2 : K)) ^ k ≠ 1) (z : K) (n : ℕ) :
    (∀ x : Hecke K q q⁻¹ n,
        (∀ b, (ocneanuMarkovTraceEveryZ q hq0 hq2 hgen z).tr n (x * b) = 0) → x = 0)
      ↔ ∀ m : ℕ, 1 ≤ m → m ≤ n →
          q * (q ^ (2 * m) - 1) * z ≠ q ^ (2 * m) * (q ^ 2 - 1) ∧
          q * (q ^ (2 * m) - 1) * z ≠ -(q ^ 2 - 1) := by
  rw [ocneanuTrace_faithful_iff q hq0 hq2 hgen z n]
  have hq21 : (q : K) ^ 2 ≠ 1 := ne_one_of_gen hgen
  have key : ∀ ν : YoungDiagram, ocneanuWeight q z ν ≠ 0 ↔
      ∏ c ∈ ν.cells, cellFactor q z c.1 c.2 ≠ 0 := fun ν => by
    rw [ocneanuWeight_ne_zero_iff hgen, ocneanuNumPoly_eval]; rfl
  simp only [key]
  rw [prod_cellFactor_ne_zero_iff hq0 hq21 z n]
  refine forall_congr' fun m => forall_congr' fun _ => forall_congr' fun _ => ?_
  rw [Ne, Ne, cellFactor_col_eq_zero_iff, cellFactor_row_eq_zero_iff]

/-- At convention D (`z = q³/(q² + 1)`, the level-2 Wenzl point) the content `−2` equation holds,
so the trace is degenerate from `H_3(q)` on, recovering `OcneanuTraceNotFaithful`. -/
theorem conventionD_solves_content_neg_two {q : K} (hq : q ^ 2 + 1 ≠ 0) :
    q * (q ^ (2 * 2) - 1) * (q ^ 3 / (q ^ 2 + 1)) = q ^ (2 * 2) * (q ^ 2 - 1) := by
  field_simp
  ring

end QOU.SchurWeyl.OcneanuDegenerate
