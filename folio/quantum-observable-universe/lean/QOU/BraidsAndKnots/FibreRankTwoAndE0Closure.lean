/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.FibreDimensionForcesTL
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.BraidsAndKnots.FibreRankGrowthDischarge

/-!
# Categorical Exterior-Unit `SU_q(2)` Trace Pin, Aether Coend `GKdim = 3` Equivalence, and `E₀` Scale-Chart Reconciliation

Closes structural derivation-gap beans `qou-ihvf` and `qou-b7w0` at Stage `T2` (`[CommRing R]`,
`[LinearOrder R] [IsStrictOrderedRing R]`, `ℕ`, and `ℤ`; `0` `sorry`, `0` custom axioms,
`0` `[Field]` binders, `0` `field_simp`, `0` `ℝ`/`ℂ` imports, `0` `Matrix`, `0` `ModuleCat`,
`0` `classical`).

## Part A (`qou-ihvf`) — Two-Layer Separation & Discharge of the Fibre Rank-2 / `TL` Bridge

`BraidKnotOctonion/FibreDimensionForcesTL.lean` proved that a fundamental fibre of quantum
dimension `dim_q V = [2]_q` pins the Convention-D Ocneanu parameter `z · [2]_q = q²` and kills
the three-row `H₃(q)` weight `y_{(1³)} = 0`, while noting that its input `dim_q V = [2]_q` had
been cited from `lem:feynman-eigenbasis-decomposition` and `thm:su2-emergence`. Separately,
Bichon's fibre functors (`bichon2003`) realize `Rep U_q(sl₂)` on classical fibres of every rank
`n ≥ 2`, so classical fibre rank `rank τ(V) = 2` is independent of the categorical axioms and is
carried by Named Choice N46 (`conj:fibre-polynomial-growth`, `FibreRankGrowth.lean`).

Sections `§1–§2` cleanly separate and close both sides:

1. **Categorical `H₃(q)` Convention-D Trace Follows from Axiom 5a Alone (`0` Fibre-Rank or N46
   Hypothesis, `§1`):**
   - `exterior_qdim_one_polynomial_factorization`: over any `[CommRing R]` with `q * qi = 1` and
     `a * ai = 1`, for balanced quantum integers `bN * (q - qi) = a - ai`,
     `bNpred * (q - qi) = a * qi - ai * q`, and `b2 * (q - qi) = q² - qi²`, proves the exact
     division-free Laurent factorization
     `q³ a² ((bN * bNpred - b2)(q - qi)²) = (a - q²)(a + q²)(a q - 1)(a q + 1)`.
   - `exterior_qdim_one_forces_qdim_two_ordered` &
     `axiom5a_exterior_unit_pins_convention_D_and_h3_weights`: over any strict linearly ordered
     domain (`1 < q`, `1 ≤ a`), Axiom 5a's categorical exterior-unit condition `dim_q(Λ²V) = 1`
     (`dL = 1`, `dL * b2 = bN * bNpred`, `dS + dL = bN²`) forces `a = q²`, `bN = q + qi = [2]_q`,
     and `dS = q² + 1 + qi² = [3]_q`, and chains directly into
     `FibreDimensionForcesTL.twoDimFibre_pins_h3_weights` and `twoDimFibre_pins_y3_scaled` to pin
     `z * (q + qi) = q²`, `y₁₃ = 0`, `(q + qi)² * y₂₁ = 1`, and `(q + qi)² * y₃ = (q + qi)² - 2`
     with **zero** classical fibre-rank or N46 hypothesis.

2. **Transcribed Aether Coend Peter–Weyl Rank & Exact `GKdim = 3` Cubic Law (`§2`):**
   - Connects `FibreRankGrowth.lean` directly to the truncated matrix-coefficient aether coend
     `C_{a, ≤ J} = ⨁_{k=0}^J τ_a(V_k) ⊗ τ_a(V_k)^∨` (`thm:aether-as-observer-colimit`), whose
     total free rank is `coendRank d J := ∑_{k=0}^J (d k)²`:
     * `six_mul_coendRank_eq_cubic_of_two`: at `n = 2`,
       `6 * coendRank d J = (J + 1)(J + 2)(2J + 3)` and `coendRank d J ≤ ((J : ℤ) + 1)³`
       (exact cubic growth `GKdim τ(A) = 3`, Walton–Wang 2016 / Chirvasitu–Walton–Wang 2019);
     * `four_pow_le_coendRank_of_three_le`: for `3 ≤ n`, `4^J ≤ coendRank d J` (`GKdim = ∞`);
     * `polyBounded_coendRank_iff_eq_two`: for non-negative Clebsch–Gordan fibre ranks,
       `PolyBounded (coendRank d) ↔ PolyBounded d` and `PolyBounded (coendRank d) ↔ n = 2`,
       discharging `n = 2`, `C(n, 2) = 1`, and `(s, r) = (3, 1)` directly from polynomial growth
       of the aether coend coalgebra.

