import HeckeTemperleyLieb.YoungDiagramThreeRowCorner
import HeckeTemperleyLieb.YoungDiagramAddCell
import HeckeTemperleyLieb.OcneanuWeightMarkov3
import HeckeTemperleyLieb.OcneanuWeightTwoRowPositive
import BraidKnotOctonion.MarkovNormalisation
import QOU.Core.HeckeWedderburnData
import HeckeTemperleyLieb.OcneanuWeightBranching
import HeckeTemperleyLieb.TemperleyLiebTower
import Mathlib.Algebra.Ring.GeomSum

/-!
# The propagation's abstract `y` is the framework's Wedderburn weight (bean `qou-7gei`, item 6)

`QOU.Mathlib.threeRow_vanishing_of_pinning` proves that a single zero at three cells propagates to
every level, for **any** weight family `y` that is nonnegative and dominated along covers. Its
docstring names the open step: identify that `y` with the framework's own weights, the Wedderburn
weights `y_λ` of the Markov trace, `tr_M = Σ_λ y_λ χ_λ`.

The stage-T2 Hecke layer supplies those weights. `QOU.Core.HeckeWedderburnData` computes the
Wedderburn data of `H_{n+1}(q)` from the seminormal form and records the Gram diagonal
`tr_M(E_T E_T) = w_λ(q, z_D)`, the Ocneanu weight at the convention-D Markov parameter
`z_D = q³/(q² + 1)` (`ocneanuQ_eq`). This file feeds exactly those weights into the propagation.

## What each hypothesis of the propagation becomes

* **The base (`hpin`) is derived, not assumed.** The weights of `(3)`, `(2,1)`, `(1³)` satisfy the
  three moment equations of the Markov trace on `H_3(q)` (`markovWeights_one`, `markovWeights_σ0`,
  `markovWeights_markov_σ0σ1`, through `ocneanuWeight_rowLens_*`). Feeding them to
  `TemperleyLiebTower.conventionD_kills_antisymmetriser` gives `y₍₁³₎ = 0` at `z_D`
  (`pin_three`). The cell-factor shortcut `ocneanuWeight_conventionD_eq_zero_of_three_rows` is
  **not** used anywhere in this file.
* **Domination (`hdom`) is derived from branching.** Erasing a corner `c` of `λ` gives `μ`
  exactly when `λ = μ ∪ {c}` (`addCell_eraseCorner`), and the Markov branching rule
  `Σ_{s addable to μ} y_{μ ∪ s} = y_μ` (`ocneanuWeight_addable_sum`) then bounds each cover by its
  parent once the summands are nonnegative (`dom`).
* **Nonnegativity (`hnn`) is half derived, half a named hypothesis.** On shapes with at most two
  rows the weight is strictly positive (`ocneanuWeight_conventionD_pos_of_two_rows`). On shapes with
  three or more rows nonnegativity is the hypothesis `hpos3` of the main theorem, "the Markov trace
  is nonnegative on every block": it is what makes the induction step close.

## Why `hpos3` stays a hypothesis

At `z_D` the numerator factor of a cell `(i, j)` is `(q^{2j+4} − q^{2i}) / (q² + 1)`. For `q > 1`
it is negative at `(3, 0)` and zero at `(2, 0)`, so no sign argument cell by cell gives
`y_λ ≥ 0` on a three-row shape without seeing the zero factor at `(2, 0)`, which is the conclusion.
The independent source would be positivity of the trace (`tr(x x*) ≥ 0`), which the corpus does not
yet prove for the Markov trace at `z_D`. Bean `qou-7gei` item 4 recorded `hnn` as discharged by
`TemperleyLiebTower.yw_nonneg`; that lemma is about the two-row closed form only, so on three-row
shapes the input was never discharged. This file makes that remaining input explicit.

**The literature does not give an independent route either.** Wenzl's positivity theorem
[wenzl1988, Thm 3.6(a)(β), p. 379] treats exactly this point (`η = a_{-k}(q)`, here `k = 2`). His
proof that the weights of diagrams with more than `|k|` rows are nonnegative is that each of them
contains the box `(k+1, 1)`, whose factor in the product (3.6) is zero; so positivity on those shapes
is proved there by the vanishing itself. The Jones–Wenzl / Temperley–Lieb positivity (index
`[2]_q² ≥ 4`) is positivity of the trace on the TL quotient, and applying it on `H_n(q)` needs the
trace to factor through that quotient, which is again the vanishing. A product taken row by row
contains the same zero factor. So `hpos3` is provable, but every known proof of it proves the
conclusion first; it is kept as a hypothesis so that the theorem below records the moment-equation
route on its own.

