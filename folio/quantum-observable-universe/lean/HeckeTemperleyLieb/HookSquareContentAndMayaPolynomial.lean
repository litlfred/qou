/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import HeckeTemperleyLieb.HookLengthAddCell
import HeckeTemperleyLieb.WenzlWeightVanishing
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Data.Finset.SDiff
import Mathlib.Order.Interval.Finset.Nat

/-!
# Macdonald Hook-Square Identity, Maya Particle-Hole Multiplicity, & Covariance Polynomial Factorization

Combinatorial and `[CommRing R]` algebraic infrastructure advancing `qou-ogrk` (Advances 1 & 2) and
`qou-g0n2` (Deliverable 1) in `HeckeTemperleyLieb` (`0 sorry`, `0` custom axioms, `0 native_decide`,
`0 Real.*`, `0 [Field]`, `0 QOU.*` upward imports):

1. **Section 1 — Classical Macdonald I.1 Ex. 3 Hook-Square Identity (`∀ ν : YoungDiagram`):**
   - `hookLength_eq_rowLen_add_colLen_sub` & `hookLength_eq_wenzlHook`: bridges
     `QOU.SchurWeyl.hookLength` (`OcneanuWeight`) to `(ν.rowLen x.1 - x.2) + (ν.colLen x.2 - (x.1 + 1))`
     and `QOU.QBeta.WenzlWeight.hook` for every `x ∈ ν`, and proves `1 ≤ hookLength ν x ≤ |ν|`.
   - `sum_hookSq_addCell`: four-quadrant `addCell` difference law
     `∑_{x ∈ ν+s} h_{ν+s}(x)² - ∑_{x ∈ ν} h_ν(x)² = (s.2 - s.1)² + 2|ν| + 1`.
   - `sum_hookSq_eq_sum_contentSq_add_card_sq`: proves unconditionally for **every**
     `ν : YoungDiagram` (discharging the general-`n` version of `YoungDiagramKernel.lean`'s
     `k ≤ 8` `decide` check):
     `∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 2 = (∑ x ∈ ν.cells, ((x.2 : ℤ) - (x.1 : ℤ)) ^ 2) + (ν.cells.card : ℤ) ^ 2`.

2. **Section 2 — Maya Diagram / Beta-Set Particle-Hole Hook Multiplicity (`qou-g0n2` Deliverable 1):**
   - Formalizes the finite beta-set `mayaBetaSet ν M = { ν.rowLen i + (M - 1 - i) | i < M }`
     (`card = M`) for any `M` with `ν.colLen 0 ≤ M`.
   - Proves row-wise hole surjectivity `(range (ν.rowLen i)).image (holePos ν M i) = (range (betaNum ν M i)) \ mayaBetaSet ν M`
     and constructs the exact bijection `mayaHookEquiv` between `{x ∈ ν.cells | hookLength ν x = v}`
     (`v ≥ 1`) and `{b ∈ mayaBetaSet ν M | v ≤ b ∧ b - v ∉ mayaBetaSet ν M}`:
     * `hookMultiplicity_eq_maya_particle_hole`:
       `hookMultiplicity ν v = ((mayaBetaSet ν M).filter (fun b => v ≤ b ∧ b - v ∉ mayaBetaSet ν M)).card`.
     * `hookMultiplicity_eq_sum_mayaOcc`:
       `hookMultiplicity ν v = ∑ a ∈ Finset.range L, (1 - mayaOcc ν M a) * mayaOcc ν M (a + v)`
       for `ν.rowLen 0 + M ≤ L`.
     * `sum_hookMultiplicity_eq_card` & `sum_pow_mul_hookMultiplicity`: exact zeroth and `k`-th
       hook-multiplicity moments over `[CommRing R]`.

3. **Section 3 — Division-Free `[CommRing R]` Covariance, Moments, & `P(X) = X(X - 1)R(X)` (`qou-ogrk`):**
   - Defines division-free scaled covariance `covW S w F G` over arbitrary `[CommRing R]`, proving
     constant-annihilation, shift-invariance, linearity, and Cauchy–Schwarz double-square identity
     `2 * covW S w F F = ∑_{a,b ∈ S} w_a w_b (F_a - F_b)²`.
   - Proves for hook-multiplicity covariances `ν_v = covW S w (N · v) ω₃`:
     * `sum_nuCoeff_eq_zero`: `∑_{v=1}^n ν_v = 0` when `∑_{v=1}^n N_v(λ)` is constant on `S`;
     * `second_moment_nuCoeff_eq_covW_contentSq` & `second_moment_nuCoeff_eq_var_omega3`:
       `∑_{v=1}^n v² ν_v = covW S w contentSqSum ω₃ = covW S w ω₃ ω₃` when `ω₃ = contentSqSum - c₀`.
   - Constructs the explicit upper-tail quotient polynomial
     `nuQuotientPoly n ν_fn = ∑_{j < n - 1} C (∑_{v = j + 2}^n ν_v) X^j` (`natDegree + 2 ≤ n` for `n ≥ 2`)
     and proves over **every `[CommRing R]`** (`nuPoly_eq_X_mul_X_sub_one_mul`):
     `P(X) = X * (X - 1) * nuQuotientPoly n ν_fn`,
     together with the ordered-ring sufficiency lemma `nuPoly_eval_nonpos_of_nuQuotientPoly_nonneg`.

## Scope & §13a Honesty Note (`Refs: qou-ogrk, qou-g0n2`)

Per the `2026-07-25` measurement in `beans/defs/qou-ogrk--*.md`, pointwise non-negativity
`0 ≤ (nuQuotientPoly n ν_fn).eval x` on `x ∈ (0, 1)` holds for `n ≤ 28` under Plancherel weights
and **fails** at `n = 29` (`nuQuotientPoly(0) = -ν_1 < 0`, `x* ≈ 0.00816`) and `n = 30`. Thus
`nuPoly_eval_nonpos_of_nuQuotientPoly_nonneg` is a sufficient criterion for `n ≤ 28` and does NOT
by itself close `Cov_Planch(ln f^λ, ω₃(λ)) < 0` for all `n ≥ 4`; beans `qou-ogrk` and `qou-g0n2`
remain open.

-- Ref: [macdonald1995] Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed., §I.1 Ex. 1 & 3
-- Ref: [jameskerber1981] James & Kerber, The Representation Theory of the Symmetric Group, §2.7 (beta-numbers / Maya diagrams)
-/

set_option autoImplicit false

namespace HeckeTemperleyLieb.HookSquareContentAndMaya

open Finset Polynomial
open _root_.QOU.Mathlib
  (IsCornerCell eraseCorner mem_eraseCorner card_eraseCorner
   IsAddableCell addCell mem_addCell card_addCell
   addCell_eraseCorner isAddableCell_eraseCorner rowLen_pos_iff)
open _root_.QOU.SchurWeyl
  (hookLength not_mem_of_isAddableCell_le hookLength_addCell_self
   rowLen_of_isAddableCell colLen_of_isAddableCell hookLength_addCell_of_mem)

/-! ## Section 1: Closed-Form `hookLength`, Bounds, & Macdonald's Hook-Square Identity -/

section MacdonaldHookSquare

/-- Arm cardinality in row `x.1` weakly to the right of `x.2` equals `ν.rowLen x.1 - x.2`. -/
lemma card_arm_filter_eq_sub (ν : YoungDiagram) (x : ℕ × ℕ) :
    (ν.cells.filter (fun d => d.1 = x.1 ∧ x.2 ≤ d.2)).card = ν.rowLen x.1 - x.2 := by
  have heq :
      ν.cells.filter (fun d => d.1 = x.1 ∧ x.2 ≤ d.2) =
        (Finset.Ico x.2 (ν.rowLen x.1)).map
          ⟨fun j => (x.1, j), fun a b h => by simpa using h⟩ := by
    ext ⟨a, b⟩
    simp only [Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
      Finset.mem_map, Finset.mem_Ico, Function.Embedding.coeFn_mk, Prod.mk.injEq]
    constructor
    · rintro ⟨hlt, rfl, hle⟩
      exact ⟨b, ⟨hle, hlt⟩, rfl, rfl⟩
    · rintro ⟨j, ⟨hle, hlt⟩, rfl, rfl⟩
      exact ⟨hlt, rfl, hle⟩
  rw [heq, Finset.card_map, Nat.card_Ico]

/-- Leg cardinality in column `x.2` strictly below `x.1` equals `ν.colLen x.2 - (x.1 + 1)`. -/
lemma card_leg_filter_eq_sub (ν : YoungDiagram) (x : ℕ × ℕ) :
    (ν.cells.filter (fun d => d.2 = x.2 ∧ x.1 < d.1)).card = ν.colLen x.2 - (x.1 + 1) := by
  have heq :
      ν.cells.filter (fun d => d.2 = x.2 ∧ x.1 < d.1) =
        (Finset.Ico (x.1 + 1) (ν.colLen x.2)).map
          ⟨fun i => (i, x.2), fun a b h => by simpa using h⟩ := by
    ext ⟨a, b⟩
    simp only [Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
      Finset.mem_map, Finset.mem_Ico, Function.Embedding.coeFn_mk, Prod.mk.injEq]
    constructor
    · rintro ⟨hlt, rfl, hgt⟩
      exact ⟨a, ⟨by omega, hlt⟩, rfl, rfl⟩
    · rintro ⟨i, ⟨hle, hlt⟩, rfl, rfl⟩
      exact ⟨hlt, rfl, by omega⟩
  rw [heq, Finset.card_map, Nat.card_Ico]

/-- **Closed-Form Row/Column Formula for `hookLength`:**
For any cell `x ∈ ν`, `hookLength ν x = (ν.rowLen x.1 - x.2) + (ν.colLen x.2 - (x.1 + 1))`. -/
theorem hookLength_eq_rowLen_add_colLen_sub {ν : YoungDiagram} {x : ℕ × ℕ} (_hx : x ∈ ν) :
    hookLength ν x = (ν.rowLen x.1 - x.2) + (ν.colLen x.2 - (x.1 + 1)) := by
  unfold hookLength
  rw [card_arm_filter_eq_sub ν x, card_leg_filter_eq_sub ν x]

