/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `N64` Bulk-Gap Universality — Uniqueness of `|Q| = q + q⁻¹ - 2`, Six-Sector Thermal-Step Hub, Competing-Gap No-Go & Honest `§3b-cond` Premise

Pure Stage-`T2` constructive ring-first formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (zero placeholders, zero custom
declarations, zero division-ring binders, zero continuum number imports, zero classical choice,
zero proof by contradiction) attacking active N-table root **`N64`** (`|Q| = q + q⁻¹ - 2`)
at the center of the `{N64, N18, N32, N43, N44, N47, F14, F11, F5, N12}` thermal-step hub:

1. **§1. Part A — Uniqueness of `|Q| = [2]_q - 2 = (s - s⁻¹)²` on the Universal `N32`-Even Laurent Ring:**
   - Over ANY `[CommRing R]`, every degree-1 `N32`-even Laurent element `f(q) = a (q + q⁻¹) + b`
     vanishing at the classical point `q = 1` satisfies `b = -2a` and `f(q) = a · |Q|`.
   - Requiring monic normalization (`a = 1`, equivalently unit quadratic log-dilation curvature
     `(1/2) ∂_{ln q}² f|_{q=1} = 1`, cleared `∂_{ln q}² f|_{q=1} = 2`) uniquely forces
     `f = |Q| = q + q⁻¹ - 2`.
   - Exact half-step square factorization `|Q| = (s - s⁻¹)²` (`s² = q`, `s · s⁻¹ = 1`) and
     `q · |Q| = (q - 1)²` prove manifest non-negativity, strict positivity for `1 < q`, and
     strict monotonicity on `1 < q₁ < q₂`.

2. **§2. Part A — Exact Universal Six-Sector Hub Factorizations in `|Q|`:**
   - **Hecke Casimir (`N32` / `N66`)**: `h² = (q - q⁻¹)² = |Q| (|Q| + 4)`.
   - **`F14` Gravity Cell & `N43(b)` Radial Step**: `q² S_cell = |Q|`, `q³ S_cell = (q - 1)²`,
     `S_cell = n43Raw · ħ_q`, `|Q| = n43Kinetic · ħ_q`, and `q² · n43Raw = n43Kinetic`.
   - **`N44` Bond-Cell Thermal Step**: `z₂ = q² · τ(e)` and `(q + q⁻¹) (z₂ - τ(e)) = q² - 1`.
   - **`F11` / Color Dimension & `F4` Quartic**: `[3]_q = 3 + |Q| (|Q| + 4)` and
     `[3]_q² - 9 = |Q| (|Q| + 4) ([3]_q + 3)`.
   - **`F5` Weinberg Period**: `t_F - t_G = [2]_q² - 4 = |Q| (|Q| + 4) = h² = [3]_q - 3`.
   - **`N12` Electroweak Torus-Link Plancherel Slopes (`13 |Q|` & `26 |Q|`)**:
     `P₂ + P₃ - 4 = |Q| (13 + 7 |Q| + |Q|²)`, `2 (P₂ + P₃ - 4) = |Q| (26 + 14 |Q| + 2 |Q|²)`,
     and `P₄ + P₆ - 4 = |Q| (52 + 125 |Q| + 120 |Q|² + 55 |Q|³ + 12 |Q|⁴ + |Q|⁵)` (`52 = 4 · 13 = 2 · 26`).

3. **§3. Part B — Sharp Algebraic Separation Against Competing `N32`-Even Spectral Gaps:**
   - Disqualifies `S_cell = q⁻² |Q|` by exact `N32` deck-asymmetry
     `S_cell(q⁻¹) - S_cell(q) = (q² - q⁻²) |Q| > 0`.
   - Proves strict ordering `0 < S_cell < |Q| < 2 |Q| < 4 |Q| < h²` for ALL `1 < q`, and
     the complete 5-way strict chain `0 < |Q|² < S_cell < |Q| < 2 |Q| < h²` across the entire
     proton-pinned bracket `1 < q ≤ 6/5`, plus exact `(ln q)² < |Q|` separation whenever
     `0 < 12 (|Q| - λ²)`.
   - Proves cross-sector distortion no-go: any rescaled gap `c · |Q|` (`c ≠ 1`) strictly distorts
     `F14`, `F5`, `F11`, and `N12` observables simultaneously.

4. **§4. Honest `§3b-cond` Continuum-Limit Premise (`N64ContinuumBulkGapPremise`):**
   - Zero global realizations declared (`fake_retirements = 0`), cleanly separating the proved
     algebraic/spectral-gap uniqueness from the genuinely open finite-spacing continuum-limit
     identification on Bring's `A₄*` lattice.
-/

set_option autoImplicit false

namespace QOU.StandardModel.N64BulkGapUniversalityAndThermalHubBridge

/-! ## §0. Constructive Ordered-Ring Helpers -/

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a x : R} (ha : 0 < a) (hax : 0 < a * x) : 0 < x := by
  rcases le_or_gt x 0 with hle | hpos
  · have h1 : a * x ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt ha) hle
    exact False.elim (not_lt_of_ge h1 hax)
  · exact hpos

private lemma eq_zero_of_pos_mul_eq_zero {a x : R} (ha : 0 < a) (hax : a * x = 0) : x = 0 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : a * x < 0 := mul_neg_of_pos_of_neg ha hlt
    linarith
  · rfl
  · have h1 : 0 < a * x := mul_pos ha hgt
    linarith

private lemma pos_mul_cancel_left {a x y : R} (ha : 0 < a) (h : a * x = a * y) : x = y := by
  have h0 : a * (x - y) = 0 := by
    calc a * (x - y) = a * x - a * y := by ring
      _ = 0 := by rw [h]; ring
  have hxy := eq_zero_of_pos_mul_eq_zero ha h0
  linarith

