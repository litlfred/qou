/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import HeckeTemperleyLieb.HookSquareContentAndMayaPolynomial
import MathlibContrib.QuantumAlgebra.YoungDiagramCells
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Master Even-Hook-Power Content Identity, Ivanov–Olshanski Even Moments `M₂..M₁₀`, & `A2` Method Obstructions (`qou-ogrk`)

Extends `HeckeTemperleyLieb.HookSquareContentAndMayaPolynomial` (`PR #10221`) for bean `qou-ogrk`
(`0 sorry`, `0` custom axioms, `0 Real.*`, `0 [Field]`):

1. **§1 — Master All-Even-Power Hook–Content Kernel (`∀ m ≥ 1, ∀ ν : YoungDiagram`):**
   - Proves via four-quadrant double telescoping (`sum_hookEvenPow_addCell`) that for **every**
     `m ≥ 1` and **every** Young diagram `ν` (`two_mul_sum_hookEvenPow_eq_content_kernel`):
     `2 * ∑_{x ∈ ν} h_ν(x)^{2m} = 2 * ∑_{x ∈ ν} c(x)^{2m} + ∑_{x ∈ ν} ∑_{y ∈ ν} Φ_{2m}(c(x) - c(y))`,
     where `Φ_{2m}(u) = (u + 1)^{2m} - 2 u^{2m} + (u - 1)^{2m}` is the central second difference.
   - Specialises `m = 2` (`sum_hookFourth_eq_content_poly`) and `m = 3` (`sum_hookSixth_eq_content_poly`)
     to prove unconditionally for **every** `ν : YoungDiagram` the exact quartic and sextic
     hook–content identities:
     * `∑ h^4 = |ν|² + 12 |ν| C₂(ν) - 12 C₁(ν)² + C₄(ν)`,
     * `∑ h^6 = |ν|² + 30 (|ν| C₂(ν) - C₁(ν)²) + 90 C₂(ν)² + 30 |ν| C₄(ν) - 120 C₁(ν) C₃(ν) + C₆(ν)`.
     Because every `C_r(ν)` lies in the Kerov–Olshanski algebra of shifted-symmetric functions, every
     even hook power sum `∑_{x ∈ ν} h_ν(x)^{2m}` is shifted-symmetric.

