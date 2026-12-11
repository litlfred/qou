/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.OcneanuMarkovTraceEveryZ
import HeckeTemperleyLieb.OcneanuWeightWindowInvolution

/-!
# The one-row and one-column Ocneanu weights in closed form, at every `z`

`OcneanuMarkovTraceEveryZ` proves that the Ocneanu trace at **every** parameter `z` is the
weighted character sum `tr = Σ_λ w_λ(q, z) χ_λ`, with `w = ocneanuWeight q z`, and that on the
Wenzl lattice `z = z_r` this weight is Wenzl's level-`r` weight. This file evaluates the weight on
the two shapes the cable symmetriser and antisymmetriser see, the one-row diagram `(k)` and its
transpose `(1^k)`. Preregistered in `docs/audits/2026-12-07-markov-row-weight-prereg.md`.

Notation: `[j] = levelBracket j (q²) = Σ_{i<j} q^{2i}`, `[k]! = Π_{h<k} [h+1]`, `h = q − q⁻¹`.

* `ocneanuWeight_row` (T1): `[k]! · w_{(k)}(q, z) = Π_{j<k} (1 + z q [j])`.
* `ocneanuWeight_col` (T2): `[k]! · w_{(1^k)}(q, z) = Π_{j<k} (1 + (h − z) q [j])`, `h = q − qi`,
  `q · qi = 1`, over a commutative ring (field form `ocneanuWeight_col_of_ne_zero`).
* `wenzlWeight_row` (T4): at `z = z_r`, the level-`r` Wenzl weight of `(k)` in the same form.

The proof is one factorisation per cell: the numerator factor of the cell `(0, j)` is
`(q² − 1)(1 + z q [j])`, and the hook of `(0, j)` in `(k)` is `k − j`, so the hook product is
`Π_h (q² − 1)[h]`. The column is the row through `ocneanuWeight_transpose_reflect`.

The statements are multiplied out (`[k]! · w = …`), so no division by a `q`-factorial appears.

## Base ring (§7c)

T1 and T2 are over a commutative ring `K`, every `z : K`, with `q · qi = 1` for T2 and the hook
factors `(q²)^{h} − 1`, `1 ≤ h ≤ k`, units; no ordering, nothing archimedean, no measured value.
T4 stays over a field because its subject, `wenzlWeight` and `wenzlZ`, is defined over a field
upstream (`WenzlWeightLevelR`, `OcneanuMarkovTraceEveryZ`).

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. 126 (1987) 335–388, §5.
-- Ref: [wenzl1988] https://doi.org/10.1007/BF01404457
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.RowColumnWeight

open QOU.SchurWeyl YoungDiagram Finset

/-- The one-row Young diagram `(k)`: cells `(0, j)`, `j < k`. -/
def rowYD (k : ℕ) : YoungDiagram where
  cells := {0} ×ˢ range k
  isLowerSet := by
    intro a b hba ha
    simp only [coe_product, coe_singleton, coe_range, Set.mem_prod, Set.mem_singleton_iff,
      Set.mem_Iio] at ha ⊢
    obtain ⟨h1, h2⟩ := hba
    exact ⟨Nat.le_zero.mp (ha.1 ▸ h1), lt_of_le_of_lt h2 ha.2⟩

theorem rowYD_cells (k : ℕ) : (rowYD k).cells = {0} ×ˢ range k := rfl

theorem prod_rowYD {M : Type*} [CommMonoid M] (k : ℕ) (f : ℕ × ℕ → M) :
    ∏ c ∈ (rowYD k).cells, f c = ∏ j ∈ range k, f (0, j) := by
  rw [rowYD_cells, prod_product, prod_singleton]