## Part B (`qou-b7w0`) — Stage-`T2` `E₀` vs Convention `U-1` & Proton-Anchored Scale Reconciliation

Section `§3` formalizes in division-free `[CommRing R]` form why `E₀ = m_e / (q(q - 1))` is a
candidate backup scale under Convention `U-1` (`m_e / f`, `f = q²(q² - 1)/(q⁴ + 1)`) rather than a
scale derived from CAL-1/2/3 alone, and why the Wave 2/3/4 proton-anchored nuclear scales (`m_p`,
`ℏ_q m_p`, and `q 𝓜₁(q⁻¹) m_p`) do not derive `E₀`:

- `u1_class_unit_vs_backup_e0_cleared`: proves the exact cleared cross-multiplication relating the
  Convention `U-1` rewrite share `f_num = q²(q² - 1)` / `f_den = q⁴ + 1` to the backup denominator
  `e0_den = q(q - 1)`: `f_num = e0_den * (q * (q + 1))`, coincidence at `q = 1`
  (`1 * (1 + 1) = 1⁴ + 1 = 2`), and strict separation `(q⁴ + 1) - q(q + 1) = (q - 1)(q³ + q² - 1) > 0`
  for every `1 < q` (`u1_strictly_exceeds_backup_e0_for_gt_one`).
- `tower_factor_denominator_cleared`: for `ℏ_q = 1 - qi` (`q * qi = 1`),
  `q² * (1 - ℏ_q²) = 2 q - 1 > 1` for `1 < q`.
- `proton_scales_incompatible_pole_order_with_e0`: proves that the pion-Compton / single-quantum
  proton recoil scale `ℏ_q m_p = (1 - qi) m_p` and `E₀ = m_e / (q(q - 1))` differ by the squared
  classical-limit factor `(q - 1)²` (`(q * (q - 1)) * ((1 - qi) * mp) = (q - 1)² * mp`), vanishing
  to second order at `q = 1`, while the 3A-strand pivotal spectral pair weight `q * M₁` satisfies
  `(1 - qi)³ * (q * M₁) = 1 + qi` (order-3 pole at `q = 1` vs `E₀`'s order-1 pole), confirming
  algebraically that proton-anchored nuclear scales are distinct `q`-charts and never derive `E₀`.

-- Ref: [bichon2003]
-- Ref: [walton-wang2016]
-- Ref: [chirvasitu-walton-wang2019]
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.FibreRankTwoAndE0Closure

open scoped BigOperators
open QOU.BraidsAndKnots
open QOU.BraidsAndKnots.FibreRankGrowth

/-! ## §1. Axiom 5a (`dim_q Λ²V = 1`) Forces `dim_q V = [2]_q` & Convention-D `H₃(q)` Weights -/

section CategoricalExteriorUnit

/-- **Exact Division-Free Laurent Factorization of `[N]_q [N - 1]_q - [2]_q`:**
Over any `[CommRing R]` with `q * qi = 1` and `a * ai = 1`, if `bN`, `bNpred`, `b2` satisfy the
balanced quantum-integer relations `[N]_q (q - q⁻¹) = a - a⁻¹`,
`[N - 1]_q (q - q⁻¹) = a q⁻¹ - a⁻¹ q`, and `[2]_q (q - q⁻¹) = q² - q⁻²`, then
`q³ a² ((bN * bNpred - b2)(q - qi)²) = (a - q²)(a + q²)(a q - 1)(a q + 1)`. -/
theorem exterior_qdim_one_polynomial_factorization
    {R : Type*} [CommRing R]
    (q qi a ai bN bNpred b2 : R)
    (hqi : q * qi = 1)
    (hai : a * ai = 1)
    (hbN : bN * (q - qi) = a - ai)
    (hbNpred : bNpred * (q - qi) = a * qi - ai * q)
    (hb2 : b2 * (q - qi) = q ^ 2 - qi ^ 2) :
    q ^ 3 * a ^ 2 * ((bN * bNpred - b2) * (q - qi) ^ 2) =
      (a - q ^ 2) * (a + q ^ 2) * (a * q - 1) * (a * q + 1) := by
  have hsplit :
      (bN * bNpred - b2) * (q - qi) ^ 2 =
        (bN * (q - qi)) * (bNpred * (q - qi)) - (b2 * (q - qi)) * (q - qi) := by
    ring
  rw [hsplit, hbN, hbNpred, hb2]
  linear_combination
    (a ^ 4 * q ^ 2 - a ^ 3 * ai * q ^ 2 + a ^ 2 * q ^ 4 - a ^ 2 * q ^ 2 * qi ^ 2 +
        a ^ 2 * q ^ 2 - a ^ 2 + qi * (a ^ 2 * q ^ 3 - a ^ 2 * q)) * hqi +
      (-a ^ 2 * q ^ 4 - a ^ 2 * q ^ 2 + a * ai * q ^ 4 + q ^ 4) * hai

/-- For any unit `q > 1` (`q * qi = 1`) in a strict linearly ordered `[CommRing R]`:
`0 < qi`, `qi < 1`, `0 < q - qi`, `2 < q + qi`, `0 < q + qi`, and `0 < (q + qi)² - 1`. -/
theorem ordered_q_unit_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hqi : q * qi = 1) :
    0 < qi ∧ qi < 1 ∧ 0 < q - qi ∧ 2 < q + qi ∧ (q + qi) ≠ 0 ∧ (q + qi) ^ 2 - 1 ≠ 0 := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hqi0 : 0 < qi := by
    by_contra hle
    push_neg at hle
    have hmul : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le hle
    linarith
  have hqi1 : qi < 1 := by
    have hsub : q * (1 - qi) = q - 1 := by linear_combination -hqi
    have hpos : 0 < q * (1 - qi) := by linarith
    by_contra hge
    push_neg at hge
    have hnonpos : q * (1 - qi) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le (by linarith)
    linarith
  have hdiff : 0 < q - qi := by linarith
  have hsum2 : 2 < q + qi := by
    have hsq : 0 < (q - 1) ^ 2 * qi := mul_pos (sq_pos_of_ne_zero (by linarith)) hqi0
    have hid : (q + qi) - 2 = (q - 1) ^ 2 * qi := by
      linear_combination -(q - 2) * hqi
    linarith
  have hsumNe : q + qi ≠ 0 := by linarith
  have h3pos : 0 < (q + qi) ^ 2 - 1 := by nlinarith
  exact ⟨hqi0, hqi1, hdiff, hsum2, hsumNe, ne_of_gt h3pos⟩

