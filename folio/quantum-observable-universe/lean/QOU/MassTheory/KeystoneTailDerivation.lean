import QOU.MassTheory.TailDoubleRoot
import QOU.MassTheory.CyclotomicBoundaryKeystone
import HeckeTemperleyLieb.QHookDimensionDiagram
import BraidKnotOctonion.SchenstedPartitionShape

/-!
# The keystone tails `D(4)`, `D(5)`, `D(6)` are the Habiro tail `tailD`

`CyclotomicBoundaryKeystone` states the integer polynomials `D4`, `D5` and the `D(6)` factors
`Φ₁² Φ₅ C₆` as computed data. This file derives them from the definition of the tail,
`tailD q n = S(n+2) − S(n+1) − [n+1]_bal S(n)` with `S(n) = Σ_{λ ⊢ n} dim_bal(λ)`:

* `D4_eval_eq`: `D4(q) = q² · tailD q 2`;
* `D5_eval_eq`: `D5(q) = q⁴ · tailD q 3`;
* `D6_eval_eq`: `(Φ₁² Φ₅ C₆)(q) = q⁷ · tailD q 4`;

for every commutative ring `R` and every unit `q ∈ Rˣ`. With `D4_eq`, `D5_eq` this puts the
cyclotomic factorisations of the keystone on the tail itself (`tailD_two_cyclotomic`,
`tailD_three_cyclotomic`, `tailD_four_factor`).

## Method

* **Partitions as lists.** `partsLE f m n` lists the weakly decreasing lists of positive integers
  `≤ m` with sum `n` (fuel `f ≥ n`). `mem_partsLE` and `partsLE_sound` show it is exactly that set,
  for every `n`; so a sum over the diagrams with `n` cells is a sum over `partsLE n n n`
  (`Sbal_eq_sum`), and the list for a given `n` is computed by `decide`.
* **Each shape in the universal ring.** In `ℤ[T, T⁻¹]` with `q = T`, the hook integers are
  nonzero (`qIntL_uT_ne_zero`), so the hook-length formula `dim_bal(λ) · ∏ [h(c)]_bal = [n]_bal!`
  (`dimBal_mul_hook`) determines `dim_bal(λ)` (`dimBal_uT_eq`); each shape's value is checked
  by a ring identity modulo `T · T⁻¹ = 1`.
* **Base change.** The identities in `ℤ[T, T⁻¹]` map to every `(R, q)` by `evAt q`
  (`tailD_map`, `map_uT`).

## Base ring (§7c)

Every commutative ring `R` and every unit `q ∈ Rˣ`; no hypothesis on `q`.
-/

set_option autoImplicit false

namespace QOU.Mass
namespace InvolutionStatisticGeneral

open Finset LaurentPolynomial

/-! ## Partitions as lists -/

/-- `partsLE f m n`: the weakly decreasing lists of positive integers, each `≤ m`, with sum `n`,
computed with fuel `f` (complete once `n ≤ f`). -/
def partsLE : ℕ → ℕ → ℕ → List (List ℕ)
  | 0, _, n => if n = 0 then [[]] else []
  | f + 1, m, n => if n = 0 then [[]] else
      (List.range (min m n)).flatMap fun i => (partsLE f (i + 1) (n - (i + 1))).map ((i + 1) :: ·)

/-- Every member of `partsLE f m n` is weakly decreasing, has positive parts `≤ m`, and sums
to `n`. -/
theorem partsLE_sound : ∀ (f m n : ℕ) (l : List ℕ), l ∈ partsLE f m n →
    l.Pairwise (· ≥ ·) ∧ (∀ x ∈ l, 0 < x ∧ x ≤ m) ∧ l.sum = n
  | 0, m, n, l, hl => by
    by_cases hn : n = 0
    · simp only [partsLE, hn, if_true, List.mem_singleton] at hl
      subst hl; simp [hn]
    · simp [partsLE, hn] at hl
  | f + 1, m, n, l, hl => by
    by_cases hn : n = 0
    · simp only [partsLE, hn, if_true, List.mem_singleton] at hl
      subst hl; simp [hn]
    · simp only [partsLE, hn, if_false, List.mem_flatMap, List.mem_range, List.mem_map] at hl
      obtain ⟨i, hi, l', hl', rfl⟩ := hl
      obtain ⟨hs, hb, hsum⟩ := partsLE_sound f (i + 1) (n - (i + 1)) l' hl'
      refine ⟨List.pairwise_cons.2 ⟨fun b hb' => (hb b hb').2, hs⟩, ?_, ?_⟩
      · intro x hx
        rcases List.mem_cons.1 hx with rfl | hx
        · omega
        · exact ⟨(hb x hx).1, by have := (hb x hx).2; omega⟩
      · rw [List.sum_cons, hsum]; omega

/-- Every weakly decreasing list of positive integers `≤ m` with sum `n ≤ f` is in
`partsLE f m n`. -/
theorem mem_partsLE : ∀ (f m n : ℕ) (l : List ℕ), n ≤ f → l.Pairwise (· ≥ ·) →
    (∀ x ∈ l, 0 < x) → (∀ x ∈ l, x ≤ m) → l.sum = n → l ∈ partsLE f m n
  | 0, m, n, l, hn, _, hpos, _, hs => by
    cases l with
    | nil =>
      have : n = 0 := by simp at hs; omega
      simp [partsLE, this]
    | cons a l =>
      have := hpos a (by simp)
      simp only [List.sum_cons] at hs
      omega
  | f + 1, m, n, l, hn, hsort, hpos, hle, hs => by
    cases l with
    | nil =>
      have : n = 0 := by simp at hs; omega
      simp [partsLE, this]
    | cons a l =>
      have ha := hpos a (by simp)
      have ham := hle a (by simp)
      simp only [List.sum_cons] at hs
      rw [List.pairwise_cons] at hsort
      have hn0 : n ≠ 0 := by omega
      simp only [partsLE, hn0, if_false, List.mem_flatMap, List.mem_range, List.mem_map]
      refine ⟨a - 1, by omega, l, ?_, by rw [show a - 1 + 1 = a by omega]⟩
      rw [show a - 1 + 1 = a by omega, show n - a = l.sum by omega]
      exact mem_partsLE f a l.sum l (by omega) hsort.2 (fun x hx => hpos x (by simp [hx]))
        (fun x hx => hsort.1 x hx) rfl