/-- Bridge between `QOU.SchurWeyl.hookLength` (`OcneanuWeight`) and `QOU.QBeta.WenzlWeight.hook`
on every cell `x ∈ ν.cells`. -/
theorem hookLength_eq_wenzlHook {ν : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ ν.cells) :
    hookLength ν x = _root_.QOU.QBeta.WenzlWeight.hook ν x := by
  have hx' : x ∈ ν := (YoungDiagram.mem_cells x).mp hx
  have hrow : x.2 < ν.rowLen x.1 := YoungDiagram.mem_iff_lt_rowLen.mp hx'
  have hcol : x.1 < ν.colLen x.2 := YoungDiagram.mem_iff_lt_colLen.mp hx'
  rw [hookLength_eq_rowLen_add_colLen_sub hx']
  unfold _root_.QOU.QBeta.WenzlWeight.hook
  omega

/-- **Geometric Hook Bounds (`1 ≤ hookLength ν x ≤ |ν|`):**
Every cell `x ∈ ν.cells` has `1 ≤ hookLength ν x` and `hookLength ν x ≤ ν.cells.card`. -/
theorem hookLength_bounds_of_mem {ν : YoungDiagram} {x : ℕ × ℕ} (hx : x ∈ ν.cells) :
    1 ≤ hookLength ν x ∧ hookLength ν x ≤ ν.cells.card := by
  let arm := ν.cells.filter (fun d => d.1 = x.1 ∧ x.2 ≤ d.2)
  let leg := ν.cells.filter (fun d => d.2 = x.2 ∧ x.1 < d.1)
  have hx_arm : x ∈ arm := Finset.mem_filter.mpr ⟨hx, rfl, le_rfl⟩
  have hpos : 1 ≤ arm.card := Finset.card_pos.mpr ⟨x, hx_arm⟩
  have hdisj : Disjoint arm leg := by
    rw [Finset.disjoint_left]
    intro d ha hl
    have ha' := (Finset.mem_filter.mp ha).2
    have hl' := (Finset.mem_filter.mp hl).2
    omega
  have hsub : arm ∪ leg ⊆ ν.cells :=
    Finset.union_subset (Finset.filter_subset _ _) (Finset.filter_subset _ _)
  have hcard : (arm ∪ leg).card = hookLength ν x := by
    rw [Finset.card_union_of_disjoint hdisj]
    rfl
  refine ⟨?_, ?_⟩
  · unfold hookLength
    change 1 ≤ arm.card + leg.card
    omega
  · rw [← hcard]
    exact Finset.card_le_card hsub

/-- Classical odd-number sum `∑_{k < m} (2k + 1) = m²`. -/
private lemma sum_range_two_mul_add_one (m : ℕ) :
    ∑ k ∈ Finset.range m, (2 * k + 1) = m ^ 2 := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih]
    ring

/-- Reflected odd-number sum `∑_{j < m} (2(m - 1 - j) + 1) = m²`. -/
private lemma sum_range_reflect_two_mul_add_one (m : ℕ) :
    ∑ j ∈ Finset.range m, (2 * (m - 1 - j) + 1) = m ^ 2 := by
  rw [Finset.sum_range_reflect (fun k => 2 * k + 1) m, sum_range_two_mul_add_one]

/-- Cardinality split `s.card = (s.filter p).card + (s.filter (¬ p ·)).card`. -/
private lemma card_eq_card_filter_add_card_filter_not {α : Type*} (s : Finset α)
    (p : α → Prop) [DecidablePred p] :
    s.card = (s.filter p).card + (s.filter (fun x => ¬ p x)).card := by
  simp only [Finset.card_eq_sum_ones]
  exact (Finset.sum_filter_add_sum_filter_not s p (fun _ => 1)).symm

/-- Cells of `ν` in row `r` form `(range (ν.rowLen r)).map (r, ·)`. -/
private lemma cells_filter_row_eq_map (ν : YoungDiagram) (r : ℕ) :
    ν.cells.filter (fun x => x.1 = r) =
      (Finset.range (ν.rowLen r)).map ⟨fun j => (r, j), fun a b h => by simpa using h⟩ := by
  ext ⟨a, b⟩
  simp only [Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk, Prod.mk.injEq]
  constructor
  · rintro ⟨hb, rfl⟩
    exact ⟨b, hb, rfl, rfl⟩
  · rintro ⟨j, hj, rfl, rfl⟩
    exact ⟨hj, rfl⟩

/-- Cells of `ν` in column `c` form `(range (ν.colLen c)).map (·, c)`. -/
private lemma cells_filter_col_eq_map (ν : YoungDiagram) (c : ℕ) :
    ν.cells.filter (fun x => x.2 = c) =
      (Finset.range (ν.colLen c)).map ⟨fun i => (i, c), fun a b h => by simpa using h⟩ := by
  ext ⟨a, b⟩
  simp only [Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
    Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk, Prod.mk.injEq]
  constructor
  · rintro ⟨ha, rfl⟩
    exact ⟨a, ha, rfl, rfl⟩
  · rintro ⟨i, hi, rfl, rfl⟩
    exact ⟨hi, rfl⟩

/-- **Four-Quadrant Partition of `|ν|` at an Addable Cell `s = (r, c)`:**
At an addable cell `s` (`c = ν.rowLen r`, `r = ν.colLen c`), the southeast quadrant `r ≤ x.1 ∧ c ≤ x.2`
is empty, the northwest quadrant `x.1 < r ∧ x.2 < c` is the full `r × c` rectangle, and the
southwest and northeast quadrants have cardinalities `∑_{j < c} (ν.colLen j - r)` and
`∑_{i < r} (ν.rowLen i - c)`. -/
theorem card_cells_four_quadrant_of_isAddableCell (ν : YoungDiagram) (s : ℕ × ℕ)
    (hs : IsAddableCell ν s) :
    ν.cells.card =
      s.1 * s.2 +
        (∑ j ∈ Finset.range s.2, (ν.colLen j - s.1)) +
        (∑ i ∈ Finset.range s.1, (ν.rowLen i - s.2)) := by
  set r := s.1
  set c := s.2
  have hc_eq : c = ν.rowLen r := rowLen_of_isAddableCell hs
  have hr_eq : r = ν.colLen c := colLen_of_isAddableCell hs
  -- Split ν.cells by `x.1 < r`, then each half by `x.2 < c`.
  have hsplit1 :
      ν.cells.card =
        (ν.cells.filter (fun x => x.1 < r)).card +
          (ν.cells.filter (fun x => ¬ x.1 < r)).card :=
    card_eq_card_filter_add_card_filter_not ν.cells (fun x => x.1 < r)
  -- Top half `x.1 < r`: split into NW (`x.2 < c`) and NE (`c ≤ x.2`).
  let top := ν.cells.filter (fun x => x.1 < r)
  have htop_split :
      top.card =
        (top.filter (fun x => x.2 < c)).card + (top.filter (fun x => ¬ x.2 < c)).card :=
    card_eq_card_filter_add_card_filter_not top (fun x => x.2 < c)
  -- NW = (range r) ×ˢ (range c)
  have hNW : top.filter (fun x => x.2 < c) = Finset.range r ×ˢ Finset.range c := by
    ext ⟨a, b⟩
    simp only [top, Finset.mem_filter, YoungDiagram.mem_cells, Finset.mem_product,
      Finset.mem_range]
    constructor
    · rintro ⟨⟨_, ha⟩, hb⟩
      exact ⟨ha, hb⟩
    · rintro ⟨ha, hb⟩
      have hrb : (r, b) ∈ ν := YoungDiagram.mem_iff_lt_rowLen.mpr (by omega)
      exact ⟨⟨ν.up_left_mem ha.le le_rfl hrb, ha⟩, hb⟩
  have hNW_card : (top.filter (fun x => x.2 < c)).card = r * c := by
    rw [hNW, Finset.card_product, Finset.card_range, Finset.card_range]
  -- NE = biUnion over i < r of {(i, j) | c ≤ j < ν.rowLen i}
  have hNE :
      top.filter (fun x => ¬ x.2 < c) =
        (Finset.range r).biUnion (fun i =>
          (Finset.Ico c (ν.rowLen i)).map ⟨fun j => (i, j), fun a b h => by simpa using h⟩) := by
    ext ⟨a, b⟩
    simp only [top, Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
      Finset.mem_biUnion, Finset.mem_range, Finset.mem_map, Finset.mem_Ico,
      Function.Embedding.coeFn_mk, Prod.mk.injEq, not_lt]
    constructor
    · rintro ⟨⟨hb, ha⟩, hcb⟩
      exact ⟨a, ha, b, ⟨hcb, hb⟩, rfl, rfl⟩
    · rintro ⟨i, hi, j, ⟨hcj, hj⟩, rfl, rfl⟩
      exact ⟨⟨hj, hi⟩, hcj⟩
  have hNE_card :
      (top.filter (fun x => ¬ x.2 < c)).card =
        ∑ i ∈ Finset.range r, (ν.rowLen i - c) := by
    rw [hNE, Finset.card_biUnion]
    · refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.card_map, Nat.card_Ico]
    · intro i₁ _ i₂ _ hne
      change Disjoint _ _
      rw [Finset.disjoint_left]
      intro x hx₁ hx₂
      simp only [Finset.mem_map, Function.Embedding.coeFn_mk] at hx₁ hx₂
      rcases hx₁ with ⟨_, _, rfl⟩
      rcases hx₂ with ⟨_, _, heq⟩
      exact hne (Prod.mk.inj heq).1.symm
  -- Bottom half `r ≤ x.1`: SE (`c ≤ x.2`) is empty, so all cells satisfy `x.2 < c` (SW).
  let bot := ν.cells.filter (fun x => ¬ x.1 < r)
  have hSW :
      bot =
        (Finset.range c).biUnion (fun j =>
          (Finset.Ico r (ν.colLen j)).map ⟨fun i => (i, j), fun a b h => by simpa using h⟩) := by
    ext ⟨a, b⟩
    simp only [bot, Finset.mem_filter, YoungDiagram.mem_cells, Finset.mem_biUnion,
      Finset.mem_range, Finset.mem_map, Finset.mem_Ico, Function.Embedding.coeFn_mk,
      Prod.mk.injEq, not_lt]
    constructor
    · rintro ⟨hab, hra⟩
      have hbc : b < c := by
        by_contra hnb
        exact not_mem_of_isAddableCell_le hs hab hra (by omega)
      exact ⟨b, hbc, a, ⟨hra, YoungDiagram.mem_iff_lt_colLen.mp hab⟩, rfl, rfl⟩
    · rintro ⟨j, hj, i, ⟨hri, hi⟩, rfl, rfl⟩
      exact ⟨YoungDiagram.mem_iff_lt_colLen.mpr hi, hri⟩
  have hSW_card : bot.card = ∑ j ∈ Finset.range c, (ν.colLen j - r) := by
    rw [hSW, Finset.card_biUnion]
    · refine Finset.sum_congr rfl fun j _ => ?_
      rw [Finset.card_map, Nat.card_Ico]
    · intro j₁ _ j₂ _ hne
      change Disjoint _ _
      rw [Finset.disjoint_left]
      intro x hx₁ hx₂
      simp only [Finset.mem_map, Function.Embedding.coeFn_mk] at hx₁ hx₂
      rcases hx₁ with ⟨_, _, rfl⟩
      rcases hx₂ with ⟨_, _, heq⟩
      exact hne (Prod.mk.inj heq).2.symm
  change ν.cells.card = r * c + (∑ j ∈ Finset.range c, (ν.colLen j - r)) +
    (∑ i ∈ Finset.range r, (ν.rowLen i - c))
  rw [hsplit1]
  change top.card + bot.card = _
  rw [htop_split, hNW_card, hNE_card, hSW_card]
  omega