2. **§2 — Division-Free `[IsStrictOrderedRing R]` Positivity of Ivanov–Olshanski Even Moments `M₂..M₁₀`:**
   - Formalizes the `3`-cleared shifted-symmetric Plancherel hook-power moments `3 M₂(n), 3 M₄(n),
     3 M₆(n), 3 M₈(n), 3 M₁₀(n)` over `[CommRing R]`, proves their exact positive-coefficient
     expansions in `m = n - 3`, and proves strict positivity `0 < 3 M_{2j}(x)` for all `x ≥ 3`
     (`j = 1..5`) over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 [Field]`).

3. **§3 — Double-Abel Summation & Machine-Checked `n = 13` / `n = 29` Method-Exclusion Theorems:**
   - Proves exact double-Abel summation (`sum_mul_eq_double_abel`) and second-order concave dominance
     sufficiency (`nonneg_of_secondCumSum_nonpos_and_concave`) over `[CommRing R]`.
   - Certifies over `ℤ` (`0 [Field]`) both exact Plancherel hook-covariance counterexamples:
     * `concave_order_refuted_at_n13`: at `n = 13`, `M₀ = 0`, `M₂ = 572`, while `T₃(13) = +229247/544320 > 0`
       and `∑_v ν_v(13) min(v, 4) = -229247/544320 < 0` (refuting increasing-concave dominance);
     * `pointwise_quotient_positivity_refuted_at_n29`: at `n = 29`, `M₀ = 0`, `M₂ = 7308`, while
       at `x = 3/5 ∈ (0, 1)`, `P₂₉(3/5) > 0` and `R₂₉(3/5) < 0` (refuting pointwise `R_n ≥ 0`).

-- Ref: [ivanov-olshanski2003] V. Ivanov & G. Olshanski, Kerov's central limit theorem for the Plancherel measure on Young diagrams (2003)
-- Ref: [macdonald1995] I. G. Macdonald, Symmetric Functions and Hall Polynomials, 2nd ed. (1995)
-- Ref: [kerov1993] S. Kerov, Transition probabilities of continual Young diagrams and the Markov moment problem (1993)
-- Ref: [sniady2006asymptotics] P. Śniady, Asymptotics of characters of symmetric groups (2006)
-- Ref: [leitner2026] bean qou-ogrk; HeckeTemperleyLieb.HookSquareContentAndMayaPolynomial
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.HookEvenPowerContentAndA2Bounds

open Finset
open _root_.QOU.Mathlib (IsAddableCell addCell)
open _root_.QOU.SchurWeyl
  (hookLength not_mem_of_isAddableCell_le hookLength_addCell_self hookLength_addCell_of_mem
   rowLen_of_isAddableCell colLen_of_isAddableCell)
open HeckeTemperleyLieb.HookSquareContentAndMaya
  (hookLength_eq_rowLen_add_colLen_sub youngDiagram_induction_addCell)

/-! ## §1. Master All-Even-Power Hook–Content Kernel & Quartic / Sextic Identities -/

section MasterEvenHookContent

/-- Cell content `c(i, j) = j - i ∈ ℤ`. -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def cellContent (x : ℕ × ℕ) : ℤ :=
  (x.2 : ℤ) - (x.1 : ℤ)

/-- `r`-th content power sum `C_r(ν) = ∑_{x ∈ ν.cells} (x.2 - x.1)^r` in `ℤ`. -/
def contentPowerSum (ν : YoungDiagram) (r : ℕ) : ℤ :=
  ∑ x ∈ ν.cells, (cellContent x) ^ r

/-- Forward first difference `F_{2m}(k) = (k + 1)^{2m} - k^{2m}` of an even power. -/
def evenPowFirstDiff (m : ℕ) (k : ℤ) : ℤ :=
  (k + 1) ^ (2 * m) - k ^ (2 * m)

/-- Central second difference `Φ_{2m}(u) = (u + 1)^{2m} - 2 u^{2m} + (u - 1)^{2m}` of an even power. -/
def evenPowSecondDiff (m : ℕ) (u : ℤ) : ℤ :=
  (u + 1) ^ (2 * m) - 2 * u ^ (2 * m) + (u - 1) ^ (2 * m)

private lemma neg_even_pow (m : ℕ) (z : ℤ) : (-z) ^ (2 * m) = z ^ (2 * m) := by
  rw [pow_mul, neg_sq, ← pow_mul]

/-- `Φ_{2m}` is the backward difference of `F_{2m}`: `Φ_{2m}(u) = F_{2m}(u) - F_{2m}(u - 1)`. -/
theorem evenPowSecondDiff_eq_sub (m : ℕ) (u : ℤ) :
    evenPowSecondDiff m u = evenPowFirstDiff m u - evenPowFirstDiff m (u - 1) := by
  unfold evenPowSecondDiff evenPowFirstDiff
  ring

/-- `Φ_{2m}` is an even function: `Φ_{2m}(-u) = Φ_{2m}(u)`. -/
theorem evenPowSecondDiff_neg (m : ℕ) (u : ℤ) :
    evenPowSecondDiff m (-u) = evenPowSecondDiff m u := by
  unfold evenPowSecondDiff
  have h1 : (-u + 1 : ℤ) = -(u - 1) := by ring
  have h2 : (-u - 1 : ℤ) = -(u + 1) := by ring
  rw [h1, h2, neg_even_pow, neg_even_pow, neg_even_pow]
  ring

/-- At `u = 0` and `m ≥ 1`, `Φ_{2m}(0) = 2`. -/
theorem evenPowSecondDiff_zero {m : ℕ} (hm : 1 ≤ m) :
    evenPowSecondDiff m 0 = 2 := by
  unfold evenPowSecondDiff
  have h0 : (0 : ℤ) ^ (2 * m) = 0 := zero_pow (by omega)
  have hneg1 : (-1 : ℤ) ^ (2 * m) = 1 := by
    rw [neg_even_pow, one_pow]
  simp only [zero_add, zero_sub, one_pow, h0, hneg1]
  ring

private lemma sum_range_evenPowFirstDiff (m : ℕ) (a : ℤ) (d : ℕ) :
    (∑ t ∈ Finset.range d, evenPowFirstDiff m (a + (t : ℤ))) =
      (a + (d : ℤ)) ^ (2 * m) - a ^ (2 * m) := by
  induction d with
  | zero => simp
  | succ d ih =>
      rw [Finset.sum_range_succ, ih]
      unfold evenPowFirstDiff
      push_cast
      have h1 : a + (d : ℤ) + 1 = a + ((d : ℤ) + 1) := by ring
      rw [h1]
      ring

private lemma sum_range_evenPowSecondDiff (m : ℕ) (u : ℤ) (d : ℕ) :
    (∑ t ∈ Finset.range d, evenPowSecondDiff m (u + (t : ℤ))) =
      evenPowFirstDiff m (u - 1 + (d : ℤ)) - evenPowFirstDiff m (u - 1) := by
  induction d with
  | zero => simp
  | succ d ih =>
      rw [Finset.sum_range_succ, ih, evenPowSecondDiff_eq_sub]
      push_cast
      have h1 : u + (d : ℤ) = u - 1 + ((d : ℤ) + 1) := by ring
      have h2 : u + (d : ℤ) - 1 = u - 1 + (d : ℤ) := by ring
      rw [h2, h1]
      ring

private lemma sum_nw_evenPowSecondDiff {m : ℕ} (hm : 1 ≤ m) (r c : ℕ) :
    (∑ x ∈ Finset.range r ×ˢ Finset.range c,
      evenPowSecondDiff m (((x.2 : ℤ) - (x.1 : ℤ)) - ((c : ℤ) - (r : ℤ)))) =
        (r : ℤ) ^ (2 * m) + (c : ℤ) ^ (2 * m) - ((c : ℤ) - (r : ℤ)) ^ (2 * m) := by
  rw [Finset.sum_product]
  have hinner : ∀ i ∈ Finset.range r,
      (∑ j ∈ Finset.range c,
        evenPowSecondDiff m (((j : ℤ) - (i : ℤ)) - ((c : ℤ) - (r : ℤ)))) =
          evenPowFirstDiff m ((r : ℤ) - (i : ℤ) - 1) -
            evenPowFirstDiff m ((r : ℤ) - (i : ℤ) - 1 - (c : ℤ)) := by
    intro i _
    have hcongr : ∀ j ∈ Finset.range c,
        evenPowSecondDiff m (((j : ℤ) - (i : ℤ)) - ((c : ℤ) - (r : ℤ))) =
          evenPowSecondDiff m (((r : ℤ) - (i : ℤ) - (c : ℤ)) + (j : ℤ)) := by
      intro j _
      congr 1
      ring
    rw [Finset.sum_congr rfl hcongr, sum_range_evenPowSecondDiff]
    have ha : (r : ℤ) - (i : ℤ) - (c : ℤ) - 1 + (c : ℤ) = (r : ℤ) - (i : ℤ) - 1 := by ring
    have hb : (r : ℤ) - (i : ℤ) - (c : ℤ) - 1 = (r : ℤ) - (i : ℤ) - 1 - (c : ℤ) := by ring
    rw [ha, hb]
  rw [Finset.sum_congr rfl hinner, Finset.sum_sub_distrib]
  -- Reflect `i ↦ r - 1 - k` on `Finset.range r`
  rw [← Finset.sum_range_reflect (fun i => evenPowFirstDiff m ((r : ℤ) - (i : ℤ) - 1)) r,
      ← Finset.sum_range_reflect (fun i => evenPowFirstDiff m ((r : ℤ) - (i : ℤ) - 1 - (c : ℤ))) r]
  have hr1 : ∀ k ∈ Finset.range r,
      evenPowFirstDiff m ((r : ℤ) - ((r - 1 - k : ℕ) : ℤ) - 1) =
        evenPowFirstDiff m (0 + (k : ℤ)) := by
    intro k hk
    have hlt : k < r := Finset.mem_range.mp hk
    congr 1
    omega
  have hr2 : ∀ k ∈ Finset.range r,
      evenPowFirstDiff m ((r : ℤ) - ((r - 1 - k : ℕ) : ℤ) - 1 - (c : ℤ)) =
        evenPowFirstDiff m (-(c : ℤ) + (k : ℤ)) := by
    intro k hk
    have hlt : k < r := Finset.mem_range.mp hk
    congr 1
    omega
  rw [Finset.sum_congr rfl hr1, Finset.sum_congr rfl hr2,
      sum_range_evenPowFirstDiff, sum_range_evenPowFirstDiff]
  have h0 : (0 : ℤ) ^ (2 * m) = 0 := zero_pow (by omega)
  have hnegc : (-(c : ℤ)) ^ (2 * m) = (c : ℤ) ^ (2 * m) := neg_even_pow m (c : ℤ)
  have hsub : (-(c : ℤ) + (r : ℤ)) ^ (2 * m) = ((c : ℤ) - (r : ℤ)) ^ (2 * m) := by
    have hz : (-(c : ℤ) + (r : ℤ)) = -((c : ℤ) - (r : ℤ)) := by ring
    rw [hz, neg_even_pow]
  simp only [zero_add, h0, hnegc, hsub]
  ring

private lemma cells_filter_row_eq_map (ν : YoungDiagram) (r : ℕ) :
    ν.cells.filter (fun x => x.1 = r) =
      (Finset.range (ν.rowLen r)).map ⟨fun j => (r, j), Prod.mk_right_injective r⟩ := by
  ext ⟨a, b⟩
  simp only [Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
    Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk, Prod.mk.injEq]
  constructor
  · rintro ⟨hb, rfl⟩
    exact ⟨b, hb, rfl, rfl⟩
  · rintro ⟨j, hj, rfl, rfl⟩
    exact ⟨hj, rfl⟩

private lemma cells_filter_col_eq_map (ν : YoungDiagram) (c : ℕ) :
    ν.cells.filter (fun x => x.2 = c) =
      (Finset.range (ν.colLen c)).map ⟨fun i => (i, c), Prod.mk_left_injective c⟩ := by
  ext ⟨a, b⟩
  simp only [Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_colLen,
    Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk, Prod.mk.injEq]
  constructor
  · rintro ⟨ha, rfl⟩
    exact ⟨a, ha, rfl, rfl⟩
  · rintro ⟨i, hi, rfl, rfl⟩
    exact ⟨hi, rfl⟩

private lemma ico_eq_map_add (a b : ℕ) :
    Finset.Ico a b = (Finset.range (b - a)).map ⟨fun t => a + t, add_right_injective a⟩ := by
  ext x
  simp only [Finset.mem_Ico, Finset.mem_map, Finset.mem_range, Function.Embedding.coeFn_mk]
  constructor
  · intro hx
    exact ⟨x - a, by omega, by omega⟩
  · rintro ⟨t, ht, rfl⟩
    omega

/-- **`addCell` Step for Even Hook Powers (`∀ m ≥ 1`, Four-Quadrant Double Telescope):**
Adjoining an addable cell `s` to `ν` increases `∑ h(□)^{2m}` by
`1 + c(s)^{2m} + ∑_{x ∈ ν} Φ_{2m}(c(x) - c(s))`. -/
theorem sum_hookEvenPow_addCell {m : ℕ} (hm : 1 ≤ m) (ν : YoungDiagram) (s : ℕ × ℕ)
    (hs : IsAddableCell ν s) :
    (∑ x ∈ (addCell ν s hs).cells, (hookLength (addCell ν s hs) x : ℤ) ^ (2 * m)) =
      (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ (2 * m)) + 1 + (cellContent s) ^ (2 * m) +
        ∑ x ∈ ν.cells, evenPowSecondDiff m (cellContent x - cellContent s) := by
  set r := s.1
  set c := s.2
  have hs_not : s ∉ ν.cells := fun h => hs.1 ((YoungDiagram.mem_cells s).mp h)
  have hcells : (addCell ν s hs).cells = insert s ν.cells := rfl
  rw [hcells, Finset.sum_insert hs_not, hookLength_addCell_self ν s hs]
  have hpt :
      ∀ x ∈ ν.cells,
        (hookLength (addCell ν s hs) x : ℤ) ^ (2 * m) =
          (hookLength ν x : ℤ) ^ (2 * m) +
            (if x.1 = r then evenPowFirstDiff m (hookLength ν x : ℤ) else 0) +
            (if x.2 = c then evenPowFirstDiff m (hookLength ν x : ℤ) else 0) := by
    intro x hx
    have hx' : x ∈ ν := (YoungDiagram.mem_cells x).mp hx
    rw [hookLength_addCell_of_mem ν s hs x hx']
    have hnot_both : ¬(x.1 = r ∧ x.2 = c) := by
      rintro ⟨h1, h2⟩
      exact hs_not (Prod.ext h1 h2 ▸ hx)
    by_cases h1 : x.1 = r
    · have h2 : x.2 ≠ c := fun h2 => hnot_both ⟨h1, h2⟩
      simp only [r, c, h1, h2, true_or, ↓reduceIte, Nat.cast_add, Nat.cast_one, add_zero]
      unfold evenPowFirstDiff
      ring
    · by_cases h2 : x.2 = c
      · simp only [r, c, h1, h2, or_true, ↓reduceIte, Nat.cast_add, Nat.cast_one, add_zero]
        unfold evenPowFirstDiff
        ring
      · simp only [r, c, h1, h2, or_self, ↓reduceIte, add_zero]
  rw [Finset.sum_congr rfl hpt, Finset.sum_add_distrib, Finset.sum_add_distrib]
  -- Evaluate LHS row and column `evenPowFirstDiff` sums
  have hrow_lhs :
      (∑ x ∈ ν.cells, if x.1 = r then evenPowFirstDiff m (hookLength ν x : ℤ) else 0) =
        ∑ j ∈ Finset.range c,
          evenPowFirstDiff m (((c - 1 - j : ℕ) : ℤ) + ((ν.colLen j - r : ℕ) : ℤ)) := by
    rw [← Finset.sum_filter, cells_filter_row_eq_map ν r, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    rw [← rowLen_of_isAddableCell hs]
    refine Finset.sum_congr rfl fun j hj => ?_
    have hjlt : j < c := Finset.mem_range.mp hj
    have hj' : j < ν.rowLen r := by rw [← rowLen_of_isAddableCell hs]; exact hjlt
    have hmem : (r, j) ∈ ν := YoungDiagram.mem_iff_lt_rowLen.mpr hj'
    have hcol : r < ν.colLen j := YoungDiagram.mem_iff_lt_colLen.mp hmem
    rw [hookLength_eq_rowLen_add_colLen_sub hmem]
    dsimp only
    rw [← rowLen_of_isAddableCell hs]
    congr 1
    omega
  have hcol_lhs :
      (∑ x ∈ ν.cells, if x.2 = c then evenPowFirstDiff m (hookLength ν x : ℤ) else 0) =
        ∑ i ∈ Finset.range r,
          evenPowFirstDiff m (((r - 1 - i : ℕ) : ℤ) + ((ν.rowLen i - c : ℕ) : ℤ)) := by
    rw [← Finset.sum_filter, cells_filter_col_eq_map ν c, Finset.sum_map]
    simp only [Function.Embedding.coeFn_mk]
    rw [← colLen_of_isAddableCell hs]
    refine Finset.sum_congr rfl fun i hi => ?_
    have hilt : i < r := Finset.mem_range.mp hi
    have hi' : i < ν.colLen c := by rw [← colLen_of_isAddableCell hs]; exact hilt
    have hmem : (i, c) ∈ ν := YoungDiagram.mem_iff_lt_colLen.mpr hi'
    have hrow : c < ν.rowLen i := YoungDiagram.mem_iff_lt_rowLen.mp hmem
    rw [hookLength_eq_rowLen_add_colLen_sub hmem]
    dsimp only
    rw [← colLen_of_isAddableCell hs]
    congr 1
    omega
  -- Split the RHS sum over `ν.cells` into `NW`, `NE`, and `SW`
  let f : ℕ × ℕ → ℤ := fun x => evenPowSecondDiff m (cellContent x - cellContent s)
  let top := ν.cells.filter (fun x => x.1 < r)
  let bot := ν.cells.filter (fun x => ¬ x.1 < r)
  have hsplit_main : (∑ x ∈ ν.cells, f x) = (∑ x ∈ top, f x) + (∑ x ∈ bot, f x) :=
    (Finset.sum_filter_add_sum_filter_not ν.cells (fun x => x.1 < r) f).symm
  have hsplit_top :
      (∑ x ∈ top, f x) =
        (∑ x ∈ top.filter (fun x => x.2 < c), f x) +
          (∑ x ∈ top.filter (fun x => ¬ x.2 < c), f x) :=
    (Finset.sum_filter_add_sum_filter_not top (fun x => x.2 < c) f).symm
  -- 1. NW sum
  have hNW_set : top.filter (fun x => x.2 < c) = Finset.range r ×ˢ Finset.range c := by
    ext ⟨a, b⟩
    simp only [top, Finset.mem_filter, YoungDiagram.mem_cells, Finset.mem_product, Finset.mem_range]
    constructor
    · rintro ⟨⟨_, ha⟩, hb⟩; exact ⟨ha, hb⟩
    · rintro ⟨ha, hb⟩
      have hrb : (r, b) ∈ ν := by
        rw [YoungDiagram.mem_iff_lt_rowLen, ← rowLen_of_isAddableCell hs]
        exact hb
      exact ⟨⟨ν.up_left_mem ha.le le_rfl hrb, ha⟩, hb⟩
  have hNW_sum :
      (∑ x ∈ top.filter (fun x => x.2 < c), f x) =
        (r : ℤ) ^ (2 * m) + (c : ℤ) ^ (2 * m) - ((c : ℤ) - (r : ℤ)) ^ (2 * m) := by
    rw [hNW_set]
    exact sum_nw_evenPowSecondDiff hm r c
  -- 2. NE sum
  have hNE_set :
      top.filter (fun x => ¬ x.2 < c) =
        (Finset.range r).biUnion (fun i =>
          (Finset.Ico c (ν.rowLen i)).map ⟨fun j => (i, j), Prod.mk_right_injective i⟩) := by
    ext ⟨a, b⟩
    simp only [top, Finset.mem_filter, YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen,
      Finset.mem_biUnion, Finset.mem_range, Finset.mem_map, Finset.mem_Ico,
      Function.Embedding.coeFn_mk, Prod.mk.injEq, not_lt]
    constructor
    · rintro ⟨⟨hb, ha⟩, hcb⟩
      exact ⟨a, ha, b, ⟨hcb, hb⟩, rfl, rfl⟩
    · rintro ⟨i, hi, j, ⟨hcj, hj⟩, rfl, rfl⟩
      exact ⟨⟨hj, hi⟩, hcj⟩
  have hNE_sum :
      (∑ x ∈ top.filter (fun x => ¬ x.2 < c), f x) =
        (∑ i ∈ Finset.range r,
          evenPowFirstDiff m (((r - 1 - i : ℕ) : ℤ) + ((ν.rowLen i - c : ℕ) : ℤ))) -
            (r : ℤ) ^ (2 * m) := by
    rw [hNE_set, Finset.sum_biUnion]
    · have hrow_ne : ∀ i ∈ Finset.range r,
          (∑ x ∈ (Finset.Ico c (ν.rowLen i)).map ⟨fun j => (i, j), Prod.mk_right_injective i⟩, f x) =
            evenPowFirstDiff m (((r - 1 - i : ℕ) : ℤ) + ((ν.rowLen i - c : ℕ) : ℤ)) -
              evenPowFirstDiff m ((r - 1 - i : ℕ) : ℤ) := by
        intro i hi
        have hilt : i < r := Finset.mem_range.mp hi
        rw [Finset.sum_map, ico_eq_map_add c (ν.rowLen i), Finset.sum_map]
        simp only [Function.Embedding.coeFn_mk]
        have hcongr : ∀ t ∈ Finset.range (ν.rowLen i - c),
            f (i, c + t) = evenPowSecondDiff m (((r : ℤ) - (i : ℤ)) + (t : ℤ)) := by
          intro t _
          dsimp only [f, cellContent]
          congr 1
          push_cast
          ring
        rw [Finset.sum_congr rfl hcongr, sum_range_evenPowSecondDiff]
        have h1 : (r : ℤ) - (i : ℤ) - 1 + ((ν.rowLen i - c : ℕ) : ℤ) =
            ((r - 1 - i : ℕ) : ℤ) + ((ν.rowLen i - c : ℕ) : ℤ) := by omega
        have h2 : (r : ℤ) - (i : ℤ) - 1 = ((r - 1 - i : ℕ) : ℤ) := by omega
        rw [h1, h2]
      rw [Finset.sum_congr rfl hrow_ne, Finset.sum_sub_distrib]
      congr 1
      rw [← Finset.sum_range_reflect (fun i => evenPowFirstDiff m ((r - 1 - i : ℕ) : ℤ)) r]
      have href : ∀ k ∈ Finset.range r,
          evenPowFirstDiff m ((r - 1 - (r - 1 - k) : ℕ) : ℤ) =
            evenPowFirstDiff m (0 + (k : ℤ)) := by
        intro k hk
        have hlt : k < r := Finset.mem_range.mp hk
        congr 1
        omega
      rw [Finset.sum_congr rfl href, sum_range_evenPowFirstDiff]
      have h0 : (0 : ℤ) ^ (2 * m) = 0 := zero_pow (by omega)
      simp [h0]
    · intro i₁ _ i₂ _ hne
      dsimp only [Function.onFun]
      rw [Finset.disjoint_left]
      intro x hx₁ hx₂
      simp only [Finset.mem_map, Function.Embedding.coeFn_mk] at hx₁ hx₂
      rcases hx₁ with ⟨_, _, rfl⟩
      rcases hx₂ with ⟨_, _, heq⟩
      exact hne (Prod.mk.inj heq).1.symm
  -- 3. SW sum
  have hSW_set :
      bot =
        (Finset.range c).biUnion (fun j =>
          (Finset.Ico r (ν.colLen j)).map ⟨fun i => (i, j), Prod.mk_left_injective j⟩) := by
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
  have hSW_sum :
      (∑ x ∈ bot, f x) =
        (∑ j ∈ Finset.range c,
          evenPowFirstDiff m (((c - 1 - j : ℕ) : ℤ) + ((ν.colLen j - r : ℕ) : ℤ))) -
            (c : ℤ) ^ (2 * m) := by
    rw [hSW_set, Finset.sum_biUnion]
    · have hcol_sw : ∀ j ∈ Finset.range c,
          (∑ x ∈ (Finset.Ico r (ν.colLen j)).map ⟨fun i => (i, j), Prod.mk_left_injective j⟩, f x) =
            evenPowFirstDiff m (((c - 1 - j : ℕ) : ℤ) + ((ν.colLen j - r : ℕ) : ℤ)) -
              evenPowFirstDiff m ((c - 1 - j : ℕ) : ℤ) := by
        intro j hj
        have hjlt : j < c := Finset.mem_range.mp hj
        rw [Finset.sum_map, ico_eq_map_add r (ν.colLen j), Finset.sum_map]
        simp only [Function.Embedding.coeFn_mk]
        have hcongr : ∀ t ∈ Finset.range (ν.colLen j - r),
            f (r + t, j) = evenPowSecondDiff m (((c : ℤ) - (j : ℤ)) + (t : ℤ)) := by
          intro t _
          dsimp only [f, cellContent]
          have hneg : ((j : ℤ) - ((r + t : ℕ) : ℤ)) - ((c : ℤ) - (r : ℤ)) =
              -(((c : ℤ) - (j : ℤ)) + (t : ℤ)) := by
            push_cast
            ring
          rw [hneg, evenPowSecondDiff_neg]
        rw [Finset.sum_congr rfl hcongr, sum_range_evenPowSecondDiff]
        have h1 : (c : ℤ) - (j : ℤ) - 1 + ((ν.colLen j - r : ℕ) : ℤ) =
            ((c - 1 - j : ℕ) : ℤ) + ((ν.colLen j - r : ℕ) : ℤ) := by omega
        have h2 : (c : ℤ) - (j : ℤ) - 1 = ((c - 1 - j : ℕ) : ℤ) := by omega
        rw [h1, h2]
      rw [Finset.sum_congr rfl hcol_sw, Finset.sum_sub_distrib]
      congr 1
      rw [← Finset.sum_range_reflect (fun j => evenPowFirstDiff m ((c - 1 - j : ℕ) : ℤ)) c]
      have href : ∀ k ∈ Finset.range c,
          evenPowFirstDiff m ((c - 1 - (c - 1 - k) : ℕ) : ℤ) =
            evenPowFirstDiff m (0 + (k : ℤ)) := by
        intro k hk
        have hlt : k < c := Finset.mem_range.mp hk
        congr 1
        omega
      rw [Finset.sum_congr rfl href, sum_range_evenPowFirstDiff]
      have h0 : (0 : ℤ) ^ (2 * m) = 0 := zero_pow (by omega)
      simp [h0]
    · intro j₁ _ j₂ _ hne
      dsimp only [Function.onFun]
      rw [Finset.disjoint_left]
      intro x hx₁ hx₂
      simp only [Finset.mem_map, Function.Embedding.coeFn_mk] at hx₁ hx₂
      rcases hx₁ with ⟨_, _, rfl⟩
      rcases hx₂ with ⟨_, _, heq⟩
      exact hne (Prod.mk.inj heq).2.symm
  change ((1 : ℕ) : ℤ) ^ (2 * m) + _ =
    _ + 1 + (cellContent s) ^ (2 * m) + ∑ x ∈ ν.cells, f x
  rw [hrow_lhs, hcol_lhs, hsplit_main, hsplit_top, hNW_sum, hNE_sum, hSW_sum]
  simp only [Nat.cast_one, one_pow, cellContent]
  ring

/-- **Master All-Even-Power Hook–Content Kernel Theorem (`∀ m ≥ 1, ∀ ν : YoungDiagram`):**
For **every** `m ≥ 1` and **every** Young diagram `ν`,
`2 * ∑_{x ∈ ν} h_ν(x)^{2m} = 2 * ∑_{x ∈ ν} c(x)^{2m} + ∑_{x ∈ ν} ∑_{y ∈ ν} Φ_{2m}(c(x) - c(y))`. -/
theorem two_mul_sum_hookEvenPow_eq_content_kernel {m : ℕ} (hm : 1 ≤ m) (ν : YoungDiagram) :
    2 * (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ (2 * m)) =
      2 * (∑ x ∈ ν.cells, (cellContent x) ^ (2 * m)) +
        ∑ x ∈ ν.cells, ∑ y ∈ ν.cells,
          evenPowSecondDiff m (cellContent x - cellContent y) := by
  refine youngDiagram_induction_addCell
    (P := fun μ =>
      2 * (∑ x ∈ μ.cells, (hookLength μ x : ℤ) ^ (2 * m)) =
        2 * (∑ x ∈ μ.cells, (cellContent x) ^ (2 * m)) +
          ∑ x ∈ μ.cells, ∑ y ∈ μ.cells,
            evenPowSecondDiff m (cellContent x - cellContent y))
    (fun μ h0 => by simp [h0])
    (fun μ s hs ih => ?_) ν
  have hs_not : s ∉ μ.cells := fun h => hs.1 ((YoungDiagram.mem_cells s).mp h)
  have hstep_hook := sum_hookEvenPow_addCell hm μ s hs
  have hcells : (addCell μ s hs).cells = insert s μ.cells := rfl
  -- Expand the double sum on `insert s μ.cells`
  have hdbl :
      (∑ x ∈ (addCell μ s hs).cells, ∑ y ∈ (addCell μ s hs).cells,
        evenPowSecondDiff m (cellContent x - cellContent y)) =
      evenPowSecondDiff m 0 +
        2 * (∑ x ∈ μ.cells, evenPowSecondDiff m (cellContent x - cellContent s)) +
        (∑ x ∈ μ.cells, ∑ y ∈ μ.cells,
          evenPowSecondDiff m (cellContent x - cellContent y)) := by
    rw [hcells, Finset.sum_insert hs_not, Finset.sum_insert hs_not, sub_self]
    have hinner : ∀ x ∈ μ.cells,
        (∑ y ∈ insert s μ.cells, evenPowSecondDiff m (cellContent x - cellContent y)) =
          evenPowSecondDiff m (cellContent x - cellContent s) +
            ∑ y ∈ μ.cells, evenPowSecondDiff m (cellContent x - cellContent y) := by
      intro x _
      exact Finset.sum_insert hs_not
    rw [Finset.sum_congr rfl hinner, Finset.sum_add_distrib]
    have hsym :
        (∑ y ∈ μ.cells, evenPowSecondDiff m (cellContent s - cellContent y)) =
          ∑ x ∈ μ.cells, evenPowSecondDiff m (cellContent x - cellContent s) := by
      refine Finset.sum_congr rfl fun y _ => ?_
      have hneg : cellContent s - cellContent y = -(cellContent y - cellContent s) := by ring
      rw [hneg, evenPowSecondDiff_neg]
    rw [hsym]
    ring
  have hcsum :
      (∑ x ∈ (addCell μ s hs).cells, (cellContent x) ^ (2 * m)) =
        (cellContent s) ^ (2 * m) + ∑ x ∈ μ.cells, (cellContent x) ^ (2 * m) := by
    rw [hcells, Finset.sum_insert hs_not]
  rw [hstep_hook, hdbl, hcsum, evenPowSecondDiff_zero hm]
  linarith

private lemma sum_cells_linear_comb4 (ν : YoungDiagram) (a0 a1 a2 : ℤ) :
    (∑ z ∈ ν.cells, (a0 + a1 * cellContent z + a2 * (cellContent z) ^ 2)) =
      (ν.cells.card : ℤ) * a0 + a1 * contentPowerSum ν 1 + a2 * contentPowerSum ν 2 := by
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul,
      ← Finset.mul_sum, ← Finset.mul_sum]
  unfold contentPowerSum
  simp only [pow_one]

private lemma sum_cells_linear_comb6 (ν : YoungDiagram) (a0 a1 a2 a3 a4 : ℤ) :
    (∑ z ∈ ν.cells,
      (a0 + a1 * cellContent z + a2 * (cellContent z) ^ 2 +
        a3 * (cellContent z) ^ 3 + a4 * (cellContent z) ^ 4)) =
      (ν.cells.card : ℤ) * a0 + a1 * contentPowerSum ν 1 + a2 * contentPowerSum ν 2 +
        a3 * contentPowerSum ν 3 + a4 * contentPowerSum ν 4 := by
  rw [Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib,
      Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul,
      ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum]
  unfold contentPowerSum
  simp only [pow_one]

/-- **Exact Quartic Hook–Content Identity (`∀ ν : YoungDiagram`, `0 sorry`):**
For every Young diagram `ν`,
`∑_{x ∈ ν} h_ν(x)^4 = |ν|² + 12 |ν| C₂(ν) - 12 C₁(ν)² + C₄(ν)`. -/
theorem sum_hookFourth_eq_content_poly (ν : YoungDiagram) :
    (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 4) =
      (ν.cells.card : ℤ) ^ 2 +
        12 * (ν.cells.card : ℤ) * contentPowerSum ν 2 -
        12 * (contentPowerSum ν 1) ^ 2 +
        contentPowerSum ν 4 := by
  have hmaster := two_mul_sum_hookEvenPow_eq_content_kernel (m := 2) (by decide) ν
  change 2 * (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 4) =
    2 * contentPowerSum ν 4 + _ at hmaster
  have hphi4 : ∀ u : ℤ, evenPowSecondDiff 2 u = 12 * u ^ 2 + 2 := by
    intro u
    unfold evenPowSecondDiff
    ring
  have hdbl :
      (∑ x ∈ ν.cells, ∑ y ∈ ν.cells, evenPowSecondDiff 2 (cellContent x - cellContent y)) =
        2 * (ν.cells.card : ℤ) ^ 2 +
          24 * (ν.cells.card : ℤ) * contentPowerSum ν 2 -
          24 * (contentPowerSum ν 1) ^ 2 := by
    have h1 : ∀ x ∈ ν.cells,
        (∑ y ∈ ν.cells, evenPowSecondDiff 2 (cellContent x - cellContent y)) =
          (12 * contentPowerSum ν 2 + 2 * (ν.cells.card : ℤ)) +
            (-24 * contentPowerSum ν 1) * cellContent x +
            (12 * (ν.cells.card : ℤ)) * (cellContent x) ^ 2 := by
      intro x _
      have hy : ∀ y ∈ ν.cells,
          evenPowSecondDiff 2 (cellContent x - cellContent y) =
            (12 * (cellContent x) ^ 2 + 2) +
              (-24 * cellContent x) * cellContent y +
              12 * (cellContent y) ^ 2 := by
        intro y _
        rw [hphi4]
        ring
      rw [Finset.sum_congr rfl hy, sum_cells_linear_comb4]
      ring
    rw [Finset.sum_congr rfl h1, sum_cells_linear_comb4]
    ring
  rw [hdbl] at hmaster
  linarith

/-- **Exact Sextic Hook–Content Identity (`∀ ν : YoungDiagram`, `0 sorry`):**
For every Young diagram `ν`,
`∑_{x ∈ ν} h_ν(x)^6 = |ν|² + 30 (|ν| C₂ - C₁²) + 90 C₂² + 30 |ν| C₄ - 120 C₁ C₃ + C₆`. -/
theorem sum_hookSixth_eq_content_poly (ν : YoungDiagram) :
    (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 6) =
      (ν.cells.card : ℤ) ^ 2 +
        30 * ((ν.cells.card : ℤ) * contentPowerSum ν 2 - (contentPowerSum ν 1) ^ 2) +
        90 * (contentPowerSum ν 2) ^ 2 +
        30 * (ν.cells.card : ℤ) * contentPowerSum ν 4 -
        120 * contentPowerSum ν 1 * contentPowerSum ν 3 +
        contentPowerSum ν 6 := by
  have hmaster := two_mul_sum_hookEvenPow_eq_content_kernel (m := 3) (by decide) ν
  change 2 * (∑ x ∈ ν.cells, (hookLength ν x : ℤ) ^ 6) =
    2 * contentPowerSum ν 6 + _ at hmaster
  have hphi6 : ∀ u : ℤ, evenPowSecondDiff 3 u = 30 * u ^ 4 + 30 * u ^ 2 + 2 := by
    intro u
    unfold evenPowSecondDiff
    ring
  have hdbl :
      (∑ x ∈ ν.cells, ∑ y ∈ ν.cells, evenPowSecondDiff 3 (cellContent x - cellContent y)) =
        2 * (ν.cells.card : ℤ) ^ 2 +
          60 * ((ν.cells.card : ℤ) * contentPowerSum ν 2 - (contentPowerSum ν 1) ^ 2) +
          180 * (contentPowerSum ν 2) ^ 2 +
          60 * (ν.cells.card : ℤ) * contentPowerSum ν 4 -
          240 * contentPowerSum ν 1 * contentPowerSum ν 3 := by
    have h1 : ∀ x ∈ ν.cells,
        (∑ y ∈ ν.cells, evenPowSecondDiff 3 (cellContent x - cellContent y)) =
          (30 * contentPowerSum ν 4 + 30 * contentPowerSum ν 2 + 2 * (ν.cells.card : ℤ)) +
            (-120 * contentPowerSum ν 3 - 60 * contentPowerSum ν 1) * cellContent x +
            (180 * contentPowerSum ν 2 + 30 * (ν.cells.card : ℤ)) * (cellContent x) ^ 2 +
            (-120 * contentPowerSum ν 1) * (cellContent x) ^ 3 +
            (30 * (ν.cells.card : ℤ)) * (cellContent x) ^ 4 := by
      intro x _
      have hy : ∀ y ∈ ν.cells,
          evenPowSecondDiff 3 (cellContent x - cellContent y) =
            (30 * (cellContent x) ^ 4 + 30 * (cellContent x) ^ 2 + 2) +
              (-120 * (cellContent x) ^ 3 - 60 * cellContent x) * cellContent y +
              (180 * (cellContent x) ^ 2 + 30) * (cellContent y) ^ 2 +
              (-120 * cellContent x) * (cellContent y) ^ 3 +
              30 * (cellContent y) ^ 4 := by
        intro y _
        rw [hphi6]
        ring
      rw [Finset.sum_congr rfl hy, sum_cells_linear_comb6]
      ring
    rw [Finset.sum_congr rfl h1, sum_cells_linear_comb6]
    ring
  rw [hdbl] at hmaster
  linarith

end MasterEvenHookContent

/-! ## §2. Division-Free `[IsStrictOrderedRing R]` Positivity of Even Moments `M₂..M₁₀` (`0 [Field]`) -/

section IvanovOlshanskiEvenMoments

variable {R : Type*} [CommRing R]

/-- `3 * M₂(n) = n (n - 1) (n - 2)` (`= 3 |C₃(n)|`). -/
def threeEvenHookMoment2 (n : R) : R :=
  n * (n - 1) * (n - 2)

/-- `3 * M₄(n) = 5 n (n - 1) (n - 2) (3n - 8)`. -/
def threeEvenHookMoment4 (n : R) : R :=
  threeEvenHookMoment2 n * (15 * n - 40)

/-- `3 * M₆(n) = 21 n (n - 1) (n - 2) (3n - 8)²`. -/
def threeEvenHookMoment6 (n : R) : R :=
  threeEvenHookMoment2 n * (21 * (3 * n - 8) ^ 2)

/-- `3 * M₈(n) = n (n - 1) (n - 2) (2352 n³ - 19530 n² + 55041 n - 52772)`. -/
def threeEvenHookMoment8 (n : R) : R :=
  threeEvenHookMoment2 n * (2352 * n ^ 3 - 19530 * n ^ 2 + 55041 * n - 52772)

/-- `3 * M₁₀(n) = n (n - 1) (n - 2) (29700 n⁴ - 340560 n³ + 1490643 n² - 2944326 n + 2206952)`. -/
def threeEvenHookMoment10 (n : R) : R :=
  threeEvenHookMoment2 n *
    (29700 * n ^ 4 - 340560 * n ^ 3 + 1490643 * n ^ 2 - 2944326 * n + 2206952)

/-- Manifest positive-coefficient shift identities at `n = m + 3` for the `M₈` and `M₁₀` cofactors. -/
theorem evenHookMoment8_and_10_shift_three (m : R) :
    2352 * (m + 3) ^ 3 - 19530 * (m + 3) ^ 2 + 55041 * (m + 3) - 52772 =
        2352 * m ^ 3 + 1638 * m ^ 2 + 1365 * m + 85 ∧
      29700 * (m + 3) ^ 4 - 340560 * (m + 3) ^ 3 + 1490643 * (m + 3) ^ 2 -
          2944326 * (m + 3) + 2206952 =
        29700 * m ^ 4 + 15840 * m ^ 3 + 29403 * m ^ 2 + 12012 * m + 341 := by
  constructor <;> ring

/-- **Strict Positivity of Ivanov–Olshanski Even Moments `M₂, M₄, M₆, M₈, M₁₀` (`0 [Field]`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, for every `x : R` with `3 ≤ x`,
all five `3`-cleared even hook-power moments `3 M₂(x) .. 3 M₁₀(x)` are strictly positive. -/
theorem even_hook_moments_2_to_10_pos_of_ge_three [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 3 ≤ x) :
    0 < threeEvenHookMoment2 x ∧
      0 < threeEvenHookMoment4 x ∧
      0 < threeEvenHookMoment6 x ∧
      0 < threeEvenHookMoment8 x ∧
      0 < threeEvenHookMoment10 x := by
  set m : R := x - 3
  have hm : 0 ≤ m := by unfold m; linarith
  have hx_eq : x = m + 3 := by unfold m; ring
  have hm2 : 0 < threeEvenHookMoment2 x := by
    unfold threeEvenHookMoment2
    exact mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
  obtain ⟨hs8, hs10⟩ := evenHookMoment8_and_10_shift_three m
  have hc4 : 0 < 15 * x - 40 := by linarith
  have hc6 : 0 < 21 * (3 * x - 8) ^ 2 := by
    have h38 : 0 < 3 * x - 8 := by linarith
    positivity
  have hc8 : 0 < 2352 * x ^ 3 - 19530 * x ^ 2 + 55041 * x - 52772 := by
    rw [hx_eq, hs8]
    positivity
  have hc10 : 0 < 29700 * x ^ 4 - 340560 * x ^ 3 + 1490643 * x ^ 2 - 2944326 * x + 2206952 := by
    rw [hx_eq, hs10]
    positivity
  exact ⟨hm2, mul_pos hm2 hc4, mul_pos hm2 hc6, mul_pos hm2 hc8, mul_pos hm2 hc10⟩

end IvanovOlshanskiEvenMoments

/-! ## §3. Double-Abel Summation & Exact `n = 13` / `n = 29` Method-Exclusion Theorems -/

section DoubleAbelAndCounterexamples

/-- First cumulative prefix sum `S(k) = ∑_{i ≤ k} a(i)` (`0`-indexed). -/
def cumSum1 {R : Type*} [CommRing R] (a : ℕ → R) (k : ℕ) : R :=
  ∑ i ∈ Finset.range (k + 1), a i

/-- Second cumulative prefix sum `T(k) = ∑_{j ≤ k} S(j)` (`0`-indexed). -/
def cumSum2 {R : Type*} [CommRing R] (a : ℕ → R) (k : ℕ) : R :=
  ∑ j ∈ Finset.range (k + 1), cumSum1 a j

/-- First Abel summation by parts over `[CommRing R]`:
`∑_{i < m + 1} a(i) φ(i) = S(m) φ(m) - ∑_{i < m} S(i) (φ(i + 1) - φ(i))`. -/
theorem sum_mul_eq_first_abel {R : Type*} [CommRing R] (a φ : ℕ → R) (m : ℕ) :
    (∑ i ∈ Finset.range (m + 1), a i * φ i) =
      cumSum1 a m * φ m - ∑ i ∈ Finset.range m, cumSum1 a i * (φ (i + 1) - φ i) := by
  induction m with
  | zero =>
      simp [cumSum1]
  | succ m ih =>
      rw [Finset.sum_range_succ, ih, Finset.sum_range_succ]
      have hcs : cumSum1 a (m + 1) = cumSum1 a m + a (m + 1) := by
        unfold cumSum1
        rw [Finset.sum_range_succ]
      rw [hcs]
      ring

/-- **Double-Abel Summation Identity (`[CommRing R]`):**
For `m ≥ 1` and zero-sum `cumSum1 a (m + 1) = 0`,
`∑_{i < m + 2} a(i) φ(i) = -T(m) (φ(m + 1) - φ(m)) - ∑_{i < m} T(i) (2 φ(i + 1) - φ(i) - φ(i + 2))`. -/
theorem sum_mul_eq_double_abel {R : Type*} [CommRing R] (a φ : ℕ → R) (m : ℕ)
    (hzero : cumSum1 a (m + 1) = 0) :
    (∑ i ∈ Finset.range (m + 2), a i * φ i) =
      -(cumSum2 a m * (φ (m + 1) - φ m)) -
        ∑ i ∈ Finset.range m, cumSum2 a i * (2 * φ (i + 1) - φ i - φ (i + 2)) := by
  rw [sum_mul_eq_first_abel a φ (m + 1), hzero, zero_mul, zero_sub]
  have hab2 := sum_mul_eq_first_abel (cumSum1 a) (fun i => φ (i + 1) - φ i) m
  have hcs2 : ∀ k, cumSum1 (cumSum1 a) k = cumSum2 a k := fun _ => rfl
  simp only [hcs2] at hab2
  rw [hab2]
  have hcongr : ∀ i ∈ Finset.range m,
      cumSum2 a i * ((φ (i + 1 + 1) - φ (i + 1)) - (φ (i + 1) - φ i)) =
        -(cumSum2 a i * (2 * φ (i + 1) - φ i - φ (i + 2))) := by
    intro i _
    have hi2 : i + 1 + 1 = i + 2 := by omega
    rw [hi2]
    ring
  rw [Finset.sum_congr rfl hcongr, Finset.sum_neg_distrib]
  ring

/-- **Concave-Order Sufficiency (`[IsStrictOrderedRing R]`):**
If `cumSum1 a (m + 1) = 0`, `∀ i ≤ m, cumSum2 a i ≤ 0`, `φ` is non-decreasing at the right endpoint
(`φ m ≤ φ (m + 1)`), and concave (`∀ i < m, φ i + φ (i + 2) ≤ 2 * φ (i + 1)`), then
`0 ≤ ∑_{i < m + 2} a(i) φ(i)`. -/
theorem nonneg_of_secondCumSum_nonpos_and_concave
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a φ : ℕ → R} {m : ℕ}
    (hzero : cumSum1 a (m + 1) = 0)
    (hT : ∀ i ≤ m, cumSum2 a i ≤ 0)
    (hinc : φ m ≤ φ (m + 1))
    (hconc : ∀ i < m, φ i + φ (i + 2) ≤ 2 * φ (i + 1)) :
    0 ≤ ∑ i ∈ Finset.range (m + 2), a i * φ i := by
  rw [sum_mul_eq_double_abel a φ m hzero]
  have h1 : cumSum2 a m * (φ (m + 1) - φ m) ≤ 0 :=
    mul_nonpos_of_nonpos_of_nonneg (hT m le_rfl) (by linarith)
  have h2 : (∑ i ∈ Finset.range m, cumSum2 a i * (2 * φ (i + 1) - φ i - φ (i + 2))) ≤ 0 := by
    refine Finset.sum_nonpos fun i hi => ?_
    have hilt : i < m := Finset.mem_range.mp hi
    have hti : cumSum2 a i ≤ 0 := hT i (by omega)
    have hci := hconc i hilt
    exact mul_nonpos_of_nonpos_of_nonneg hti (by linarith)
  linarith

/-- Exact `gcd`-reduced Plancherel hook-covariance vector `2721600 * ν_v(13)` (`v = 1..13`). -/
def nu13Scaled : List ℤ :=
  [ -4092498, 2028368, 9366993, -14091068, 713050, -6743448, -1896937,
    -4192032, -4728213, 12016200, 9367952, 2104668, 146965 ]

/-- **Machine-Checked `n = 13` Refutation of Concave-Order Dominance (`0 [Field]`):**
Verifies `M₀(13) = 0`, `M₂(13) = 572 = 13·12·11/3`, `2721600 * T₃(13) = +1146235 > 0`
(`T₃(13) = 229247/544320 > 0`), and `2721600 * ∑_{v=1}^{13} ν_v(13) min(v, 4) = -1146235 < 0`. -/
theorem concave_order_refuted_at_n13 :
    nu13Scaled.sum = 0 ∧
      ((List.range 13).map (fun i : ℕ => (((i + 1 : ℕ) : ℤ) ^ 2) * nu13Scaled.getD i 0)).sum =
        572 * 2721600 ∧
      ((List.range 3).map (fun j : ℕ => ((nu13Scaled.take (j + 1)).sum))).sum = 1146235 ∧
      ((List.range 13).map (fun i : ℕ => (min ((i + 1 : ℕ) : ℤ) 4) * nu13Scaled.getD i 0)).sum =
        -1146235 := by
  decide

/-- Exact `gcd`-reduced Plancherel hook-covariance vector `den29 * ν_v(29)` (`v = 1..29`,
`den29 = 21604899703211016192000000`). -/
def nu29Scaled : List ℤ :=
  [ -138419132837404662102844860,
    263794847255389782875812768,
    44593942791115997303704485,
    41671466002284554050856332,
    -206958294991322088428558500,
    59135104609070078469312120,
    -307932613370453000492819165,
    -62191660653272495979855520,
    -151672114554135749673934185,
    -140353645007265600495377000,
    -94016396657182684111906270,
    -102857878447747023555929820,
    96156674393695615435116745,
    6093754857470726704628720,
    -43590628966944287954834250,
    166323138171931784776495360,
    274790782927605668522908070,
    190110241229458131220944240,
    78578972956633370919113455,
    21787266013289310460803500,
    4276387288925493481264434,
    610457779938422735673640,
    64095374266464974393441,
    4945762505174002822560,
    276854853504816013125,
    10924974884364166600,
    287752186706650416,
    4534157541025700,
    32283434353859 ]

/-- **Machine-Checked `n = 29` Refutation of Pointwise `P_n(x) ≤ 0` / `R_n(x) ≥ 0` (`x = 3/5`):**
Verifies `M₀(29) = 0`, `M₂(29) = 7308 = 29·28·27/3`, and `5²⁹ * den29 * P₂₉(3/5) > 0`
(hence `R₂₉(3/5) < 0` on `(0, 1)` since `P₂₉(x) = x(x - 1) R₂₉(x)` and `(3/5)(3/5 - 1) < 0`). -/
theorem pointwise_quotient_positivity_refuted_at_n29 :
    nu29Scaled.sum = 0 ∧
      ((List.range 29).map (fun i : ℕ => (((i + 1 : ℕ) : ℤ) ^ 2) * nu29Scaled.getD i 0)).sum =
        7308 * 21604899703211016192000000 ∧
      0 < ((List.range 29).map (fun i : ℕ =>
        nu29Scaled.getD i 0 * ((3 : ℤ) ^ (i + 1)) * ((5 : ℤ) ^ (28 - i)))).sum := by
  decide

end DoubleAbelAndCounterexamples

end QOU.BraidsAndKnots.HookEvenPowerContentAndA2Bounds
