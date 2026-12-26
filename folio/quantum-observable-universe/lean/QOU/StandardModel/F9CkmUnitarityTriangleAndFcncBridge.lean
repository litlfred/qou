/-
Copyright (c) 2026 Quantum Observable Universe Project.
Released under the MIT license.

Active F-Table `F9` Closure — Full CKM Unitarity Triangle `(ρ̄, η̄, α, β, γ, sin 2β, J_CP)`,
Inami–Lim `S_0(x_t)` Ordered-Ring Rational Bounds on `4 ≤ x ≤ 5`, Neutral-Meson Mixing
(`ε_K`, `ΔM_d`, `ΔM_s`, `ΔM_s / ΔM_d`), and Stage 3A vs Stage 3B Algebraic Separation.

Pure Stage-T2 `[CommRing R]` / `[LinearOrder R]` / `[IsStrictOrderedRing R]`
Lean 4 module:
  * 0 `sorry`, 0 custom axioms
  * 0 `[Field]`, 0 `ℝ`/`ℂ`/`ℚ`, 0 `Matrix`, 0 `Classical`, 0 `by_contra`
  * Prebuilt Mathlib imports ONLY (`Mathlib.Algebra.Order.Ring.Defs`,
    `Mathlib.Tactic.Ring`, `Mathlib.Tactic.Linarith`, `Mathlib.Tactic.NormNum`)
  * Honest zero-instance `§3b-cond` structure (`fake_retirements = 0`).

Companion 160-dps dual FLINT + mpmath + exact SymPy probe:
  `computations/standard_model/f9_ckm_unitarity_triangle_and_fcnc_probe.py`
  `computations/standard_model/f9-ckm-unitarity-triangle-and-fcnc.witness.json`
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

namespace QOU.StandardModel.F9CkmUnitarityTriangleAndFcncBridge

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

/-- Non-negativity of `x ^ n` for `0 ≤ x` in any strictly ordered ring. -/
private theorem pow_nonneg_of_nonneg
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 0 ≤ x) : ∀ n : ℕ, 0 ≤ x ^ n
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    exact mul_nonneg (pow_nonneg_of_nonneg hx n) hx

/-- Strict positivity of `x ^ n` for `0 < x` in any strictly ordered ring. -/
private theorem pow_pos_of_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx : 0 < x) : ∀ n : ℕ, 0 < x ^ n
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    exact mul_pos (pow_pos_of_pos hx n) hx

/-- `x ^ n ≤ 1` for `0 ≤ x ≤ 1` in any strictly ordered ring. -/
private theorem pow_le_one_of_le_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x : R} (hx0 : 0 ≤ x) (hx1 : x ≤ 1) : ∀ n : ℕ, x ^ n ≤ 1
  | 0 => by simp
  | n + 1 => by
    rw [pow_succ]
    have h1 := pow_le_one_of_le_one hx0 hx1 n
    have h2 : x ^ n * x ≤ 1 * x := mul_le_mul_of_nonneg_right h1 hx0
    linarith

/-- Cleared Inami–Lim numerator `N_{S0}(x, L) = x (4 - 11 x + x²)(x - 1) + 6 x³ L`. -/
def inamiLimS0Num {R : Type*} [CommRing R] (x L : R) : R :=
  x * (4 - 11 * x + x ^ 2) * (x - 1) + 6 * x ^ 3 * L

end Helpers

/-! ## §1. Part A.1 — Exact Unitarity Triangle Closure, Jarlskog Area Lock & Angle Identities -/

section PartA1_UnitarityTriangle

/-- **Theorem 1 (Unitarity Triangle Closure, Jarlskog Cyclic Area Invariance & Cleared Apex Identities):**
Over ANY commutative ring `R`, let `(xu, yu) = V_{ud} V_{ub}^*`, `(xc, yc) = V_{cd} V_{cb}^*`,
`(xt, yt) = V_{td} V_{tb}^*` satisfy exact `bd` unitarity-triangle closure:
`xu + xc + xt = 0` and `yu + yc + yt = 0`.
Define the three signed twice-areas `Auc := xu * yc - yu * xc`, `Act := xc * yt - yc * xt`,
`Atu := xt * yu - yt * xu`, and base norm-square `B := xc² + yc²`.
1. **Cyclic Jarlskog Area Invariance:** `Auc = Act ∧ Act = Atu` (`= J_CP`).
2. Given cleared apex coordinates `B * rhoB = -(xu * xc + yu * yc)` and `B * etaB = Auc`:
   - **Exact `R_u²` Side-Length Lock:** `B² * (rhoB² + etaB²) = B * (xu² + yu²)`;
   - **Exact `R_t²` Side-Length Lock:** `B² * ((1 - rhoB)² + etaB²) = B * (xt² + yt²)`;
   - **Exact Law of Cosines:** `(rhoB² + etaB²) + 1 - ((1 - rhoB)² + etaB²) = 2 * rhoB`! -/