/-- **`addCell` Step for the Hook-Square Sum (`Δ(∑ h²) = content(s)² + 2|ν| + 1`):**
Adjoining an addable cell `s` to `ν` increases `∑ h(□)²` by `(s.2 - s.1)² + 2|ν| + 1`. -/
theorem sum_hookSq_addCell (ν : YoungDiagram) (s : ℕ × ℕ) (hs : IsAddableCell ν s) :
    (∑ x ∈ (addCell ν s hs).cells, (hookLength (addCell ν s hs) x : ℤ) ^ 2) =
      (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 2) +
        ((s.2 : ℤ) - (s.1 : ℤ)) ^ 2 + (2 * (ν.cells.card : ℤ) + 1) := by
  have hs_not : s ∉ ν.cells := fun h => hs.1 ((YoungDiagram.mem_cells s).mp h)
  have hcells : (addCell ν s hs).cells = insert s ν.cells := rfl
  rw [hcells, Finset.sum_insert hs_not, hookLength_addCell_self ν s hs]
  -- Pointwise expansion on `x ∈ ν.cells`
  have hpt :
      ∀ x ∈ ν.cells,
        (hookLength (addCell ν s hs) x : ℤ) ^ 2 =
          (hookLength ν x : ℤ) ^ 2 +
            ((if x.1 = s.1 then (2 * hookLength ν x + 1 : ℕ) else 0 : ℕ) : ℤ) +
            ((if x.2 = s.2 then (2 * hookLength ν x + 1 : ℕ) else 0 : ℕ) : ℤ) := by
    intro x hx
    have hx' : x ∈ ν := (YoungDiagram.mem_cells x).mp hx
    rw [hookLength_addCell_of_mem ν s hs x hx']
    have hnot_both : ¬(x.1 = s.1 ∧ x.2 = s.2) := by
      rintro ⟨h1, h2⟩
      exact hs_not (Prod.ext h1 h2 ▸ hx)
    by_cases h1 : x.1 = s.1
    · have h2 : x.2 ≠ s.2 := fun h2 => hnot_both ⟨h1, h2⟩
      simp only [h1, h2, true_or, ↓reduceIte, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat,
        Nat.cast_one, Nat.cast_zero, add_zero]
      ring
    · by_cases h2 : x.2 = s.2
      · simp only [h1, h2, or_true, ↓reduceIte, Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat,
          Nat.cast_one, Nat.cast_zero]
        ring
      · simp only [h1, h2, or_self, ↓reduceIte, add_zero, Nat.cast_zero]
  rw [Finset.sum_congr rfl hpt, Finset.sum_add_distrib, Finset.sum_add_distrib]
  -- Evaluate the row sum and column sum in `ℕ` first.
  have hrow_nat :
      (∑ x ∈ ν.cells, if x.1 = s.1 then 2 * hookLength ν x + 1 else 0) =
        s.2 ^ 2 + 2 * ∑ j ∈ Finset.range s.2, (ν.colLen j - s.1) := by
    rw [← Finset.sum_filter, cells_filter_row_eq_map ν s.1, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    rw [← rowLen_of_isAddableCell hs]
    have hterm :
        ∀ j ∈ Finset.range s.2,
          2 * hookLength ν (s.1, j) + 1 =
            (2 * (s.2 - 1 - j) + 1) + 2 * (ν.colLen j - s.1) := by
      intro j hj
      have hj' : j < ν.rowLen s.1 := by
        rw [← rowLen_of_isAddableCell hs]
        exact Finset.mem_range.mp hj
      have hmem : (s.1, j) ∈ ν := YoungDiagram.mem_iff_lt_rowLen.mpr hj'
      have hcol : s.1 < ν.colLen j := YoungDiagram.mem_iff_lt_colLen.mp hmem
      rw [hookLength_eq_rowLen_add_colLen_sub hmem]
      dsimp only
      rw [← rowLen_of_isAddableCell hs]
      have hjlt : j < s.2 := Finset.mem_range.mp hj
      omega
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib,
      sum_range_reflect_two_mul_add_one s.2, ← Finset.mul_sum]
  have hcol_nat :
      (∑ x ∈ ν.cells, if x.2 = s.2 then 2 * hookLength ν x + 1 else 0) =
        s.1 ^ 2 + 2 * ∑ i ∈ Finset.range s.1, (ν.rowLen i - s.2) := by
    rw [← Finset.sum_filter, cells_filter_col_eq_map ν s.2, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    rw [← colLen_of_isAddableCell hs]
    have hterm :
        ∀ i ∈ Finset.range s.1,
          2 * hookLength ν (i, s.2) + 1 =
            (2 * (s.1 - 1 - i) + 1) + 2 * (ν.rowLen i - s.2) := by
      intro i hi
      have hi' : i < ν.colLen s.2 := by
        rw [← colLen_of_isAddableCell hs]
        exact Finset.mem_range.mp hi
      have hmem : (i, s.2) ∈ ν := YoungDiagram.mem_iff_lt_colLen.mpr hi'
      have hrow : s.2 < ν.rowLen i := YoungDiagram.mem_iff_lt_rowLen.mp hmem
      rw [hookLength_eq_rowLen_add_colLen_sub hmem]
      dsimp only
      rw [← colLen_of_isAddableCell hs]
      have hilt : i < s.1 := Finset.mem_range.mp hi
      omega
    rw [Finset.sum_congr rfl hterm, Finset.sum_add_distrib,
      sum_range_reflect_two_mul_add_one s.1, ← Finset.mul_sum]
  rw [← Nat.cast_sum, ← Nat.cast_sum, hrow_nat, hcol_nat]
  have hquad := card_cells_four_quadrant_of_isAddableCell ν s hs
  rw [hquad]
  push_cast
  ring

/-- Every nonempty Young diagram possesses a removable corner cell (attained at a cell maximizing
`x.1 + x.2`). -/
theorem exists_cornerCell_of_nonempty {ν : YoungDiagram} (hne : ν.cells.Nonempty) :
    ∃ c : ℕ × ℕ, IsCornerCell ν c := by
  obtain ⟨c, hc_mem, hc_max⟩ := Finset.exists_max_image ν.cells (fun x => x.1 + x.2) hne
  refine ⟨c, (YoungDiagram.mem_cells c).mp hc_mem, ?_, ?_⟩
  · intro hdown
    have h := hc_max (c.1 + 1, c.2) ((YoungDiagram.mem_cells _).mpr hdown)
    omega
  · intro hright
    have h := hc_max (c.1, c.2 + 1) ((YoungDiagram.mem_cells _).mpr hright)
    omega

/-- Induction principle on `YoungDiagram` generated from empty diagrams by `addCell`. -/
theorem youngDiagram_induction_addCell {P : YoungDiagram → Prop}
    (hempty : ∀ ν : YoungDiagram, ν.cells = ∅ → P ν)
    (hstep : ∀ (ν : YoungDiagram) (s : ℕ × ℕ) (hs : IsAddableCell ν s),
      P ν → P (addCell ν s hs))
    (ν : YoungDiagram) : P ν := by
  suffices ∀ k : ℕ, ∀ μ : YoungDiagram, μ.cells.card = k → P μ from this ν.cells.card ν rfl
  intro k
  induction k with
  | zero =>
    intro μ h0
    exact hempty μ (Finset.card_eq_zero.mp h0)
  | succ k ih =>
    intro μ hk
    have hne : μ.cells.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨c, hc⟩ := exists_cornerCell_of_nonempty hne
    have hcard' : (eraseCorner μ c hc).cells.card = k := by
      have h1 := card_eraseCorner μ c hc
      omega
    have hs : IsAddableCell (eraseCorner μ c hc) c := isAddableCell_eraseCorner c hc
    have heq : addCell (eraseCorner μ c hc) c hs = μ := addCell_eraseCorner c hc hs
    rw [← heq]
    exact hstep (eraseCorner μ c hc) c hs (ih (eraseCorner μ c hc) hcard')

/-- **Macdonald I.1 Ex. 3 Hook-Square Identity (`∀ ν : YoungDiagram`, `0 sorry`, `0 native_decide`):**
For **every** Young diagram `ν`,
`∑_{x ∈ ν.cells} h_ν(x)² = ∑_{x ∈ ν.cells} (x.2 - x.1)² + |ν|²`. -/
theorem sum_hookSq_eq_sum_contentSq_add_card_sq (ν : YoungDiagram) :
    (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 2) =
      (∑ x ∈ ν.cells, ((x.2 : ℤ) - (x.1 : ℤ)) ^ 2) + (ν.cells.card : ℤ) ^ 2 := by
  refine youngDiagram_induction_addCell
    (P := fun μ =>
      (∑ x ∈ μ.cells, (hookLength μ x : ℤ) ^ 2) =
        (∑ x ∈ μ.cells, ((x.2 : ℤ) - (x.1 : ℤ)) ^ 2) + (μ.cells.card : ℤ) ^ 2)
    ?_ ?_ ν
  · intro μ h0
    simp [h0]
  · intro μ s hs ih
    have hs_not : s ∉ μ.cells := fun h => hs.1 ((YoungDiagram.mem_cells s).mp h)
    have hcells : (addCell μ s hs).cells = insert s μ.cells := rfl
    rw [sum_hookSq_addCell μ s hs, ih, card_addCell μ s hs]
    rw [hcells, Finset.sum_insert hs_not]
    push_cast
    ring

end MacdonaldHookSquare

/-! ## Section 2: Maya Diagram / Beta-Set Particle-Hole Hook Multiplicity (`qou-g0n2`) -/

section MayaParticleHole

/-- The `i`-th beta-number `β_i(ν, M) = ν.rowLen i + (M - 1 - i)` of `ν` at Maya Fermi level `M`. -/
def betaNum (ν : YoungDiagram) (M i : ℕ) : ℕ :=
  ν.rowLen i + (M - 1 - i)

/-- The finite Maya particle / beta-number set `B(ν, M) = { β_i(ν, M) | i < M }`. -/
def mayaBetaSet (ν : YoungDiagram) (M : ℕ) : Finset ℕ :=
  (Finset.range M).image (betaNum ν M)

/-- Maya fermion occupation indicator `m_a(ν, M) ∈ {0, 1}` at site `a : ℕ`. -/
def mayaOcc (ν : YoungDiagram) (M a : ℕ) : ℕ :=
  if a ∈ mayaBetaSet ν M then 1 else 0

/-- Multiplicity `N_v(ν) = #{x ∈ ν.cells | hookLength ν x = v}` of hook length `v` in `ν`. -/
def hookMultiplicity (ν : YoungDiagram) (v : ℕ) : ℕ :=
  (ν.cells.filter (fun x => hookLength ν x = v)).card

/-- Hole position `β_i(ν, M) - h_ν(i, j)` associated to cell `(i, j) ∈ ν`. -/
def holePos (ν : YoungDiagram) (M i j : ℕ) : ℕ :=
  betaNum ν M i - hookLength ν (i, j)

/-- `ν.colLen 0 ≤ M` is equivalent to every cell of `ν` lying in rows `< M`. -/
theorem colLen_zero_le_iff_forall_fst_lt (ν : YoungDiagram) (M : ℕ) :
    ν.colLen 0 ≤ M ↔ ∀ x ∈ ν.cells, x.1 < M := by
  constructor
  · intro hM x hx
    have hx' : x ∈ ν := (YoungDiagram.mem_cells x).mp hx
    have hpos : 0 < ν.rowLen x.1 :=
      lt_of_le_of_lt (Nat.zero_le x.2) (YoungDiagram.mem_iff_lt_rowLen.mp hx')
    exact lt_of_lt_of_le ((rowLen_pos_iff ν x.1).mp hpos) hM
  · intro hall
    by_contra hlt
    have hmem : (M, 0) ∈ ν.cells :=
      (YoungDiagram.mem_cells _).mpr (YoungDiagram.mem_iff_lt_colLen.mpr (by omega))
    exact Nat.lt_irrefl M (hall (M, 0) hmem)

/-- `betaNum ν M` is strictly decreasing on `0 ≤ i₁ < i₂ < M`. -/
lemma betaNum_strict_anti_on_range (ν : YoungDiagram) {M i₁ i₂ : ℕ}
    (h12 : i₁ < i₂) (h2M : i₂ < M) :
    betaNum ν M i₂ < betaNum ν M i₁ := by
  unfold betaNum
  have hrow : ν.rowLen i₂ ≤ ν.rowLen i₁ := ν.rowLen_anti i₁ i₂ h12.le
  omega

/-- `betaNum ν M` is injective on `Finset.range M`. -/
lemma betaNum_injOn_range (ν : YoungDiagram) (M : ℕ) :
    Set.InjOn (betaNum ν M) (Finset.range M) := by
  intro i₁ hi₁ i₂ hi₂ heq
  simp only [Finset.coe_range, Set.mem_Iio] at hi₁ hi₂
  rcases lt_trichotomy i₁ i₂ with hlt | rfl | hgt
  · exact absurd heq (ne_of_gt (betaNum_strict_anti_on_range ν hlt hi₂))
  · rfl
  · exact absurd heq (ne_of_lt (betaNum_strict_anti_on_range ν hgt hi₁))

/-- The Maya beta-set `B(ν, M)` has cardinality `M`. -/
theorem card_mayaBetaSet (ν : YoungDiagram) (M : ℕ) :
    (mayaBetaSet ν M).card = M := by
  rw [mayaBetaSet, Finset.card_image_of_injOn (betaNum_injOn_range ν M), Finset.card_range]

/-- Additive law `hookLength ν (i, j) + (j + (M - 1 - (ν.colLen j - 1))) = betaNum ν M i`
for `i < M`, `ν.colLen 0 ≤ M`, and `j < ν.rowLen i`. -/
private lemma hookLength_add_hole_eq_betaNum {ν : YoungDiagram} {M i j : ℕ}
    (hM : ν.colLen 0 ≤ M) (hi : i < M) (hj : j < ν.rowLen i) :
    hookLength ν (i, j) + (j + (M - 1 - (ν.colLen j - 1))) = betaNum ν M i := by
  have hmem : (i, j) ∈ ν := YoungDiagram.mem_iff_lt_rowLen.mpr hj
  have hcol : i < ν.colLen j := YoungDiagram.mem_iff_lt_colLen.mp hmem
  have hcol0 : ν.colLen j ≤ M := (ν.colLen_anti 0 j (Nat.zero_le j)).trans hM
  rw [hookLength_eq_rowLen_add_colLen_sub hmem]
  dsimp only
  unfold betaNum
  omega

/-- Explicit formula `holePos ν M i j = j + (M - 1 - (ν.colLen j - 1))` and bound
`holePos ν M i j < betaNum ν M i` for `(i, j) ∈ ν`. -/
private lemma holePos_eq_and_lt {ν : YoungDiagram} {M i j : ℕ}
    (hM : ν.colLen 0 ≤ M) (hi : i < M) (hj : j < ν.rowLen i) :
    holePos ν M i j = j + (M - 1 - (ν.colLen j - 1)) ∧
      holePos ν M i j < betaNum ν M i ∧
      1 ≤ hookLength ν (i, j) ∧
      hookLength ν (i, j) ≤ betaNum ν M i := by
  have hadd := hookLength_add_hole_eq_betaNum hM hi hj
  have hmem_cells : (i, j) ∈ ν.cells :=
    (YoungDiagram.mem_cells _).mpr (YoungDiagram.mem_iff_lt_rowLen.mpr hj)
  have hpos : 1 ≤ hookLength ν (i, j) := (hookLength_bounds_of_mem hmem_cells).1
  unfold holePos
  refine ⟨by omega, by omega, hpos, by omega⟩

/-- Every `holePos ν M i j` (`j < ν.rowLen i`) is a genuine hole (`∉ mayaBetaSet ν M`). -/
lemma holePos_not_mem_mayaBetaSet {ν : YoungDiagram} {M i j : ℕ}
    (hM : ν.colLen 0 ≤ M) (hi : i < M) (hj : j < ν.rowLen i) :
    holePos ν M i j ∉ mayaBetaSet ν M := by
  obtain ⟨hhole, -, -, -⟩ := holePos_eq_and_lt hM hi hj
  have hmem : (i, j) ∈ ν := YoungDiagram.mem_iff_lt_rowLen.mpr hj
  have hcol : i < ν.colLen j := YoungDiagram.mem_iff_lt_colLen.mp hmem
  have hcol0 : ν.colLen j ≤ M := (ν.colLen_anti 0 j (Nat.zero_le j)).trans hM
  set r' := ν.colLen j - 1
  have hr'_lt : r' < M := by omega
  intro h_in
  rw [mayaBetaSet, Finset.mem_image] at h_in
  obtain ⟨k, hk_range, hk_eq⟩ := h_in
  have hk : k < M := Finset.mem_range.mp hk_range
  rw [hhole] at hk_eq
  by_cases hkr : k ≤ r'
  · -- Row `r'` contains `(r', j)`, so `j < ν.rowLen r'`, giving `betaNum k ≥ betaNum r' > holePos`.
    have hr'_mem : (r', j) ∈ ν := YoungDiagram.mem_iff_lt_colLen.mpr (by omega)
    have hj_lt_r' : j < ν.rowLen r' := YoungDiagram.mem_iff_lt_rowLen.mp hr'_mem
    have hbeta_le : betaNum ν M r' ≤ betaNum ν M k := by
      rcases eq_or_lt_of_le hkr with rfl | hlt
      · exact le_rfl
      · exact (betaNum_strict_anti_on_range ν hlt hr'_lt).le
    rw [hk_eq] at hbeta_le
    unfold betaNum at hbeta_le
    omega
  · -- Row `k > r'` does not contain `(k, j)`, so `ν.rowLen k ≤ j`, giving `betaNum k < holePos`.
    have hnot_mem : (k, j) ∉ ν := by
      rw [YoungDiagram.mem_iff_lt_colLen]
      omega
    have hrow_k : ν.rowLen k ≤ j := by
      by_contra hgt
      exact hnot_mem (YoungDiagram.mem_iff_lt_rowLen.mpr (by omega))
    unfold betaNum at hk_eq
    omega

/-- `j ↦ holePos ν M i j` is strictly increasing on `0 ≤ j₁ < j₂ < ν.rowLen i`, hence injective. -/
lemma holePos_injOn_range {ν : YoungDiagram} {M i : ℕ}
    (hM : ν.colLen 0 ≤ M) (hi : i < M) :
    Set.InjOn (holePos ν M i) (Finset.range (ν.rowLen i)) := by
  have hstrict :
      ∀ (j₁ j₂ : ℕ), j₁ < j₂ → j₂ < ν.rowLen i →
        holePos ν M i j₁ < holePos ν M i j₂ := by
    intro j₁ j₂ h12 hj₂
    have hj₁ : j₁ < ν.rowLen i := lt_trans h12 hj₂
    rw [(holePos_eq_and_lt hM hi hj₁).1, (holePos_eq_and_lt hM hi hj₂).1]
    have hc1 : i < ν.colLen j₁ :=
      YoungDiagram.mem_iff_lt_colLen.mp (YoungDiagram.mem_iff_lt_rowLen.mpr hj₁)
    have hc2 : i < ν.colLen j₂ :=
      YoungDiagram.mem_iff_lt_colLen.mp (YoungDiagram.mem_iff_lt_rowLen.mpr hj₂)
    have hcol_anti : ν.colLen j₂ ≤ ν.colLen j₁ := ν.colLen_anti j₁ j₂ h12.le
    have hc1M : ν.colLen j₁ ≤ M := (ν.colLen_anti 0 j₁ (Nat.zero_le j₁)).trans hM
    omega
  intro j₁ hj₁ j₂ hj₂ heq
  simp only [Finset.coe_range, Set.mem_Iio] at hj₁ hj₂
  rcases lt_trichotomy j₁ j₂ with hlt | rfl | hgt
  · exact absurd heq (ne_of_lt (hstrict j₁ j₂ hlt hj₂))
  · rfl
  · exact absurd heq (ne_of_gt (hstrict j₂ j₁ hgt hj₁))

/-- **Row-`i` Maya Hole Bijection:**
For every `i < M` (with `ν.colLen 0 ≤ M`), the hole positions `{ β_i - h_ν(i, j) | j < ν.rowLen i }`
are **precisely** all holes strictly below `β_i`, i.e., `(range β_i) \ B(ν, M)`. -/
theorem image_holePos_eq_range_sdiff_mayaBetaSet {ν : YoungDiagram} {M i : ℕ}
    (hM : ν.colLen 0 ≤ M) (hi : i < M) :
    (Finset.range (ν.rowLen i)).image (holePos ν M i) =
      (Finset.range (betaNum ν M i)) \ mayaBetaSet ν M := by
  have hsub :
      (Finset.range (ν.rowLen i)).image (holePos ν M i) ⊆
        (Finset.range (betaNum ν M i)) \ mayaBetaSet ν M := by
    intro a ha
    rw [Finset.mem_image] at ha
    obtain ⟨j, hj_mem, rfl⟩ := ha
    have hj : j < ν.rowLen i := Finset.mem_range.mp hj_mem
    rw [Finset.mem_sdiff, Finset.mem_range]
    exact ⟨(holePos_eq_and_lt hM hi hj).2.1, holePos_not_mem_mayaBetaSet hM hi hj⟩
  -- Compute the cardinality of `(range (betaNum ν M i)) ∩ mayaBetaSet ν M = M - 1 - i`.
  have hinter :
      Finset.range (betaNum ν M i) ∩ mayaBetaSet ν M =
        (Finset.Ico (i + 1) M).image (betaNum ν M) := by
    ext b
    simp only [Finset.mem_inter, Finset.mem_range, mayaBetaSet, Finset.mem_image, Finset.mem_Ico]
    constructor
    · rintro ⟨hlt, k, hk, rfl⟩
      refine ⟨k, ⟨?_, hk⟩, rfl⟩
      by_contra hni
      have hki : k ≤ i := by omega
      rcases eq_or_lt_of_le hki with rfl | hlt'
      · exact Nat.lt_irrefl _ hlt
      · exact absurd hlt (not_lt.mpr (betaNum_strict_anti_on_range ν hlt' hi).le)
    · rintro ⟨k, ⟨hik, hkM⟩, rfl⟩
      exact ⟨betaNum_strict_anti_on_range ν (by omega) hkM, k, hkM, rfl⟩
  have hinter_card : (Finset.range (betaNum ν M i) ∩ mayaBetaSet ν M).card = M - 1 - i := by
    rw [hinter, Finset.card_image_of_injOn, Nat.card_Ico]
    · omega
    · exact (betaNum_injOn_range ν M).mono (fun k hk => by
        simp only [Finset.coe_Ico, Finset.coe_range, Set.mem_Ico, Set.mem_Iio] at hk ⊢
        exact hk.2)
  have hsdiff_card :
      ((Finset.range (betaNum ν M i)) \ mayaBetaSet ν M).card = ν.rowLen i := by
    have hsum :
        ((Finset.range (betaNum ν M i)) \ mayaBetaSet ν M).card + (M - 1 - i) =
          ν.rowLen i + (M - 1 - i) := by
      rw [← hinter_card, Finset.card_sdiff_add_card_inter, Finset.card_range, hinter_card]
      rfl
    exact Nat.add_right_cancel hsum
  have himg_card : ((Finset.range (ν.rowLen i)).image (holePos ν M i)).card = ν.rowLen i := by
    rw [Finset.card_image_of_injOn (holePos_injOn_range hM hi), Finset.card_range]
  exact Finset.eq_of_subset_of_card_le hsub (by rw [hsdiff_card, himg_card])

/-- **Maya Particle-Hole Hook Multiplicity Theorem (`qou-g0n2` Deliverable 1):**
For any Young diagram `ν`, any Fermi level `M` with `ν.colLen 0 ≤ M`, and any hook length `v ≥ 1`,
`hookMultiplicity ν v = #{b ∈ B(ν, M) | v ≤ b ∧ b - v ∉ B(ν, M)}` via `x ↦ betaNum ν M x.1`. -/
theorem hookMultiplicity_eq_maya_particle_hole (ν : YoungDiagram) (M : ℕ)
    (hM : ν.colLen 0 ≤ M) (v : ℕ) (hv : 1 ≤ v) :
    hookMultiplicity ν v =
      ((mayaBetaSet ν M).filter (fun b => v ≤ b ∧ b - v ∉ mayaBetaSet ν M)).card := by
  unfold hookMultiplicity
  refine Finset.card_bij (fun x _ => betaNum ν M x.1) ?_ ?_ ?_
  · -- Maps into filtered beta-set
    intro x hx
    obtain ⟨hx_cells, hhv⟩ := Finset.mem_filter.mp hx
    have hi : x.1 < M := (colLen_zero_le_iff_forall_fst_lt ν M).mp hM x hx_cells
    have hj : x.2 < ν.rowLen x.1 :=
      YoungDiagram.mem_iff_lt_rowLen.mp ((YoungDiagram.mem_cells x).mp hx_cells)
    obtain ⟨-, -, -, hle_beta⟩ := holePos_eq_and_lt hM hi hj
    have hsub_eq : betaNum ν M x.1 - v = holePos ν M x.1 x.2 := by
      unfold holePos
      rw [← hhv]
    dsimp only
    rw [Finset.mem_filter]
    refine ⟨Finset.mem_image.mpr ⟨x.1, Finset.mem_range.mpr hi, rfl⟩, ?_, ?_⟩
    · rw [← hhv]
      exact hle_beta
    · rw [hsub_eq]
      exact holePos_not_mem_mayaBetaSet hM hi hj
  · -- Injectivity
    intro x₁ hx₁ x₂ hx₂ hbeta
    obtain ⟨hx₁_cells, hhv₁⟩ := Finset.mem_filter.mp hx₁
    obtain ⟨hx₂_cells, hhv₂⟩ := Finset.mem_filter.mp hx₂
    have hi₁ : x₁.1 < M := (colLen_zero_le_iff_forall_fst_lt ν M).mp hM x₁ hx₁_cells
    have hi₂ : x₂.1 < M := (colLen_zero_le_iff_forall_fst_lt ν M).mp hM x₂ hx₂_cells
    have hrow_eq : x₁.1 = x₂.1 :=
      betaNum_injOn_range ν M (Finset.mem_range.mpr hi₁) (Finset.mem_range.mpr hi₂) hbeta
    have hj₁ : x₁.2 < ν.rowLen x₁.1 :=
      YoungDiagram.mem_iff_lt_rowLen.mp ((YoungDiagram.mem_cells x₁).mp hx₁_cells)
    have hj₂ : x₂.2 < ν.rowLen x₁.1 := by
      rw [hrow_eq]
      exact YoungDiagram.mem_iff_lt_rowLen.mp ((YoungDiagram.mem_cells x₂).mp hx₂_cells)
    have hhole_eq : holePos ν M x₁.1 x₁.2 = holePos ν M x₁.1 x₂.2 := by
      unfold holePos
      have hv₂' : hookLength ν (x₁.1, x₂.2) = v := by rwa [hrow_eq]
      rw [hhv₁, hv₂']
    have hcol_eq : x₁.2 = x₂.2 :=
      holePos_injOn_range hM hi₁ (Finset.mem_range.mpr hj₁) (Finset.mem_range.mpr hj₂) hhole_eq
    exact Prod.ext hrow_eq hcol_eq
  · -- Surjectivity
    intro b hb
    obtain ⟨hb_mem, hvb, hnot_in⟩ := Finset.mem_filter.mp hb
    obtain ⟨i, hi_mem, rfl⟩ := Finset.mem_image.mp hb_mem
    have hi : i < M := Finset.mem_range.mp hi_mem
    have hdiff_mem :
        betaNum ν M i - v ∈ (Finset.range (betaNum ν M i)) \ mayaBetaSet ν M := by
      rw [Finset.mem_sdiff, Finset.mem_range]
      exact ⟨by omega, hnot_in⟩
    rw [← image_holePos_eq_range_sdiff_mayaBetaSet hM hi, Finset.mem_image] at hdiff_mem
    obtain ⟨j, hj_mem, hj_eq⟩ := hdiff_mem
    have hj : j < ν.rowLen i := Finset.mem_range.mp hj_mem
    have hcell : (i, j) ∈ ν.cells :=
      (YoungDiagram.mem_cells _).mpr (YoungDiagram.mem_iff_lt_rowLen.mpr hj)
    have hle_beta : hookLength ν (i, j) ≤ betaNum ν M i := (holePos_eq_and_lt hM hi hj).2.2.2
    have hhv : hookLength ν (i, j) = v := by
      unfold holePos at hj_eq
      omega
    exact ⟨(i, j), Finset.mem_filter.mpr ⟨hcell, hhv⟩, rfl⟩

/-- **Explicit Bijection (`Equiv`) between Hook-`v` Cells and Maya Particle-Hole Pairs (`v ≥ 1`):** -/
noncomputable def mayaHookEquiv (ν : YoungDiagram) (M : ℕ) (hM : ν.colLen 0 ≤ M)
    (v : ℕ) (hv : 1 ≤ v) :
    {x : ℕ × ℕ // x ∈ ν.cells ∧ hookLength ν x = v} ≃
      {b : ℕ // b ∈ mayaBetaSet ν M ∧ v ≤ b ∧ b - v ∉ mayaBetaSet ν M} := by
  let s₁ := ν.cells.filter (fun x => hookLength ν x = v)
  let s₂ := (mayaBetaSet ν M).filter (fun b => v ≤ b ∧ b - v ∉ mayaBetaSet ν M)
  have hcard : Fintype.card {x // x ∈ s₁} = Fintype.card {b // b ∈ s₂} := by
    rw [Fintype.card_coe, Fintype.card_coe]
    exact hookMultiplicity_eq_maya_particle_hole ν M hM v hv
  exact (Equiv.subtypeEquivRight (fun _ => Finset.mem_filter.symm)).trans
    ((Fintype.equivOfCardEq hcard).trans (Equiv.subtypeEquivRight (fun _ => Finset.mem_filter)))

/-- **Maya Occupation-Indicator Representation (`N_v(ν) = ∑_{a < L} (1 - m_a) m_{a + v}`):**
For any `M` with `ν.colLen 0 ≤ M`, any truncation bound `L` with `ν.rowLen 0 + M ≤ L`, and `v ≥ 1`,
`hookMultiplicity ν v = ∑ a ∈ Finset.range L, (1 - mayaOcc ν M a) * mayaOcc ν M (a + v)`. -/
theorem hookMultiplicity_eq_sum_mayaOcc (ν : YoungDiagram) (M L : ℕ)
    (hM : ν.colLen 0 ≤ M) (hL : ν.rowLen 0 + M ≤ L) (v : ℕ) (hv : 1 ≤ v) :
    hookMultiplicity ν v =
      ∑ a ∈ Finset.range L, (1 - mayaOcc ν M a) * mayaOcc ν M (a + v) := by
  rw [hookMultiplicity_eq_maya_particle_hole ν M hM v hv]
  have hterm :
      ∀ a : ℕ,
        (1 - mayaOcc ν M a) * mayaOcc ν M (a + v) =
          if a ∉ mayaBetaSet ν M ∧ a + v ∈ mayaBetaSet ν M then 1 else 0 := by
    intro a
    unfold mayaOcc
    by_cases ha : a ∈ mayaBetaSet ν M <;> by_cases hb : a + v ∈ mayaBetaSet ν M <;> simp [ha, hb]
  simp_rw [hterm, Finset.sum_boole, Nat.cast_id]
  refine Finset.card_bij (fun b _ => b - v) ?_ ?_ ?_
  · intro b hb
    obtain ⟨hb_mem, hvb, hnot⟩ := Finset.mem_filter.mp hb
    obtain ⟨i, hi_mem, rfl⟩ := Finset.mem_image.mp hb_mem
    have hi : i < M := Finset.mem_range.mp hi_mem
    have hrow : ν.rowLen i ≤ ν.rowLen 0 := ν.rowLen_anti 0 i (Nat.zero_le i)
    have hlt_L : betaNum ν M i - v < L := by
      unfold betaNum
      omega
    dsimp only
    rw [Finset.mem_filter, Finset.mem_range]
    refine ⟨hlt_L, hnot, ?_⟩
    rwa [Nat.sub_add_cancel hvb]
  · intro b₁ hb₁ b₂ hb₂ heq
    dsimp only at heq
    have hvb₁ := (Finset.mem_filter.mp hb₁).2.1
    have hvb₂ := (Finset.mem_filter.mp hb₂).2.1
    omega
  · intro a ha
    obtain ⟨_, hnot, hav_mem⟩ := Finset.mem_filter.mp ha
    exact ⟨a + v, Finset.mem_filter.mpr ⟨hav_mem, by omega, by simpa using hnot⟩, by
      dsimp only; omega⟩

/-- **Zeroth Moment of `hookMultiplicity` (`∑_{v=1}^n N_v(ν) = |ν|`):**
For any `n` with `ν.cells.card ≤ n`, `∑_{v=1}^n hookMultiplicity ν v = ν.cells.card`. -/
theorem sum_hookMultiplicity_eq_card (ν : YoungDiagram) (n : ℕ) (hn : ν.cells.card ≤ n) :
    ∑ v ∈ Finset.Icc 1 n, hookMultiplicity ν v = ν.cells.card := by
  unfold hookMultiplicity
  symm
  refine Finset.card_eq_sum_card_fiberwise fun x hx => ?_
  obtain ⟨h1, hle⟩ := hookLength_bounds_of_mem hx
  exact Finset.mem_Icc.mpr ⟨h1, hle.trans hn⟩

/-- **`k`-th Moment of `hookMultiplicity` over `[CommRing R]`:**
For any `[CommRing R]`, `n` with `ν.cells.card ≤ n`, and `k : ℕ`,
`∑_{v=1}^n v^k * N_v(ν) = ∑_{x ∈ ν.cells} h_ν(x)^k`. -/
theorem sum_pow_mul_hookMultiplicity {R : Type*} [CommRing R] (ν : YoungDiagram)
    (n : ℕ) (hn : ν.cells.card ≤ n) (k : ℕ) :
    ∑ v ∈ Finset.Icc 1 n, (v : R) ^ k * (hookMultiplicity ν v : R) =
      ∑ x ∈ ν.cells, (hookLength ν x : R) ^ k := by
  have hmaps : ∀ x ∈ ν.cells, hookLength ν x ∈ Finset.Icc 1 n := by
    intro x hx
    obtain ⟨h1, hle⟩ := hookLength_bounds_of_mem hx
    exact Finset.mem_Icc.mpr ⟨h1, hle.trans hn⟩
  rw [← Finset.sum_fiberwise_of_maps_to hmaps]
  refine Finset.sum_congr rfl fun v _ => ?_
  have hcongr :
      ∑ x ∈ ν.cells.filter (fun x => hookLength ν x = v), (hookLength ν x : R) ^ k =
        ∑ _x ∈ ν.cells.filter (fun x => hookLength ν x = v), (v : R) ^ k :=
    Finset.sum_congr rfl fun x hx => by rw [(Finset.mem_filter.mp hx).2]
  rw [hcongr, Finset.sum_const, nsmul_eq_mul, mul_comm]
  rfl

end MayaParticleHole

/-! ## Section 3: Division-Free `[CommRing R]` Covariance & `P(X) = X(X - 1)R(X)` (`qou-ogrk`) -/

section CovarianceAndPolynomialFactorization

/-- **Division-Free Scaled Covariance Functional over `[CommRing R]`:**
`covW S w F G = (∑_{l ∈ S} w_l) (∑_{l ∈ S} w_l F_l G_l) - (∑_{l ∈ S} w_l F_l) (∑_{l ∈ S} w_l G_l)`.
When `∑ w_l = 1`, `covW S w F G` equals `𝔼_w[F G] - 𝔼_w[F] 𝔼_w[G]` without division. -/
def covW {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G : Λ → R) : R :=
  (∑ l ∈ S, w l) * (∑ l ∈ S, w l * F l * G l) -
    (∑ l ∈ S, w l * F l) * (∑ l ∈ S, w l * G l)

/-- Hook-multiplicity covariance coefficient `ν_v = covW S w (fun l => N l v) ω₃` over `[CommRing R]`. -/
def nuCoeff {R Λ : Type*} [CommRing R] (S : Finset Λ) (w : Λ → R) (N : Λ → ℕ → R)
    (ω₃ : Λ → R) (v : ℕ) : R :=
  covW S w (fun l => N l v) ω₃

/-- Total squared content `∑_{x ∈ ν.cells} (x.2 - x.1)²` of a Young diagram `ν`. -/
def contentSqSum (ν : YoungDiagram) : ℤ :=
  ∑ x ∈ ν.cells, ((x.2 : ℤ) - (x.1 : ℤ)) ^ 2

/-- Generating polynomial `P(X) = ∑_{v=1}^n C(ν_v) X^v` over `[CommRing R]`. -/
noncomputable def nuPoly {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R) : Polynomial R :=
  ∑ v ∈ Finset.Icc 1 n, Polynomial.C (ν_fn v) * Polynomial.X ^ v

/-- Explicit upper-tail quotient polynomial
`R(X) = ∑_{j < n - 1} C(∑_{v = j + 2}^n ν_v) X^j` such that `P(X) = X(X - 1)R(X)`. -/
noncomputable def nuQuotientPoly {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R) : Polynomial R :=
  ∑ j ∈ Finset.range (n - 1),
    Polynomial.C (∑ v ∈ Finset.Icc (j + 2) n, ν_fn v) * Polynomial.X ^ j

/-- Symmetry `covW S w F G = covW S w G F`. -/
theorem covW_comm {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G : Λ → R) :
    covW S w F G = covW S w G F := by
  unfold covW
  have hfg : ∑ l ∈ S, w l * F l * G l = ∑ l ∈ S, w l * G l * F l :=
    Finset.sum_congr rfl fun l _ => by ring
  rw [hfg]
  ring

/-- Covariance with a function constant on `S` in the left slot vanishes identically. -/
theorem covW_const_left {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G : Λ → R) (c : R)
    (hF : ∀ l ∈ S, F l = c) :
    covW S w F G = 0 := by
  unfold covW
  have h1 : ∑ l ∈ S, w l * F l * G l = c * ∑ l ∈ S, w l * G l := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun l hl => ?_
    rw [hF l hl]
    ring
  have h2 : ∑ l ∈ S, w l * F l = c * ∑ l ∈ S, w l := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun l hl => ?_
    rw [hF l hl]
    ring
  rw [h1, h2]
  ring

/-- Covariance with a function constant on `S` in the right slot vanishes identically. -/
theorem covW_const_right {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G : Λ → R) (c : R)
    (hG : ∀ l ∈ S, G l = c) :
    covW S w F G = 0 := by
  rw [covW_comm]
  exact covW_const_left S w G F c hG

/-- Additivity of `covW` in its left slot. -/
theorem covW_add_left {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F₁ F₂ G : Λ → R) :
    covW S w (fun l => F₁ l + F₂ l) G = covW S w F₁ G + covW S w F₂ G := by
  unfold covW
  have h1 :
      ∑ l ∈ S, w l * (F₁ l + F₂ l) * G l =
        (∑ l ∈ S, w l * F₁ l * G l) + (∑ l ∈ S, w l * F₂ l * G l) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun l _ => by ring
  have h2 :
      ∑ l ∈ S, w l * (F₁ l + F₂ l) =
        (∑ l ∈ S, w l * F₁ l) + (∑ l ∈ S, w l * F₂ l) := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun l _ => by ring
  rw [h1, h2]
  ring

/-- Additivity of `covW` in its right slot. -/
theorem covW_add_right {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G₁ G₂ : Λ → R) :
    covW S w F (fun l => G₁ l + G₂ l) = covW S w F G₁ + covW S w F G₂ := by
  rw [covW_comm, covW_add_left, covW_comm S w G₁ F, covW_comm S w G₂ F]

/-- Shifting the left argument by a constant on `S` leaves `covW` invariant. -/
theorem covW_add_const_left {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F F' G : Λ → R)
    (c : R) (hF' : ∀ l ∈ S, F' l = F l + c) :
    covW S w F' G = covW S w F G := by
  have heq : covW S w F' G = covW S w (fun l => F l + c) G := by
    unfold covW
    have h1 : ∑ l ∈ S, w l * F' l * G l = ∑ l ∈ S, w l * (F l + c) * G l :=
      Finset.sum_congr rfl fun l hl => by rw [hF' l hl]
    have h2 : ∑ l ∈ S, w l * F' l = ∑ l ∈ S, w l * (F l + c) :=
      Finset.sum_congr rfl fun l hl => by rw [hF' l hl]
    rw [h1, h2]
  rw [heq, covW_add_left, covW_const_left S w (fun _ => c) G c (fun _ _ => rfl), add_zero]

/-- Shifting the right argument by a constant on `S` leaves `covW` invariant. -/
theorem covW_add_const_right {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G G' : Λ → R)
    (c : R) (hG' : ∀ l ∈ S, G' l = G l + c) :
    covW S w F G' = covW S w F G := by
  rw [covW_comm, covW_add_const_left S w G G' F c hG', covW_comm]

/-- Scalar linearity of `covW` in its left slot. -/
theorem covW_smul_left {R Λ : Type*} [CommRing R] (S : Finset Λ) (w F G : Λ → R) (c : R) :
    covW S w (fun l => c * F l) G = c * covW S w F G := by
  unfold covW
  have h1 : ∑ l ∈ S, w l * (c * F l) * G l = c * ∑ l ∈ S, w l * F l * G l := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  have h2 : ∑ l ∈ S, w l * (c * F l) = c * ∑ l ∈ S, w l * F l := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun l _ => by ring
  rw [h1, h2]
  ring

/-- Finite-sum linearity of `covW` in its left slot. -/
theorem covW_sum_left {R Λ ι : Type*} [CommRing R] (S : Finset Λ) (T : Finset ι)
    (w : Λ → R) (f : ι → Λ → R) (G : Λ → R) :
    covW S w (fun l => ∑ i ∈ T, f i l) G = ∑ i ∈ T, covW S w (f i) G := by
  change covW S w (fun l => (T.val.map fun i => f i l).sum) G =
    (T.val.map fun i => covW S w (f i) G).sum
  induction T.val using Multiset.induction_on with
  | empty =>
    simpa using covW_const_left S w (fun _ => (0 : R)) G 0 (fun _ _ => rfl)
  | cons a m ih =>
    have hsum :
        covW S w (fun l => ((a ::ₘ m).map fun i => f i l).sum) G =
          covW S w (fun l => f a l + (m.map fun i => f i l).sum) G := by
      simp only [Multiset.map_cons, Multiset.sum_cons]
    rw [hsum, covW_add_left, ih, Multiset.map_cons, Multiset.sum_cons]

/-- **Lagrange / Cauchy–Schwarz Double-Sum Identity for Variance over `[CommRing R]`:**
`2 * covW S w F F = ∑_{a ∈ S} ∑_{b ∈ S} w_a w_b (F_a - F_b)²`. -/
theorem two_mul_covW_self_eq_double_sum_sq {R Λ : Type*} [CommRing R]
    (S : Finset Λ) (w F : Λ → R) :
    2 * covW S w F F =
      ∑ a ∈ S, ∑ b ∈ S, w a * w b * (F a - F b) ^ 2 := by
  have hinner :
      ∀ a ∈ S,
        ∑ b ∈ S, w a * w b * (F a - F b) ^ 2 =
          (w a * F a ^ 2) * (∑ b ∈ S, w b) -
            2 * (w a * F a) * (∑ b ∈ S, w b * F b) +
            w a * (∑ b ∈ S, w b * F b * F b) := by
    intro a _
    have hexp :
        ∀ b ∈ S,
          w a * w b * (F a - F b) ^ 2 =
            (w a * F a ^ 2) * w b -
              2 * (w a * F a) * (w b * F b) +
              w a * (w b * F b * F b) := fun b _ => by ring
    rw [Finset.sum_congr rfl hexp, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum]
  rw [Finset.sum_congr rfl hinner, Finset.sum_add_distrib, Finset.sum_sub_distrib,
    ← Finset.sum_mul, ← Finset.sum_mul, ← Finset.sum_mul]
  have hsq : ∑ a ∈ S, w a * F a ^ 2 = ∑ a ∈ S, w a * F a * F a :=
    Finset.sum_congr rfl fun a _ => by ring
  have htwo : ∑ a ∈ S, 2 * (w a * F a) = 2 * ∑ a ∈ S, w a * F a := by
    rw [Finset.mul_sum]
  rw [hsq, htwo]
  unfold covW
  ring

/-- Non-negativity `0 ≤ covW S w F F` over any strict ordered ring when `0 ≤ w_l` on `S`. -/
theorem covW_self_nonneg {R Λ : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (S : Finset Λ) (w F : Λ → R) (hw : ∀ l ∈ S, 0 ≤ w l) :
    0 ≤ covW S w F F := by
  have h2 : 0 ≤ 2 * covW S w F F := by
    rw [two_mul_covW_self_eq_double_sum_sq]
    refine Finset.sum_nonneg fun a ha => Finset.sum_nonneg fun b hb => ?_
    exact mul_nonneg (mul_nonneg (hw a ha) (hw b hb)) (sq_nonneg _)
  by_contra hneg
  have hlt : covW S w F F < 0 := lt_of_not_ge hneg
  have h2lt : 2 * covW S w F F < 0 :=
    mul_neg_of_pos_of_neg (by exact zero_lt_two) hlt
  exact not_lt.mpr h2 h2lt

/-- **Zeroth Moment Identity (`∑_{v=1}^n ν_v = 0` over `[CommRing R]`):**
Whenever `∑_{v=1}^n N_v(λ) = c` is constant across `λ ∈ S` (in particular `c = n` on diagrams of
size `n`), `∑_{v=1}^n nuCoeff S w N ω₃ v = 0`. -/
theorem sum_nuCoeff_eq_zero {R Λ : Type*} [CommRing R] (S : Finset Λ) (w : Λ → R)
    (N : Λ → ℕ → R) (ω₃ : Λ → R) (n : ℕ) (c : R)
    (hcard : ∀ l ∈ S, ∑ v ∈ Finset.Icc 1 n, N l v = c) :
    ∑ v ∈ Finset.Icc 1 n, nuCoeff S w N ω₃ v = 0 := by
  unfold nuCoeff
  rw [← covW_sum_left]
  exact covW_const_left S w (fun l => ∑ v ∈ Finset.Icc 1 n, N l v) ω₃ c hcard

/-- Cast form of Macdonald's hook-square identity over any `[CommRing R]`. -/
theorem sum_hookSq_cast_eq {R : Type*} [CommRing R] (ν : YoungDiagram) :
    ∑ x ∈ ν.cells, (hookLength ν x : R) ^ 2 =
      (contentSqSum ν : R) + (ν.cells.card : R) ^ 2 := by
  have hz := congrArg (Int.cast : ℤ → R) (sum_hookSq_eq_sum_contentSq_add_card_sq ν)
  unfold contentSqSum
  simpa only [Int.cast_add, Int.cast_sum, Int.cast_pow, Int.cast_natCast] using hz

/-- Zeroth hook-multiplicity covariance identity on `S : Finset YoungDiagram` of uniform size `n`. -/
theorem sum_nuCoeff_youngDiagram_eq_zero {R : Type*} [CommRing R]
    (S : Finset YoungDiagram) (w ω₃ : YoungDiagram → R) (n : ℕ)
    (hcard : ∀ ν ∈ S, ν.cells.card = n) :
    ∑ v ∈ Finset.Icc 1 n,
      nuCoeff S w (fun ν v => (hookMultiplicity ν v : R)) ω₃ v = 0 := by
  refine sum_nuCoeff_eq_zero S w (fun ν v => (hookMultiplicity ν v : R)) ω₃ n (n : R) ?_
  intro ν hν
  have hm := sum_pow_mul_hookMultiplicity (R := R) ν n (hcard ν hν).le 0
  simpa [hcard ν hν] using hm

/-- **Second Moment Identity (`∑_{v=1}^n v² ν_v = covW S w contentSqSum ω₃` over `[CommRing R]`):**
By Macdonald's `∑_{v=1}^n v² N_v(ν) = ∑ h(□)² = contentSqSum(ν) + n²` on diagrams of size `n`,
the constant `n²` drops out of `covW`, leaving `covW S w contentSqSum ω₃`. -/
theorem second_moment_nuCoeff_eq_covW_contentSq {R : Type*} [CommRing R]
    (S : Finset YoungDiagram) (w ω₃ : YoungDiagram → R) (n : ℕ)
    (hcard : ∀ ν ∈ S, ν.cells.card = n) :
    ∑ v ∈ Finset.Icc 1 n,
        (v : R) ^ 2 * nuCoeff S w (fun ν v => (hookMultiplicity ν v : R)) ω₃ v =
      covW S w (fun ν => (contentSqSum ν : R)) ω₃ := by
  unfold nuCoeff
  have hsmul :
      ∑ v ∈ Finset.Icc 1 n,
          (v : R) ^ 2 * covW S w (fun ν => (hookMultiplicity ν v : R)) ω₃ =
        ∑ v ∈ Finset.Icc 1 n,
          covW S w (fun ν => (v : R) ^ 2 * (hookMultiplicity ν v : R)) ω₃ :=
    Finset.sum_congr rfl fun v _ => (covW_smul_left S w _ ω₃ ((v : R) ^ 2)).symm
  rw [hsmul, ← covW_sum_left]
  refine covW_add_const_left S w (fun ν => (contentSqSum ν : R))
    (fun ν => ∑ v ∈ Finset.Icc 1 n, (v : R) ^ 2 * (hookMultiplicity ν v : R)) ω₃
    ((n : R) ^ 2) ?_
  intro ν hν
  dsimp only
  rw [sum_pow_mul_hookMultiplicity ν n (hcard ν hν).le 2, sum_hookSq_cast_eq ν, hcard ν hν]

/-- **Variance Reduction (`∑_{v=1}^n v² ν_v = covW S w ω₃ ω₃`):**
Whenever `ω₃(ν) = contentSqSum(ν) - c₀` on `S` (such as `ω₃(λ) = ∑ c(□)² - n(n-1)/2`),
the second hook-covariance moment equals the scaled variance `covW S w ω₃ ω₃` (`≥ 0` for `w ≥ 0`). -/
theorem second_moment_nuCoeff_eq_var_omega3 {R : Type*} [CommRing R]
    (S : Finset YoungDiagram) (w ω₃ : YoungDiagram → R) (n : ℕ) (c₀ : R)
    (hcard : ∀ ν ∈ S, ν.cells.card = n)
    (hω₃ : ∀ ν ∈ S, ω₃ ν = (contentSqSum ν : R) - c₀) :
    ∑ v ∈ Finset.Icc 1 n,
        (v : R) ^ 2 * nuCoeff S w (fun ν v => (hookMultiplicity ν v : R)) ω₃ v =
      covW S w ω₃ ω₃ := by
  rw [second_moment_nuCoeff_eq_covW_contentSq S w ω₃ n hcard]
  exact covW_add_const_left S w ω₃ (fun ν => (contentSqSum ν : R)) ω₃ c₀ fun ν hν => by
    rw [hω₃ ν hν]; ring

/-- `nuPoly n ν_fn` vanishes at `X = 0` for all `n` and `ν_fn`. -/
theorem nuPoly_eval_zero {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R) :
    (nuPoly n ν_fn).eval 0 = 0 := by
  unfold nuPoly
  rw [Polynomial.eval_finset_sum]
  refine Finset.sum_eq_zero fun v hv => ?_
  have hv1 : 1 ≤ v := (Finset.mem_Icc.mp hv).1
  simp [zero_pow (Nat.pos_iff_ne_zero.mp hv1)]

/-- `nuPoly n ν_fn` vanishes at `X = 1` whenever `∑_{v=1}^n ν_v = 0`. -/
theorem nuPoly_eval_one {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R)
    (hsum : ∑ v ∈ Finset.Icc 1 n, ν_fn v = 0) :
    (nuPoly n ν_fn).eval 1 = 0 := by
  unfold nuPoly
  rw [Polynomial.eval_finset_sum]
  simpa using hsum

/-- Geometric-sum representation of `nuQuotientPoly`:
`nuQuotientPoly n ν_fn = ∑_{v=2}^n C(ν_v) (∑_{j < v - 1} X^j)`. -/
theorem nuQuotientPoly_eq_geom_sum {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R) :
    nuQuotientPoly n ν_fn =
      ∑ v ∈ Finset.Icc 2 n,
        Polynomial.C (ν_fn v) * (∑ j ∈ Finset.range (v - 1), Polynomial.X ^ j) := by
  unfold nuQuotientPoly
  have h1 :
      ∑ j ∈ Finset.range (n - 1),
          Polynomial.C (∑ v ∈ Finset.Icc (j + 2) n, ν_fn v) * Polynomial.X ^ j =
        ∑ j ∈ Finset.range (n - 1),
          ∑ v ∈ Finset.Icc (j + 2) n, Polynomial.C (ν_fn v) * Polynomial.X ^ j := by
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [map_sum, Finset.sum_mul]
  have h2 :
      ∑ v ∈ Finset.Icc 2 n,
          Polynomial.C (ν_fn v) * (∑ j ∈ Finset.range (v - 1), Polynomial.X ^ j) =
        ∑ v ∈ Finset.Icc 2 n,
          ∑ j ∈ Finset.range (v - 1), Polynomial.C (ν_fn v) * Polynomial.X ^ j := by
    refine Finset.sum_congr rfl fun v _ => ?_
    rw [Finset.mul_sum]
  rw [h1, h2, Finset.sum_sigma', Finset.sum_sigma']
  refine Finset.sum_bij (fun p _ => ⟨p.2, p.1⟩) ?_ ?_ ?_ ?_
  · intro ⟨j, v⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_range, Finset.mem_Icc] at hp ⊢
    omega
  · intro ⟨j₁, v₁⟩ _ ⟨j₂, v₂⟩ _ heq
    simp only [Sigma.mk.inj_iff, heq_eq_eq] at heq
    ext <;> simp [heq.1, heq.2]
  · intro ⟨v, j⟩ hp
    simp only [Finset.mem_sigma, Finset.mem_Icc, Finset.mem_range] at hp
    refine ⟨⟨j, v⟩, Finset.mem_sigma.mpr ⟨Finset.mem_range.mpr ?_,
      Finset.mem_Icc.mpr ⟨?_, hp.1.2⟩⟩, rfl⟩
    · dsimp only; omega
    · dsimp only; omega
  · intro _ _
    rfl

/-- Elementary geometric-sum identity `(∑_{j < k} x^j) * (x - 1) = x^k - 1` over `[CommRing R]`. -/
private lemma geom_sum_mul_sub_one {R : Type*} [CommRing R] (x : R) (k : ℕ) :
    (∑ j ∈ Finset.range k, x ^ j) * (x - 1) = x ^ k - 1 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, add_mul, ih]
    ring

/-- **Exact Polynomial Factorization `P(X) = X(X - 1)R(X)` over `[CommRing R]`:**
Whenever `∑_{v=1}^n ν_v = 0`, `nuPoly n ν_fn = X * (X - 1) * nuQuotientPoly n ν_fn` holds over
**every** commutative ring `R` and **every** `n : ℕ` (no `[Field]`, no `IsDomain`). -/
theorem nuPoly_eq_X_mul_X_sub_one_mul {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R)
    (hsum : ∑ v ∈ Finset.Icc 1 n, ν_fn v = 0) :
    nuPoly n ν_fn = Polynomial.X * (Polynomial.X - 1) * nuQuotientPoly n ν_fn := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [nuPoly, nuQuotientPoly]
  · rw [nuQuotientPoly_eq_geom_sum, Finset.mul_sum]
    have hterm :
        ∀ v ∈ Finset.Icc 2 n,
          Polynomial.X * (Polynomial.X - 1) *
              (Polynomial.C (ν_fn v) * ∑ j ∈ Finset.range (v - 1), Polynomial.X ^ j) =
            Polynomial.C (ν_fn v) * Polynomial.X ^ v - Polynomial.C (ν_fn v) * Polynomial.X := by
      intro v hv
      have hv2 : 2 ≤ v := (Finset.mem_Icc.mp hv).1
      have hgeom :
          (∑ j ∈ Finset.range (v - 1), (Polynomial.X : Polynomial R) ^ j) *
              (Polynomial.X - 1) =
            Polynomial.X ^ (v - 1) - 1 :=
        geom_sum_mul_sub_one Polynomial.X (v - 1)
      have hpow : (Polynomial.X : Polynomial R) * Polynomial.X ^ (v - 1) = Polynomial.X ^ v := by
        rw [← pow_succ', Nat.sub_add_cancel (by omega : 1 ≤ v)]
      calc
        Polynomial.X * (Polynomial.X - 1) *
            (Polynomial.C (ν_fn v) * ∑ j ∈ Finset.range (v - 1), Polynomial.X ^ j)
          = Polynomial.C (ν_fn v) *
              (Polynomial.X * ((∑ j ∈ Finset.range (v - 1), Polynomial.X ^ j) *
                (Polynomial.X - 1))) := by ring
        _ = Polynomial.C (ν_fn v) * (Polynomial.X * (Polynomial.X ^ (v - 1) - 1)) := by
              rw [hgeom]
        _ = Polynomial.C (ν_fn v) * Polynomial.X ^ v -
              Polynomial.C (ν_fn v) * Polynomial.X := by
              rw [mul_sub, hpow, mul_one, mul_sub]
    rw [Finset.sum_congr rfl hterm, Finset.sum_sub_distrib, ← Finset.sum_mul, ← map_sum]
    -- Split `Finset.Icc 1 n = insert 1 (Finset.Icc 2 n)` since `1 ≤ n`.
    have hIcc : Finset.Icc 1 n = insert 1 (Finset.Icc 2 n) := by
      ext v
      simp only [Finset.mem_Icc, Finset.mem_insert]
      omega
    have h1_not : (1 : ℕ) ∉ Finset.Icc 2 n := by simp
    have hnu1 : Polynomial.C (ν_fn 1) = -Polynomial.C (∑ v ∈ Finset.Icc 2 n, ν_fn v) := by
      rw [hIcc, Finset.sum_insert h1_not] at hsum
      have h1 : ν_fn 1 = -∑ v ∈ Finset.Icc 2 n, ν_fn v := eq_neg_of_add_eq_zero_left hsum
      rw [h1, map_neg]
    unfold nuPoly
    rw [hIcc, Finset.sum_insert h1_not, pow_one, hnu1]
    ring

/-- Degree bound `(nuQuotientPoly n ν_fn).natDegree + 2 ≤ n` for `2 ≤ n`. -/
theorem nuQuotientPoly_natDegree_add_two_le {R : Type*} [CommRing R] (n : ℕ) (hn : 2 ≤ n)
    (ν_fn : ℕ → R) :
    (nuQuotientPoly n ν_fn).natDegree + 2 ≤ n := by
  have hle : (nuQuotientPoly n ν_fn).natDegree ≤ n - 2 := by
    unfold nuQuotientPoly
    refine (Polynomial.natDegree_sum_le _ _).trans ?_
    rw [Finset.fold_max_le]
    refine ⟨Nat.zero_le _, fun j hj => ?_⟩
    have hj_lt : j < n - 1 := Finset.mem_range.mp hj
    exact (Polynomial.natDegree_C_mul_X_pow_le _ j).trans (by omega)
  omega

/-- First-moment evaluation `(nuQuotientPoly n ν_fn).eval 1 = ∑_{v=1}^n v * ν_v` when
`∑_{v=1}^n ν_v = 0`. -/
theorem nuQuotientPoly_eval_one {R : Type*} [CommRing R] (n : ℕ) (ν_fn : ℕ → R)
    (hsum : ∑ v ∈ Finset.Icc 1 n, ν_fn v = 0) :
    (nuQuotientPoly n ν_fn).eval 1 = ∑ v ∈ Finset.Icc 1 n, (v : R) * ν_fn v := by
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [nuQuotientPoly]
  · rw [nuQuotientPoly_eq_geom_sum, Polynomial.eval_finset_sum]
    have hterm :
        ∀ v ∈ Finset.Icc 2 n,
          (Polynomial.C (ν_fn v) * ∑ j ∈ Finset.range (v - 1), Polynomial.X ^ j).eval 1 =
            ((v : R) - 1) * ν_fn v := by
      intro v hv
      have hv1 : 1 ≤ v := le_trans (by decide : 1 ≤ 2) (Finset.mem_Icc.mp hv).1
      simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_finset_sum,
        Polynomial.eval_pow, Polynomial.eval_X, one_pow, Finset.sum_const, Finset.card_range,
        nsmul_eq_mul, mul_one, Nat.cast_sub hv1, Nat.cast_one]
      ring
    rw [Finset.sum_congr rfl hterm]
    have hIcc : Finset.Icc 1 n = insert 1 (Finset.Icc 2 n) := by
      ext v
      simp only [Finset.mem_Icc, Finset.mem_insert]
      omega
    have h1_not : (1 : ℕ) ∉ Finset.Icc 2 n := by simp
    have hrhs :
        ∑ v ∈ Finset.Icc 1 n, (v : R) * ν_fn v =
          (∑ v ∈ Finset.Icc 1 n, ((v : R) - 1) * ν_fn v) + ∑ v ∈ Finset.Icc 1 n, ν_fn v := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun v _ => by ring
    rw [hrhs, hsum, add_zero, hIcc, Finset.sum_insert h1_not]
    simp

/-- Specialization of `nuPoly_eq_X_mul_X_sub_one_mul` to `nuCoeff S w N ω₃` (`qou-ogrk` Advance 2). -/
theorem poly_nu_eq_X_mul_X_sub_one_mul {R Λ : Type*} [CommRing R]
    (S : Finset Λ) (w : Λ → R) (N : Λ → ℕ → R) (ω₃ : Λ → R) (n : ℕ) (c : R)
    (hcard : ∀ l ∈ S, ∑ v ∈ Finset.Icc 1 n, N l v = c) :
    nuPoly n (nuCoeff S w N ω₃) =
      Polynomial.X * (Polynomial.X - 1) * nuQuotientPoly n (nuCoeff S w N ω₃) :=
  nuPoly_eq_X_mul_X_sub_one_mul n (nuCoeff S w N ω₃) (sum_nuCoeff_eq_zero S w N ω₃ n c hcard)

/-- **Ordered-Ring Sign Sufficiency Lemma (`0 < x < 1 ∧ 0 ≤ R(x) ⇒ P(x) ≤ 0`):**
Over any strict ordered commutative ring `R`, if `∑_{v=1}^n ν_v = 0` and `x ∈ (0, 1)` satisfies
`0 ≤ (nuQuotientPoly n ν_fn).eval x` (strictly: `0 < R(x)` gives `P(x) < 0`), then
`(nuPoly n ν_fn).eval x ≤ 0`.

**§13a Scope Note (`Refs: qou-ogrk`):** Under `S_n` Plancherel weights, `0 ≤ R(x)` on `(0, 1)` holds
for `4 ≤ n ≤ 28` and fails near `x = 0` at `n ≥ 29` (`R(0) = -ν_1 < 0`), so this lemma discharges
pointwise `P(x) ≤ 0` in the `n ≤ 28` regime while `qou-ogrk` remains open for general `n`. -/
theorem nuPoly_eval_nonpos_of_nuQuotientPoly_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n : ℕ) (ν_fn : ℕ → R) (hsum : ∑ v ∈ Finset.Icc 1 n, ν_fn v = 0)
    {x : R} (hx0 : 0 < x) (hx1 : x < 1)
    (hR : 0 ≤ (nuQuotientPoly n ν_fn).eval x) :
    (nuPoly n ν_fn).eval x ≤ 0 := by
  rw [nuPoly_eq_X_mul_X_sub_one_mul n ν_fn hsum]
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_one]
  have hx_sub : x - 1 ≤ 0 := sub_nonpos.mpr hx1.le
  have hprod : x * (x - 1) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hx0.le hx_sub
  exact mul_nonpos_of_nonpos_of_nonneg hprod hR

/-- Strict ordered-ring corollary: `0 < x < 1` and `0 < R(x)` imply `P(x) < 0`. -/
theorem nuPoly_eval_neg_of_nuQuotientPoly_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n : ℕ) (ν_fn : ℕ → R) (hsum : ∑ v ∈ Finset.Icc 1 n, ν_fn v = 0)
    {x : R} (hx0 : 0 < x) (hx1 : x < 1)
    (hR : 0 < (nuQuotientPoly n ν_fn).eval x) :
    (nuPoly n ν_fn).eval x < 0 := by
  rw [nuPoly_eq_X_mul_X_sub_one_mul n ν_fn hsum]
  simp only [Polynomial.eval_mul, Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_one]
  have hx_sub : x - 1 < 0 := sub_neg.mpr hx1
  have hprod : x * (x - 1) < 0 := mul_neg_of_pos_of_neg hx0 hx_sub
  exact mul_neg_of_neg_of_pos hprod hR

end CovarianceAndPolynomialFactorization

end HeckeTemperleyLieb.HookSquareContentAndMaya