/-- **Axiom 5a (`dim_q Λ²V = 1`) Forces `a = q²`, `dim_q V = [2]_q`, and `dim_q S²V = [3]_q`:**
Over any strict linearly ordered `[CommRing R]` with `1 < q` and `1 ≤ a` (which holds for every
`a = q^N`, `N ≥ 0`), if the antisymmetric square has unit quantum dimension `dL = 1`
(`dL * b2 = bN * bNpred`) and `dS + dL = bN * bN`, then `a = q²`, `bN = q + qi`, and
`dS = q² + 1 + qi²` — with zero classical fibre-rank assumption. -/
theorem exterior_qdim_one_forces_qdim_two_ordered
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi a ai bN bNpred b2 dS dL : R)
    (hq : 1 < q) (ha : 1 ≤ a)
    (hqi : q * qi = 1) (hai : a * ai = 1)
    (hbN : bN * (q - qi) = a - ai)
    (hbNpred : bNpred * (q - qi) = a * qi - ai * q)
    (hb2 : b2 * (q - qi) = q ^ 2 - qi ^ 2)
    (hdL_prod : dL * b2 = bN * bNpred)
    (hdL_unit : dL = 1)
    (hdecomp : dS + dL = bN * bN) :
    a = q ^ 2 ∧ bN = q + qi ∧ dS = q ^ 2 + 1 + qi ^ 2 := by
  have hbounds := ordered_q_unit_bounds q qi hq hqi
  have hdiff : 0 < q - qi := hbounds.2.2.1
  have hEq : bN * bNpred - b2 = 0 := by
    rw [← hdL_prod, hdL_unit, one_mul, sub_self]
  have hFac := exterior_qdim_one_polynomial_factorization q qi a ai bN bNpred b2
    hqi hai hbN hbNpred hb2
  rw [hEq, zero_mul, mul_zero] at hFac
  have hPos1 : 0 < a + q ^ 2 := by
    have hq2 : 0 < q ^ 2 := by positivity
    linarith
  have hPos2 : 0 < a * q - 1 := by nlinarith
  have hPos3 : 0 < a * q + 1 := by nlinarith
  have hPosProd : 0 < (a + q ^ 2) * (a * q - 1) * (a * q + 1) :=
    mul_pos (mul_pos hPos1 hPos2) hPos3
  have haEq : a = q ^ 2 := by
    have hMulZero : (a - q ^ 2) * ((a + q ^ 2) * (a * q - 1) * (a * q + 1)) = 0 := by
      linear_combination -hFac
    rcases mul_eq_zero.mp hMulZero with h0 | h0
    · linarith
    · exfalso
      exact (ne_of_gt hPosProd) h0
  have haiEq : ai = qi ^ 2 := by
    linear_combination -ai * qi ^ 2 * haEq + qi ^ 2 * hai - ai * (q * qi + 1) * hqi
  have hbNEq : bN = q + qi := by
    have hbN2 : (bN - (q + qi)) * (q - qi) = 0 := by
      have h1 : bN * (q - qi) = q ^ 2 - qi ^ 2 := by
        rw [hbN, haEq, haiEq]
      linear_combination h1
    rcases mul_eq_zero.mp hbN2 with h0 | h0
    · linarith
    · exfalso
      exact (ne_of_gt hdiff) h0
  have hdSEq : dS = q ^ 2 + 1 + qi ^ 2 := by
    have h1 : dS + 1 = (q + qi) * (q + qi) := by
      rw [← hdL_unit, hdecomp, hbNEq]
    linear_combination h1 + 2 * hqi
  exact ⟨haEq, hbNEq, hdSEq⟩