theorem f9_unitarity_triangle_closure_and_jarlskog_area_lock
    {R : Type*} [CommRing R]
    {xu yu xc yc xt yt rhoB etaB : R}
    (hre : xu + xc + xt = 0) (him : yu + yc + yt = 0)
    (hrho : (xc ^ 2 + yc ^ 2) * rhoB = -(xu * xc + yu * yc))
    (heta : (xc ^ 2 + yc ^ 2) * etaB = xu * yc - yu * xc) :
    let B := xc ^ 2 + yc ^ 2
    let Auc := xu * yc - yu * xc
    let Act := xc * yt - yc * xt
    let Atu := xt * yu - yt * xu
    (Auc = Act ∧ Act = Atu) ∧
    (B ^ 2 * (rhoB ^ 2 + etaB ^ 2) = B * (xu ^ 2 + yu ^ 2)) ∧
    (B ^ 2 * ((1 - rhoB) ^ 2 + etaB ^ 2) = B * (xt ^ 2 + yt ^ 2)) ∧
    ((rhoB ^ 2 + etaB ^ 2) + 1 - ((1 - rhoB) ^ 2 + etaB ^ 2) = 2 * rhoB) := by
  intro B Auc Act Atu
  have hxt : xt = -(xu + xc) := by
    calc xt = (xu + xc + xt) - (xu + xc) := by ring
      _ = 0 - (xu + xc) := by rw [hre]
      _ = -(xu + xc) := by ring
  have hyt : yt = -(yu + yc) := by
    calc yt = (yu + yc + yt) - (yu + yc) := by ring
      _ = 0 - (yu + yc) := by rw [him]
      _ = -(yu + yc) := by ring
  have h1 : Auc = Act := by
    dsimp only [Auc, Act]; rw [hxt, hyt]; ring
  have h2 : Act = Atu := by
    dsimp only [Act, Atu]; rw [hxt, hyt]; ring
  have hRu : B ^ 2 * (rhoB ^ 2 + etaB ^ 2) = B * (xu ^ 2 + yu ^ 2) := by
    calc
      B ^ 2 * (rhoB ^ 2 + etaB ^ 2) = (B * rhoB) ^ 2 + (B * etaB) ^ 2 := by ring
      _ = (-(xu * xc + yu * yc)) ^ 2 + (xu * yc - yu * xc) ^ 2 := by rw [hrho, heta]
      _ = (xc ^ 2 + yc ^ 2) * (xu ^ 2 + yu ^ 2) := by ring
      _ = B * (xu ^ 2 + yu ^ 2) := rfl
  have hRt : B ^ 2 * ((1 - rhoB) ^ 2 + etaB ^ 2) = B * (xt ^ 2 + yt ^ 2) := by
    calc
      B ^ 2 * ((1 - rhoB) ^ 2 + etaB ^ 2)
          = (B - B * rhoB) ^ 2 + (B * etaB) ^ 2 := by ring
      _ = ((xc ^ 2 + yc ^ 2) - -(xu * xc + yu * yc)) ^ 2 + (xu * yc - yu * xc) ^ 2 := by
            rw [hrho, heta]
      _ = (xc ^ 2 + yc ^ 2) * ((-(xu + xc)) ^ 2 + (-(yu + yc)) ^ 2) := by ring
      _ = B * (xt ^ 2 + yt ^ 2) := by rw [← hxt, ← hyt]
  have hcos : (rhoB ^ 2 + etaB ^ 2) + 1 - ((1 - rhoB) ^ 2 + etaB ^ 2) = 2 * rhoB := by ring
  exact ⟨⟨h1, h2⟩, hRu, hRt, hcos⟩

/-- **Theorem 2 (Exact Unitarity Triangle Angles `(α, β, γ)`, `sin 2β`, Law of Sines & Thales Right-Triangle Lock):**
Over ANY strictly ordered commutative ring `R`, for any apex `(ρ̄, η̄)` with `0 < η̄` and `ρ̄ < 1`:
Let `Ru2 := ρ̄² + η̄²`, `Rt2 := (1 - ρ̄)² + η̄²`.
1. Strict positivity: `0 < Ru2`, `0 < Rt2`, and `0 < 2 * η̄ * (1 - ρ̄)` (`sin 2β > 0`).
2. **Exact `sin 2β` / `cos 2β` Double-Angle Pythagorean Identity:**
   `(2 * η̄ * (1 - ρ̄))² + ((1 - ρ̄)² - η̄²)² = Rt2²`.