/-- The diagram with row lengths `l` (and `⊥` when `l` is not weakly decreasing). -/
noncomputable def diag (l : List ℕ) : YoungDiagram :=
  if h : l.Pairwise (· ≥ ·) then YoungDiagram.ofRowLens l h.sortedGE else ⊥

theorem diag_eq (l : List ℕ) (h : l.Pairwise (· ≥ ·)) : diag l = YoungDiagram.ofRowLens l h.sortedGE :=
  dif_pos h

theorem diag_rowLens (μ : YoungDiagram) : diag μ.rowLens = μ := by
  rw [diag_eq _ μ.rowLens_sorted.pairwise, YoungDiagram.ofRowLens_to_rowLens_eq_self]

/-- **A sum over the diagrams with `n` cells is a sum over `partsLE n n n`.** -/
theorem sum_cards_eq {M : Type*} [AddCommMonoid M] (n : ℕ) (g : YoungDiagram → M) :
    ∑ μ : {μ : YoungDiagram // μ.cells.card = n}, g μ.1
      = ∑ l ∈ (partsLE n n n).toFinset, g (diag l) := by
  refine Finset.sum_bij' (fun μ _ => μ.1.rowLens)
    (fun l hl => ⟨diag l, by
      obtain ⟨hs, _, hsum⟩ := partsLE_sound n n n l (List.mem_toFinset.1 hl)
      rw [diag_eq l hs, QOU.Mathlib.card_cells_ofRowLens, hsum]⟩) ?_ ?_ ?_ ?_ ?_
  · intro μ _
    have hsum : μ.1.rowLens.sum = n := by
      rw [← QOU.Mathlib.card_cells_eq_rowLens_sum, μ.2]
    exact List.mem_toFinset.2 (mem_partsLE n n n _ le_rfl μ.1.rowLens_sorted.pairwise
      (fun x hx => μ.1.pos_of_mem_rowLens x hx)
      (fun x hx => hsum ▸ List.le_sum_of_mem hx) hsum)
  · intro l _; exact Finset.mem_univ _
  · intro μ _; exact Subtype.ext (diag_rowLens μ.1)
  · intro l hl
    obtain ⟨hs, hb, _⟩ := partsLE_sound n n n l (List.mem_toFinset.1 hl)
    show (diag l).rowLens = l
    rw [diag_eq l hs, YoungDiagram.rowLens_ofRowLens_eq_self (fun x hx => (hb x hx).1)]
  · intro μ _; rw [diag_rowLens]

/-- `S(n)` as a sum over `partsLE n n n`. -/
theorem Sbal_eq_sum {R : Type*} [CommRing R] (q : Rˣ) (n : ℕ) (hnd : (partsLE n n n).Nodup) :
    Sbal q n = ((partsLE n n n).map fun l => dimBal q (diag l)).sum := by
  rw [Sbal, sum_cards_eq, List.sum_toFinset _ hnd]

/-! ## Each shape in `ℤ[T, T⁻¹]` -/

local notation "𝕥" => (T 1 : LaurentPolynomial ℤ)
local notation "𝕤" => (T (-1) : LaurentPolynomial ℤ)

theorem hts : 𝕥 * 𝕤 = 1 := by rw [← T_add]; simp

theorem coe_uT_inv : ((uT⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) = 𝕤 := by
  calc ((uT⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ)
      = ((uT⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) *
          ((uT : (LaurentPolynomial ℤ)ˣ) * 𝕤) := by rw [coe_uT, hts, mul_one]
    _ = 𝕤 := Units.inv_mul_cancel_left _ _

theorem one_le_of_mem_hooks {l : List ℕ} {x : ℕ} (hx : x ∈ QOU.Mass.hooks l) : 1 ≤ x := by
  simp only [QOU.Mass.hooks, List.mem_flatMap, List.mem_map] at hx
  obtain ⟨i, _, j, _, rfl⟩ := hx
  simp [QOU.Mass.hookAt]

/-- **The hook-length formula determines `dim_bal(λ)` in `ℤ[T, T⁻¹]`.** -/
theorem dimBal_uT_eq (l : List ℕ) (hl : l.Pairwise (· ≥ ·)) (X : LaurentPolynomial ℤ)
    (hX : X * ((QOU.Mass.hooks l).map (qIntL uT)).prod = ∏ m ∈ range l.sum, qIntL uT (m + 1)) :
    dimBal uT (diag l) = X := by
  have hne : ((QOU.Mass.hooks l).map (qIntL uT)).prod ≠ 0 := by
    refine List.prod_ne_zero fun h0 => ?_
    obtain ⟨x, hx, hx0⟩ := List.mem_map.1 h0
    exact qIntL_uT_ne_zero x (one_le_of_mem_hooks hx) hx0
  have h := dimBal_mul_hook uT (diag l)
  rw [diag_eq l hl, ← QOU.Mass.QHookDiagram.hooks_prod_eq _ l hl.sortedGE,
    QOU.Mathlib.card_cells_ofRowLens] at h
  rw [diag_eq l hl]
  exact mul_right_cancel₀ hne (h.trans hX.symm)

/-! ### `dim_bal(λ)` for every `λ ⊢ n`, `2 ≤ n ≤ 6`, in `ℤ[T, T⁻¹]` (`𝕥 = T`, `𝕤 = T⁻¹`)

Each value is checked against the hook-length formula by a ring identity modulo `𝕥 𝕤 = 1`. -/

theorem dimBal_uT_2 : dimBal uT (diag [2]) = 1 := by
  refine dimBal_uT_eq [2] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2] = [2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_1_1 : dimBal uT (diag [1, 1]) = 1 := by
  refine dimBal_uT_eq [1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [1, 1] = [2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_3 : dimBal uT (diag [3]) = 1 := by
  refine dimBal_uT_eq [3] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3] = [3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_2_1 : dimBal uT (diag [2, 1]) = 𝕤 + 𝕥 := by
  refine dimBal_uT_eq [2, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 1] = [3, 1, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_1_1_1 : dimBal uT (diag [1, 1, 1]) = 1 := by
  refine dimBal_uT_eq [1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [1, 1, 1] = [3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_4 : dimBal uT (diag [4]) = 1 := by
  refine dimBal_uT_eq [4] (by decide) _ ?_
  rw [show QOU.Mass.hooks [4] = [4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_3_1 : dimBal uT (diag [3, 1]) = 𝕤^2 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [3, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3, 1] = [4, 2, 1, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^4 - 2*𝕤^3*𝕥 - 2*𝕤^2*𝕥^2 - 2*𝕤*𝕥^3 - 𝕥^4) * hts

theorem dimBal_uT_2_2 : dimBal uT (diag [2, 2]) = 𝕤^2 + 𝕥^2 := by
  refine dimBal_uT_eq [2, 2] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 2] = [3, 2, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_2_1_1 : dimBal uT (diag [2, 1, 1]) = 𝕤^2 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [2, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 1, 1] = [4, 1, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^4 - 2*𝕤^3*𝕥 - 2*𝕤^2*𝕥^2 - 2*𝕤*𝕥^3 - 𝕥^4) * hts

theorem dimBal_uT_1_1_1_1 : dimBal uT (diag [1, 1, 1, 1]) = 1 := by
  refine dimBal_uT_eq [1, 1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [1, 1, 1, 1] = [4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_5 : dimBal uT (diag [5]) = 1 := by
  refine dimBal_uT_eq [5] (by decide) _ ?_
  rw [show QOU.Mass.hooks [5] = [5, 4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_4_1 : dimBal uT (diag [4, 1]) = 𝕤^3 + 𝕤 + 𝕥^3 + 𝕥 := by
  refine dimBal_uT_eq [4, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [4, 1] = [5, 3, 2, 1, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^8 - 4*𝕤^7*𝕥 - 8*𝕤^6*𝕥^2 - 11*𝕤^5*𝕥^3 - 12*𝕤^4*𝕥^4 - 11*𝕤^3*𝕥^5 - 8*𝕤^2*𝕥^6 - 4*𝕤*𝕥^7 - 𝕥^8) * hts

theorem dimBal_uT_3_2 : dimBal uT (diag [3, 2]) = 𝕤^4 + 𝕤^2 + 𝕥^4 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [3, 2] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3, 2] = [4, 3, 1, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^8 - 4*𝕤^7*𝕥 - 9*𝕤^6*𝕥^2 - 𝕤^6 - 14*𝕤^5*𝕥^3 - 3*𝕤^5*𝕥 - 16*𝕤^4*𝕥^4 - 5*𝕤^4*𝕥^2 - 14*𝕤^3*𝕥^5 - 6*𝕤^3*𝕥^3 - 9*𝕤^2*𝕥^6 - 5*𝕤^2*𝕥^4 - 4*𝕤*𝕥^7 - 3*𝕤*𝕥^5 - 𝕥^8 - 𝕥^6) * hts

theorem dimBal_uT_3_1_1 : dimBal uT (diag [3, 1, 1]) = 𝕤^4 + 𝕤^2 + 𝕥^4 + 𝕥^2 + 2 := by
  refine dimBal_uT_eq [3, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3, 1, 1] = [5, 2, 1, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^8 - 5*𝕤^7*𝕥 - 11*𝕤^6*𝕥^2 - 2*𝕤^6 - 15*𝕤^5*𝕥^3 - 6*𝕤^5*𝕥 - 16*𝕤^4*𝕥^4 - 8*𝕤^4*𝕥^2 - 15*𝕤^3*𝕥^5 - 8*𝕤^3*𝕥^3 - 11*𝕤^2*𝕥^6 - 8*𝕤^2*𝕥^4 - 5*𝕤*𝕥^7 - 6*𝕤*𝕥^5 - 𝕥^8 - 2*𝕥^6) * hts

theorem dimBal_uT_2_2_1 : dimBal uT (diag [2, 2, 1]) = 𝕤^4 + 𝕤^2 + 𝕥^4 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [2, 2, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 2, 1] = [4, 2, 3, 1, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^8 - 4*𝕤^7*𝕥 - 9*𝕤^6*𝕥^2 - 𝕤^6 - 14*𝕤^5*𝕥^3 - 3*𝕤^5*𝕥 - 16*𝕤^4*𝕥^4 - 5*𝕤^4*𝕥^2 - 14*𝕤^3*𝕥^5 - 6*𝕤^3*𝕥^3 - 9*𝕤^2*𝕥^6 - 5*𝕤^2*𝕥^4 - 4*𝕤*𝕥^7 - 3*𝕤*𝕥^5 - 𝕥^8 - 𝕥^6) * hts

theorem dimBal_uT_2_1_1_1 : dimBal uT (diag [2, 1, 1, 1]) = 𝕤^3 + 𝕤 + 𝕥^3 + 𝕥 := by
  refine dimBal_uT_eq [2, 1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 1, 1, 1] = [5, 1, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^8 - 4*𝕤^7*𝕥 - 8*𝕤^6*𝕥^2 - 11*𝕤^5*𝕥^3 - 12*𝕤^4*𝕥^4 - 11*𝕤^3*𝕥^5 - 8*𝕤^2*𝕥^6 - 4*𝕤*𝕥^7 - 𝕥^8) * hts

theorem dimBal_uT_1_1_1_1_1 : dimBal uT (diag [1, 1, 1, 1, 1]) = 1 := by
  refine dimBal_uT_eq [1, 1, 1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [1, 1, 1, 1, 1] = [5, 4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_6 : dimBal uT (diag [6]) = 1 := by
  refine dimBal_uT_eq [6] (by decide) _ ?_
  rw [show QOU.Mass.hooks [6] = [6, 5, 4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

theorem dimBal_uT_5_1 : dimBal uT (diag [5, 1]) = 𝕤^4 + 𝕤^2 + 𝕥^4 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [5, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [5, 1] = [6, 4, 3, 2, 1, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^13 - 5*𝕤^12*𝕥 - 14*𝕤^11*𝕥^2 - 𝕤^11 - 28*𝕤^10*𝕥^3 - 4*𝕤^10*𝕥 - 44*𝕤^9*𝕥^4 - 9*𝕤^9*𝕥^2 - 58*𝕤^8*𝕥^5 - 15*𝕤^8*𝕥^3 - 66*𝕤^7*𝕥^6 - 20*𝕤^7*𝕥^4 - 66*𝕤^6*𝕥^7 - 23*𝕤^6*𝕥^5 - 58*𝕤^5*𝕥^8 - 23*𝕤^5*𝕥^6 - 44*𝕤^4*𝕥^9 - 20*𝕤^4*𝕥^7 - 28*𝕤^3*𝕥^10 - 15*𝕤^3*𝕥^8 - 14*𝕤^2*𝕥^11 - 9*𝕤^2*𝕥^9 - 5*𝕤*𝕥^12 - 4*𝕤*𝕥^10 - 𝕥^13 - 𝕥^11) * hts

theorem dimBal_uT_4_2 : dimBal uT (diag [4, 2]) = 𝕤^6 + 𝕤^4 + 2*𝕤^2 + 𝕥^6 + 𝕥^4 + 2*𝕥^2 + 1 := by
  refine dimBal_uT_eq [4, 2] (by decide) _ ?_
  rw [show QOU.Mass.hooks [4, 2] = [5, 4, 2, 1, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^13 - 6*𝕤^12*𝕥 - 17*𝕤^11*𝕥^2 - 2*𝕤^11 - 34*𝕤^10*𝕥^3 - 9*𝕤^10*𝕥 - 56*𝕤^9*𝕥^4 - 22*𝕤^9*𝕥^2 - 𝕤^9 - 77*𝕤^8*𝕥^5 - 40*𝕤^8*𝕥^3 - 4*𝕤^8*𝕥 - 89*𝕤^7*𝕥^6 - 58*𝕤^7*𝕥^4 - 8*𝕤^7*𝕥^2 - 89*𝕤^6*𝕥^7 - 69*𝕤^6*𝕥^5 - 12*𝕤^6*𝕥^3 - 77*𝕤^5*𝕥^8 - 69*𝕤^5*𝕥^6 - 15*𝕤^5*𝕥^4 - 56*𝕤^4*𝕥^9 - 58*𝕤^4*𝕥^7 - 15*𝕤^4*𝕥^5 - 34*𝕤^3*𝕥^10 - 40*𝕤^3*𝕥^8 - 12*𝕤^3*𝕥^6 - 17*𝕤^2*𝕥^11 - 22*𝕤^2*𝕥^9 - 8*𝕤^2*𝕥^7 - 6*𝕤*𝕥^12 - 9*𝕤*𝕥^10 - 4*𝕤*𝕥^8 - 𝕥^13 - 2*𝕥^11 - 𝕥^9) * hts

theorem dimBal_uT_4_1_1 : dimBal uT (diag [4, 1, 1]) = 𝕤^6 + 𝕤^4 + 2*𝕤^2 + 𝕥^6 + 𝕥^4 + 2*𝕥^2 + 2 := by
  refine dimBal_uT_eq [4, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [4, 1, 1] = [6, 3, 2, 1, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^13 - 6*𝕤^12*𝕥 - 18*𝕤^11*𝕥^2 - 2*𝕤^11 - 37*𝕤^10*𝕥^3 - 10*𝕤^10*𝕥 - 59*𝕤^9*𝕥^4 - 26*𝕤^9*𝕥^2 - 2*𝕤^9 - 78*𝕤^8*𝕥^5 - 46*𝕤^8*𝕥^3 - 8*𝕤^8*𝕥 - 89*𝕤^7*𝕥^6 - 62*𝕤^7*𝕥^4 - 16*𝕤^7*𝕥^2 - 89*𝕤^6*𝕥^7 - 70*𝕤^6*𝕥^5 - 22*𝕤^6*𝕥^3 - 78*𝕤^5*𝕥^8 - 70*𝕤^5*𝕥^6 - 24*𝕤^5*𝕥^4 - 59*𝕤^4*𝕥^9 - 62*𝕤^4*𝕥^7 - 24*𝕤^4*𝕥^5 - 37*𝕤^3*𝕥^10 - 46*𝕤^3*𝕥^8 - 22*𝕤^3*𝕥^6 - 18*𝕤^2*𝕥^11 - 26*𝕤^2*𝕥^9 - 16*𝕤^2*𝕥^7 - 6*𝕤*𝕥^12 - 10*𝕤*𝕥^10 - 8*𝕤*𝕥^8 - 𝕥^13 - 2*𝕥^11 - 2*𝕥^9) * hts

theorem dimBal_uT_3_3 : dimBal uT (diag [3, 3]) = 𝕤^6 + 𝕤^2 + 𝕥^6 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [3, 3] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3, 3] = [4, 3, 2, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^12*𝕥 - 6*𝕤^11*𝕥^2 - 𝕤^11 - 19*𝕤^10*𝕥^3 - 6*𝕤^10*𝕥 - 41*𝕤^9*𝕥^4 - 19*𝕤^9*𝕥^2 - 𝕤^9 - 66*𝕤^8*𝕥^5 - 41*𝕤^8*𝕥^3 - 5*𝕤^8*𝕥 - 83*𝕤^7*𝕥^6 - 66*𝕤^7*𝕥^4 - 13*𝕤^7*𝕥^2 - 83*𝕤^6*𝕥^7 - 83*𝕤^6*𝕥^5 - 23*𝕤^6*𝕥^3 - 66*𝕤^5*𝕥^8 - 83*𝕤^5*𝕥^6 - 30*𝕤^5*𝕥^4 - 41*𝕤^4*𝕥^9 - 66*𝕤^4*𝕥^7 - 30*𝕤^4*𝕥^5 - 19*𝕤^3*𝕥^10 - 41*𝕤^3*𝕥^8 - 23*𝕤^3*𝕥^6 - 6*𝕤^2*𝕥^11 - 19*𝕤^2*𝕥^9 - 13*𝕤^2*𝕥^7 - 𝕤*𝕥^12 - 6*𝕤*𝕥^10 - 5*𝕤*𝕥^8 - 𝕥^11 - 𝕥^9) * hts

theorem dimBal_uT_3_2_1 : dimBal uT (diag [3, 2, 1]) = 𝕤^7 + 2*𝕤^5 + 2*𝕤^3 + 3*𝕤 + 𝕥^7 + 2*𝕥^5 + 2*𝕥^3 + 3*𝕥 := by
  refine dimBal_uT_eq [3, 2, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3, 2, 1] = [5, 3, 1, 3, 1, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-2*𝕤^13 - 8*𝕤^12*𝕥 - 21*𝕤^11*𝕥^2 - 2*𝕤^11 - 40*𝕤^10*𝕥^3 - 9*𝕤^10*𝕥 - 63*𝕤^9*𝕥^4 - 24*𝕤^9*𝕥^2 - 3*𝕤^9 - 84*𝕤^8*𝕥^5 - 45*𝕤^8*𝕥^3 - 12*𝕤^8*𝕥 - 97*𝕤^7*𝕥^6 - 66*𝕤^7*𝕥^4 - 27*𝕤^7*𝕥^2 - 97*𝕤^6*𝕥^7 - 79*𝕤^6*𝕥^5 - 42*𝕤^6*𝕥^3 - 84*𝕤^5*𝕥^8 - 79*𝕤^5*𝕥^6 - 51*𝕤^5*𝕥^4 - 63*𝕤^4*𝕥^9 - 66*𝕤^4*𝕥^7 - 51*𝕤^4*𝕥^5 - 40*𝕤^3*𝕥^10 - 45*𝕤^3*𝕥^8 - 42*𝕤^3*𝕥^6 - 21*𝕤^2*𝕥^11 - 24*𝕤^2*𝕥^9 - 27*𝕤^2*𝕥^7 - 8*𝕤*𝕥^12 - 9*𝕤*𝕥^10 - 12*𝕤*𝕥^8 - 2*𝕥^13 - 2*𝕥^11 - 3*𝕥^9) * hts

theorem dimBal_uT_3_1_1_1 : dimBal uT (diag [3, 1, 1, 1]) = 𝕤^6 + 𝕤^4 + 2*𝕤^2 + 𝕥^6 + 𝕥^4 + 2*𝕥^2 + 2 := by
  refine dimBal_uT_eq [3, 1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [3, 1, 1, 1] = [6, 2, 1, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^13 - 6*𝕤^12*𝕥 - 18*𝕤^11*𝕥^2 - 2*𝕤^11 - 37*𝕤^10*𝕥^3 - 10*𝕤^10*𝕥 - 59*𝕤^9*𝕥^4 - 26*𝕤^9*𝕥^2 - 2*𝕤^9 - 78*𝕤^8*𝕥^5 - 46*𝕤^8*𝕥^3 - 8*𝕤^8*𝕥 - 89*𝕤^7*𝕥^6 - 62*𝕤^7*𝕥^4 - 16*𝕤^7*𝕥^2 - 89*𝕤^6*𝕥^7 - 70*𝕤^6*𝕥^5 - 22*𝕤^6*𝕥^3 - 78*𝕤^5*𝕥^8 - 70*𝕤^5*𝕥^6 - 24*𝕤^5*𝕥^4 - 59*𝕤^4*𝕥^9 - 62*𝕤^4*𝕥^7 - 24*𝕤^4*𝕥^5 - 37*𝕤^3*𝕥^10 - 46*𝕤^3*𝕥^8 - 22*𝕤^3*𝕥^6 - 18*𝕤^2*𝕥^11 - 26*𝕤^2*𝕥^9 - 16*𝕤^2*𝕥^7 - 6*𝕤*𝕥^12 - 10*𝕤*𝕥^10 - 8*𝕤*𝕥^8 - 𝕥^13 - 2*𝕥^11 - 2*𝕥^9) * hts

theorem dimBal_uT_2_2_2 : dimBal uT (diag [2, 2, 2]) = 𝕤^6 + 𝕤^2 + 𝕥^6 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [2, 2, 2] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 2, 2] = [4, 3, 3, 2, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^12*𝕥 - 6*𝕤^11*𝕥^2 - 𝕤^11 - 19*𝕤^10*𝕥^3 - 6*𝕤^10*𝕥 - 41*𝕤^9*𝕥^4 - 19*𝕤^9*𝕥^2 - 𝕤^9 - 66*𝕤^8*𝕥^5 - 41*𝕤^8*𝕥^3 - 5*𝕤^8*𝕥 - 83*𝕤^7*𝕥^6 - 66*𝕤^7*𝕥^4 - 13*𝕤^7*𝕥^2 - 83*𝕤^6*𝕥^7 - 83*𝕤^6*𝕥^5 - 23*𝕤^6*𝕥^3 - 66*𝕤^5*𝕥^8 - 83*𝕤^5*𝕥^6 - 30*𝕤^5*𝕥^4 - 41*𝕤^4*𝕥^9 - 66*𝕤^4*𝕥^7 - 30*𝕤^4*𝕥^5 - 19*𝕤^3*𝕥^10 - 41*𝕤^3*𝕥^8 - 23*𝕤^3*𝕥^6 - 6*𝕤^2*𝕥^11 - 19*𝕤^2*𝕥^9 - 13*𝕤^2*𝕥^7 - 𝕤*𝕥^12 - 6*𝕤*𝕥^10 - 5*𝕤*𝕥^8 - 𝕥^11 - 𝕥^9) * hts

theorem dimBal_uT_2_2_1_1 : dimBal uT (diag [2, 2, 1, 1]) = 𝕤^6 + 𝕤^4 + 2*𝕤^2 + 𝕥^6 + 𝕥^4 + 2*𝕥^2 + 1 := by
  refine dimBal_uT_eq [2, 2, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 2, 1, 1] = [5, 2, 4, 1, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^13 - 6*𝕤^12*𝕥 - 17*𝕤^11*𝕥^2 - 2*𝕤^11 - 34*𝕤^10*𝕥^3 - 9*𝕤^10*𝕥 - 56*𝕤^9*𝕥^4 - 22*𝕤^9*𝕥^2 - 𝕤^9 - 77*𝕤^8*𝕥^5 - 40*𝕤^8*𝕥^3 - 4*𝕤^8*𝕥 - 89*𝕤^7*𝕥^6 - 58*𝕤^7*𝕥^4 - 8*𝕤^7*𝕥^2 - 89*𝕤^6*𝕥^7 - 69*𝕤^6*𝕥^5 - 12*𝕤^6*𝕥^3 - 77*𝕤^5*𝕥^8 - 69*𝕤^5*𝕥^6 - 15*𝕤^5*𝕥^4 - 56*𝕤^4*𝕥^9 - 58*𝕤^4*𝕥^7 - 15*𝕤^4*𝕥^5 - 34*𝕤^3*𝕥^10 - 40*𝕤^3*𝕥^8 - 12*𝕤^3*𝕥^6 - 17*𝕤^2*𝕥^11 - 22*𝕤^2*𝕥^9 - 8*𝕤^2*𝕥^7 - 6*𝕤*𝕥^12 - 9*𝕤*𝕥^10 - 4*𝕤*𝕥^8 - 𝕥^13 - 2*𝕥^11 - 𝕥^9) * hts

theorem dimBal_uT_2_1_1_1_1 : dimBal uT (diag [2, 1, 1, 1, 1]) = 𝕤^4 + 𝕤^2 + 𝕥^4 + 𝕥^2 + 1 := by
  refine dimBal_uT_eq [2, 1, 1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [2, 1, 1, 1, 1] = [6, 1, 4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (-𝕤^13 - 5*𝕤^12*𝕥 - 14*𝕤^11*𝕥^2 - 𝕤^11 - 28*𝕤^10*𝕥^3 - 4*𝕤^10*𝕥 - 44*𝕤^9*𝕥^4 - 9*𝕤^9*𝕥^2 - 58*𝕤^8*𝕥^5 - 15*𝕤^8*𝕥^3 - 66*𝕤^7*𝕥^6 - 20*𝕤^7*𝕥^4 - 66*𝕤^6*𝕥^7 - 23*𝕤^6*𝕥^5 - 58*𝕤^5*𝕥^8 - 23*𝕤^5*𝕥^6 - 44*𝕤^4*𝕥^9 - 20*𝕤^4*𝕥^7 - 28*𝕤^3*𝕥^10 - 15*𝕤^3*𝕥^8 - 14*𝕤^2*𝕥^11 - 9*𝕤^2*𝕥^9 - 5*𝕤*𝕥^12 - 4*𝕤*𝕥^10 - 𝕥^13 - 𝕥^11) * hts

theorem dimBal_uT_1_1_1_1_1_1 : dimBal uT (diag [1, 1, 1, 1, 1, 1]) = 1 := by
  refine dimBal_uT_eq [1, 1, 1, 1, 1, 1] (by decide) _ ?_
  rw [show QOU.Mass.hooks [1, 1, 1, 1, 1, 1] = [6, 5, 4, 3, 2, 1] from by decide]
  simp only [List.map, List.prod_cons, List.prod_nil, List.sum_cons, List.sum_nil,
    Finset.prod_range_succ, Finset.prod_range_zero, qIntL, Finset.sum_range_succ,
    Finset.sum_range_zero, coe_uT, coe_uT_inv, Nat.reduceAdd]
  linear_combination (0) * hts

/-! ### `S(n)` for `2 ≤ n ≤ 6` -/

theorem Sbal_uT_2 : Sbal uT 2 = 2 := by
  rw [Sbal_eq_sum _ _ (by decide), show partsLE 2 2 2 = [[1,1],[2]] from by decide]
  simp only [List.map, List.sum_cons, List.sum_nil, dimBal_uT_2, dimBal_uT_1_1]
  ring

theorem Sbal_uT_3 : Sbal uT 3 = 𝕤 + 𝕥 + 2 := by
  rw [Sbal_eq_sum _ _ (by decide), show partsLE 3 3 3 = [[1,1,1],[2,1],[3]] from by decide]
  simp only [List.map, List.sum_cons, List.sum_nil, dimBal_uT_3, dimBal_uT_2_1, dimBal_uT_1_1_1]
  ring

theorem Sbal_uT_4 : Sbal uT 4 = 3*𝕤^2 + 3*𝕥^2 + 4 := by
  rw [Sbal_eq_sum _ _ (by decide), show partsLE 4 4 4 = [[1,1,1,1],[2,1,1],[2,2],[3,1],[4]] from by decide]
  simp only [List.map, List.sum_cons, List.sum_nil, dimBal_uT_4, dimBal_uT_3_1, dimBal_uT_2_2, dimBal_uT_2_1_1, dimBal_uT_1_1_1_1]
  ring

theorem Sbal_uT_5 : Sbal uT 5 = 3*𝕤^4 + 2*𝕤^3 + 3*𝕤^2 + 2*𝕤 + 3*𝕥^4 + 2*𝕥^3 + 3*𝕥^2 + 2*𝕥 + 6 := by
  rw [Sbal_eq_sum _ _ (by decide), show partsLE 5 5 5 = [[1,1,1,1,1],[2,1,1,1],[2,2,1],[3,1,1],[3,2],[4,1],[5]] from by decide]
  simp only [List.map, List.sum_cons, List.sum_nil, dimBal_uT_5, dimBal_uT_4_1, dimBal_uT_3_2, dimBal_uT_3_1_1, dimBal_uT_2_2_1, dimBal_uT_2_1_1_1, dimBal_uT_1_1_1_1_1]
  ring

theorem Sbal_uT_6 : Sbal uT 6 = 𝕤^7 + 6*𝕤^6 + 2*𝕤^5 + 6*𝕤^4 + 2*𝕤^3 + 12*𝕤^2 + 3*𝕤 + 𝕥^7 + 6*𝕥^6 + 2*𝕥^5 + 6*𝕥^4 + 2*𝕥^3 + 12*𝕥^2 + 3*𝕥 + 12 := by
  rw [Sbal_eq_sum _ _ (by decide), show partsLE 6 6 6 = [[1,1,1,1,1,1],[2,1,1,1,1],[2,2,1,1],[2,2,2],[3,1,1,1],[3,2,1],[3,3],[4,1,1],[4,2],[5,1],[6]] from by decide]
  simp only [List.map, List.sum_cons, List.sum_nil, dimBal_uT_6, dimBal_uT_5_1, dimBal_uT_4_2, dimBal_uT_4_1_1, dimBal_uT_3_3, dimBal_uT_3_2_1, dimBal_uT_3_1_1_1, dimBal_uT_2_2_2, dimBal_uT_2_2_1_1, dimBal_uT_2_1_1_1_1, dimBal_uT_1_1_1_1_1_1]
  ring

/-! ## The tails in `ℤ[T, T⁻¹]` -/

theorem tailD_uT_two : tailD uT 2 = Sbal uT 4 - Sbal uT 3 - qIntL uT 3 * Sbal uT 2 := rfl
theorem tailD_uT_three : tailD uT 3 = Sbal uT 5 - Sbal uT 4 - qIntL uT 4 * Sbal uT 3 := rfl
theorem tailD_uT_four : tailD uT 4 = Sbal uT 6 - Sbal uT 5 - qIntL uT 5 * Sbal uT 4 := rfl

open CyclotomicBoundaryKeystone Polynomial in
theorem D4_eval_uT : D4.eval₂ (Int.castRingHom _) 𝕥 = 𝕥 ^ 2 * tailD uT 2 := by
  rw [tailD_uT_two, Sbal_uT_4, Sbal_uT_3, Sbal_uT_2]
  simp only [D4, eval₂_sub, eval₂_add, eval₂_pow, eval₂_X, eval₂_one,
    qIntL, Finset.sum_range_succ, Finset.sum_range_zero, coe_uT, coe_uT_inv]
  linear_combination (-𝕤*𝕥 + 2*𝕥^2 + 𝕥 - 1) * hts

open CyclotomicBoundaryKeystone Polynomial in
theorem D5_eval_uT : D5.eval₂ (Int.castRingHom _) 𝕥 = 𝕥 ^ 4 * tailD uT 3 := by
  rw [tailD_uT_three, Sbal_uT_5, Sbal_uT_4, Sbal_uT_3]
  simp only [D5, eval₂_sub, eval₂_add, eval₂_pow, eval₂_X, eval₂_mul,
    eval₂_ofNat, qIntL, Finset.sum_range_succ, Finset.sum_range_zero, coe_uT, coe_uT_inv]
  linear_combination (-2*𝕤^3*𝕥^3 + 2*𝕤^2*𝕥^4 - 2*𝕤^2*𝕥^2 + 2*𝕤*𝕥^5 + 2*𝕤*𝕥^4 + 2*𝕤*𝕥^3 - 2*𝕤*𝕥 + 2*𝕥^6 + 2*𝕥^5 + 2*𝕥^4 + 2*𝕥^2 - 2) * hts

open CyclotomicBoundaryKeystone Polynomial in
theorem D6_eval_uT :
    (Phi1 ^ 2 * Phi5 * C6core).eval₂ (Int.castRingHom _) 𝕥 = 𝕥 ^ 7 * tailD uT 4 := by
  rw [tailD_uT_four, Sbal_uT_6, Sbal_uT_5, Sbal_uT_4]
  simp only [Phi1, Phi5, C6core, eval₂_sub, eval₂_add, eval₂_pow, eval₂_X, eval₂_one, eval₂_mul,
    eval₂_ofNat, qIntL, Finset.sum_range_succ, Finset.sum_range_zero, coe_uT, coe_uT_inv]
  linear_combination (-𝕤^6*𝕥^6 - 3*𝕤^5*𝕥^6 - 𝕤^5*𝕥^5 + 3*𝕤^4*𝕥^7 - 2*𝕤^4*𝕥^6 - 3*𝕤^4*𝕥^5 - 𝕤^4*𝕥^4 + 6*𝕤^3*𝕥^8 + 4*𝕤^3*𝕥^6 - 2*𝕤^3*𝕥^5 - 3*𝕤^3*𝕥^4 - 𝕤^3*𝕥^3 + 6*𝕤^2*𝕥^9 + 10*𝕤^2*𝕥^7 + 4*𝕤^2*𝕥^5 - 2*𝕤^2*𝕥^4 - 3*𝕤^2*𝕥^3 - 𝕤^2*𝕥^2 + 6*𝕤*𝕥^10 + 10*𝕤*𝕥^8 + 𝕤*𝕥^6 + 4*𝕤*𝕥^4 - 2*𝕤*𝕥^3 - 3*𝕤*𝕥^2 - 𝕤*𝕥 + 3*𝕥^11 + 10*𝕥^9 + 10*𝕥^7 - 𝕥^6 + 𝕥^5 + 4*𝕥^3 - 2*𝕥^2 - 3*𝕥 - 1) * hts

/-! ## Every commutative ring -/

theorem evAt_T_one {R : Type*} [CommRing R] (q : Rˣ) : evAt q 𝕥 = (q : R) := by
  rw [← coe_uT]; exact congrArg Units.val (map_uT q)

theorem evAt_comp_intCast {R : Type*} [CommRing R] (q : Rˣ) :
    (evAt q).comp (Int.castRingHom (LaurentPolynomial ℤ)) = Int.castRingHom R :=
  RingHom.ext_int _ _

theorem eval_of_uT {R : Type*} [CommRing R] (q : Rˣ) (P : Polynomial ℤ) (k n : ℕ)
    (h : P.eval₂ (Int.castRingHom _) 𝕥 = 𝕥 ^ k * tailD uT n) :
    P.eval₂ (Int.castRingHom R) (q : R) = (q : R) ^ k * tailD q n := by
  have h' := congrArg (evAt q) h
  rwa [Polynomial.hom_eval₂, evAt_comp_intCast, evAt_T_one, map_mul, map_pow, evAt_T_one,
    ← tailD_map, map_uT] at h'

open CyclotomicBoundaryKeystone in
/-- **`D(4)` is the tail:** `D4(q) = q² · tailD q 2`, over every commutative ring. -/
theorem D4_eval_eq {R : Type*} [CommRing R] (q : Rˣ) :
    D4.eval₂ (Int.castRingHom R) (q : R) = (q : R) ^ 2 * tailD q 2 :=
  eval_of_uT q _ _ _ D4_eval_uT

open CyclotomicBoundaryKeystone in
/-- **`D(5)` is the tail:** `D5(q) = q⁴ · tailD q 3`, over every commutative ring. -/
theorem D5_eval_eq {R : Type*} [CommRing R] (q : Rˣ) :
    D5.eval₂ (Int.castRingHom R) (q : R) = (q : R) ^ 4 * tailD q 3 :=
  eval_of_uT q _ _ _ D5_eval_uT

open CyclotomicBoundaryKeystone in
/-- **`D(6)` is the tail:** `(Φ₁² Φ₅ C₆)(q) = q⁷ · tailD q 4`, over every commutative ring. -/
theorem D6_eval_eq {R : Type*} [CommRing R] (q : Rˣ) :
    (Phi1 ^ 2 * Phi5 * C6core).eval₂ (Int.castRingHom R) (q : R) = (q : R) ^ 7 * tailD q 4 :=
  eval_of_uT q _ _ _ D6_eval_uT

open CyclotomicBoundaryKeystone Polynomial in
/-- **The tail at `n = 4` is cyclotomic:** `q² · D(4) = Φ₁(q)² Φ₃(q)`. -/
theorem tailD_two_cyclotomic {R : Type*} [CommRing R] (q : Rˣ) :
    (q : R) ^ 2 * tailD q 2 = ((cyclotomic 1 ℤ) ^ 2 * cyclotomic 3 ℤ).eval₂ (Int.castRingHom R) q := by
  rw [← D4_eval_eq, D4_cyclotomic]

open CyclotomicBoundaryKeystone Polynomial in
/-- **The tail at `n = 5` is cyclotomic:** `q⁴ · D(5) = 2 Φ₁(q)² Φ₂(q)² Φ₃(q) Φ₆(q)`. -/
theorem tailD_three_cyclotomic {R : Type*} [CommRing R] (q : Rˣ) :
    (q : R) ^ 4 * tailD q 3 = (2 * ((cyclotomic 1 ℤ) ^ 2 * (cyclotomic 2 ℤ) ^ 2 * cyclotomic 3 ℤ *
      cyclotomic 6 ℤ)).eval₂ (Int.castRingHom R) q := by
  rw [← D5_eval_eq, D5_cyclotomic]

open CyclotomicBoundaryKeystone Polynomial in
/-- **The tail at `n = 6`:** `q⁷ · D(6) = Φ₁(q)² Φ₅(q) C₆(q)`, with `C₆` the non-cyclotomic core
of `C6core_non_cyclotomic`. -/
theorem tailD_four_factor {R : Type*} [CommRing R] (q : Rˣ) :
    (q : R) ^ 7 * tailD q 4 =
      ((cyclotomic 1 ℤ) ^ 2 * cyclotomic 5 ℤ * C6core).eval₂ (Int.castRingHom R) q := by
  rw [← D6_eval_eq, Phi1_cyclotomic, Phi5_cyclotomic]

end InvolutionStatisticGeneral
end QOU.Mass