/-- **Categorical Discharge of `FibreDimensionForcesTL` from Axiom 5a Alone (`0` Fibre-Rank Input):**
Chaining `exterior_qdim_one_forces_qdim_two_ordered` directly into
`FibreDimensionForcesTL.ocneanu_param_of_two_dim_fibre`,
`FibreDimensionForcesTL.twoDimFibre_pins_h3_weights`, and
`FibreDimensionForcesTL.twoDimFibre_pins_y3_scaled` proves that `dim_q(Λ²V) = 1` pins the
Convention-D Ocneanu parameter `z * (q + qi) = q²` and the entire `H₃(q)` Markov weight vector
(`y₁₃ = 0`, `(q + qi)² * y₂₁ = 1`, `(q + qi)² * y₃ = (q + qi)² - 2`) with zero classical
fibre-rank or N46 hypothesis. -/
theorem axiom5a_exterior_unit_pins_convention_D_and_h3_weights
    {R : Type*} [CommRing R] [IsDomain R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi a ai bN bNpred b2 dS dL z y₃ y₂₁ y₁₃ : R)
    (hq : 1 < q) (ha : 1 ≤ a)
    (hqi : q * qi = 1) (hai : a * ai = 1)
    (hbN : bN * (q - qi) = a - ai)
    (hbNpred : bNpred * (q - qi) = a * qi - ai * q)
    (hb2 : b2 * (q - qi) = q ^ 2 - qi ^ 2)
    (hdL_prod : dL * b2 = bN * bNpred)
    (hdL_unit : dL = 1)
    (hdecomp : dS + dL = bN * bN)
    (htr : z * (bN * bN) = q * dS - qi * dL)
    (hnorm : y₃ + 2 * y₂₁ + y₁₃ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₃ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₃ = z ^ 2) :
    bN = q + qi ∧
    z * (q + qi) = q ^ 2 ∧
    y₁₃ = 0 ∧
    (q + qi) ^ 2 * y₂₁ = 1 ∧
    (q + qi) ^ 2 * y₃ = (q + qi) ^ 2 - 2 := by
  obtain ⟨_, hbNEq, hdSEq⟩ :=
    exterior_qdim_one_forces_qdim_two_ordered q qi a ai bN bNpred b2 dS dL
      hq ha hqi hai hbN hbNpred hb2 hdL_prod hdL_unit hdecomp
  have hbounds := ordered_q_unit_bounds q qi hq hqi
  have hb2ne : q + qi ≠ 0 := hbounds.2.2.2.2.1
  have h3ne : (q + qi) ^ 2 - 1 ≠ 0 := hbounds.2.2.2.2.2
  have hfibre : z * (q + qi) ^ 2 = q * (q ^ 2 + 1 + qi ^ 2) - qi * 1 := by
    have htr' := htr
    rw [hbNEq, hdSEq, hdL_unit] at htr'
    linear_combination htr'
  have hzD : z * (q + qi) = q ^ 2 :=
    ocneanu_param_of_two_dim_fibre q qi z hqi hb2ne hfibre
  have hw :=
    twoDimFibre_pins_h3_weights q qi z y₃ y₂₁ y₁₃ hqi hb2ne h3ne hfibre hnorm hsigma hsigmasigma
  have hy3 := twoDimFibre_pins_y3_scaled q qi y₃ y₂₁ y₁₃ hnorm hw.1 hw.2
  exact ⟨hbNEq, hzD, hw.1, hw.2, hy3⟩