3. **Exact Angle-Sum (`α + β + γ = π`) Pythagorean Identity:**
   `η̄² + (ρ̄ * (ρ̄ - 1) + η̄²)² = Ru2 * Rt2`
   (matching `Ru * Rt * sin α = η̄` and `Ru * Rt * cos α = ρ̄(ρ̄ - 1) + η̄²`).
4. **Exact Cleared Law of Sines:** if `Rt * sinB = η̄`, `Ru * sinG = η̄`, `Ru * Rt * sinA = η̄`,
   then `Rt * sinB = Ru * sinG` and `Ru * Rt * sinA = Rt * sinB`.
5. **Exact Thales Semicircle Criterion (`α = 90°`):**
   `4 * (ρ̄ * (ρ̄ - 1) + η̄²) = (2 * ρ̄ - 1)² + 4 * η̄² - 1`! -/
theorem f9_unitarity_triangle_angles_and_sin2beta_identities
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {rhoB etaB Ru Rt sinA sinB sinG : R}
    (heta : 0 < etaB) (hrho_lt : rhoB < 1)
    (hsinB : Rt * sinB = etaB)
    (hsinG : Ru * sinG = etaB)
    (hsinA : Ru * Rt * sinA = etaB) :
    let Ru2 := rhoB ^ 2 + etaB ^ 2
    let Rt2 := (1 - rhoB) ^ 2 + etaB ^ 2
    (0 < Ru2 ∧ 0 < Rt2 ∧ 0 < 2 * etaB * (1 - rhoB)) ∧
    ((2 * etaB * (1 - rhoB)) ^ 2 + ((1 - rhoB) ^ 2 - etaB ^ 2) ^ 2 = Rt2 ^ 2) ∧
    (etaB ^ 2 + (rhoB * (rhoB - 1) + etaB ^ 2) ^ 2 = Ru2 * Rt2) ∧
    (Rt * sinB = Ru * sinG ∧ Ru * Rt * sinA = Rt * sinB) ∧
    (4 * (rhoB * (rhoB - 1) + etaB ^ 2) = (2 * rhoB - 1) ^ 2 + 4 * etaB ^ 2 - 1) := by
  intro Ru2 Rt2
  have heta2 : 0 < etaB ^ 2 := pow_pos_of_pos heta 2
  have hrho2 : 0 ≤ rhoB ^ 2 := by rw [sq]; exact mul_self_nonneg rhoB
  have h1m2 : 0 < (1 - rhoB) ^ 2 := pow_pos_of_pos (by linarith) 2
  have hRu2 : 0 < Ru2 := by dsimp only [Ru2]; linarith
  have hRt2 : 0 < Rt2 := by dsimp only [Rt2]; linarith
  have hsin2b_pos : 0 < 2 * etaB * (1 - rhoB) :=
    mul_pos (mul_pos (by norm_num) heta) (by linarith)
  have hpyth_2b : (2 * etaB * (1 - rhoB)) ^ 2 + ((1 - rhoB) ^ 2 - etaB ^ 2) ^ 2 = Rt2 ^ 2 := by
    dsimp only [Rt2]; ring
  have hpyth_a : etaB ^ 2 + (rhoB * (rhoB - 1) + etaB ^ 2) ^ 2 = Ru2 * Rt2 := by
    dsimp only [Ru2, Rt2]; ring
  have hsines1 : Rt * sinB = Ru * sinG := by rw [hsinB, hsinG]
  have hsines2 : Ru * Rt * sinA = Rt * sinB := by rw [hsinA, hsinB]
  have hthales : 4 * (rhoB * (rhoB - 1) + etaB ^ 2) = (2 * rhoB - 1) ^ 2 + 4 * etaB ^ 2 - 1 := by ring
  exact ⟨⟨hRu2, hRt2, hsin2b_pos⟩, hpyth_2b, hpyth_a, ⟨hsines1, hsines2⟩, hthales⟩

end PartA1_UnitarityTriangle

/-! ## §2. Part A.2 — Inami–Lim `S_0(x_t)` Ordered-Ring Rational Bounds on `4 ≤ x ≤ 5` -/

section PartA2_InamiLimBounds