/-- The hook of `(0, j)` in `(k)` is `k − j`. -/
theorem hookLength_rowYD (k j : ℕ) : hookLength (rowYD k) (0, j) = k - j := by
  unfold hookLength
  have e1 : (rowYD k).cells.filter (fun d => d.1 = (0, j).1 ∧ (0, j).2 ≤ d.2)
      = {0} ×ˢ Ico j k := by
    ext ⟨a, b⟩
    simp only [rowYD_cells, mem_filter, mem_product, mem_singleton, mem_range, mem_Ico]
    omega
  have e2 : (rowYD k).cells.filter (fun d => d.2 = (0, j).2 ∧ (0, j).1 < d.1) = ∅ := by
    ext ⟨a, b⟩
    simp only [rowYD_cells, mem_filter, mem_product, mem_singleton, mem_range,
      Finset.notMem_empty, iff_false]
    omega
  rw [e1, e2, card_product, card_singleton, Nat.card_Ico, card_empty]
  omega

section Ring

variable {K : Type*} [CommRing K]

/-- `Q^j − 1 = (Q − 1)[j]_Q`. -/
theorem pow_sub_one_eq (Q : K) (j : ℕ) : Q ^ j - 1 = (Q - 1) * levelBracket j Q := by
  have := one_sub_pow_eq_mul_levelBracket j Q
  linear_combination -this

/-- The `q²`-factorial `[k]! = Π_{h<k} [h+1]_{q²}`. -/
noncomputable def qfact (q : K) (k : ℕ) : K := ∏ h ∈ range k, levelBracket (h + 1) (q ^ 2)