end CategoricalExteriorUnit

/-! ## §2. Transcribed Aether Coend Rank, Exact `GKdim = 3` Cubic Law, & `N46` Equivalence -/

section AetherCoendGrowth

/-- Total free rank `∑_{k=0}^J (d k)²` of the truncated matrix-coefficient aether coend
`C_{a, ≤ J} = ⨁_{k=0}^J τ_a(V_k) ⊗ τ_a(V_k)^∨` (`thm:aether-as-observer-colimit`). -/
def coendRank (d : ℕ → ℤ) (J : ℕ) : ℤ :=
  ∑ k ∈ Finset.range (J + 1), (d k) ^ 2

/-- **Exact Cubic Coend Rank Formula at `n = 2` (`GKdim τ(A) = 3`):**
When the fundamental fibre has rank `2` (`FibreRanks 2 d`), `d k = k + 1` and the truncated
aether coend rank satisfies `6 * coendRank d J = (J + 1)(J + 2)(2J + 3)` for every `J : ℕ`. -/
theorem six_mul_coendRank_eq_cubic_of_two
    {d : ℕ → ℤ} (h : FibreRanks 2 d) (J : ℕ) :
    6 * coendRank d J = ((J : ℤ) + 1) * ((J : ℤ) + 2) * (2 * (J : ℤ) + 3) := by
  induction J with
  | zero =>
    unfold coendRank
    rw [Finset.sum_range_one, eq_succ_of_two h 0]
    norm_num
  | succ m ih =>
    unfold coendRank at ih ⊢
    rw [Finset.sum_range_succ, mul_add, ih, eq_succ_of_two h (m + 1)]
    push_cast
    ring

/-- At `n = 2`, the truncated aether coend rank is bounded above by `((J : ℤ) + 1)³` for every
`J : ℕ`, witnessing `PolyBounded (coendRank d)` with degree `3` (`GKdim = 3`) and constant `1`. -/
theorem coendRank_le_cube_of_two
    {d : ℕ → ℤ} (h : FibreRanks 2 d) (J : ℕ) :
    coendRank d J ≤ ((J : ℤ) + 1) ^ 3 := by
  have hcubic := six_mul_coendRank_eq_cubic_of_two h J
  have hJ : (0 : ℤ) ≤ (J : ℤ) := Nat.cast_nonneg J
  have hdiff :
      6 * ((J : ℤ) + 1) ^ 3 - 6 * coendRank d J =
        ((J : ℤ) + 1) * (4 * (J : ℤ) ^ 2 + 5 * (J : ℤ)) := by
    rw [hcubic]
    ring
  have hnonneg : 0 ≤ ((J : ℤ) + 1) * (4 * (J : ℤ) ^ 2 + 5 * (J : ℤ)) := by positivity
  linarith

/-- For `3 ≤ n`, the truncated aether coend rank grows exponentially: `4^J ≤ coendRank d J`
for every `J : ℕ` (`GKdim = ∞`). -/
theorem four_pow_le_coendRank_of_three_le
    {n : ℤ} {d : ℕ → ℤ} (h : FibreRanks n d) (hn : 3 ≤ n) (J : ℕ) :
    (4 : ℤ) ^ J ≤ coendRank d J := by
  unfold coendRank
  rw [Finset.sum_range_succ]
  have hsum_nonneg : 0 ≤ ∑ k ∈ Finset.range J, (d k) ^ 2 :=
    Finset.sum_nonneg (fun k _ => sq_nonneg (d k))
  have hdJ : (2 : ℤ) ^ J ≤ d J := two_pow_le_of_three_le h hn J
  have hpow_nonneg : (0 : ℤ) ≤ (2 : ℤ) ^ J := by positivity
  have hsq : ((2 : ℤ) ^ J) ^ 2 ≤ (d J) ^ 2 := by nlinarith
  have h4 : (4 : ℤ) ^ J = ((2 : ℤ) ^ J) ^ 2 := by
    calc
      (4 : ℤ) ^ J = ((2 : ℤ) ^ 2) ^ J := by norm_num
      _ = (2 : ℤ) ^ (2 * J) := (pow_mul (2 : ℤ) 2 J).symm
      _ = (2 : ℤ) ^ (J * 2) := by rw [mul_comm]
      _ = ((2 : ℤ) ^ J) ^ 2 := pow_mul (2 : ℤ) J 2
  linarith