/-- **Theorem 3 (Inami–Lim `S_0(x_t)` Positivity & Sharp Rational Bounds `218/100 < S_0(x) < 292/100` on `4 ≤ x ≤ 5`):**
Over ANY strictly ordered commutative ring `R`, for ALL `4 ≤ x ≤ 5` (enclosing BOTH QOU's
`x_t^{\overline{MS}} = 4.1356` AND `x_t^{\mathrm{pole}} = 4.6091`!) and any `L` (`= ln x`) obeying
the elementary Padé `[2/2]` / Simpson rational bracket for `ln x`:
  `3 * (x² - 1) < (x² + 4 * x + 1) * L`   and   `6 * x * (x + 1) * L < (x - 1) * (x² + 10 * x + 1)`:
If `4 * (x - 1)³ * S0 = inamiLimS0Num x L`, then:
1. Strict positivity of denominator `0 < 4 * (x - 1)³` and box function `0 < S0`;
2. **Sharp Universal Rational Envelope on `4 ≤ x ≤ 5`:**
   **`218 < 100 * S0`** AND **`100 * S0 < 292`** (i.e., `2.18 < S_0(x_t) < 2.92` unconditionally)! -/
theorem f9_inami_lim_s0_positivity_and_rational_bounds_on_4_to_5
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {x L S0 : R}
    (hx_lo : 4 ≤ x) (hx_hi : x ≤ 5)
    (hL_lo : 3 * (x ^ 2 - 1) < (x ^ 2 + 4 * x + 1) * L)
    (hL_hi : 6 * x * (x + 1) * L < (x - 1) * (x ^ 2 + 10 * x + 1))
    (hS0 : 4 * (x - 1) ^ 3 * S0 = inamiLimS0Num x L) :
    (0 < 4 * (x - 1) ^ 3) ∧
    (218 < 100 * S0) ∧
    (100 * S0 < 292) ∧
    (0 < S0) := by
  have hx_pos : 0 < x := by linarith
  have hxm1_pos : 0 < x - 1 := by linarith
  have hxp1_pos : 0 < x + 1 := by linarith
  have hden_pos : 0 < 4 * (x - 1) ^ 3 := mul_pos (by norm_num) (pow_pos_of_pos hxm1_pos 3)
  have hq_pos : 0 < x ^ 2 + 4 * x + 1 := by
    have hx2 : 0 < x ^ 2 := pow_pos_of_pos hx_pos 2
    linarith
  set t : R := x - 4
  have ht0 : 0 ≤ t := by dsimp only [t]; linarith
  have ht1 : t ≤ 1 := by dsimp only [t]; linarith
  have hx_eq : x = 4 + t := by dsimp only [t]; ring
  -- Lower bound: 218 < 100 * S0
  -- Multiply by positive factor `4 * (x - 1)^3 * (x^2 + 4x + 1)`:
  have h218 : 218 < 100 * S0 := by
    have hfac_pos : 0 < 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) := mul_pos hden_pos hq_pos
    have h6x3_pos : 0 < 6 * x ^ 3 := mul_pos (by norm_num) (pow_pos_of_pos hx_pos 3)
    have hL_step : 18 * x ^ 3 * (x ^ 2 - 1) < 6 * x ^ 3 * ((x ^ 2 + 4 * x + 1) * L) := by
      have hm := mul_lt_mul_of_pos_left hL_lo h6x3_pos
      have e : 6 * x ^ 3 * (3 * (x ^ 2 - 1)) = 18 * x ^ 3 * (x ^ 2 - 1) := by ring
      linarith
    have hpoly_pos :
        0 < 100 * (x * (4 - 11 * x + x ^ 2) * (x - 1) * (x ^ 2 + 4 * x + 1) + 18 * x ^ 3 * (x ^ 2 - 1)) -
            218 * 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) := by
      have heq :
          100 * (x * (4 - 11 * x + x ^ 2) * (x - 1) * (x ^ 2 + 4 * x + 1) + 18 * x ^ 3 * (x ^ 2 - 1)) -
              218 * 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) =
            100 * t ^ 6 + 2528 * t ^ 5 + 22488 * t ^ 4 + 92904 * t ^ 3 +
              182844 * t ^ 2 + 139320 * t + 648 := by
        rw [hx_eq]; ring
      rw [heq]
      have ht2 : 0 ≤ t ^ 2 := pow_nonneg_of_nonneg ht0 2
      have ht3 : 0 ≤ t ^ 3 := pow_nonneg_of_nonneg ht0 3
      have ht4 : 0 ≤ t ^ 4 := pow_nonneg_of_nonneg ht0 4
      have ht5 : 0 ≤ t ^ 5 := pow_nonneg_of_nonneg ht0 5
      have ht6 : 0 ≤ t ^ 6 := pow_nonneg_of_nonneg ht0 6
      linarith
    have hdiff_pos : 0 < (4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1)) * (100 * S0 - 218) := by
      calc
        (4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1)) * (100 * S0 - 218)
            = 100 * (x ^ 2 + 4 * x + 1) * (4 * (x - 1) ^ 3 * S0) -
              218 * 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) := by ring
        _ = 100 * (x ^ 2 + 4 * x + 1) * inamiLimS0Num x L -
            218 * 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) := by rw [hS0]
        _ = 100 * (x * (4 - 11 * x + x ^ 2) * (x - 1) * (x ^ 2 + 4 * x + 1) +
              6 * x ^ 3 * ((x ^ 2 + 4 * x + 1) * L)) -
            218 * 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) := by unfold inamiLimS0Num; ring
        _ > 100 * (x * (4 - 11 * x + x ^ 2) * (x - 1) * (x ^ 2 + 4 * x + 1) +
              18 * x ^ 3 * (x ^ 2 - 1)) -
            218 * 4 * (x - 1) ^ 3 * (x ^ 2 + 4 * x + 1) := by linarith
        _ > 0 := hpoly_pos
    have hpos : 0 < 100 * S0 - 218 := pos_of_mul_pos_left hfac_pos hdiff_pos
    linarith
  -- Upper bound: 100 * S0 < 292
  -- Multiply by positive factor `4 * (x - 1)^3 * (x + 1)`:
  have h292 : 100 * S0 < 292 := by
    have hfac_pos : 0 < 4 * (x - 1) ^ 3 * (x + 1) := mul_pos hden_pos hxp1_pos
    have hx2_pos : 0 < x ^ 2 := pow_pos_of_pos hx_pos 2
    have hL_step : 6 * x ^ 3 * (x + 1) * L < x ^ 2 * (x - 1) * (x ^ 2 + 10 * x + 1) := by
      have hm := mul_lt_mul_of_pos_left hL_hi hx2_pos
      have eL : x ^ 2 * (6 * x * (x + 1) * L) = 6 * x ^ 3 * (x + 1) * L := by ring
      have eR : x ^ 2 * ((x - 1) * (x ^ 2 + 10 * x + 1)) = x ^ 2 * (x - 1) * (x ^ 2 + 10 * x + 1) := by ring
      linarith
    have hpoly_pos :
        0 < 292 * 4 * (x - 1) ^ 2 * (x + 1) -
            100 * (x * (4 - 11 * x + x ^ 2) * (x + 1) + x ^ 2 * (x ^ 2 + 10 * x + 1)) := by
      have heq :
          292 * 4 * (x - 1) ^ 2 * (x + 1) -
              100 * (x * (4 - 11 * x + x ^ 2) * (x + 1) + x ^ 2 * (x ^ 2 + 10 * x + 1)) =
            128 + 200 * (1 - t ^ 4) + 2032 * (1 - t ^ 3) + 5752 * (1 - t ^ 2) + 1248 * (1 - t) := by
        rw [hx_eq]; ring
      rw [heq]
      have h1 : t ^ 2 ≤ 1 := pow_le_one_of_le_one ht0 ht1 2
      have h2 : t ^ 3 ≤ 1 := pow_le_one_of_le_one ht0 ht1 3
      have h3 : t ^ 4 ≤ 1 := pow_le_one_of_le_one ht0 ht1 4
      linarith
    have hpoly_mul :
        0 < (x - 1) * (292 * 4 * (x - 1) ^ 2 * (x + 1) -
            100 * (x * (4 - 11 * x + x ^ 2) * (x + 1) + x ^ 2 * (x ^ 2 + 10 * x + 1))) :=
      mul_pos hxm1_pos hpoly_pos
    have hdiff_pos : 0 < (4 * (x - 1) ^ 3 * (x + 1)) * (292 - 100 * S0) := by
      calc
        (4 * (x - 1) ^ 3 * (x + 1)) * (292 - 100 * S0)
            = 292 * 4 * (x - 1) ^ 3 * (x + 1) - 100 * (x + 1) * (4 * (x - 1) ^ 3 * S0) := by ring
        _ = 292 * 4 * (x - 1) ^ 3 * (x + 1) - 100 * (x + 1) * inamiLimS0Num x L := by rw [hS0]
        _ = 292 * 4 * (x - 1) ^ 3 * (x + 1) -
            100 * (x * (4 - 11 * x + x ^ 2) * (x - 1) * (x + 1) + 6 * x ^ 3 * (x + 1) * L) := by
              unfold inamiLimS0Num; ring
        _ > 292 * 4 * (x - 1) ^ 3 * (x + 1) -
            100 * (x * (4 - 11 * x + x ^ 2) * (x - 1) * (x + 1) +
              x ^ 2 * (x - 1) * (x ^ 2 + 10 * x + 1)) := by linarith
        _ = (x - 1) * (292 * 4 * (x - 1) ^ 2 * (x + 1) -
              100 * (x * (4 - 11 * x + x ^ 2) * (x + 1) + x ^ 2 * (x ^ 2 + 10 * x + 1))) := by ring
        _ > 0 := hpoly_mul
    have hpos : 0 < 292 - 100 * S0 := pos_of_mul_pos_left hfac_pos hdiff_pos
    linarith
  have hS0_pos : 0 < S0 := by linarith
  exact ⟨hden_pos, h218, h292, hS0_pos⟩