So the theorem below is a genuine implication about the framework's own weights: **if the weights
are nonnegative, the convention-D zero at `(1³)`, derived from the `n = 3` moment equations,
propagates to every three-row shape at every level.** The direct general-`n` cell-factor proof of
the same vanishing (`ocneanuWeight_conventionD_eq_zero_of_three_rows`) remains the unconditional
route; this is the second, Wenzl-style route, now stated on the framework's weights.

## Base ring (§7c)

Archimedean: the `n = 3` moment equations are proved over `ℝ` in `HeckeMarkov3`, and the sign
statements need an ordering. The T2 Gram data over `ℚ` is reached by the cast `ℚ → ℝ`
(`ocneanuQ_cast`).

Refs: [wenzl1988], [jones1987], [ocneanu1985].
-/

set_option autoImplicit false

namespace QOU.Core.WenzlWeightsAreYLambda

open QOU.Mathlib QOU.SchurWeyl YoungDiagram

/-- The convention-D Markov parameter `z_D = q³/(q² + 1)`. -/
noncomputable abbrev zD (q : ℝ) : ℝ := q ^ 3 / (q ^ 2 + 1)

/-- **The framework's weights as a level-indexed family**: the Wedderburn weight `y_λ` of the
Markov trace at `z_D`, i.e. the Gram diagonal of the stage-T2 Wedderburn data. -/
noncomputable def yFw (q : ℝ) (n : ℕ) (μ : {μ : YoungDiagram // μ.cells.card = n}) : ℝ :=
  ocneanuWeight q (zD q) μ.val

theorem genericity {q : ℝ} (hq : 0 < q) (hq1 : q ≠ 1) :
    ∀ i : ℕ, 0 < i → (q ^ 2 : ℝ) ^ i ≠ 1 := by
  intro i hi h
  have h2 : q ^ 2 = 1 := (pow_eq_one_iff_of_nonneg (by positivity) (by omega)).mp h
  exact hq1 ((pow_eq_one_iff_of_nonneg hq.le two_ne_zero).mp h2)

/-! ## The base: `y₍₁³₎ = 0` from the `n = 3` moment equations -/

/-- **The pinning, derived.** The three `n = 3` weights of the framework satisfy the normalisation
and the two Markov moment equations; at `z_D` these force the `(1³)` weight to vanish
(`conventionD_kills_antisymmetriser`). No cell-factor argument is used. -/
theorem pin_three (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) :
    ocneanuWeight q (zD q) (ofRowLens [1, 1, 1] (by decide)) = 0 := by
  have hq0 : q ≠ 0 := hq.ne'
  have hq2 : q ^ 2 ≠ 1 := fun h => hq1 ((pow_eq_one_iff_of_nonneg hq.le two_ne_zero).mp h)
  have hq21 : q ^ 2 + 1 ≠ 0 := by positivity
  have hqi : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hu2 : IsUnit (q ^ 2 + 1) := Ne.isUnit hq21
  have hu3 : IsUnit (q ^ 4 + q ^ 2 + 1) := Ne.isUnit (by positivity)
  set z := zD q with hzdef
  have e1 := markovWeights_one q q⁻¹ hqi hu2 hu3 z
  rw [markovTrace3_one] at e1
  have e2 := markovWeights_σ0 q q⁻¹ hqi hu2 hu3 z
  rw [markovTrace3_σ0] at e2
  have e3 := markovWeights_markov_σ0σ1 q q⁻¹ hqi hu2 hu3 z
  rw [markovTrace3_σ0σ1, markovTrace3_σ0] at e3
  have hz : z * (q ^ 2 + 1) = q ^ 3 := by
    rw [hzdef, zD, div_mul_cancel₀ _ hq21]
  have key := QOU.QBeta.TemperleyLiebTower.conventionD_kills_antisymmetriser q z
    (markovWeight0 q z) (markovWeight2 q z) (markovWeight1 q z) hq0 hz
    (by linear_combination e1)
    (by linear_combination e2)
    (by linear_combination e3 + z * e2)
  rw [ocneanuWeight_rowLens_oneCubed q z (Ne.isUnit (sub_ne_zero.mpr hq2))]
  exact key

/-- The pinned shape `(1³)` at size `3`. -/
def m₀ : {μ : YoungDiagram // μ.cells.card = 3} :=
  ⟨ofRowLens [1, 1, 1] (by decide), by decide⟩

theorem m₀_rows : 3 ≤ m₀.val.colLen 0 := (threeRows_iff _).mpr (by decide)

/-! ## Domination from the branching rule -/

/-- **A cover is bounded by its parent.** If every weight is nonnegative, then erasing a corner of
`λ` to get `μ` gives `y_λ ≤ y_μ`: `λ = μ ∪ {c}` is one summand of the branching sum
`Σ_{s addable to μ} y_{μ ∪ s} = y_μ`. -/
theorem dom (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1)
    (hnn : ∀ μ : YoungDiagram, 0 ≤ ocneanuWeight q (zD q) μ)
    (l : YoungDiagram) (c : ℕ × ℕ) (hc : IsCornerCell l c) :
    ocneanuWeight q (zD q) l ≤ ocneanuWeight q (zD q) (eraseCorner l c hc) := by
  have hs := isAddableCell_eraseCorner c hc
  have hl : addCell (eraseCorner l c hc) c hs = l := addCell_eraseCorner c hc hs
  have hsum := ocneanuWeight_addable_sum q hq.ne' (by positivity) (genericity hq hq1)
    (eraseCorner l c hc)
  conv_lhs => rw [← hl]
  rw [← hsum]
  exact Finset.single_le_sum
    (f := fun s : {s : ℕ × ℕ // IsAddableCell (eraseCorner l c hc) s} =>
      ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (addCell (eraseCorner l c hc) s.1 s.2))
    (fun s _ => hnn _) (Finset.mem_univ ⟨c, hs⟩)

/-! ## Nonnegativity -/

/-- **Nonnegativity from positivity on two rows plus the named hypothesis on three.** -/
theorem nonneg (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1)
    (hpos3 : ∀ μ : YoungDiagram, 3 ≤ μ.colLen 0 → 0 ≤ ocneanuWeight q (zD q) μ)
    (μ : YoungDiagram) : 0 ≤ ocneanuWeight q (zD q) μ := by
  by_cases h2 : μ.rowLen 2 = 0
  · have hpos := ocneanuWeight_conventionD_pos_of_two_rows q hq hq1 μ h2
      (by positivity : (q ^ 2 + 1 : ℝ) ≠ 0).isUnit
      (fun c hc => (sub_ne_zero.mpr (by
        rcases lt_or_gt_of_ne hq1 with hlt1 | hgt1
        · exact ne_of_lt (pow_lt_one₀ hq.le hlt1 (by have := hookLength_pos hc; omega))
        · exact ne_of_gt (one_lt_pow₀ hgt1 (by have := hookLength_pos hc; omega)))).isUnit)
    simpa only [zD, Ring.inverse_eq_inv', ← div_eq_mul_inv] using hpos.le
  · refine hpos3 μ ?_
    have : 0 < μ.rowLen 2 := Nat.pos_of_ne_zero h2
    have := (rowLen_pos_iff μ 2).mp this
    omega

/-! ## The composed theorem -/

/-- **Wenzl's three-row vanishing for the framework's own weights, by propagation.**

Let `y_λ = w_λ(q, z_D)` be the Wedderburn weights of the Markov trace at convention D, `q > 0`,
`q ≠ 1`. If these weights are nonnegative on the shapes with three or more rows (`hpos3`, positivity
of the trace on those blocks), then they vanish on every such shape of every size `3 + k`.

The zero at three cells is not assumed: `pin_three` derives it from the `n = 3` moment equations.
Domination comes from the branching rule, and the two-row positivity is proved. So the only input
not derived here is `hpos3`. -/
theorem framework_threeRow_vanishing (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1)
    (hpos3 : ∀ μ : YoungDiagram, 3 ≤ μ.colLen 0 → 0 ≤ ocneanuWeight q (zD q) μ) :
    ∀ k : ℕ, ∀ l : {μ : YoungDiagram // μ.cells.card = 3 + k},
      3 ≤ l.val.colLen 0 → yFw q (3 + k) l = 0 :=
  threeRow_vanishing_of_pinning (yFw q)
    (fun _ l => nonneg q hq hq1 hpos3 l.val)
    (fun _ m l ⟨c, hc, h⟩ => by
      show ocneanuWeight q (zD q) l.val ≤ ocneanuWeight q (zD q) m.val
      rw [← h]
      exact dom q hq hq1 (nonneg q hq hq1 hpos3) l.val c hc)
    m₀ m₀_rows (pin_three q hq hq1)

/-! ## The stage-T2 Gram data -/

/-- The T2 Gram weight over `ℚ` (`HeckeWedderburnData.ocneanuQ` at `z_D`), cast to `ℝ`, is the
framework weight `yFw`. -/
theorem ocneanuQ_cast (q : ℚ) (μ : YoungDiagram) :
    ((QOU.Core.HeckeWedderburnData.ocneanuQ q (QOU.Core.HeckeWedderburnData.zD q) μ : ℚ) : ℝ)
      = ocneanuWeight (q : ℝ) (zD (q : ℝ)) μ := by
  rw [ocneanuWeight_eq_div]
  simp only [QOU.Core.HeckeWedderburnData.ocneanuQ, QOU.Core.HeckeWedderburnData.zD, zD]
  push_cast
  rfl

/-- **The T2 Gram diagonal vanishes on every three-row block, by propagation**: for rational
`q > 0`, `q ≠ 1`, nonnegativity of the T2 Gram weights on three-row shapes forces them to be zero
at every size. -/
theorem gram_threeRow_vanishing (q : ℚ) (hq : 0 < q) (hq1 : q ≠ 1)
    (hpos3 : ∀ μ : YoungDiagram, 3 ≤ μ.colLen 0 →
      0 ≤ QOU.Core.HeckeWedderburnData.ocneanuQ q (QOU.Core.HeckeWedderburnData.zD q) μ) :
    ∀ k : ℕ, ∀ l : {μ : YoungDiagram // μ.cells.card = 3 + k}, 3 ≤ l.val.colLen 0 →
      QOU.Core.HeckeWedderburnData.ocneanuQ q (QOU.Core.HeckeWedderburnData.zD q) l.val = 0 := by
  have hqR : (0 : ℝ) < q := by exact_mod_cast hq
  have hq1R : (q : ℝ) ≠ 1 := by exact_mod_cast hq1
  intro k l hl
  have h := framework_threeRow_vanishing (q : ℝ) hqR hq1R
    (fun μ hμ => by rw [← ocneanuQ_cast]; exact_mod_cast hpos3 μ hμ) k l hl
  have h' : ((QOU.Core.HeckeWedderburnData.ocneanuQ q (QOU.Core.HeckeWedderburnData.zD q)
      l.val : ℚ) : ℝ) = 0 := by
    rw [ocneanuQ_cast]; exact h
  exact_mod_cast h'

/-! ## The two-row closed form

On the shapes that survive, the framework's weight is the Temperley–Lieb closed form `yw`. The
closed form was already in the corpus (`TwoRowBratteliWeights.twoRow_weight_eq_y`); this section
connects it to `TemperleyLiebTower.yw`. With
`framework_threeRow_vanishing` (or the direct cell-factor lemma) this identifies every weight at
`z_D`: `yw` on two-row shapes, `0` on the rest. -/

/-- `[d+1]_q = (1 + q² + ⋯ + q^{2d}) / q^d`, for real `q > 0`, `q ≠ 1`. -/
theorem qint_succ_eq (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) (d : ℕ) :
    QOU.QBeta.TemperleyLiebTower.qint q (d + 1)
      = (∑ i ∈ Finset.range (d + 1), (q ^ 2) ^ i) / q ^ d := by
  have hq0 : q ≠ 0 := hq.ne'
  have hq21 : q ^ 2 - 1 ≠ 0 := by
    intro h
    have : (q - 1) * (q + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h3 | h3
    · exact hq1 (by linarith)
    · linarith
  have hgeo : (∑ i ∈ Finset.range (d + 1), (q ^ 2) ^ i) * (q ^ 2 - 1) = (q ^ 2) ^ (d + 1) - 1 :=
    geom_sum_mul _ _
  have hqr : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hqrd : q ^ d * q⁻¹ ^ d = 1 := by rw [← mul_pow, hqr, one_pow]
  have hden : q - q⁻¹ ≠ 0 := by
    intro h0
    apply hq21
    linear_combination q * h0 + hqr
  have hpd : q ^ d ≠ 0 := pow_ne_zero _ hq0
  unfold QOU.QBeta.TemperleyLiebTower.qint
  rw [div_eq_div_iff hden hpd]
  linear_combination (∑ i ∈ Finset.range (d + 1), (q ^ 2) ^ i) * q * hqr
    - q ^ (2 * d + 1) * hqr - q⁻¹ * hqrd - q⁻¹ * hgeo

/-- **The framework's two-row weight is the Temperley–Lieb closed form.** At `z_D`, the Ocneanu
weight of the two-row shape `(m, k)` is `yw q (m+k) (m−k+1) = [m−k+1]_q / [2]_q^{m+k}`, the
closed form `TemperleyLiebTower.yw` that `yw_pos`, `yw_nonneg` and `yw_branching` are stated for.
The closed form itself was already proved, as `QOU.Mass.TwoRowBratteliWeights.twoRow_weight_eq_y`
(balanced-bracket form `y`, over a ring) and `QOU.BraidsAndKnots.jonesWeightD_eq_ocneanuWeight`.
What this lemma adds is the bridge to the separately defined `TemperleyLiebTower.yw`, the
indexing half of bean `qou-7gei` item 3: the `yw` lemmas are now statements about the framework's
own weights on two-row shapes. Proof: the Wenzl bridge
(`ocneanuWeight_conventionD_eq_schurPrincipal`), the telescoped two-row principal specialisation
(`schurPrincipal_twoRow`), and a geometric sum. -/
theorem ocneanuWeight_twoRow_eq_yw (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) (m k : ℕ) (h : k ≤ m) :
    ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) (QOU.SchurWeyl.twoRow m k h)
      = QOU.QBeta.TemperleyLiebTower.yw q (m + k) (m - k + 1) := by
  have hq0 : q ≠ 0 := hq.ne'
  have hq21 : q ^ 2 + 1 ≠ 0 := by positivity
  have hgen : ∀ i : ℕ, 0 < i → (q ^ 2) ^ i ≠ 1 := by
    intro i hi hc
    rw [← pow_mul] at hc
    exact hq1 ((pow_eq_one_iff_of_nonneg hq.le (by omega)).mp hc)
  have hbr := QOU.SchurWeyl.ocneanuWeight_conventionD_eq_schurPrincipal q hq0.isUnit hq21.isUnit
    (QOU.SchurWeyl.twoRow m k h)
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at hbr
  rw [hbr, QOU.SchurWeyl.schurPrincipal_twoRow (q ^ 2)
    (fun i hi => (sub_ne_zero.mpr (hgen i hi).symm).isUnit) h,
    QOU.SchurWeyl.card_twoRow h]
  obtain ⟨d, rfl⟩ : ∃ d, m = k + d := ⟨m - k, by omega⟩
  have hd' : k + d - k = d := by omega
  rw [hd', QOU.QBeta.TemperleyLiebTower.yw, qint_succ_eq q hq hq1 d]
  have hqr : q * q⁻¹ = 1 := mul_inv_cancel₀ hq0
  have hadd : q + q⁻¹ = q⁻¹ * (q ^ 2 + 1) := by linear_combination (-q) * hqr
  have hn : q ^ (k + d + k) * q⁻¹ ^ (k + d + k) = 1 := by rw [← mul_pow, hqr, one_pow]
  have hB : (q ^ 2 + 1) ^ (k + d + k) ≠ 0 := pow_ne_zero _ hq21
  have hinv : q⁻¹ ≠ 0 := inv_ne_zero hq0
  rw [hadd, mul_pow, div_div,
    div_eq_div_iff hB (mul_ne_zero (pow_ne_zero _ hq0) (mul_ne_zero (pow_ne_zero _ hinv) hB))]
  linear_combination (∑ i ∈ Finset.range (d + 1), (q ^ 2) ^ i) * (q ^ 2 + 1) ^ (k + d + k) * hn

/-- The same identity for `yFw`, the weight family the main theorem is stated for. -/
theorem yFw_twoRow_eq_yw (q : ℝ) (hq : 0 < q) (hq1 : q ≠ 1) (m k : ℕ) (h : k ≤ m)
    (hcard : (QOU.SchurWeyl.twoRow m k h).cells.card = m + k) :
    yFw q (m + k) ⟨QOU.SchurWeyl.twoRow m k h, hcard⟩
      = QOU.QBeta.TemperleyLiebTower.yw q (m + k) (m - k + 1) :=
  ocneanuWeight_twoRow_eq_yw q hq hq1 m k h

end QOU.Core.WenzlWeightsAreYLambda