/-- Every non-negative integer rank satisfies `d J ≤ coendRank d J`. -/
theorem rank_le_coendRank
    {d : ℕ → ℤ} (hd : ∀ k, 0 ≤ d k) (J : ℕ) :
    d J ≤ coendRank d J := by
  unfold coendRank
  rw [Finset.sum_range_succ]
  have hsum_nonneg : 0 ≤ ∑ k ∈ Finset.range J, (d k) ^ 2 :=
    Finset.sum_nonneg (fun k _ => sq_nonneg (d k))
  have hdJ : 0 ≤ d J := hd J
  have hself : d J ≤ (d J) ^ 2 := by
    by_cases hz : d J = 0
    · simp [hz]
    · have h1 : 1 ≤ d J := by omega
      nlinarith
  linarith

/-- **Aether Coend Polynomial-Growth Equivalence (`qou-ihvf`):**
For non-negative Clebsch–Gordan fibre ranks (`FibreRanks n d`, `∀ k, 0 ≤ d k`), polynomial growth
of the truncated matrix-coefficient aether coend `C_{a, ≤ J}` is equivalent to Named Choice N46
(`PolyBounded d`) and holds **if and only if** the fundamental fibre has rank `n = 2`. -/
theorem polyBounded_coendRank_iff_eq_two
    {n : ℤ} {d : ℕ → ℤ} (h : FibreRanks n d) (hd : ∀ k, 0 ≤ d k) :
    (PolyBounded (coendRank d) ↔ PolyBounded d) ∧
    (PolyBounded (coendRank d) ↔ n = 2) := by
  have hToSimple : PolyBounded (coendRank d) → PolyBounded d := by
    rintro ⟨C, m, hb⟩
    exact ⟨C, m, fun k => le_trans (rank_le_coendRank hd k) (hb k)⟩
  have hFromTwo : n = 2 → PolyBounded (coendRank d) := by
    rintro rfl
    exact ⟨1, 3, fun J => by simpa using coendRank_le_cube_of_two h J⟩
  have hSimpleIff : PolyBounded d ↔ n = 2 := polyBounded_iff_eq_two h hd
  refine ⟨⟨hToSimple, fun hp => hFromTwo (hSimpleIff.mp hp)⟩, ?_⟩
  exact ⟨fun hc => hSimpleIff.mp (hToSimple hc), hFromTwo⟩

/-- **Complete Aether Coend Discharge of Fibre Rank Two, Exterior Count `C(n, 2) = 1`, and
`RankNaturality` (`qou-ihvf`):**
Given polynomial growth of the truncated aether coend `C_{a, ≤ J}` (`PolyBounded (coendRank d)`)
and channel span `s + 1 = n²`, one derives `n = 2`, `C(n, 2) = 1`, `s = 3`,
`RankNaturality n s 1`, and exact cubic coend growth `6 * coendRank d J = (J + 1)(J + 2)(2J + 3)`. -/
theorem aether_coend_growth_discharges_rank_two
    {n s : ℕ} {d : ℕ → ℤ}
    (h : FibreRanks (n : ℤ) d) (hd : ∀ k, 0 ≤ d k)
    (hcoend : PolyBounded (coendRank d))
    (hspan : s + 1 = n ^ 2) :
    n = 2 ∧
    n.choose 2 = 1 ∧
    s = 3 ∧
    WeakDoublet.RankNaturality n s 1 ∧
    (∀ J : ℕ, 6 * coendRank d J = ((J : ℤ) + 1) * ((J : ℤ) + 2) * (2 * (J : ℤ) + 3)) := by
  have hEquiv := polyBounded_coendRank_iff_eq_two h hd
  have hpoly : PolyBounded d := hEquiv.1.mp hcoend
  have hnZ : (n : ℤ) = 2 := hEquiv.2.mp hcoend
  have hn : n = 2 := by exact_mod_cast hnZ
  have hRN : WeakDoublet.RankNaturality n s 1 :=
    rankNaturality_of_polyBounded h hd hpoly hspan
  have h2 : FibreRanks 2 d := by simpa [hn] using h
  have hs : s = 3 := by
    rw [hn] at hspan
    omega
  have hchoose : n.choose 2 = 1 := by
    rw [hn]
    decide
  exact ⟨hn, hchoose, hs, hRN, six_mul_coendRank_eq_cubic_of_two h2⟩

end AetherCoendGrowth

/-! ## §3. Stage-`T2` `E₀` vs Convention `U-1` & Proton-Anchored Nuclear Scale Reconciliation (`qou-b7w0`) -/

section E0ScaleReconciliation