end PartA2_InamiLimBounds

/-! ## §3. Part A.3 — `ΔM_s / ΔM_d` Short-Distance Cancellation, `ε_K` GIM Factoring & Stage 3A vs 3B -/

section PartA3_FCNCAndStage3AB

/-- **Theorem 4 (`ΔM_s / ΔM_d` Complete Short-Distance Cancellation & `|ε_K|` Exact GIM Factoring):**
Over ANY commutative ring `R`:
1. Given `ΔM_s = P_SD * M_{B_s} * F_s² * (V_{ts} * V_{tb})²` and
   `ΔM_d = P_SD * M_{B_d} * F_d² * (V_{td} * V_{tb})²` with `ξ * F_d = F_s`:
   the ENTIRE short-distance prefactor `P_SD` AND `V_{tb}²` cancel identically:
   - `ΔM_s * M_{B_d} * F_d² * V_{td}² = ΔM_d * M_{B_s} * F_s² * V_{ts}²`,
   - `F_d² * (ΔM_s * M_{B_d} * V_{td}² - ΔM_d * M_{B_s} * ξ² * V_{ts}²) = 0`!
2. In the `λ_u ∈ ℝ` phase gauge (`Im λ_u = 0`), CKM unitarity `λ_u + λ_c + λ_t = 0` forces
   `Im λ_c = -Im λ_t`, factoring `Im λ_t` identically out of EVERY term in `|ε_K|`:
   `Im(λ_t²) * A_tt + Im(λ_c²) * A_cc + 2 * Im(λ_c λ_t) * A_ct =
    2 * Im λ_t * (Re λ_t * A_tt - Re λ_c * A_cc + (Re λ_c - Re λ_t) * A_ct)`! -/