/-- **T1. The one-row weight.** `[k]! · w_{(k)}(q, z) = Π_{j<k} (1 + z q [j]_{q²})`, every `z`. -/
theorem ocneanuWeight_row (q z : K) (k : ℕ) (hden : ∀ h < k, IsUnit ((q ^ 2) ^ (h + 1) - 1)) :
    qfact q k * ocneanuWeight q z (rowYD k)
      = ∏ j ∈ range k, (1 + z * q * levelBracket j (q ^ 2)) := by
  rw [ocneanuWeight, prod_rowYD, prod_rowYD]
  -- numerator, cell by cell
  have hnum : ∀ j ∈ range k,
      q ^ (2 * (0, j).1) * (q ^ 2 - 1 - q * z) + q ^ (2 * (0, j).2 + 1) * z
        = (q ^ 2 - 1) * (1 + z * q * levelBracket j (q ^ 2)) := by
    intro j _
    have h := pow_sub_one_eq (q ^ 2) j
    have e : q ^ (2 * j + 1) = (q ^ 2) ^ j * q := by rw [pow_succ, pow_mul]
    simp only [mul_zero, pow_zero, one_mul]
    rw [e]
    linear_combination (q * z) * h
  -- denominator, by reflecting the hook index
  have hden' : ∏ j ∈ range k, (q ^ (2 * hookLength (rowYD k) (0, j)) - 1)
      = ∏ h ∈ range k, ((q ^ 2 - 1) * levelBracket (h + 1) (q ^ 2)) := by
    rw [← prod_range_reflect (fun h => (q ^ 2 - 1) * levelBracket (h + 1) (q ^ 2)) k]
    refine prod_congr rfl fun j hj => ?_
    have hjk := mem_range.mp hj
    rw [hookLength_rowYD k j, pow_mul, pow_sub_one_eq, show k - 1 - j + 1 = k - j by omega]
  have hU : IsUnit (∏ h ∈ range k, ((q ^ 2 - 1) * levelBracket (h + 1) (q ^ 2))) := by
    refine IsUnit.prod_iff.mpr fun h hh => ?_
    rw [← pow_sub_one_eq]
    exact hden h (mem_range.mp hh)
  rw [prod_congr rfl hnum, hden']
  have e := Ring.mul_inverse_cancel _ hU
  rw [prod_mul_distrib, prod_const] at e ⊢
  rw [prod_mul_distrib, prod_const, qfact]
  simp only [card_range] at e ⊢
  linear_combination (∏ j ∈ range k, (1 + z * q * levelBracket j (q ^ 2))) * e

/-- **Sign-transpose identity over a commutative ring.** With `q · qi = 1` (so `qi = q⁻¹`) and
`h = q − qi`: `w_{μ'}(q, h − z) = w_μ(q, z)`. Cell by cell, the transposed numerator at
`h − z` is the original numerator (`q · (h − z) = q² − 1 − qz`), and the hook product is
transpose-invariant. Over a field this is `WindowInvolution.ocneanuWeight_transpose_reflect`. -/
theorem ocneanuWeight_transpose_reflect_of_mul_eq_one (q qi z : K) (hqi : q * qi = 1)
    (mu : YoungDiagram) :
    ocneanuWeight q (q - qi - z) mu.transpose = ocneanuWeight q z mu := by
  unfold ocneanuWeight
  rw [WindowInvolution.prod_cells_transpose, WindowInvolution.prod_cells_transpose]
  congr 1
  · refine prod_congr rfl fun c _ => ?_
    simp only [Prod.fst_swap, Prod.snd_swap]
    have e1 : q ^ (2 * c.2 + 1) = q ^ (2 * c.2) * q := by rw [pow_succ]
    have e2 : q ^ (2 * c.1 + 1) = q ^ (2 * c.1) * q := by rw [pow_succ]
    rw [e1, e2]
    linear_combination (q ^ (2 * c.2) - q ^ (2 * c.1)) * hqi
  · congr 1
    refine prod_congr rfl fun c hc => ?_
    rw [WindowInvolution.hookLength_transpose mu hc]

/-- **T2. The one-column weight.** `[k]! · w_{(1^k)}(q, z) = Π_{j<k} (1 + (h − z) q [j]_{q²})`,
`h = q − qi` with `q · qi = 1`, every `z`. Stated over a commutative ring; the hook product is a
unit by hypothesis. The field form, with `qi = q⁻¹`, is `ocneanuWeight_col_of_ne_zero`. -/
theorem ocneanuWeight_col (q qi z : K) (hqi : q * qi = 1) (k : ℕ)
    (hden : ∀ h < k, IsUnit ((q ^ 2) ^ (h + 1) - 1)) :
    qfact q k * ocneanuWeight q z (rowYD k).transpose
      = ∏ j ∈ range k, (1 + (q - qi - z) * q * levelBracket j (q ^ 2)) := by
  have e := ocneanuWeight_transpose_reflect_of_mul_eq_one q qi (q - qi - z) hqi (rowYD k)
  rw [sub_sub_cancel] at e
  rw [e]
  exact ocneanuWeight_row q (q - qi - z) k hden

end Ring

section Field

variable {K : Type*} [Field K]

/-- **T2 over a field.** `[k]! · w_{(1^k)}(q, z) = Π_{j<k} (1 + (h − z) q [j]_{q²})`,
`h = q − q⁻¹`, every `z`: the ring statement `ocneanuWeight_col` at `qi = q⁻¹`. -/
theorem ocneanuWeight_col_of_ne_zero (q z : K) (hq : q ≠ 0) (k : ℕ)
    (hden : ∀ h < k, (q ^ 2) ^ (h + 1) ≠ 1) :
    qfact q k * ocneanuWeight q z (rowYD k).transpose
      = ∏ j ∈ range k, (1 + (q - q⁻¹ - z) * q * levelBracket j (q ^ 2)) :=
  ocneanuWeight_col q q⁻¹ z (mul_inv_cancel₀ hq) k fun h hh => (sub_ne_zero.2 (hden h hh)).isUnit

/-- **T4. The level-`r` Wenzl weight of `(k)`.** At `z_r = Q^r/(q [r]_Q)`, `Q = q²`:
`[k]! · wenzlWeight r (q²) (k) = Π_{j<k} (1 + z_r q [j]_{q²})`. -/
theorem wenzlWeight_row (q : K) (hq : q ≠ 0) {r : ℕ} (hB : levelBracket r (q ^ 2) ≠ 0) (k : ℕ)
    (hden : ∀ h < k, (q ^ 2) ^ (h + 1) ≠ 1) :
    qfact q k * wenzlWeight r (q ^ 2) (rowYD k)
      = ∏ j ∈ range k, (1 + wenzlZ q r * q * levelBracket j (q ^ 2)) := by
  rw [← ocneanuWeight_wenzlZ q hq hB]
  exact ocneanuWeight_row q _ k fun h hh => (sub_ne_zero.2 (hden h hh)).isUnit

end Field

end QOU.SchurWeyl.RowColumnWeight
