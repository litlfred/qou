/-
Copyright (c) 2026 Quantum Observable Universe Project.
Released under the MIT license.

Active `F9` + `F18(d > 4)` Rare-Decay Golden-Mode FCNC Suite:
Inami–Lim `X_0(x_t), Y_0(x_t)` Ordered-Ring Rational Bounds & 3-Way Loop Ordering
(`0 < Y_0 < X_0 < S_0`), `BR(B_d → μ⁺μ⁻) / BR(B_s → μ⁺μ⁻)` MFV Short-Distance
Cancellation, Exact Grossman–Nir Inequality & `J_CP²` Lock, and `F18` Heavy-Scale
(`M_R(14)`, `M_U`) Decoupling Beyond 17–29 Decades.

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R]` / `[IsStrictOrderedRing R]`
Lean 4 module:
  * 0 `sorry`, 0 custom axioms
  * 0 `[Field]`, 0 `ℝ`/`ℂ`/`ℚ`, 0 `Matrix`, 0 `Classical`, 0 `by_contra`
  * Prebuilt Mathlib imports ONLY (`Mathlib.Algebra.Order.Ring.Defs`,
    `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.NormNum`)
  * Honest zero-instance `§3b-cond` structure (`fake_retirements = 0`).

Companion 160-dps dual FLINT + mpmath + exact SymPy probe:
  `computations/standard_model/f9_rare_fcnc_golden_modes_and_grossman_nir_probe.py`
  `computations/standard_model/f9-rare-fcnc-golden-modes-and-grossman-nir.witness.json`
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace QOU.StandardModel.F9RareFcncGoldenModesAndGrossmanNirBridge

/-! ## §0. Elementary Ring Helpers -/

section Helpers

/-- Constructive positivity of the right factor when `0 < a` and `0 < a * b`. -/
private theorem pos_of_mul_pos_left
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hneg | hzero | hpos
  · have hmul : a * b < a * 0 := mul_lt_mul_of_pos_left hneg ha
    rw [mul_zero] at hmul
    exact absurd hab (not_lt_of_ge (le_of_lt hmul))
  · rw [hzero, mul_zero] at hab
    exact absurd hab (lt_irrefl 0)
  · exact hpos

/-- Non-negativity of `x ^ n` for `0 ≤ x`. -/
private theorem pow_nonneg_of_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 0 ≤ x) : ∀ n : ℕ, 0 ≤ x ^ n
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    exact mul_nonneg (pow_nonneg_of_nonneg hx n) hx

/-- Strict positivity of `x ^ n` for `0 < x`. -/
private theorem pow_pos_of_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    exact mul_pos (pow_pos_of_pos hx n) hx

/-- `x ^ n ≤ 1` for `0 ≤ x ≤ 1`. -/
private theorem pow_le_one_of_le_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : ∀ n : ℕ, x ^ n ≤ 1
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    have h1 := pow_le_one_of_le_one hx0 hx1 n
    have h2 : x ^ n * x ≤ 1 * x := mul_le_mul_of_nonneg_right h1 hx0
    linarith

/-- Cleared Inami–Lim `X_0(x)` numerator `x (x + 2)(x - 1) + 3 x (x - 2) L`. -/
def inamiLimX0Num {R : Type*} [CommRing R] (x L : R) : R :=
  x * (x + 2) * (x - 1) + 3 * x * (x - 2) * L

/-- Cleared Inami–Lim `Y_0(x)` numerator `x (x - 4)(x - 1) + 3 x² L`. -/
def inamiLimY0Num {R : Type*} [CommRing R] (x L : R) : R :=
  x * (x - 4) * (x - 1) + 3 * x ^ 2 * L

end Helpers

/-! ## §1. Part A.1 — Inami–Lim `X_0(x_t)` & `Y_0(x_t)` Bounds and 3-Way Loop Ordering -/

section PartA1_InamiLimXY

/-- **Theorem 1 (Inami–Lim `X_0(x_t)` Positivity & Sharp Rational Envelope `14/10 < X_0(x) < 17/10` on `4 ≤ x ≤ 5`):**
Over ANY strictly ordered commutative ring `R`, for ALL `4 ≤ x ≤ 5` and any `L` (`= ln x`) obeying
the Padé `[2/2]` / Simpson rational bracket:
  `3 * (x² - 1) < (x² + 4 * x + 1) * L`   and   `6 * x * (x + 1) * L < (x - 1) * (x² + 10 * x + 1)`:
If `8 * (x - 1)² * X0 = inamiLimX0Num x L`, then:
1. `0 < 8 * (x - 1)²` and `0 < X0`;
2. **`14 < 10 * X0`** AND **`10 * X0 < 17`** (`1.4 < X_0(x_t) < 1.7` unconditionally)! -/
theorem f9_inami_lim_x0_rational_bounds_on_4_to_5
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x L X0 : R}
    (hx_lo : 4 ≤ x) (hx_hi : x ≤ 5)
    (hL_lo : 3 * (x ^ 2 - 1) < (x ^ 2 + 4 * x + 1) * L)
    (hL_hi : 6 * x * (x + 1) * L < (x - 1) * (x ^ 2 + 10 * x + 1))
    (hX0 : 8 * (x - 1) ^ 2 * X0 = inamiLimX0Num x L) :
    (0 < 8 * (x - 1) ^ 2) ∧ (14 < 10 * X0) ∧ (10 * X0 < 17) ∧ (0 < X0) := by
  have hx_pos : 0 < x := by linarith
  have hxm1_pos : 0 < x - 1 := by linarith
  have hxm2_pos : 0 < x - 2 := by linarith
  have hxp1_pos : 0 < x + 1 := by linarith
  have hden_pos : 0 < 8 * (x - 1) ^ 2 := mul_pos (by norm_num) (pow_pos_of_pos hxm1_pos 2)
  have hq_pos : 0 < x ^ 2 + 4 * x + 1 := by
    have hx2 : 0 < x ^ 2 := pow_pos_of_pos hx_pos 2
    linarith
  set t : R := x - 4
  have ht0 : 0 ≤ t := by dsimp only [t]; linarith
  have ht1 : t ≤ 1 := by dsimp only [t]; linarith
  have hx_eq : x = 4 + t := by dsimp only [t]; ring
  -- Lower bound: 14 < 10 * X0
  have h14 : 14 < 10 * X0 := by
    have hfac_pos : 0 < 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := mul_pos hden_pos hq_pos
    have h3xxm2_pos : 0 < 3 * x * (x - 2) := mul_pos (mul_pos (by norm_num) hx_pos) hxm2_pos
    have hL_step : 9 * x * (x - 2) * (x ^ 2 - 1) < 3 * x * (x - 2) * ((x ^ 2 + 4 * x + 1) * L) := by
      have hm := mul_lt_mul_of_pos_left hL_lo h3xxm2_pos
      have e : 3 * x * (x - 2) * (3 * (x ^ 2 - 1)) = 9 * x * (x - 2) * (x ^ 2 - 1) := by ring
      linarith
    have hpoly_pos :
        0 < 10 * (x * (x + 2) * (x - 1) * (x ^ 2 + 4 * x + 1) + 9 * x * (x - 2) * (x ^ 2 - 1)) -
            14 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by
      have heq :
          10 * (x * (x + 2) * (x - 1) * (x ^ 2 + 4 * x + 1) + 9 * x * (x - 2) * (x ^ 2 - 1)) -
              14 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) =
            10 * t ^ 5 + 228 * t ^ 4 + 1674 * t ^ 3 + 5112 * t ^ 2 + 6048 * t + 1296 := by
        rw [hx_eq]; ring
      rw [heq]
      have ht2 : 0 ≤ t ^ 2 := pow_nonneg_of_nonneg ht0 2
      have ht3 : 0 ≤ t ^ 3 := pow_nonneg_of_nonneg ht0 3
      have ht4 : 0 ≤ t ^ 4 := pow_nonneg_of_nonneg ht0 4
      have ht5 : 0 ≤ t ^ 5 := pow_nonneg_of_nonneg ht0 5
      linarith
    have hdiff_pos : 0 < (8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1)) * (10 * X0 - 14) := by
      calc
        (8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1)) * (10 * X0 - 14)
            = 10 * (x ^ 2 + 4 * x + 1) * (8 * (x - 1) ^ 2 * X0) -
              14 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by ring
        _ = 10 * (x ^ 2 + 4 * x + 1) * inamiLimX0Num x L -
            14 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by rw [hX0]
        _ = 10 * (x * (x + 2) * (x - 1) * (x ^ 2 + 4 * x + 1) +
              3 * x * (x - 2) * ((x ^ 2 + 4 * x + 1) * L)) -
            14 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by unfold inamiLimX0Num; ring
        _ > 10 * (x * (x + 2) * (x - 1) * (x ^ 2 + 4 * x + 1) +
              9 * x * (x - 2) * (x ^ 2 - 1)) -
            14 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by linarith
        _ > 0 := hpoly_pos
    have hpos := pos_of_mul_pos_left hfac_pos hdiff_pos
    linarith
  -- Upper bound: 10 * X0 < 17
  have h17 : 10 * X0 < 17 := by
    have hfac_pos : 0 < 8 * (x - 1) ^ 2 * (2 * (x + 1)) :=
      mul_pos hden_pos (mul_pos (by norm_num) hxp1_pos)
    have hL_step :
        6 * x * (x - 2) * (x + 1) * L < (x - 2) * (x - 1) * (x ^ 2 + 10 * x + 1) := by
      have hm := mul_lt_mul_of_pos_left hL_hi hxm2_pos
      have eL : (x - 2) * (6 * x * (x + 1) * L) = 6 * x * (x - 2) * (x + 1) * L := by ring
      have eR : (x - 2) * ((x - 1) * (x ^ 2 + 10 * x + 1)) = (x - 2) * (x - 1) * (x ^ 2 + 10 * x + 1) := by ring
      linarith
    have hpoly_pos :
        0 < 17 * 8 * (x - 1) * 2 * (x + 1) -
            10 * (2 * x * (x + 2) * (x + 1) + (x - 2) * (x ^ 2 + 10 * x + 1)) := by
      have heq :
          17 * 8 * (x - 1) * 2 * (x + 1) -
              10 * (2 * x * (x + 2) * (x + 1) + (x - 2) * (x ^ 2 + 10 * x + 1)) =
            48 + 30 * (1 - t ^ 3) + 228 * (1 - t ^ 2) + 234 * (1 - t) := by
        rw [hx_eq]; ring
      rw [heq]
      have h2 : t ^ 2 ≤ 1 := pow_le_one_of_le_one ht0 ht1 2
      have h3 : t ^ 3 ≤ 1 := pow_le_one_of_le_one ht0 ht1 3
      linarith
    have hpoly_mul :
        0 < (x - 1) * (17 * 8 * (x - 1) * 2 * (x + 1) -
            10 * (2 * x * (x + 2) * (x + 1) + (x - 2) * (x ^ 2 + 10 * x + 1))) :=
      mul_pos hxm1_pos hpoly_pos
    have hdiff_pos : 0 < (8 * (x - 1) ^ 2 * (2 * (x + 1))) * (17 - 10 * X0) := by
      calc
        (8 * (x - 1) ^ 2 * (2 * (x + 1))) * (17 - 10 * X0)
            = 17 * 8 * (x - 1) ^ 2 * 2 * (x + 1) - 10 * 2 * (x + 1) * (8 * (x - 1) ^ 2 * X0) := by ring
        _ = 17 * 8 * (x - 1) ^ 2 * 2 * (x + 1) - 10 * 2 * (x + 1) * inamiLimX0Num x L := by rw [hX0]
        _ = 17 * 8 * (x - 1) ^ 2 * 2 * (x + 1) -
            10 * (2 * x * (x + 2) * (x - 1) * (x + 1) + 6 * x * (x - 2) * (x + 1) * L) := by
              unfold inamiLimX0Num; ring
        _ > 17 * 8 * (x - 1) ^ 2 * 2 * (x + 1) -
            10 * (2 * x * (x + 2) * (x - 1) * (x + 1) + (x - 2) * (x - 1) * (x ^ 2 + 10 * x + 1)) := by
              linarith
        _ = (x - 1) * (17 * 8 * (x - 1) * 2 * (x + 1) -
              10 * (2 * x * (x + 2) * (x + 1) + (x - 2) * (x ^ 2 + 10 * x + 1))) := by ring
        _ > 0 := hpoly_mul
    have hpos := pos_of_mul_pos_left hfac_pos hdiff_pos
    linarith
  exact ⟨hden_pos, h14, h17, by linarith⟩

/-- **Theorem 2 (Inami–Lim `Y_0(x_t)` Bounds `90/100 < Y_0(x) < 115/100` & Strict 3-Way Ordering `0 < Y_0 < X_0 < S_0`):**
Over ANY strictly ordered commutative ring `R`, for ALL `4 ≤ x ≤ 5` under the Padé/Simpson `L` bracket:
1. Exact universal difference identity: `8 * (x - 1)² * (X0 - Y0) = 6 * x * (x - 1 - L)`, with `L < x - 1`
   strictly implied by the Simpson bound (so `Y0 < X0` unconditionally!).
2. Sharp rational envelope: **`90 < 100 * Y0`** AND **`100 * Y0 < 115`** (`0.90 < Y_0(x_t) < 1.15`).
3. Given any `S0` obeying `218 < 100 * S0` (from `F9CkmUnitarityTriangleAndFcncBridge.Theorem 3`),
   we obtain the strict universal 3-way loop-function ordering: **`0 < Y0 < X0 < S0`**! -/
theorem f9_inami_lim_y0_bounds_and_three_way_loop_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x L X0 Y0 S0 : R}
    (hx_lo : 4 ≤ x) (hx_hi : x ≤ 5)
    (hL_lo : 3 * (x ^ 2 - 1) < (x ^ 2 + 4 * x + 1) * L)
    (hL_hi : 6 * x * (x + 1) * L < (x - 1) * (x ^ 2 + 10 * x + 1))
    (hX0 : 8 * (x - 1) ^ 2 * X0 = inamiLimX0Num x L)
    (hY0 : 8 * (x - 1) ^ 2 * Y0 = inamiLimY0Num x L)
    (hS0_lo : 218 < 100 * S0) :
    (8 * (x - 1) ^ 2 * (X0 - Y0) = 6 * x * (x - 1 - L)) ∧
    (90 < 100 * Y0 ∧ 100 * Y0 < 115) ∧
    (0 < Y0 ∧ Y0 < X0 ∧ X0 < S0) := by
  have hx_pos : 0 < x := by linarith
  have hxm1_pos : 0 < x - 1 := by linarith
  have hxp1_pos : 0 < x + 1 := by linarith
  have hden_pos : 0 < 8 * (x - 1) ^ 2 := mul_pos (by norm_num) (pow_pos_of_pos hxm1_pos 2)
  have hq_pos : 0 < x ^ 2 + 4 * x + 1 := by
    have hx2 : 0 < x ^ 2 := pow_pos_of_pos hx_pos 2
    linarith
  have hdiff_XY : 8 * (x - 1) ^ 2 * (X0 - Y0) = 6 * x * (x - 1 - L) := by
    calc
      8 * (x - 1) ^ 2 * (X0 - Y0) = 8 * (x - 1) ^ 2 * X0 - 8 * (x - 1) ^ 2 * Y0 := by ring
      _ = inamiLimX0Num x L - inamiLimY0Num x L := by rw [hX0, hY0]
      _ = 6 * x * (x - 1 - L) := by unfold inamiLimX0Num inamiLimY0Num; ring
  have ⟨_, hX14, hX17, _⟩ := f9_inami_lim_x0_rational_bounds_on_4_to_5 hx_lo hx_hi hL_lo hL_hi hX0
  set t : R := x - 4
  have ht0 : 0 ≤ t := by dsimp only [t]; linarith
  have ht1 : t ≤ 1 := by dsimp only [t]; linarith
  have hx_eq : x = 4 + t := by dsimp only [t]; ring
  -- Lower bound: 90 < 100 * Y0  (equivalently 9 < 10 * Y0)
  have h90 : 90 < 100 * Y0 := by
    have hfac_pos : 0 < 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := mul_pos hden_pos hq_pos
    have h3x2_pos : 0 < 3 * x ^ 2 := mul_pos (by norm_num) (pow_pos_of_pos hx_pos 2)
    have hL_step : 9 * x ^ 2 * (x ^ 2 - 1) < 3 * x ^ 2 * ((x ^ 2 + 4 * x + 1) * L) := by
      have hm := mul_lt_mul_of_pos_left hL_lo h3x2_pos
      have e : 3 * x ^ 2 * (3 * (x ^ 2 - 1)) = 9 * x ^ 2 * (x ^ 2 - 1) := by ring
      linarith
    have hpoly_pos :
        0 < 10 * (x * (x - 4) * (x - 1) * (x ^ 2 + 4 * x + 1) + 9 * x ^ 2 * (x ^ 2 - 1)) -
            9 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by
      have heq :
          10 * (x * (x - 4) * (x - 1) * (x ^ 2 + 4 * x + 1) + 9 * x ^ 2 * (x ^ 2 - 1)) -
              9 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) =
            10 * t ^ 5 + 208 * t ^ 4 + 1434 * t ^ 3 + 4092 * t ^ 2 + 4248 * t + 216 := by
        rw [hx_eq]; ring
      rw [heq]
      have ht2 : 0 ≤ t ^ 2 := pow_nonneg_of_nonneg ht0 2
      have ht3 : 0 ≤ t ^ 3 := pow_nonneg_of_nonneg ht0 3
      have ht4 : 0 ≤ t ^ 4 := pow_nonneg_of_nonneg ht0 4
      have ht5 : 0 ≤ t ^ 5 := pow_nonneg_of_nonneg ht0 5
      linarith
    have hdiff_pos : 0 < (8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1)) * (10 * Y0 - 9) := by
      calc
        (8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1)) * (10 * Y0 - 9)
            = 10 * (x ^ 2 + 4 * x + 1) * (8 * (x - 1) ^ 2 * Y0) -
              9 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by ring
        _ = 10 * (x ^ 2 + 4 * x + 1) * inamiLimY0Num x L -
            9 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by rw [hY0]
        _ = 10 * (x * (x - 4) * (x - 1) * (x ^ 2 + 4 * x + 1) +
              3 * x ^ 2 * ((x ^ 2 + 4 * x + 1) * L)) -
            9 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by unfold inamiLimY0Num; ring
        _ > 10 * (x * (x - 4) * (x - 1) * (x ^ 2 + 4 * x + 1) + 9 * x ^ 2 * (x ^ 2 - 1)) -
            9 * 8 * (x - 1) ^ 2 * (x ^ 2 + 4 * x + 1) := by linarith
        _ > 0 := hpoly_pos
    have hpos := pos_of_mul_pos_left hfac_pos hdiff_pos
    linarith
  -- Upper bound: 100 * Y0 < 115
  have h115 : 100 * Y0 < 115 := by
    have hfac_pos : 0 < 8 * (x - 1) ^ 2 * (2 * (x + 1)) :=
      mul_pos hden_pos (mul_pos (by norm_num) hxp1_pos)
    have hL_step :
        6 * x ^ 2 * (x + 1) * L < x * (x - 1) * (x ^ 2 + 10 * x + 1) := by
      have hm := mul_lt_mul_of_pos_left hL_hi hx_pos
      have eL : x * (6 * x * (x + 1) * L) = 6 * x ^ 2 * (x + 1) * L := by ring
      have eR : x * ((x - 1) * (x ^ 2 + 10 * x + 1)) = x * (x - 1) * (x ^ 2 + 10 * x + 1) := by ring
      linarith
    have hpoly_pos :
        0 < 115 * 8 * (x - 1) * 2 * (x + 1) -
            100 * (2 * x * (x - 4) * (x + 1) + x * (x ^ 2 + 10 * x + 1)) := by
      have heq :
          115 * 8 * (x - 1) * 2 * (x + 1) -
              100 * (2 * x * (x - 4) * (x + 1) + x * (x ^ 2 + 10 * x + 1)) =
            160 + 300 * (1 - t ^ 3) + 2160 * (1 - t ^ 2) + 2180 * (1 - t) := by
        rw [hx_eq]; ring
      rw [heq]
      have h2 : t ^ 2 ≤ 1 := pow_le_one_of_le_one ht0 ht1 2
      have h3 : t ^ 3 ≤ 1 := pow_le_one_of_le_one ht0 ht1 3
      linarith
    have hpoly_mul :
        0 < (x - 1) * (115 * 8 * (x - 1) * 2 * (x + 1) -
            100 * (2 * x * (x - 4) * (x + 1) + x * (x ^ 2 + 10 * x + 1))) :=
      mul_pos hxm1_pos hpoly_pos
    have hdiff_pos : 0 < (8 * (x - 1) ^ 2 * (2 * (x + 1))) * (115 - 100 * Y0) := by
      calc
        (8 * (x - 1) ^ 2 * (2 * (x + 1))) * (115 - 100 * Y0)
            = 115 * 8 * (x - 1) ^ 2 * 2 * (x + 1) - 100 * 2 * (x + 1) * (8 * (x - 1) ^ 2 * Y0) := by ring
        _ = 115 * 8 * (x - 1) ^ 2 * 2 * (x + 1) - 100 * 2 * (x + 1) * inamiLimY0Num x L := by rw [hY0]
        _ = 115 * 8 * (x - 1) ^ 2 * 2 * (x + 1) -
            100 * (2 * x * (x - 4) * (x - 1) * (x + 1) + 6 * x ^ 2 * (x + 1) * L) := by
              unfold inamiLimY0Num; ring
        _ > 115 * 8 * (x - 1) ^ 2 * 2 * (x + 1) -
            100 * (2 * x * (x - 4) * (x - 1) * (x + 1) + x * (x - 1) * (x ^ 2 + 10 * x + 1)) := by
              linarith
        _ = (x - 1) * (115 * 8 * (x - 1) * 2 * (x + 1) -
              100 * (2 * x * (x - 4) * (x + 1) + x * (x ^ 2 + 10 * x + 1))) := by ring
        _ > 0 := hpoly_mul
    have hpos := pos_of_mul_pos_left hfac_pos hdiff_pos
    linarith
  exact ⟨hdiff_XY, ⟨h90, h115⟩, ⟨by linarith, by linarith, by linarith⟩⟩

end PartA1_InamiLimXY

/-! ## §2. Part A.2 — MFV `B_d/B_s → μ⁺μ⁻` Ratio, Exact Grossman–Nir Bound & `F18` Heavy-Scale Decoupling -/

section PartA2_MFVGrossmanNirAndF18

/-- **Theorem 3 (Minimal Flavor Violation `BR(B_d → μ⁺μ⁻) / BR(B_s → μ⁺μ⁻)` Complete Short-Distance Cancellation):**
Over ANY commutative ring `R`, given:
- `BR_s = P_SD * M_{B_s} * f_{B_s}² * β_s * τ_{sH} * (V_{tb} * V_{ts})²`,
- `BR_d = P_SD * M_{B_d} * f_{B_d}² * β_d * τ_{dH} * (V_{tb} * V_{td})²`,
the ENTIRE electroweak/top-loop prefactor `P_SD` (`G_F⁴ M_W⁴ m_μ² (η_Y Y_0(x_t))² / (8 π⁵ ℏ)`)
AND `V_{tb}²` cancel identically:
  `BR_d * M_{B_s} * f_{B_s}² * β_s * τ_{sH} * V_{ts}² = BR_s * M_{B_d} * f_{B_d}² * β_d * τ_{dH} * V_{td}²`! -/
theorem f9_bd_over_bs_mumu_mfv_short_distance_cancellation
    {R : Type*} [CommRing R]
    {P_SD mBs mBd fBs fBd betaS betaD tauS tauD Vtb Vts Vtd BRs BRd : R}
    (hBRs : BRs = P_SD * mBs * fBs ^ 2 * betaS * tauS * (Vtb * Vts) ^ 2)
    (hBRd : BRd = P_SD * mBd * fBd ^ 2 * betaD * tauD * (Vtb * Vtd) ^ 2) :
    BRd * mBs * fBs ^ 2 * betaS * tauS * Vts ^ 2 =
      BRs * mBd * fBd ^ 2 * betaD * tauD * Vtd ^ 2 := by
  rw [hBRs, hBRd]; ring

/-- **Theorem 4 (Exact Model-Independent Grossman–Nir Inequality, Non-Negative Deficit & `J_CP²` Lock):**
Over ANY strictly ordered commutative ring `R`:
Let `BR_L = κ_L * A_im²` and `BR_+ = κ_+_eff * (A_im² + A_re²)` with `0 < κ_L`, `0 < κ_+_eff`
(`κ_+_eff = κ_+ * (1 + Δ_EM)`), and let `J_CP` satisfy `abs_lu * im_lt = J_CP` (`A_im * lam5 = im_lt * Xt`):
1. **Exact Non-Negative Grossman–Nir Deficit:**
   `κ_L * BR_+ - κ_+_eff * BR_L = κ_L * κ_+_eff * A_re² ≥ 0`.
2. **Exact Grossman–Nir Upper Bound:** `κ_+_eff * BR_L ≤ κ_L * BR_+`.
3. **Exact `J_CP²` Proportionality of `BR(K_L → π⁰ ν\bar{ν})`:**
   `(abs_lu * lam5)² * BR_L = κ_L * Xt² * J_CP²`!
4. **Sharp `4.4 ×` Ratio Ceiling:** whenever `10 * κ_L < 44 * κ_+_eff` (since `R_GN ≈ 4.3258`),
   `10 * BR_L < 44 * BR_+` (for `0 < BR_+`)! -/
theorem f9_grossman_nir_inequality_deficit_and_jarlskog_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {kL kpEff Aim Are BRL BRp absLu imLt Jcp lam5 Xt : R}
    (hkL : 0 < kL) (hkp : 0 < kpEff)
    (hBRL : BRL = kL * Aim ^ 2)
    (hBRp : BRp = kpEff * (Aim ^ 2 + Are ^ 2))
    (hJ : absLu * imLt = Jcp)
    (hAim : Aim * lam5 = imLt * Xt)
    (hRgn_hi : 10 * kL < 44 * kpEff)
    (hBRp_pos : 0 < BRp) :
    (kL * BRp - kpEff * BRL = kL * kpEff * Are ^ 2) ∧
    (kpEff * BRL ≤ kL * BRp) ∧
    ((absLu * lam5) ^ 2 * BRL = kL * Xt ^ 2 * Jcp ^ 2) ∧
    (10 * BRL < 44 * BRp) := by
  have hdef : kL * BRp - kpEff * BRL = kL * kpEff * Are ^ 2 := by
    rw [hBRL, hBRp]; ring
  have hAre2 : 0 ≤ Are ^ 2 := by rw [sq]; exact mul_self_nonneg Are
  have hgn : kpEff * BRL ≤ kL * BRp := by
    have hnonneg : 0 ≤ kL * kpEff * Are ^ 2 := mul_nonneg (mul_nonneg (le_of_lt hkL) (le_of_lt hkp)) hAre2
    linarith
  have hJlock : (absLu * lam5) ^ 2 * BRL = kL * Xt ^ 2 * Jcp ^ 2 := by
    calc
      (absLu * lam5) ^ 2 * BRL = kL * (absLu * (Aim * lam5)) ^ 2 := by rw [hBRL]; ring
      _ = kL * (absLu * (imLt * Xt)) ^ 2 := by rw [hAim]
      _ = kL * Xt ^ 2 * (absLu * imLt) ^ 2 := by ring
      _ = kL * Xt ^ 2 * Jcp ^ 2 := by rw [hJ]
  have h44 : 10 * BRL < 44 * BRp := by
    have h1 : kpEff * (10 * BRL) ≤ 10 * (kL * BRp) := by
      have hm := mul_le_mul_of_nonneg_left hgn (show (0 : R) ≤ 10 by norm_num)
      linarith
    have h2 : (10 * kL) * BRp < (44 * kpEff) * BRp := mul_lt_mul_of_pos_right hRgn_hi hBRp_pos
    have h3 : 0 < kpEff * (44 * BRp - 10 * BRL) := by linarith
    have h4 := pos_of_mul_pos_left hkp h3
    linarith
  exact ⟨hdef, hgn, hJlock, h44⟩

/-- **Theorem 5 (`F18(d > 4)` Heavy-Scale Decoupling Beyond 17–29 Decades at `M_R(14)` & `M_U`):**
Over ANY strictly ordered commutative ring `R`, given QOU's electroweak & heavy gauge scales:
`0 < M_W < 81` (`M_W ≈ 80.36 GeV`), `6 * 10^{10} < M_R` (`M_R(14) ≈ 6.94 × 10^{10} GeV`),
and `3 * 10^{16} < M_U` (`M_U ≈ 3.03 × 10^{16} GeV`):
1. **`10^{17} * M_W² < M_R²`** (`(M_W / M_R)² < 10^{-17}`, exact `1.34 × 10^{-18}`);
2. **`10^{29} * M_W² < M_U²`** (`(M_W / M_U)² < 10^{-29}`, exact `7.03 × 10^{-30}`);
3. For any dimension-6 operator ratio `|δC_{10}^{NP} / C_{10}^{SM}|` obeying `M_R² * dC_ratio ≤ 10 * M_W²`,
   **`10^{16} * dC_ratio < 1`** (strictly `< 10^{-16}` pure SM decoupling)! -/
theorem f9_f18_heavy_scale_decoupling_16_decades
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {MW MR MU dC_ratio : R}
    (hMW_pos : 0 < MW) (hMW_hi : MW < 81)
    (hMR_lo : 60000000000 < MR)
    (hMU_lo : 30000000000000000 < MU)
    (hdC_bound : MR ^ 2 * dC_ratio ≤ 10 * MW ^ 2) :
    (100000000000000000 * MW ^ 2 < MR ^ 2) ∧
    (100000000000000000000000000000 * MW ^ 2 < MU ^ 2) ∧
    (10000000000000000 * dC_ratio < 1) := by
  have hMW2 : MW ^ 2 < 6561 := by
    have h1 : MW * MW < 81 * MW := mul_lt_mul_of_pos_right hMW_hi hMW_pos
    have h2 : 81 * MW < (81 : R) * 81 := mul_lt_mul_of_pos_left hMW_hi (by norm_num)
    have e : MW ^ 2 = MW * MW := by ring
    linarith
  have hMR_pos : 0 < MR := by linarith
  have hMR2 : 3600000000000000000000 < MR ^ 2 := by
    have h1 : (60000000000 : R) * 60000000000 < MR * 60000000000 :=
      mul_lt_mul_of_pos_right hMR_lo (by norm_num)
    have h2 : MR * 60000000000 < MR * MR := mul_lt_mul_of_pos_left hMR_lo hMR_pos
    have e : MR ^ 2 = MR * MR := by ring
    linarith
  have hMU_pos : 0 < MU := by linarith
  have hMU2 : 900000000000000000000000000000000 < MU ^ 2 := by
    have h1 : (30000000000000000 : R) * 30000000000000000 < MU * 30000000000000000 :=
      mul_lt_mul_of_pos_right hMU_lo (by norm_num)
    have h2 : MU * 30000000000000000 < MU * MU := mul_lt_mul_of_pos_left hMU_lo hMU_pos
    have e : MU ^ 2 = MU * MU := by ring
    linarith
  have hdecR : 100000000000000000 * MW ^ 2 < MR ^ 2 := by linarith
  have hdecU : 100000000000000000000000000000 * MW ^ 2 < MU ^ 2 := by linarith
  have hMR2_pos : 0 < MR ^ 2 := pow_pos_of_pos hMR_pos 2
  have hdC_lt : 10000000000000000 * dC_ratio < 1 := by
    have h1 : MR ^ 2 * (10000000000000000 * dC_ratio) ≤ 100000000000000000 * MW ^ 2 := by
      have hm := mul_le_mul_of_nonneg_left hdC_bound (show (0 : R) ≤ 10000000000000000 by norm_num)
      linarith
    have h2 : 0 < MR ^ 2 * (1 - 10000000000000000 * dC_ratio) := by linarith
    have h3 := pos_of_mul_pos_left hMR2_pos h2
    linarith
  exact ⟨hdecR, hdecU, hdC_lt⟩

end PartA2_MFVGrossmanNirAndF18

/-! ## §3. Honest Zero-Instance `§3b-cond` Premise & Concrete `ℤ` Non-Vacuity for `F9` + `F18` -/

section ConditionalBoundaryF9Rare

/-- **Honest Zero-Instance `§3b-cond` Premise (`F9RareDecayFcncPremise`):**
Isolates the remaining open discrete texture choices of `F9` (Hodge-dual `i` phase & Stage 3A/3B
framing selection) plus `F18(d > 4)` UV completion scale in cleared integer-scaled form.
ZERO global instances are declared (`fake_retirements = 0`). -/
structure F9RareDecayFcncPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Scaled Inami–Lim functions `Y0_100 = 100 Y_0`, `X0_100 = 100 X_0`, `S0_100 = 100 S_0`. -/
  Y0_100 : R
  X0_100 : R
  S0_100 : R
  hY0_lo : 90 < Y0_100
  hY0_hi : Y0_100 < 115
  hX0_lo : 140 < X0_100
  hX0_hi : X0_100 < 170
  hS0_lo : 218 < S0_100
  /-- Scaled Grossman–Nir observables `BR_Kp_13 = 10^{13} BR(K⁺)`, `BR_KL_13 = 10^{13} BR(K_L)`. -/
  BR_Kp_13 : R
  BR_KL_13 : R
  hKp_pos : 0 < BR_Kp_13
  hGN : 10 * BR_KL_13 < 44 * BR_Kp_13

/-- **Theorem 6 (Concrete `ℤ` Non-Vacuity & Unified `F9`+`F18` Rare-Decay Closure Summary):**
1. `F9RareDecayFcncPremise ℤ` is non-vacuously inhabited at Stage 3A's rounded integer values
   `(Y0_100 = 95, X0_100 = 149, S0_100 = 232, BR_Kp_13 = 730, BR_KL_13 = 276)`.
2. Every realization `P : F9RareDecayFcncPremise R` obeys the strict loop hierarchy
   `0 < P.Y0_100 < P.X0_100 < P.S0_100` AND the Grossman–Nir bound `10 * P.BR_KL_13 < 44 * P.BR_Kp_13`
   (`fake_retirements = 0`). -/
theorem f9_honest_rare_decay_fcnc_premise_and_nonvacuity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : F9RareDecayFcncPremise R) :
    Nonempty (F9RareDecayFcncPremise ℤ) ∧
    (0 < P.Y0_100 ∧ P.Y0_100 < P.X0_100 ∧ P.X0_100 < P.S0_100) ∧
    (10 * P.BR_KL_13 < 44 * P.BR_Kp_13) := by
  have hwit : F9RareDecayFcncPremise ℤ :=
    { Y0_100 := 95, X0_100 := 149, S0_100 := 232,
      hY0_lo := by norm_num, hY0_hi := by norm_num,
      hX0_lo := by norm_num, hX0_hi := by norm_num, hS0_lo := by norm_num,
      BR_Kp_13 := 730, BR_KL_13 := 276,
      hKp_pos := by norm_num, hGN := by norm_num }
  exact ⟨⟨hwit⟩, ⟨by linarith [P.hY0_lo], by linarith [P.hY0_hi, P.hX0_lo], by linarith [P.hX0_hi, P.hS0_lo]⟩, P.hGN⟩

end ConditionalBoundaryF9Rare

end QOU.StandardModel.F9RareFcncGoldenModesAndGrossmanNirBridge