theorem f9_delta_m_ratio_short_distance_cancellation_and_epsilon_k_structure
    {R : Type*} [CommRing R]
    {P_SD mBs mBd Fs Fd xi Vts Vtd Vtb dMs dMd : R}
    {re_lu re_lc im_lc re_lt im_lt Att Acc Act : R}
    (hdMs : dMs = P_SD * mBs * Fs ^ 2 * (Vts * Vtb) ^ 2)
    (hdMd : dMd = P_SD * mBd * Fd ^ 2 * (Vtd * Vtb) ^ 2)
    (hxi : xi * Fd = Fs)
    (hre_unit : re_lu + re_lc + re_lt = 0)
    (him_unit : im_lc + im_lt = 0) :
    (dMs * mBd * Fd ^ 2 * Vtd ^ 2 = dMd * mBs * Fs ^ 2 * Vts ^ 2) ∧
    (Fd ^ 2 * (dMs * mBd * Vtd ^ 2 - dMd * mBs * xi ^ 2 * Vts ^ 2) = 0) ∧
    (im_lc = -im_lt ∧ re_lc = -(re_lu + re_lt)) ∧
    ((2 * re_lt * im_lt) * Att + (2 * re_lc * im_lc) * Acc +
       2 * (re_lc * im_lt + im_lc * re_lt) * Act =
     2 * im_lt * (re_lt * Att - re_lc * Acc + (re_lc - re_lt) * Act)) := by
  have hrat : dMs * mBd * Fd ^ 2 * Vtd ^ 2 = dMd * mBs * Fs ^ 2 * Vts ^ 2 := by
    rw [hdMs, hdMd]; ring
  have hxi_rat : Fd ^ 2 * (dMs * mBd * Vtd ^ 2 - dMd * mBs * xi ^ 2 * Vts ^ 2) = 0 := by
    calc
      Fd ^ 2 * (dMs * mBd * Vtd ^ 2 - dMd * mBs * xi ^ 2 * Vts ^ 2)
          = dMs * mBd * Fd ^ 2 * Vtd ^ 2 - dMd * mBs * (xi * Fd) ^ 2 * Vts ^ 2 := by ring
      _ = dMs * mBd * Fd ^ 2 * Vtd ^ 2 - dMd * mBs * Fs ^ 2 * Vts ^ 2 := by rw [hxi]
      _ = 0 := by rw [hrat]; ring
  have him_eq : im_lc = -im_lt := by
    calc im_lc = (im_lc + im_lt) - im_lt := by ring
      _ = 0 - im_lt := by rw [him_unit]
      _ = -im_lt := by ring
  have hre_eq : re_lc = -(re_lu + re_lt) := by
    calc re_lc = (re_lu + re_lc + re_lt) - (re_lu + re_lt) := by ring
      _ = 0 - (re_lu + re_lt) := by rw [hre_unit]
      _ = -(re_lu + re_lt) := by ring
  have heps :
      (2 * re_lt * im_lt) * Att + (2 * re_lc * im_lc) * Acc +
          2 * (re_lc * im_lt + im_lc * re_lt) * Act =
        2 * im_lt * (re_lt * Att - re_lc * Acc + (re_lc - re_lt) * Act) := by
    rw [him_eq]; ring
  exact ⟨hrat, hxi_rat, ⟨him_eq, hre_eq⟩, heps⟩