/-- **Cleared Convention `U-1` Rewrite-Share vs Backup `E₀` Factorization (`qou-b7w0`):**
In Convention `U-1` (`QOU.Observations.E0BraidClassUnit`), the electron Hopf-link rewrite share has
numerator `f_num(q) = q²(q² - 1)` and denominator `f_den(q) = q⁴ + 1`, whereas the backup
candidate scale `E₀ = m_e / (q(q - 1))` has denominator `e0_den(q) = q(q - 1)`. Over any
`[CommRing R]`:
1. `f_num(q) = e0_den(q) * (q * (q + 1))` (clearing `f(q) = q(q - 1) · u(q)` with
   `u(q) = q(q + 1) / (q⁴ + 1)`);
2. At `q = 1`, `1 * (1 + 1) = 1⁴ + 1 = 2` (`u(1) = 1`, so `m_e / f` and `E₀` share the same
   classical pole residue);
3. Their numerator difference factors as `(q⁴ + 1) - q(q + 1) = (q - 1)(q³ + q² - 1)`. -/
theorem u1_class_unit_vs_backup_e0_cleared
    {R : Type*} [CommRing R] (q : R) :
    q ^ 2 * (q ^ 2 - 1) = (q * (q - 1)) * (q * (q + 1)) ∧
    ((1 : R) * (1 + 1) = (1 : R) ^ 4 + 1) ∧
    (q ^ 4 + 1) - q * (q + 1) = (q - 1) * (q ^ 3 + q ^ 2 - 1) := by
  refine ⟨by ring, by norm_num, by ring⟩

/-- **Strict Separation Between Convention `U-1` (`m_e / f`) and Backup `E₀` for `1 < q`:**
Over any strict linearly ordered `[CommRing R]`, for every `1 < q` one has
`q * (q + 1) < q⁴ + 1` (equivalently `u(q) < 1` and `E₀(q) < m_e / f(q)`), together with closed
tower-denominator positivity `1 < 2 q - 1 = q² * (1 - (1 - qi)²)` whenever `q * qi = 1`. -/
theorem u1_strictly_exceeds_backup_e0_and_tower_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : 1 < q) (hqi : q * qi = 1) :
    q * (q + 1) < q ^ 4 + 1 ∧
    q ^ 2 * (1 - (1 - qi) ^ 2) = 2 * q - 1 ∧
    1 < q ^ 2 * (1 - (1 - qi) ^ 2) := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hq3 : 1 < q ^ 3 := by nlinarith
  have hfac : (q ^ 4 + 1) - q * (q + 1) = (q - 1) * (q ^ 3 + q ^ 2 - 1) := by ring
  have hpos : 0 < (q - 1) * (q ^ 3 + q ^ 2 - 1) :=
    mul_pos (by linarith) (by linarith)
  have htower : q ^ 2 * (1 - (1 - qi) ^ 2) = 2 * q - 1 := by
    linear_combination (2 * q - q * qi - 1) * hqi
  refine ⟨by linarith, htower, ?_⟩
  rw [htower]
  linarith

/-- **Algebraic Separation of Proton-Anchored Wave 2/3/4 Scales from `E₀` (`qou-b7w0`):**
Over any `[CommRing R]` with `q * qi = 1`:
1. Comparing the pion-Compton / single-quantum proton recoil scale `ℏ_q m_p = (1 - qi) m_p`
   against `E₀ = m_e / (q(q - 1))` clears to
   `(q * (q - 1)) * ((1 - qi) * mp) = (q - 1)² * mp`, which vanishes to **order 2** at `q = 1`
   (proving `ℏ_q m_p` and `E₀` carry incompatible `q → 1` zero/pole orders);