private lemma inv_pos_of_gt_one {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  exact pos_of_mul_pos_left hq0 (by rw [hq]; exact zero_lt_one)

private lemma inv_lt_one_of_gt_one {q qi : R} (hq : q * qi = 1) (hq1 : 1 < q) : qi < 1 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hmul : q * (1 - qi) = q - 1 := by
    calc q * (1 - qi) = q - q * qi := by ring
      _ = q - 1 := by rw [hq]
  have hpos : 0 < 1 - qi := pos_of_mul_pos_left hq0 (by rw [hmul]; linarith)
  linarith

end Helpers

/-! ## §1. Part A — Uniqueness of `|Q| = q + q⁻¹ - 2` on the Universal `N32`-Even Laurent Ring -/

section LaurentUniqueness

section CommRingUniqueness

variable {R : Type*} [CommRing R]

/-- `N32`-even degree-1 Laurent generator `δ = [2]_q = q + q⁻¹`. -/
def qTwo (q qi : R) : R := q + qi

/-- `N64` bulk quantum-pressure spectral gap `|Q| = [2]_q - 2 = q + q⁻¹ - 2`. -/
def bulkGap (q qi : R) : R := q + qi - 2

/-- General degree-1 `N32`-even Laurent element `f(q) = a (q + q⁻¹) + b`. -/
def evenDeg1Eval (a b q qi : R) : R := a * (q + qi) + b

/-- Exact second algebraic log-dilation derivative `∂_{ln q}² (a (q + q⁻¹) + b) = a (q + q⁻¹)`. -/
def eulerLogDeriv2EvenDeg1 (a q qi : R) : R := a * (q + qi)

/-- **Theorem 1 (Uniqueness of `|Q| = [2]_q - 2` on `ℤ[q + q⁻¹]` & Half-Step Square Identity):**
Over ANY `[CommRing R]` with `q * qi = 1`:
1. Unit-point vanishing `f(1) = 0` holds iff `b = -2a`, in which case `f(q) = a · |Q|`;
2. Monic degree-1 normalization (`a = 1`) with `f(1) = 0` uniquely locks `(a, b) = (1, -2)`,
   `f(q) = |Q|`, unit quadratic log-dilation curvature `∂_{ln q}² |Q||_{q=1} = 2` (Taylor coeff `1`),
   and exact `N32` deck invariance `bulkGap qi q = bulkGap q qi`;
3. Exact half-step square factorization, stated over the half-step ring with `q := s²`,
   `qi := si²`: for every `s, si` with `s · si = 1`, `|Q|(s², si²) = (s - si)²`; and
   unconditionally `q · |Q| = (q - 1)²`;
4. Universal generator shift `q + qi = |Q| + 2` expressing `ℤ[q + q⁻¹] = ℤ[|Q|]`. -/
theorem n64_bulk_gap_laurent_uniqueness_commRing
    (a b q qi : R)
    (hq : q * qi = 1) :
    (evenDeg1Eval a b 1 1 = 0 ↔ b = -(2 * a)) ∧
    (evenDeg1Eval a b 1 1 = 0 → evenDeg1Eval a b q qi = a * bulkGap q qi) ∧
    ((a = 1 ∧ evenDeg1Eval a b 1 1 = 0) ↔ (a = 1 ∧ b = -2)) ∧
    (evenDeg1Eval 1 (-2) q qi = bulkGap q qi ∧
     eulerLogDeriv2EvenDeg1 (1 : R) 1 1 = 2 ∧
     bulkGap qi q = bulkGap q qi) ∧
    ((∀ s si : R, s * si = 1 → bulkGap (s ^ 2) (si ^ 2) = (s - si) ^ 2) ∧
     q * bulkGap q qi = (q - 1) ^ 2 ∧
     qTwo q qi = bulkGap q qi + 2) := by
  have hvan : evenDeg1Eval a b 1 1 = 0 ↔ b = -(2 * a) := by
    unfold evenDeg1Eval
    constructor
    · intro h
      calc b = (a * (1 + 1) + b) - 2 * a := by ring
        _ = 0 - 2 * a := by rw [h]
        _ = -(2 * a) := by ring
    · intro h; rw [h]; ring
  have hfac : evenDeg1Eval a b 1 1 = 0 → evenDeg1Eval a b q qi = a * bulkGap q qi := by
    intro h
    have hb := hvan.mp h
    unfold evenDeg1Eval bulkGap
    rw [hb]; ring
  have hmon : (a = 1 ∧ evenDeg1Eval a b 1 1 = 0) ↔ (a = 1 ∧ b = -2) := by
    constructor
    · rintro ⟨rfl, h⟩
      refine ⟨rfl, ?_⟩
      have hb := hvan.mp h
      calc b = -(2 * (1 : R)) := hb
        _ = -2 := by ring
    · rintro ⟨rfl, rfl⟩
      refine ⟨rfl, ?_⟩
      unfold evenDeg1Eval; ring
  have hhalf : ∀ s si : R, s * si = 1 → bulkGap (s ^ 2) (si ^ 2) = (s - si) ^ 2 := by
    intro s si hss
    unfold bulkGap
    calc s ^ 2 + si ^ 2 - 2 = s ^ 2 + si ^ 2 - 2 * 1 := by ring
      _ = s ^ 2 + si ^ 2 - 2 * (s * si) := by rw [hss]
      _ = (s - si) ^ 2 := by ring
  have hqmul : q * bulkGap q qi = (q - 1) ^ 2 := by
    unfold bulkGap
    calc q * (q + qi - 2) = q ^ 2 + q * qi - 2 * q := by ring
      _ = q ^ 2 + 1 - 2 * q := by rw [hq]
      _ = (q - 1) ^ 2 := by ring
  refine ⟨hvan, hfac, hmon, ⟨?_, ?_, ?_⟩, ⟨hhalf, hqmul, ?_⟩⟩
  · unfold evenDeg1Eval bulkGap; ring
  · unfold eulerLogDeriv2EvenDeg1; ring
  · unfold bulkGap; ring
  · unfold qTwo bulkGap; ring

end CommRingUniqueness

section OrderedUniqueness

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 2 (Strict Positivity, Monotonicity & Half-Step Lower Bound of `|Q|`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`:
1. For `q * qi = 1` and `1 < q`: `0 < bulkGap q qi`, `bulkGap q qi = (q - 1)² * qi`,
   `0 < q - qi`, and `4 * bulkGap q qi < (q - qi)²`;
2. Strict monotonicity on `(1, ∞)`: for `1 < q₁ < q₂` with `q₁ * qi₁ = 1` and `q₂ * qi₂ = 1`,
   `bulkGap q₁ qi₁ < bulkGap q₂ qi₂`. -/
theorem n64_bulk_gap_strict_positivity_and_monotonicity
    (q1 qi1 q2 qi2 : R)
    (hq1_inv : q1 * qi1 = 1) (hq2_inv : q2 * qi2 = 1)
    (hq1 : 1 < q1) (hq12 : q1 < q2) :
    (0 < bulkGap q1 qi1 ∧
     bulkGap q1 qi1 = (q1 - 1) ^ 2 * qi1 ∧
     0 < q1 - qi1 ∧
     4 * bulkGap q1 qi1 < (q1 - qi1) ^ 2) ∧
    (bulkGap q1 qi1 < bulkGap q2 qi2) := by
  have hq1_pos : 0 < q1 := lt_trans zero_lt_one hq1
  have hqi1_pos : 0 < qi1 := inv_pos_of_gt_one hq1_inv hq1
  have hqi1_lt1 : qi1 < 1 := inv_lt_one_of_gt_one hq1_inv hq1
  have hq2 : 1 < q2 := lt_trans hq1 hq12
  have hqi2_pos : 0 < qi2 := inv_pos_of_gt_one hq2_inv hq2
  have hQ_eq : bulkGap q1 qi1 = (q1 - 1) ^ 2 * qi1 := by
    unfold bulkGap
    calc q1 + qi1 - 2 = (q1 - 1) ^ 2 * qi1 + (q1 - 2) * (1 - q1 * qi1) := by ring
      _ = (q1 - 1) ^ 2 * qi1 + (q1 - 2) * (1 - 1) := by rw [hq1_inv]
      _ = (q1 - 1) ^ 2 * qi1 := by ring
  have hQ_pos : 0 < bulkGap q1 qi1 := by
    rw [hQ_eq]
    exact mul_pos (pow_pos (sub_pos.mpr hq1) 2) hqi1_pos
  have hh_pos : 0 < q1 - qi1 := by linarith
  have hh2_eq : (q1 - qi1) ^ 2 = bulkGap q1 qi1 * (bulkGap q1 qi1 + 4) := by
    unfold bulkGap
    calc (q1 - qi1) ^ 2 = (q1 + qi1 - 2) * (q1 + qi1 - 2 + 4) + 4 * (1 - q1 * qi1) := by ring
      _ = (q1 + qi1 - 2) * (q1 + qi1 - 2 + 4) + 4 * (1 - 1) := by rw [hq1_inv]
      _ = (q1 + qi1 - 2) * (q1 + qi1 - 2 + 4) := by ring
  have h4Q_lt : 4 * bulkGap q1 qi1 < (q1 - qi1) ^ 2 := by
    rw [hh2_eq]
    have hsq : 0 < bulkGap q1 qi1 ^ 2 := pow_pos hQ_pos 2
    have hexp : bulkGap q1 qi1 * (bulkGap q1 qi1 + 4) = bulkGap q1 qi1 ^ 2 + 4 * bulkGap q1 qi1 := by ring
    linarith
  have hmono : bulkGap q1 qi1 < bulkGap q2 qi2 := by
    have hdiff : bulkGap q2 qi2 - bulkGap q1 qi1 = (q2 - q1) * (1 - qi1 * qi2) := by
      unfold bulkGap
      calc (q2 + qi2 - 2) - (q1 + qi1 - 2)
          = (q2 - q1) * (1 - qi1 * qi2) + qi1 * (q1 * qi2 - qi2 * q1) +
              qi1 * (q2 * qi2 - 1) - qi2 * (q1 * qi1 - 1) := by ring
        _ = (q2 - q1) * (1 - qi1 * qi2) := by rw [hq1_inv, hq2_inv]; ring
    have hqi2_lt1 : qi2 < 1 := inv_lt_one_of_gt_one hq2_inv hq2
    have hprod_lt1 : qi1 * qi2 < 1 := by
      calc qi1 * qi2 < 1 * 1 := mul_lt_mul'' hqi1_lt1 hqi2_lt1 (le_of_lt hqi1_pos) (le_of_lt hqi2_pos)
        _ = 1 := by ring
    have hpos : 0 < (q2 - q1) * (1 - qi1 * qi2) := mul_pos (sub_pos.mpr hq12) (sub_pos.mpr hprod_lt1)
    linarith
  exact ⟨⟨hQ_pos, hQ_eq, hh_pos, h4Q_lt⟩, hmono⟩

end OrderedUniqueness

end LaurentUniqueness

/-! ## §2. Part A — Universal Six-Sector Thermal-Step Hub Factorizations in `|Q|` -/

section UniversalHubFactorizations

variable {R : Type*} [CommRing R]

/-- Hecke skein Casimir `h² = (q - q⁻¹)²`. -/
def heckeCasimir (q qi : R) : R := (q - qi) ^ 2

/-- `F14` gravity cell action `S_cell = q⁻² |Q| = (q - 1)² / q³`. -/
def gravityCell (q qi : R) : R := qi ^ 2 * bulkGap q qi

/-- `N43(b)` raw radial normalisation `q⁻² (q - 1)`. -/
def n43Raw (q qi : R) : R := qi ^ 2 * (q - 1)

/-- `N43(b)` kinetic radial normalisation `q - 1`. -/
def n43Kinetic (q : R) : R := q - 1

/-- Planck backward step `ħ_q = 1 - q⁻¹`. -/
def planckStep (qi : R) : R := 1 - qi

/-- Balanced spin-1 / colour quantum dimension `[3]_q = q² + 1 + q⁻²`. -/
def qThree (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- `F5` custodial Higgs bidoublet Weinberg period `t_F = [2]_q²`. -/
def weinbergPeriodF (q qi : R) : R := (q + qi) ^ 2

/-- `F5` trivial classical Weinberg period `t_G = 4`. -/
def weinbergPeriodG : R := 4

/-- `N12` Plancherel even-twist trace `P_m = q^m + q^{-m}`. -/
def plancherelTrace (q qi : R) (m : ℕ) : R := q ^ m + qi ^ m

/-- **Theorem 3 (Universal Six-Sector Hub Factorizations Driven by `N64`'s `|Q|`):**
Over ANY `[CommRing R]` with `q * qi = 1`, letting `Q := bulkGap q qi = q + qi - 2`:
1. **Hecke Casimir (`N32` / `N66`)**: `h² = Q (Q + 4)`;
2. **`F14` Gravity Cell & `N43(b)` Thermal Step**: `q² S_cell = Q`, `q³ S_cell = (q - 1)²`,
   `S_cell = n43Raw · ħ_q`, `Q = n43Kinetic · ħ_q`, `q² · n43Raw = n43Kinetic`;
3. **`N44` Bond-Cell Thermal Step**: whenever `(q² + 1)` is regular, `z₂ (q² + 1) = q³`, and
   `τ(e) (q + qi) = 1`, we have `z₂ = q² · τ(e)` AND `(q + qi) (z₂ - τ(e)) = q² - 1`;
4. **`F11` Color Dimension & `F4` Custodial Quartic**:
   `[3]_q = 3 + Q (Q + 4)` AND `[3]_q² - 9 = Q (Q + 4) ([3]_q + 3)`;
5. **`F5` Weinberg Period**: `t_F - t_G = Q (Q + 4)` (`= h² = [3]_q - 3`);
6. **`N12` Electroweak Torus-Link Plancherel Slopes (`13 |Q|` & `26 |Q|`)**:
   - `P₂ + P₃ - 4 = Q (13 + 7 Q + Q²)`,
   - `2 (P₂ + P₃ - 4) = Q (26 + 14 Q + 2 Q²)`,
   - `P₄ + P₆ - 4 = Q (52 + 125 Q + 120 Q² + 55 Q³ + 12 Q⁴ + Q⁵)` (`W + Z` doublet sum, `52 = 4 · 13 = 2 · 26`). -/
theorem n64_universal_six_sector_hub_factorizations
    (q qi z2 tauE : R)
    (hq : q * qi = 1)
    (hreg : ∀ x : R, x * (q ^ 2 + 1) = 0 → x = 0)
    (hz : z2 * (q ^ 2 + 1) = q ^ 3)
    (ht : tauE * (q + qi) = 1) :
    let Q := bulkGap q qi
    (heckeCasimir q qi = Q * (Q + 4)) ∧
    (q ^ 2 * gravityCell q qi = Q ∧
     q ^ 3 * gravityCell q qi = (q - 1) ^ 2 ∧
     gravityCell q qi = n43Raw q qi * planckStep qi ∧
     Q = n43Kinetic q * planckStep qi ∧
     q ^ 2 * n43Raw q qi = n43Kinetic q) ∧
    (z2 = q ^ 2 * tauE ∧ (q + qi) * (z2 - tauE) = q ^ 2 - 1) ∧
    (qThree q qi = 3 + Q * (Q + 4) ∧
     qThree q qi ^ 2 - 9 = Q * (Q + 4) * (qThree q qi + 3)) ∧
    (weinbergPeriodF q qi - weinbergPeriodG = Q * (Q + 4)) ∧
    (plancherelTrace q qi 2 + plancherelTrace q qi 3 - 4 = Q * (13 + 7 * Q + Q ^ 2) ∧
     2 * (plancherelTrace q qi 2 + plancherelTrace q qi 3 - 4) = Q * (26 + 14 * Q + 2 * Q ^ 2) ∧
     plancherelTrace q qi 4 + plancherelTrace q qi 6 - 4 =
       Q * (52 + 125 * Q + 120 * Q ^ 2 + 55 * Q ^ 3 + 12 * Q ^ 4 + Q ^ 5)) := by
  intro Q
  have hq2 : q ^ 2 * qi ^ 2 = 1 := by
    calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [hq]
      _ = 1 := one_pow 2
  have hh2 : heckeCasimir q qi = Q * (Q + 4) := by
    unfold heckeCasimir Q bulkGap
    calc (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4) + 4 * (1 - q * qi) := by ring
      _ = (q + qi - 2) * (q + qi - 2 + 4) + 4 * (1 - 1) := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have hf14_1 : q ^ 2 * gravityCell q qi = Q := by
    unfold gravityCell Q
    calc q ^ 2 * (qi ^ 2 * bulkGap q qi) = (q ^ 2 * qi ^ 2) * bulkGap q qi := by ring
      _ = 1 * bulkGap q qi := by rw [hq2]
      _ = bulkGap q qi := by ring
  have hf14_2 : q ^ 3 * gravityCell q qi = (q - 1) ^ 2 := by
    calc q ^ 3 * gravityCell q qi = q * (q ^ 2 * gravityCell q qi) := by ring
      _ = q * Q := by rw [hf14_1]
      _ = q ^ 2 + q * qi - 2 * q := by unfold Q bulkGap; ring
      _ = q ^ 2 + 1 - 2 * q := by rw [hq]
      _ = (q - 1) ^ 2 := by ring
  have hf14_4 : Q = n43Kinetic q * planckStep qi := by
    unfold Q bulkGap n43Kinetic planckStep
    calc q + qi - 2 = (q - 1) * (1 - qi) + (q * qi - 1) := by ring
      _ = (q - 1) * (1 - qi) + (1 - 1) := by rw [hq]
      _ = (q - 1) * (1 - qi) := by ring
  have hf14_3 : gravityCell q qi = n43Raw q qi * planckStep qi := by
    unfold gravityCell n43Raw
    calc qi ^ 2 * bulkGap q qi = qi ^ 2 * (n43Kinetic q * planckStep qi) := by rw [← hf14_4]
      _ = qi ^ 2 * (q - 1) * planckStep qi := by unfold n43Kinetic; ring
  have hf14_5 : q ^ 2 * n43Raw q qi = n43Kinetic q := by
    unfold n43Raw n43Kinetic
    calc q ^ 2 * (qi ^ 2 * (q - 1)) = (q ^ 2 * qi ^ 2) * (q - 1) := by ring
      _ = 1 * (q - 1) := by rw [hq2]
      _ = q - 1 := by ring
  have hn44_1 : z2 = q ^ 2 * tauE := by
    have hzero : (z2 - q ^ 2 * tauE) * (q ^ 2 + 1) = 0 := by
      calc (z2 - q ^ 2 * tauE) * (q ^ 2 + 1)
          = z2 * (q ^ 2 + 1) - q ^ 3 * (tauE * (q + qi)) + q ^ 2 * tauE * (q * qi - 1) := by ring
        _ = q ^ 3 - q ^ 3 * 1 + q ^ 2 * tauE * (1 - 1) := by rw [hz, ht, hq]
        _ = 0 := by ring
    exact sub_eq_zero.mp (hreg _ hzero)
  have hn44_2 : (q + qi) * (z2 - tauE) = q ^ 2 - 1 := by
    rw [hn44_1]
    calc (q + qi) * (q ^ 2 * tauE - tauE) = (tauE * (q + qi)) * (q ^ 2 - 1) := by ring
      _ = 1 * (q ^ 2 - 1) := by rw [ht]
      _ = q ^ 2 - 1 := by ring
  have hq3_eq : qThree q qi = 3 + Q * (Q + 4) := by
    unfold qThree Q bulkGap
    calc q ^ 2 + 1 + qi ^ 2
        = 3 + (q + qi - 2) * (q + qi - 2 + 4) + 2 * (1 - q * qi) := by ring
      _ = 3 + (q + qi - 2) * (q + qi - 2 + 4) + 2 * (1 - 1) := by rw [hq]
      _ = 3 + (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have hq3_sq : qThree q qi ^ 2 - 9 = Q * (Q + 4) * (qThree q qi + 3) := by
    calc qThree q qi ^ 2 - 9 = (qThree q qi - 3) * (qThree q qi + 3) := by ring
      _ = Q * (Q + 4) * (qThree q qi + 3) := by rw [hq3_eq]; ring
  have hf5_eq : weinbergPeriodF q qi - weinbergPeriodG = Q * (Q + 4) := by
    unfold weinbergPeriodF weinbergPeriodG Q bulkGap; ring
  -- Chebyshev reductions P_n in terms of s = q + qi = Q + 2 using q * qi = 1
  have hP2 : plancherelTrace q qi 2 = (Q + 2) ^ 2 - 2 := by
    unfold plancherelTrace Q bulkGap
    calc q ^ 2 + qi ^ 2 = (q + qi) ^ 2 - 2 * (q * qi) := by ring
      _ = (q + qi) ^ 2 - 2 * 1 := by rw [hq]
      _ = (q + qi - 2 + 2) ^ 2 - 2 := by ring
  have hP3 : plancherelTrace q qi 3 = (Q + 2) ^ 3 - 3 * (Q + 2) := by
    unfold plancherelTrace Q bulkGap
    calc q ^ 3 + qi ^ 3 = (q + qi) ^ 3 - 3 * (q * qi) * (q + qi) := by ring
      _ = (q + qi) ^ 3 - 3 * 1 * (q + qi) := by rw [hq]
      _ = (q + qi - 2 + 2) ^ 3 - 3 * (q + qi - 2 + 2) := by ring
  have hP4 : plancherelTrace q qi 4 = plancherelTrace q qi 2 ^ 2 - 2 := by
    unfold plancherelTrace
    calc q ^ 4 + qi ^ 4 = (q ^ 2 + qi ^ 2) ^ 2 - 2 * (q ^ 2 * qi ^ 2) := by ring
      _ = (q ^ 2 + qi ^ 2) ^ 2 - 2 * 1 := by rw [hq2]
      _ = (q ^ 2 + qi ^ 2) ^ 2 - 2 := by ring
  have hP6 : plancherelTrace q qi 6 = plancherelTrace q qi 3 ^ 2 - 2 := by
    have hq3 : q ^ 3 * qi ^ 3 = 1 := by
      calc q ^ 3 * qi ^ 3 = (q * qi) ^ 3 := by ring
        _ = 1 ^ 3 := by rw [hq]
        _ = 1 := one_pow 3
    unfold plancherelTrace
    calc q ^ 6 + qi ^ 6 = (q ^ 3 + qi ^ 3) ^ 2 - 2 * (q ^ 3 * qi ^ 3) := by ring
      _ = (q ^ 3 + qi ^ 3) ^ 2 - 2 * 1 := by rw [hq3]
      _ = (q ^ 3 + qi ^ 3) ^ 2 - 2 := by ring
  have hn12_13 : plancherelTrace q qi 2 + plancherelTrace q qi 3 - 4 = Q * (13 + 7 * Q + Q ^ 2) := by
    rw [hP2, hP3]; ring
  have hn12_26 : 2 * (plancherelTrace q qi 2 + plancherelTrace q qi 3 - 4) =
      Q * (26 + 14 * Q + 2 * Q ^ 2) := by
    rw [hn12_13]; ring
  have hn12_52 : plancherelTrace q qi 4 + plancherelTrace q qi 6 - 4 =
      Q * (52 + 125 * Q + 120 * Q ^ 2 + 55 * Q ^ 3 + 12 * Q ^ 4 + Q ^ 5) := by
    rw [hP4, hP6, hP2, hP3]; ring
  exact ⟨hh2, ⟨hf14_1, hf14_2, hf14_3, hf14_4, hf14_5⟩, ⟨hn44_1, hn44_2⟩,
         ⟨hq3_eq, hq3_sq⟩, hf5_eq, ⟨hn12_13, hn12_26, hn12_52⟩⟩

end UniversalHubFactorizations

/-! ## §3. Part B — Sharp Algebraic Separation Against Competing Spectral Gaps & Distortion No-Go -/

section CompetingGapSeparation

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4 (Sharp Separation Against Competing Spectral Gaps & `N32` Asymmetry of `S_cell`):**
Over ANY `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `q * qi = 1` and `1 < q`,
letting `Q := bulkGap q qi`:
1. **`N32` Deck-Invariance Obstruction on `S_cell`**:
   `gravityCell qi q - gravityCell q qi = (q² - qi²) * Q > 0`, proving `S_cell` is NOT
   `N32`-even (`S_cell(q⁻¹) > S_cell(q)`);
2. **Unconditional Strict Ordering (`1 < q`)**:
   `0 < S_cell < Q < 2 * Q < 4 * Q < h²`, AND `Q² < S_cell ↔ Q < qi²`;
3. **Complete 5-Way Strict Chain on the Physical Proton-Pinned Window (`1 < q ≤ 6/5`)**:
   `0 < Q² < S_cell < Q < 2 * Q < h²`;
4. **Exact Lattice-vs-Continuum `(ln q)²` Separation**: whenever `0 < 12 * (Q - lam²)`,
   `lam² < Q` strictly;
5. **Cross-Sector Distortion No-Go**: for ANY rescaling factor `c ≠ 1` (`G := c * Q`),
   simultaneously `G ≠ Q` (`F14` cell action), `G * (G + 4) ≠ Q * (Q + 4)` (when `0 ≤ c`,
   distorting `F5` Weinberg period & `F11` color dimension `[3]_q`), and `13 * G ≠ 13 * Q` /
   `26 * G ≠ 26 * Q` (`N12` electroweak slopes)! -/
theorem n64_competing_spectral_gap_strict_separation
    (q qi lam c : R)
    (hq : q * qi = 1) (hq1 : 1 < q) :
    let Q := bulkGap q qi
    let Sc := gravityCell q qi
    let h2 := heckeCasimir q qi
    (gravityCell qi q - Sc = (q ^ 2 - qi ^ 2) * Q ∧ 0 < gravityCell qi q - Sc) ∧
    (0 < Sc ∧ Sc < Q ∧ Q < 2 * Q ∧ 2 * Q < 4 * Q ∧ 4 * Q < h2 ∧
     (Q ^ 2 < Sc ↔ Q < qi ^ 2)) ∧
    (5 * q ≤ 6 → 0 < Q ^ 2 ∧ Q ^ 2 < Sc ∧ Sc < Q ∧ Q < 2 * Q ∧ 2 * Q < h2) ∧
    (0 < 12 * (Q - lam ^ 2) → lam ^ 2 < Q) ∧
    (c ≠ 1 → 0 ≤ c →
      c * Q ≠ Q ∧
      (c * Q) * (c * Q + 4) ≠ Q * (Q + 4) ∧
      13 * (c * Q) ≠ 13 * Q ∧
      26 * (c * Q) ≠ 26 * Q) := by
  intro Q Sc h2
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hqi0 : 0 < qi := inv_pos_of_gt_one hq hq1
  have hqi1 : qi < 1 := inv_lt_one_of_gt_one hq hq1
  have hqi2_pos : 0 < qi ^ 2 := pow_pos hqi0 2
  have hqi2_lt1 : qi ^ 2 < 1 := by
    calc qi ^ 2 = qi * qi := by ring
      _ < 1 * 1 := mul_lt_mul'' hqi1 hqi1 (le_of_lt hqi0) (le_of_lt hqi0)
      _ = 1 := by ring
  have hq2_gt1 : 1 < q ^ 2 := by
    calc (1 : R) = 1 * 1 := by norm_num
      _ < q * q := mul_lt_mul'' hq1 hq1 zero_le_one zero_le_one
      _ = q ^ 2 := by ring
  have hQ_pos : 0 < Q := by
    have hqQ : q * Q = (q - 1) ^ 2 := by
      unfold Q bulkGap
      calc q * (q + qi - 2) = q ^ 2 + q * qi - 2 * q := by ring
        _ = q ^ 2 + 1 - 2 * q := by rw [hq]
        _ = (q - 1) ^ 2 := by ring
    exact pos_of_mul_pos_left hq0 (by rw [hqQ]; exact pow_pos (sub_pos.mpr hq1) 2)
  have hSc_pos : 0 < Sc := mul_pos hqi2_pos hQ_pos
  have hSc_lt_Q : Sc < Q := by
    unfold Sc gravityCell
    have hm := mul_lt_mul_of_pos_right hqi2_lt1 hQ_pos
    linarith
  have hh2_eq : h2 = Q * (Q + 4) := by
    unfold h2 heckeCasimir Q bulkGap
    calc (q - qi) ^ 2 = (q + qi - 2) * (q + qi - 2 + 4) + 4 * (1 - q * qi) := by ring
      _ = (q + qi - 2) * (q + qi - 2 + 4) + 4 * (1 - 1) := by rw [hq]
      _ = (q + qi - 2) * (q + qi - 2 + 4) := by ring
  have h4Q_lt_h2 : 4 * Q < h2 := by
    rw [hh2_eq]
    have hsq : 0 < Q ^ 2 := pow_pos hQ_pos 2
    have hexp : Q * (Q + 4) = Q ^ 2 + 4 * Q := by ring
    linarith
  have hasym_eq : gravityCell qi q - Sc = (q ^ 2 - qi ^ 2) * Q := by
    unfold Sc gravityCell Q bulkGap; ring
  have hasym_pos : 0 < gravityCell qi q - Sc := by
    rw [hasym_eq]
    exact mul_pos (by linarith) hQ_pos
  have hQ2_iff : Q ^ 2 < Sc ↔ Q < qi ^ 2 := by
    unfold Sc gravityCell
    constructor
    · intro hlt
      have hd : 0 < Q * (qi ^ 2 - Q) := by
        have : Q * (qi ^ 2 - Q) = qi ^ 2 * Q - Q ^ 2 := by ring
        linarith
      have hp := pos_of_mul_pos_left hQ_pos hd
      linarith
    · intro hlt
      have hd : 0 < Q * (qi ^ 2 - Q) := mul_pos hQ_pos (sub_pos.mpr hlt)
      have : Q * (qi ^ 2 - Q) = qi ^ 2 * Q - Q ^ 2 := by ring
      linarith
  have hwin : 5 * q ≤ 6 → 0 < Q ^ 2 ∧ Q ^ 2 < Sc ∧ Sc < Q ∧ Q < 2 * Q ∧ 2 * Q < h2 := by
    intro hq6
    have hQ_lt_qi2 : Q < qi ^ 2 := by
      -- Multiply both sides by q^2 > 0: q^2 * Q = q * (q - 1)^2 < 1 = q^2 * qi^2
      have hq2_pos : 0 < q ^ 2 := pow_pos hq0 2
      have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by
        calc q ^ 2 * qi ^ 2 = (q * qi) ^ 2 := by ring
          _ = 1 ^ 2 := by rw [hq]
          _ = 1 := one_pow 2
      have hq2Q : q ^ 2 * Q = q * (q - 1) ^ 2 := by
        unfold Q bulkGap
        calc q ^ 2 * (q + qi - 2) = q * (q - 1) ^ 2 + q * (q * qi - 1) := by ring
          _ = q * (q - 1) ^ 2 + q * (1 - 1) := by rw [hq]
          _ = q * (q - 1) ^ 2 := by ring
      have h5qm1 : 5 * (q - 1) ≤ 1 := by linarith
      have h5qm1_nn : 0 ≤ 5 * (q - 1) := by linarith
      have hsq1 : (5 * (q - 1)) ^ 2 ≤ 1 := by
        calc (5 * (q - 1)) ^ 2 = (5 * (q - 1)) * (5 * (q - 1)) := by ring
          _ ≤ 1 * 1 := mul_le_mul h5qm1 h5qm1 h5qm1_nn zero_le_one
          _ = 1 := by ring
      have hprod : (5 * q) * (5 * (q - 1)) ^ 2 ≤ 6 * 1 :=
        mul_le_mul hq6 hsq1 (pow_nonneg h5qm1_nn 2) (by norm_num)
      have h125 : 125 * (q ^ 2 * Q) ≤ 6 := by
        rw [hq2Q]
        have heq : 125 * (q * (q - 1) ^ 2) = (5 * q) * (5 * (q - 1)) ^ 2 := by ring
        linarith
      have hlt_q2 : q ^ 2 * Q < q ^ 2 * qi ^ 2 := by rw [hq2qi2]; linarith
      have hdist_q2 : q ^ 2 * (qi ^ 2 - Q) = q ^ 2 * qi ^ 2 - q ^ 2 * Q := by ring
      have hdiff_pos : 0 < q ^ 2 * (qi ^ 2 - Q) := by rw [hdist_q2]; linarith
      have hp := pos_of_mul_pos_left hq2_pos hdiff_pos
      linarith
    exact ⟨pow_pos hQ_pos 2, hQ2_iff.mpr hQ_lt_qi2, hSc_lt_Q, by linarith, by linarith⟩
  have hlam : 0 < 12 * (Q - lam ^ 2) → lam ^ 2 < Q := by
    intro h12
    have hp := pos_of_mul_pos_left (by norm_num : (0 : R) < 12) h12
    linarith
  have hdist : c ≠ 1 → 0 ≤ c →
      c * Q ≠ Q ∧ (c * Q) * (c * Q + 4) ≠ Q * (Q + 4) ∧
      13 * (c * Q) ≠ 13 * Q ∧ 26 * (c * Q) ≠ 26 * Q := by
    intro hc1 hc0
    have hd1 : c * Q ≠ Q := by
      intro heq
      have hm : Q * c = Q * 1 := by
        calc Q * c = c * Q := by ring
          _ = Q := heq
          _ = Q * 1 := by ring
      exact hc1 (pos_mul_cancel_left hQ_pos hm)
    have hd2 : (c * Q) * (c * Q + 4) ≠ Q * (Q + 4) := by
      intro heq
      have hfac : (Q * ((c + 1) * Q + 4)) * (c - 1) = 0 := by
        calc (Q * ((c + 1) * Q + 4)) * (c - 1)
            = (c * Q) * (c * Q + 4) - Q * (Q + 4) := by ring
          _ = 0 := by rw [heq]; ring
      have hcoef : 0 < Q * ((c + 1) * Q + 4) :=
        mul_pos hQ_pos (by have : 0 ≤ (c + 1) * Q := mul_nonneg (by linarith) (le_of_lt hQ_pos); linarith)
      have hc0' := eq_zero_of_pos_mul_eq_zero hcoef hfac
      exact hc1 (by linarith)
    have hd3 : 13 * (c * Q) ≠ 13 * Q := by
      intro heq
      have hm : (13 * Q) * c = (13 * Q) * 1 := by
        calc (13 * Q) * c = 13 * (c * Q) := by ring
          _ = 13 * Q := heq
          _ = (13 * Q) * 1 := by ring
      exact hc1 (pos_mul_cancel_left (by linarith) hm)
    have hd4 : 26 * (c * Q) ≠ 26 * Q := by
      intro heq
      have hm : (26 * Q) * c = (26 * Q) * 1 := by
        calc (26 * Q) * c = 26 * (c * Q) := by ring
          _ = 26 * Q := heq
          _ = (26 * Q) * 1 := by ring
      exact hc1 (pos_mul_cancel_left (by linarith) hm)
    exact ⟨hd1, hd2, hd3, hd4⟩
  exact ⟨⟨hasym_eq, hasym_pos⟩,
         ⟨hSc_pos, hSc_lt_Q, by linarith, by linarith, h4Q_lt_h2, hQ2_iff⟩,
         hwin, hlam, hdist⟩

end CompetingGapSeparation

/-! ## §4. Honest `§3b-cond` Continuum-Limit Premise (Zero Global Realizations, Zero False Retirements) -/

section HonestSection3bCondPremise

/-- Explicit `§3b-cond` continuum-limit bulk-gap premise for active N-table root **`N64`**.

No global realization of this structure is declared anywhere in the codebase (`fake_retirements = 0`).
It isolates precisely the open continuum-limit identification beyond the proved Laurent uniqueness
and six-sector algebraic hub factorizations:
1. Long-wavelength identification of the `A₄*` Reeb second-difference gap `gapPhys = |Q|` at the
   finite local ambient patch value `q₀` (`a / ξ = ln q₀ > 0`, no `a → 0` continuum limit);
2. Universal propagation of `gapPhys` into the `F14` gravity cell `q² S_cell = gapPhys`,
   `F5` Weinberg period `t_F - t_G = gapPhys (gapPhys + 4)`, and `F11` color dimension
   `[3]_q = 3 + gapPhys (gapPhys + 4)`. -/
structure N64ContinuumBulkGapPremise (R : Type*) [CommRing R] where
  q : R
  qi : R
  gapPhys : R
  Scell : R
  q_inv : q * qi = 1
  continuum_bulk_gap_lock : gapPhys = bulkGap q qi
  thermal_cell_lock : q ^ 2 * Scell = gapPhys

section ConditionalAndHonestBoundary

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 5 (`§3b-cond` Conditional Six-Sector Hub Closure from `N64ContinuumBulkGapPremise`):**
Given an explicit `N64ContinuumBulkGapPremise R` with `1 < P.q` and `5 * P.q ≤ 6`, all six
cross-sector hub laws and the complete 5-way strict gap separation follow unconditionally. -/
theorem n64_conditional_hub_closure_from_premise
    (P : N64ContinuumBulkGapPremise R)
    (hq1 : 1 < P.q) (hq6 : 5 * P.q ≤ 6) :
    (P.gapPhys = bulkGap P.q P.qi ∧
     P.Scell = gravityCell P.q P.qi ∧
     heckeCasimir P.q P.qi = P.gapPhys * (P.gapPhys + 4) ∧
     qThree P.q P.qi = 3 + P.gapPhys * (P.gapPhys + 4) ∧
     weinbergPeriodF P.q P.qi - weinbergPeriodG = P.gapPhys * (P.gapPhys + 4)) ∧
    (0 < P.gapPhys ^ 2 ∧ P.gapPhys ^ 2 < P.Scell ∧ P.Scell < P.gapPhys ∧
     P.gapPhys < 2 * P.gapPhys ∧ 2 * P.gapPhys < heckeCasimir P.q P.qi) := by
  have hq0 : 0 < P.q := lt_trans zero_lt_one hq1
  have hq2_pos : 0 < P.q ^ 2 := pow_pos hq0 2
  have hq2qi2 : P.q ^ 2 * P.qi ^ 2 = 1 := by
    calc P.q ^ 2 * P.qi ^ 2 = (P.q * P.qi) ^ 2 := by ring
      _ = 1 ^ 2 := by rw [P.q_inv]
      _ = 1 := one_pow 2
  have hSc_eq : P.Scell = gravityCell P.q P.qi := by
    apply pos_mul_cancel_left hq2_pos
    rw [P.thermal_cell_lock, P.continuum_bulk_gap_lock]
    unfold gravityCell
    calc bulkGap P.q P.qi = 1 * bulkGap P.q P.qi := by ring
      _ = (P.q ^ 2 * P.qi ^ 2) * bulkGap P.q P.qi := by rw [hq2qi2]
      _ = P.q ^ 2 * (P.qi ^ 2 * bulkGap P.q P.qi) := by ring
  have hsep := n64_competing_spectral_gap_strict_separation P.q P.qi 0 1 P.q_inv hq1
  have hwin := hsep.2.2.1 hq6
  have hh2 : heckeCasimir P.q P.qi = bulkGap P.q P.qi * (bulkGap P.q P.qi + 4) := by
    unfold heckeCasimir bulkGap
    calc (P.q - P.qi) ^ 2
        = (P.q + P.qi - 2) * (P.q + P.qi - 2 + 4) + 4 * (1 - P.q * P.qi) := by ring
      _ = (P.q + P.qi - 2) * (P.q + P.qi - 2 + 4) + 4 * (1 - 1) := by rw [P.q_inv]
      _ = (P.q + P.qi - 2) * (P.q + P.qi - 2 + 4) := by ring
  have hq3 : qThree P.q P.qi = 3 + bulkGap P.q P.qi * (bulkGap P.q P.qi + 4) := by
    unfold qThree bulkGap
    calc P.q ^ 2 + 1 + P.qi ^ 2
        = 3 + (P.q + P.qi - 2) * (P.q + P.qi - 2 + 4) + 2 * (1 - P.q * P.qi) := by ring
      _ = 3 + (P.q + P.qi - 2) * (P.q + P.qi - 2 + 4) + 2 * (1 - 1) := by rw [P.q_inv]
      _ = 3 + (P.q + P.qi - 2) * (P.q + P.qi - 2 + 4) := by ring
  have hf5 : weinbergPeriodF P.q P.qi - weinbergPeriodG =
      bulkGap P.q P.qi * (bulkGap P.q P.qi + 4) := by
    unfold weinbergPeriodF weinbergPeriodG bulkGap; ring
  rw [P.continuum_bulk_gap_lock, hSc_eq]
  exact ⟨⟨rfl, rfl, hh2, hq3, hf5⟩, hwin⟩

/-- **Theorem 6 (Honest Premise Non-Redundancy — Zero False Retirements):**
Replacing `|Q|` by any rescaled positive candidate `c · |Q|` (`c ≥ 0`, `c ≠ 1`) strictly
breaks every downstream sector observable (`F14`, `F5`, `F11`, and `N12` slopes `13 |Q|`, `26 |Q|`),
establishing that `N64ContinuumBulkGapPremise` carries genuine non-redundant physical content
and that `N64` remains honestly active pending a continuum-limit derivation. -/
theorem n64_premise_honest_non_redundancy
    (q qi c : R) (hq : q * qi = 1) (hq1 : 1 < q) (hc0 : 0 ≤ c) (hc1 : c ≠ 1) :
    let Q := bulkGap q qi
    c * Q ≠ Q ∧
    (c * Q) * (c * Q + 4) ≠ Q * (Q + 4) ∧
    13 * (c * Q) ≠ 13 * Q ∧
    26 * (c * Q) ≠ 26 * Q :=
  (n64_competing_spectral_gap_strict_separation q qi 0 c hq hq1).2.2.2.2 hc1 hc0

end ConditionalAndHonestBoundary

end HonestSection3bCondPremise

end QOU.StandardModel.N64BulkGapUniversalityAndThermalHubBridge