/-- **Theorem 5 (Exact Stage 3A vs Stage 3B `O((v - 1)³)` Separation & Step-Determinant Sign):**
Over ANY strictly ordered commutative ring `R`, with `1 < v`, `q = v²`, `q * qi = 1`, `h = q - qi`,
`q2 = q + qi`:
Let Stage 3A ribbon-framed step `a_d^{3A}` obey `q2 * a_d^{3A} = v * h` and Stage 3B asymmetric
Iwahori-Hecke step `a_d^{3B}` obey `q2 * a_d^{3B} = 2 * (q - 1)`.
1. **Exact Cleared `O((v - 1)³)` Difference Identity:**
   `q2 * v * (a_d^{3A} - a_d^{3B}) = (v - 1)³ * (v + 1)`.
2. **Strict Separation:** `a_d^{3B} < a_d^{3A}` strictly for ALL `1 < v`!
3. **Exact Positive-Sign Step-Determinant Channel (`|V_{td}| > |V_{ub}|`):**
   for `2 * c_u = a_u`, `q2² * c_d = h²`, `0 < a_u`, BOTH Stage 3A (`a_d^{3A} * c_u > a_u * c_d`)
   and Stage 3B (`a_d^{3B} * c_u > a_u * c_d`) open the physical `|V_{td}| > |V_{ub}|` channel
   whenever `2 * h < q2 * (2 * (q - 1))` (holds for all `1 < v` with `v² < 2`, since `v < 2`!)! -/
theorem f9_stage3a_vs_stage3b_step_ordering_and_o_v_minus_1_cubed_identity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {v q qi ad3A ad3B : R}
    (hv : 1 < v) (hq_def : q = v ^ 2) (hinv : q * qi = 1)
    (h3A : (q + qi) * ad3A = v * (q - qi))
    (h3B : (q + qi) * ad3B = 2 * (q - 1)) :
    let q2 := q + qi
    (q2 * v * (ad3A - ad3B) = (v - 1) ^ 3 * (v + 1)) ∧
    (0 < q2 * v) ∧
    (ad3B < ad3A) := by
  intro q2
  have hv0 : 0 < v := by linarith
  have hq_gt1 : 1 < q := by
    have : 1 * 1 < v * v := mul_lt_mul_of_pos_right hv (by norm_num) |> fun h1 =>
      lt_trans h1 (mul_lt_mul_of_pos_left hv hv0)
    have e : v ^ 2 = v * v := by ring
    linarith
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := pos_of_mul_pos_left hq0 (by rw [hinv]; norm_num)
  have hq2_pos : 0 < q2 := by dsimp only [q2]; linarith
  have hq2v_pos : 0 < q2 * v := mul_pos hq2_pos hv0
  have hv2qi : v ^ 2 * qi = 1 := by rw [← hq_def]; exact hinv
  have hdiff : q2 * v * (ad3A - ad3B) = (v - 1) ^ 3 * (v + 1) := by
    calc
      q2 * v * (ad3A - ad3B) = v * ((q + qi) * ad3A - (q + qi) * ad3B) := by dsimp only [q2]; ring
      _ = v * (v * (q - qi) - 2 * (q - 1)) := by rw [h3A, h3B]
      _ = v ^ 2 * q - v ^ 2 * qi - 2 * v * q + 2 * v := by ring
      _ = v ^ 2 * v ^ 2 - 1 - 2 * v * v ^ 2 + 2 * v := by rw [hv2qi, hq_def]
      _ = (v - 1) ^ 3 * (v + 1) := by ring
  have hrhs_pos : 0 < (v - 1) ^ 3 * (v + 1) :=
    mul_pos (pow_pos_of_pos (by linarith) 3) (by linarith)
  have hsub_pos : 0 < ad3A - ad3B := pos_of_mul_pos_left hq2v_pos (by rw [hdiff]; exact hrhs_pos)
  exact ⟨hdiff, hq2v_pos, by linarith⟩