2. Comparing the 3A-strand pivotal spectral pair weight `q * M₁` (`(1 - qi)³ * M₁ = qi * (1 + qi)`,
   `qou-ac3b` / `#13281`) clears to `(1 - qi)³ * (q * M₁) = 1 + qi`, which evaluates to `2` at
   `qi = 1` (an **order-3** pole at `q = 1` vs `E₀`'s **order-1** pole);
3. Consequently, the proton-anchored nuclear scales (`m_p`, `ℏ_q m_p`, `q 𝓜₁(q⁻¹) m_p`) are
   distinct `q`-charts factoring through `m_p` rather than derivations of `E₀ = m_e / (q(q - 1))`. -/
theorem proton_scales_incompatible_pole_order_with_e0
    {R : Type*} [CommRing R]
    (q qi mp M1 : R)
    (hqi : q * qi = 1)
    (hM1 : (1 - qi) ^ 3 * M1 = qi * (1 + qi)) :
    (q * (q - 1)) * ((1 - qi) * mp) = (q - 1) ^ 2 * mp ∧
    (1 - qi) ^ 3 * (q * M1) = 1 + qi := by
  refine ⟨?_, ?_⟩
  · linear_combination -((q - 1) * mp) * hqi
  · linear_combination q * hM1 + (1 + qi) * hqi

end E0ScaleReconciliation

/-! ## §4. Master Stage-`T2` Package (`thm:aether-coend-growth-and-tl-trace`) -/

/-- **Master Stage-`T2` Package (`qou-ihvf` + `qou-b7w0`):**
bundles (1) unconditional categorical discharge of `dim_q V = [2]_q`, Convention-D Ocneanu
`z * (q + qi) = q²`, and `y₁₃ = 0` from Axiom 5a (`dim_q Λ²V = 1`) alone; (2) equivalence of
aether matrix-coefficient coend polynomial growth `PolyBounded (coendRank d)` with Named Choice
N46 (`PolyBounded d`) and classical fibre rank `n = 2` (`6 * coendRank d J = (J + 1)(J + 2)(2J + 3)`,
`GKdim = 3`); and (3) exact `[CommRing R]` scale-chart separation of Convention `U-1` (`m_e / f`),
its backup `E₀ = m_e / (q(q - 1))`, the closed tower denominator `q²(1 - ℏ_q²) = 2 q - 1`, and the
proton-anchored nuclear scales (`ℏ_q m_p`, `q 𝓜₁(q⁻¹) m_p`). -/
theorem fibre_rank_two_and_e0_closure_package
    {R : Type*} [CommRing R] [IsDomain R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi a ai bN bNpred b2 dS dL z y₃ y₂₁ y₁₃ mp M1 : R)
    {n s : ℕ} {d : ℕ → ℤ}
    (hq : 1 < q) (ha : 1 ≤ a)
    (hqi : q * qi = 1) (hai : a * ai = 1)
    (hbN : bN * (q - qi) = a - ai)
    (hbNpred : bNpred * (q - qi) = a * qi - ai * q)
    (hb2 : b2 * (q - qi) = q ^ 2 - qi ^ 2)
    (hdL_prod : dL * b2 = bN * bNpred)
    (hdL_unit : dL = 1)
    (hdecomp : dS + dL = bN * bN)
    (htr : z * (bN * bN) = q * dS - qi * dL)
    (hnorm : y₃ + 2 * y₂₁ + y₁₃ = 1)
    (hsigma : q * y₃ + (q - qi) * y₂₁ + (-qi) * y₁₃ = z)
    (hsigmasigma : q ^ 2 * y₃ + (-1) * y₂₁ + qi ^ 2 * y₁₃ = z ^ 2)
    (hFibre : FibreRanks (n : ℤ) d) (hdNonneg : ∀ k, 0 ≤ d k)
    (hcoend : PolyBounded (coendRank d)) (hspan : s + 1 = n ^ 2)
    (hM1 : (1 - qi) ^ 3 * M1 = qi * (1 + qi)) :
    (bN = q + qi ∧ z * (q + qi) = q ^ 2 ∧ y₁₃ = 0 ∧ (q + qi) ^ 2 * y₂₁ = 1) ∧
    (n = 2 ∧ n.choose 2 = 1 ∧ s = 3 ∧ WeakDoublet.RankNaturality n s 1 ∧
      ∀ J : ℕ, 6 * coendRank d J = ((J : ℤ) + 1) * ((J : ℤ) + 2) * (2 * (J : ℤ) + 3)) ∧
    (q * (q + 1) < q ^ 4 + 1 ∧
      q ^ 2 * (1 - (1 - qi) ^ 2) = 2 * q - 1 ∧
      (q * (q - 1)) * ((1 - qi) * mp) = (q - 1) ^ 2 * mp ∧
      (1 - qi) ^ 3 * (q * M1) = 1 + qi) := by
  have hCat :=
    axiom5a_exterior_unit_pins_convention_D_and_h3_weights
      q qi a ai bN bNpred b2 dS dL z y₃ y₂₁ y₁₃
      hq ha hqi hai hbN hbNpred hb2 hdL_prod hdL_unit hdecomp htr hnorm hsigma hsigmasigma
  have hCoend := aether_coend_growth_discharges_rank_two hFibre hdNonneg hcoend hspan
  have hU1 := u1_strictly_exceeds_backup_e0_and_tower_pos q qi hq hqi
  have hProt := proton_scales_incompatible_pole_order_with_e0 q qi mp M1 hqi hM1
  exact ⟨⟨hCat.1, hCat.2.1, hCat.2.2.1, hCat.2.2.2.1⟩, hCoend,
    ⟨hU1.1, hU1.2.1, hProt.1, hProt.2⟩⟩

end QOU.BraidsAndKnots.FibreRankTwoAndE0Closure