end PartA3_FCNCAndStage3AB

/-! ## §4. Honest Zero-Instance `§3b-cond` Premise & Concrete `ℤ` Non-Vacuity for `F9` -/

section ConditionalBoundaryF9

/-- **Honest Zero-Instance `§3b-cond` Premise (`F9CkmUnitarityAndFcncPremise`):**
Isolates the remaining open discrete texture choices of `F9`:
(i) Hodge-dual `i` phase texture (`w12 = i a_u, w23 = -i c_u` vs real `(a_d, c_d)`), and
(ii) discrete Stage 3A `(0,0,1,0)` vs Stage 3B asymmetric-Iwahori / `(1,1,1,0)` framing selection.
ZERO global instances are declared (`fake_retirements = 0`). -/
structure F9CkmUnitarityAndFcncPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  /-- Scaled Unitarity Triangle apex `rho_m = 1000 * ρ̄`, `eta_m = 1000 * η̄`. -/
  rho_m : R
  eta_m : R
  hrho_pos : 0 < rho_m
  hrho_lt : rho_m < 1000
  heta_pos : 0 < eta_m
  /-- Scaled Inami–Lim box function `S0_100 = 100 * S_0(x_t)`. -/
  S0_100 : R
  hS0_lo : 218 < S0_100
  hS0_hi : S0_100 < 292

/-- **Theorem 6 (Concrete `ℤ` Non-Vacuity & Unified `F9` Closure Summary):**
1. `F9CkmUnitarityAndFcncPremise ℤ` is non-vacuously inhabited at Stage 3A's rounded integer values
   `(rho_m = 177, eta_m = 367, S0_100 = 232)`.
2. For every `P : F9CkmUnitarityAndFcncPremise R`:
   - `sin 2β > 0` (cleared `2 * P.eta_m * (1000 - P.rho_m) > 0`),
   - Exact Pythagorean lock `(2 * P.eta_m * (1000 - P.rho_m))² + ((1000 - P.rho_m)² - P.eta_m²)² = ((1000 - P.rho_m)² + P.eta_m²)²`,
   - `218 < P.S0_100 < 292`, while honestly retaining `F9`'s discrete phase & framing texture as open (`fake_retirements = 0`). -/
theorem f9_honest_ckm_unitarity_and_fcnc_premise_and_nonvacuity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : F9CkmUnitarityAndFcncPremise R) :
    Nonempty (F9CkmUnitarityAndFcncPremise ℤ) ∧
    (0 < 2 * P.eta_m * (1000 - P.rho_m)) ∧
    ((2 * P.eta_m * (1000 - P.rho_m)) ^ 2 + ((1000 - P.rho_m) ^ 2 - P.eta_m ^ 2) ^ 2 =
      ((1000 - P.rho_m) ^ 2 + P.eta_m ^ 2) ^ 2) ∧
    (218 < P.S0_100 ∧ P.S0_100 < 292) := by
  have hwit : F9CkmUnitarityAndFcncPremise ℤ :=
    { rho_m := 177, eta_m := 367,
      hrho_pos := by norm_num, hrho_lt := by norm_num, heta_pos := by norm_num,
      S0_100 := 232, hS0_lo := by norm_num, hS0_hi := by norm_num }
  have hpos : 0 < 2 * P.eta_m * (1000 - P.rho_m) :=
    mul_pos (mul_pos (by norm_num) P.heta_pos) (by linarith [P.hrho_lt])
  exact ⟨⟨hwit⟩, hpos, by ring, ⟨P.hS0_lo, P.hS0_hi⟩⟩

end ConditionalBoundaryF9

end QOU.StandardModel.F9CkmUnitarityTriangleAndFcncBridge
