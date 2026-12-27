/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

/-!
# Wave-5 Zero-Fit Anomalous Magnetic Moments (`a_e`, `a_μ^{QED+EW}`) & Top-Quark Total Width (`Γ_t`)

Pure Stage-T2 (`[CommRing R]` / `[LinearOrder K] [IsStrictOrderedRing K]`) algebraic bridge
formalizing the exact denominator-cleared QED/EW anomalous magnetic moment relations and
Jeżabek–Kühn top-quark decay width identities atop QOU's zero-fit inputs:
- Form C Bloch `B_3` two-loop fine-structure constant `1/α = 137.0359991737` (`PR #18950`),
- promoted custodial `σ = -1` electroweak VEV `v_weak = 246.2196436 GeV` (`PR #18946`),
- custodial 1-loop Bring–Goldstone Higgs mass `m_H = 125.1930 GeV` (`PR #18929`),
- 2-loop Pendleton–Ross top pole mass `m_t = 172.5135 GeV` (`PR #18944`),
- 2-loop ACFW / Plancherel `W` mass `M_W = 80.35526 GeV` (`PR #18954`),
- Bring-curve CKM `|V_{tb}| = 0.999188` (`PR #18921`).

## Main Theorems (19 Theorems, Zero `sorry`, Zero `[Field]`, Zero `ℝ`/`ℂ`/`ℚ`, Zero `Matrix`, Zero `Classical`)

### Section 1: Universal QED Series (`a_e`, `a_μ`) — Schwinger, Petermann–Sommerfield, Laporta–Remiddi
1. `schwinger_petermann_cleared_identity`: Exact cleared 3-loop factorization.
2. `schwinger_positive_and_petermann_reduces_below_schwinger`: `0 < a_2L < a_1L` whenever
   `A_2 < 0` and `0 < 1 + 2 A_2 x`.
3. `qed_3loop_alternating_bracket`: For `A_2 < 0`, `A_3 > 0`, `A_2 + A_3 x < 0`,
   strict alternating bracket `0 < a_2L < a_3L < a_1L`.

### Section 2: Electroweak Anomalous Magnetic Moments (`a_e^{EW}`, `a_μ^{EW}`)
4. `lepton_mass_scaling_a_ew_ratio`: Exact quadratic mass scaling `m_μ² a_e^{EW} = m_e² a_μ^{EW}`.
5. `amu_ew_one_loop_strictly_positive`: Unconditional positivity `0 < a_ℓ^{EW,(1)}` and lower bound
   `5 m_ℓ² ≤ 48 p² v² a_ℓ^{EW,(1)}` for EVERY `s_W²` in any ordered commutative ring.
6. `amu_ew_quarter_angle_minimum`: The 1-loop EW bracket attains its minimum `5` iff `4 s_W² = 1`.
7. `amu_ew_higgs_one_loop_positive`: 1-loop Higgs contribution `a_μ^{H,(1)} > 0` whenever `6 L > 7`.
8. `amu_ew_two_loop_reduces_one_loop`: Negative 2-loop Czarnecki–Krause–Marciano shift strictly
   lowers `a_μ^{EW}` below 1-loop while keeping `a_μ^{EW,(1+2L)} > 0`.
9. `amu_decomposition_transparency`: Exact linear HVP/HLbL separation preserving `a_μ^{QED} + a_μ^{EW}`.

### Section 3: Top-Quark Total Width `Γ_t` (`t → W⁺ b`) & Jeżabek–Kühn Phase Space
10. `jk_phase_space_expansion_and_factor`: `jkPhaseSpace y = (1 - y)² (1 + 2 y) = 1 - 3 y² + 2 y³`.
11. `jk_phase_space_positive_on_unit_interval`: `0 < jkPhaseSpace y < 1` for all `0 < y < 1`.
12. `jk_phase_space_difference_identity`: Pure `[CommRing R]` positive-factor difference identity.
13. `jk_phase_space_strictly_decreasing`: Strict monotonicity `0 < y₁ < y₂ < 1 → f(y₂) < f(y₁)`.
14. `jk_finite_mb_reduces_to_massless`: Exact `z = m_b²/m_t² → 0` reduction of Källén & matrix factors.
15. `top_width_born_sqrt2_cancellation`: Exact `√2` cancellation under `G_F (√2 v²) = 1`.
16. `top_width_born_positive_and_monotone`: `Γ_t^{Born} > 0`, strictly increasing in `|V_{tb}|²`,
    strictly decreasing in `y = M_W² / m_t²`.
17. `top_width_qcd_correction_reduces_born`: Jeżabek–Kühn 1-loop QCD strictly reduces `0 < Γ_NLO < Γ_Born`.
18. `top_width_helicity_fractions_sum_one`: Exact Born `W`-helicity sum `f_0 + f_L = 1` and
    longitudinal dominance `f_L < f_0` whenever `0 < 2 y < 1`.
19. `LeptonGMinus2AndTopWidthBridge` & `wave5_lepton_g2_and_top_width_consequences`: Conditional
    zero-fit bridge carrier (`§3b-cond`, NO global instance).

Audit: `docs/audits/2026-12-24-wave5-ae-amu-top-width-precision.md`
Probe: `computations/standard_model/lepton_gminus2_and_top_width_bridge_probe.py`
-/

set_option autoImplicit false

namespace QOU.StandardModel.LeptonGMinus2AndTopWidthBridge

/-! ## Section 1: Universal QED Series (Schwinger, Petermann–Sommerfield, Laporta–Remiddi) -/

section QedSeries

/-- **Cleared 3-loop QED anomalous magnetic moment factorization (`[CommRing R]`):**
With `x = α / π` and `2 a_3 = x + 2 A_2 x² + 2 A_3 x³`, `2 a_3 = x (1 + 2 A_2 x + 2 A_3 x²)`. -/
theorem schwinger_petermann_cleared_identity {R : Type*} [CommRing R]
    (x A2 A3 a3 : R) (ha3 : 2 * a3 = x + 2 * A2 * x ^ 2 + 2 * A3 * x ^ 3) :
    2 * a3 = x * (1 + 2 * A2 * x + 2 * A3 * x ^ 2) := by
  linear_combination ha3

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Schwinger positivity & Petermann–Sommerfield 2-loop reduction (`[IsStrictOrderedRing K]`):**
With `2 a_1 = x` (`x = α/π > 0`) and `2 a_2 = x + 2 A_2 x²` where `A_2 < 0` and `0 < 1 + 2 A_2 x`,
necessarily `0 < a_2 < a_1`. -/
theorem schwinger_positive_and_petermann_reduces_below_schwinger (x A2 a1 a2 : K)
    (hx : 0 < x) (hA2 : A2 < 0) (hdom : 0 < 1 + 2 * A2 * x)
    (h1 : 2 * a1 = x) (h2 : 2 * a2 = x + 2 * A2 * x ^ 2) :
    0 < a2 ∧ a2 < a1 := by
  have h2a2 : 0 < 2 * a2 := by
    have e : 2 * a2 = x * (1 + 2 * A2 * x) := by linear_combination h2
    rw [e]; exact mul_pos hx hdom
  have hdiff : 2 * (a1 - a2) = (-2 * A2) * x ^ 2 := by linear_combination h1 - h2
  have hpos : 0 < 2 * (a1 - a2) := by
    rw [hdiff]
    exact mul_pos (by linarith) (sq_pos_of_pos hx)
  exact ⟨by linarith, by linarith⟩

/-- **Exact 3-loop alternating QED bracket (`0 < a_2L < a_3L < a_1L`):**
When `A_2 < 0` (Petermann–Sommerfield), `A_3 > 0` (Laporta–Remiddi), `0 < 1 + 2 A_2 x`, and
`A_2 + A_3 x < 0`, the 3-loop value lies strictly between the 2-loop and 1-loop Schwinger values. -/
theorem qed_3loop_alternating_bracket (x A2 A3 a1 a2 a3 : K)
    (hx : 0 < x) (hA2 : A2 < 0) (hA3 : 0 < A3)
    (hdom : 0 < 1 + 2 * A2 * x) (hnet : A2 + A3 * x < 0)
    (h1 : 2 * a1 = x) (h2 : 2 * a2 = x + 2 * A2 * x ^ 2)
    (h3 : 2 * a3 = x + 2 * A2 * x ^ 2 + 2 * A3 * x ^ 3) :
    0 < a2 ∧ a2 < a3 ∧ a3 < a1 := by
  have ⟨h2pos, _⟩ := schwinger_positive_and_petermann_reduces_below_schwinger x A2 a1 a2 hx hA2 hdom h1 h2
  have h32 : 2 * (a3 - a2) = 2 * A3 * x ^ 3 := by linear_combination h3 - h2
  have h32pos : 0 < 2 * (a3 - a2) := by
    rw [h32]
    exact mul_pos (mul_pos (by norm_num) hA3) (pow_pos hx 3)
  have h13 : 2 * (a1 - a3) = (-2 * (A2 + A3 * x)) * x ^ 2 := by linear_combination h1 - h3
  have h13pos : 0 < 2 * (a1 - a3) := by
    rw [h13]
    exact mul_pos (by linarith) (sq_pos_of_pos hx)
  exact ⟨h2pos, by linarith, by linarith⟩

end QedSeries

/-! ## Section 2: Electroweak Anomalous Magnetic Moments (`a_e^{EW}`, `a_μ^{EW}`) -/

section ElectroweakGMinus2

/-- **Exact quadratic lepton-mass scaling of 1-loop EW `a_ℓ^{EW}` (`[CommRing R]`):**
If `48 p² v² a_e = m_e² (5 + (1 - 4 s)²)` and `48 p² v² a_μ = m_μ² (5 + (1 - 4 s)²)`,
then `48 p² v² (m_μ² a_e - m_e² a_μ) = 0`, so `m_μ² a_e = m_e² a_μ` whenever `48 p² v²` is regular. -/
theorem lepton_mass_scaling_a_ew_ratio {R : Type*} [CommRing R]
    (p v s me mmu ae amu : R)
    (he : 48 * p ^ 2 * v ^ 2 * ae = me ^ 2 * (5 + (1 - 4 * s) ^ 2))
    (hmu : 48 * p ^ 2 * v ^ 2 * amu = mmu ^ 2 * (5 + (1 - 4 * s) ^ 2)) :
    48 * p ^ 2 * v ^ 2 * (mmu ^ 2 * ae - me ^ 2 * amu) = 0 := by
  linear_combination mmu ^ 2 * he - me ^ 2 * hmu

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Unconditional positivity and lower bound of 1-loop EW `a_ℓ^{EW,(1)}`:**
For EVERY `s : K`, `5 + (1 - 4 s)² ≥ 5 > 0`, so whenever `0 < p`, `0 < v`, `0 < m_ℓ`,
the cleared 1-loop EW anomalous magnetic moment `48 p² v² a_EW = m_ℓ² (5 + (1 - 4 s)²)`
satisfies `0 < a_EW` and `5 m_ℓ² ≤ 48 p² v² a_EW`. -/
theorem amu_ew_one_loop_strictly_positive (p v s ml aEW : K)
    (hp : 0 < p) (hv : 0 < v) (hml : 0 < ml)
    (hEW : 48 * p ^ 2 * v ^ 2 * aEW = ml ^ 2 * (5 + (1 - 4 * s) ^ 2)) :
    0 < aEW ∧ 5 * ml ^ 2 ≤ 48 * p ^ 2 * v ^ 2 * aEW := by
  have hbr : 5 ≤ 5 + (1 - 4 * s) ^ 2 := by
    have hsq : 0 ≤ (1 - 4 * s) ^ 2 := sq_nonneg _
    linarith
  have hml2 : 0 < ml ^ 2 := sq_pos_of_pos hml
  have hden : 0 < 48 * p ^ 2 * v ^ 2 := by positivity
  have hlb : 5 * ml ^ 2 ≤ 48 * p ^ 2 * v ^ 2 * aEW := by
    rw [hEW]
    have hmul := mul_le_mul_of_nonneg_left hbr hml2.le
    linarith
  have hpos_prod : 0 < 48 * p ^ 2 * v ^ 2 * aEW := by linarith
  have ha_pos : 0 < aEW := by
    rcases le_or_gt aEW 0 with hle | hgt
    · have hnp : 48 * p ^ 2 * v ^ 2 * aEW ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · exact hgt
  exact ⟨ha_pos, hlb⟩

/-- **Exact quarter-angle minimum of the 1-loop EW bracket:**
`5 + (1 - 4 s)² = 5 ↔ 4 s = 1` over any ordered commutative ring. -/
theorem amu_ew_quarter_angle_minimum (s : K) :
    5 + (1 - 4 * s) ^ 2 = 5 ↔ 4 * s = 1 := by
  constructor
  · intro h
    have hsq : (1 - 4 * s) ^ 2 = 0 := by linarith
    have hz : 1 - 4 * s = 0 := sq_eq_zero_iff.mp hsq
    linarith
  · intro h
    have hz : 1 - 4 * s = 0 := by linarith
    rw [hz]; ring

/-- **1-loop Higgs contribution `a_μ^{H,(1)}` positivity:**
Cleared as `48 p² v² m_H² a_H = m_μ⁴ (6 L - 7)` (`L = ln(m_H²/m_μ²)`): whenever `7 < 6 L`
(true for all `m_H > 2 m_μ`), `0 < a_H`. -/
theorem amu_ew_higgs_one_loop_positive (p v mH mmu L aH : K)
    (hp : 0 < p) (hv : 0 < v) (hmH : 0 < mH) (hmmu : 0 < mmu) (hL : 7 < 6 * L)
    (hH : 48 * p ^ 2 * v ^ 2 * mH ^ 2 * aH = mmu ^ 4 * (6 * L - 7)) :
    0 < aH := by
  have hden : 0 < 48 * p ^ 2 * v ^ 2 * mH ^ 2 := by positivity
  have hrhs : 0 < mmu ^ 4 * (6 * L - 7) := mul_pos (pow_pos hmmu 4) (sub_pos.mpr hL)
  have hprod : 0 < 48 * p ^ 2 * v ^ 2 * mH ^ 2 * aH := by rw [hH]; exact hrhs
  rcases le_or_gt aH 0 with hle | hgt
  · have hnp : 48 * p ^ 2 * v ^ 2 * mH ^ 2 * aH ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
    linarith
  · exact hgt

/-- **2-loop Czarnecki–Krause–Marciano EW shift reduces 1-loop EW while preserving positivity:** -/
theorem amu_ew_two_loop_reduces_one_loop (a1 a2 : K)
    (ha2_neg : a2 < 0) (ha_dom : -a1 < a2) :
    0 < a1 + a2 ∧ a1 + a2 < a1 := by
  exact ⟨by linarith, by linarith⟩

/-- **Exact linear separation of `a_μ^{QED} + a_μ^{EW}` from external hadronic HVP/HLbL (`[CommRing R]`):**
Comparing two hadronic HVP determinations shifts `a_μ^{SM}` solely by `HVP₂ - HVP₁`, leaving
the zero-fit QOU QED+EW sum identically invariant. -/
theorem amu_decomposition_transparency {R : Type*} [CommRing R]
    (aQED aEW hvp1 hvp2 hlbl : R) :
    (aQED + aEW + hvp2 + hlbl) - (aQED + aEW + hvp1 + hlbl) = hvp2 - hvp1 := by
  ring

end ElectroweakGMinus2

/-! ## Section 3: Top-Quark Total Width `Γ_t` (`t → W⁺ b`) & Jeżabek–Kühn Phase Space -/

section TopWidthRing

variable {R : Type*} [CommRing R]

/-- Jeżabek–Kühn massless-`b` top-decay phase-space polynomial `f(y) = (1 - y)² (1 + 2 y)`,
with `y = M_W² / m_t²`. -/
def jkPhaseSpace (y : R) : R := (1 - y) ^ 2 * (1 + 2 * y)

/-- Massive-`b` matrix-element polynomial `(1 - z)² + y (1 + z) - 2 y²` (`z = m_b² / m_t²`). -/
def jkMassiveFactor (y z : R) : R := (1 - z) ^ 2 + y * (1 + z) - 2 * y ^ 2

/-- Källén kinematic triangle function `(1 - y - z)² - 4 y z`. -/
def kallen (y z : R) : R := (1 - y - z) ^ 2 - 4 * y * z

/-- **Expansion and boundary values of `jkPhaseSpace y = (1 - y)² (1 + 2 y)`:** -/
theorem jk_phase_space_expansion_and_factor (y : R) :
    jkPhaseSpace y = 1 - 3 * y ^ 2 + 2 * y ^ 3 ∧
    jkPhaseSpace (0 : R) = 1 ∧
    jkPhaseSpace (1 : R) = 0 ∧
    1 - jkPhaseSpace y = y ^ 2 * (3 - 2 * y) := by
  unfold jkPhaseSpace
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Pure `[CommRing R]` positive-factor difference identity for `jkPhaseSpace`:**
`f(y₁) - f(y₂) = (y₂ - y₁) * (2 y₁ (1 - y₁) + 2 y₂ (1 - y₂) + y₁ (1 - y₂) + y₂ (1 - y₁))`.
Every summand in the second factor is manifestly positive on `(0, 1)`, yielding calculus-free
strict monotonicity over any ordered commutative ring. -/
theorem jk_phase_space_difference_identity (y1 y2 : R) :
    jkPhaseSpace y1 - jkPhaseSpace y2 =
      (y2 - y1) * (2 * y1 * (1 - y1) + 2 * y2 * (1 - y2) + y1 * (1 - y2) + y2 * (1 - y1)) := by
  unfold jkPhaseSpace
  ring

/-- **Exact massless-`b` (`z = 0`) reduction of finite-`m_b` phase space:** -/
theorem jk_finite_mb_reduces_to_massless (y : R) :
    jkMassiveFactor y 0 * (1 - y) = jkPhaseSpace y ∧
    kallen y 0 = (1 - y) ^ 2 := by
  unfold jkMassiveFactor kallen jkPhaseSpace
  refine ⟨by ring, by ring⟩

/-- **Exact `√2` cancellation in Born top-quark width `Γ_t = G_F m_t³ |V_{tb}|² f(y) / (8 √2 π)`:**
Under `sqrt2² = 2` and `G_F * (sqrt2 * v²) = 1`, the Fermi-constant form
`8 π √2 Γ_t = G_F m_t³ |V_{tb}|² f(y)` and the VEV form `16 π v² Γ_t = m_t³ |V_{tb}|² f(y)`
are algebraically equivalent over any commutative ring `R`. -/
theorem top_width_born_sqrt2_cancellation (p v sqrt2 GF mt Vtb2 y Gt : R)
    (hsq : sqrt2 ^ 2 = 2)
    (hGF : GF * (sqrt2 * v ^ 2) = 1) :
    (8 * p * sqrt2 * Gt = GF * mt ^ 3 * Vtb2 * jkPhaseSpace y) ↔
    (16 * p * v ^ 2 * Gt = mt ^ 3 * Vtb2 * jkPhaseSpace y) := by
  constructor
  · intro h
    linear_combination sqrt2 * v ^ 2 * h - 8 * p * v ^ 2 * Gt * hsq + mt ^ 3 * Vtb2 * jkPhaseSpace y * hGF
  · intro h
    linear_combination GF * h + 8 * p * GF * v ^ 2 * Gt * hsq - 8 * p * sqrt2 * Gt * hGF

end TopWidthRing

section TopWidthOrdered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- **Strict positivity and unit-interval bound `0 < jkPhaseSpace y < 1` for `0 < y < 1`:** -/
theorem jk_phase_space_positive_on_unit_interval (y : K) (h0 : 0 < y) (h1 : y < 1) :
    0 < jkPhaseSpace y ∧ jkPhaseSpace y < 1 := by
  have h1my : 0 < 1 - y := sub_pos.mpr h1
  have hpos : 0 < jkPhaseSpace y := by
    unfold jkPhaseSpace
    exact mul_pos (sq_pos_of_pos h1my) (by linarith)
  have hdiff : 1 - jkPhaseSpace y = y ^ 2 * (3 - 2 * y) :=
    (jk_phase_space_expansion_and_factor y).2.2.2
  have hdiff_pos : 0 < 1 - jkPhaseSpace y := by
    rw [hdiff]
    exact mul_pos (sq_pos_of_pos h0) (by linarith)
  exact ⟨hpos, by linarith⟩

/-- **Strict monotonicity of Jeżabek–Kühn phase space on `(0, 1)` (zero calculus):**
For `0 < y₁ < y₂ < 1`, `jkPhaseSpace y₂ < jkPhaseSpace y₁`. -/
theorem jk_phase_space_strictly_decreasing (y1 y2 : K)
    (h0 : 0 < y1) (hlt : y1 < y2) (h1 : y2 < 1) :
    jkPhaseSpace y2 < jkPhaseSpace y1 := by
  have hy2_pos : 0 < y2 := lt_trans h0 hlt
  have h1m1 : 0 < 1 - y1 := by linarith
  have h1m2 : 0 < 1 - y2 := sub_pos.mpr h1
  have hsum : 0 < 2 * y1 * (1 - y1) + 2 * y2 * (1 - y2) + y1 * (1 - y2) + y2 * (1 - y1) := by
    have t1 : 0 < 2 * y1 * (1 - y1) := mul_pos (mul_pos (by norm_num) h0) h1m1
    have t2 : 0 < 2 * y2 * (1 - y2) := mul_pos (mul_pos (by norm_num) hy2_pos) h1m2
    have t3 : 0 < y1 * (1 - y2) := mul_pos h0 h1m2
    have t4 : 0 < y2 * (1 - y1) := mul_pos hy2_pos h1m1
    linarith
  have hid := jk_phase_space_difference_identity y1 y2
  have hpos : 0 < jkPhaseSpace y1 - jkPhaseSpace y2 := by
    rw [hid]
    exact mul_pos (sub_pos.mpr hlt) hsum
  linarith

/-- **Born top-quark width positivity, `|V_{tb}|²` monotonicity, and `y`-monotonicity:** -/
theorem top_width_born_positive_and_monotone (p v mt Vtb2_1 Vtb2_2 y1 y2 Gt1 Gt2 : K)
    (hp : 0 < p) (hv : 0 < v) (hmt : 0 < mt)
    (hV1 : 0 < Vtb2_1) (hVle : Vtb2_1 ≤ Vtb2_2)
    (hy0 : 0 < y1) (hylt : y1 < y2) (hy1 : y2 < 1)
    (h1 : 16 * p * v ^ 2 * Gt1 = mt ^ 3 * Vtb2_2 * jkPhaseSpace y1)
    (h2 : 16 * p * v ^ 2 * Gt2 = mt ^ 3 * Vtb2_1 * jkPhaseSpace y2) :
    0 < Gt2 ∧ Gt2 < Gt1 := by
  have hden : 0 < 16 * p * v ^ 2 := by positivity
  have hmt3 : 0 < mt ^ 3 := pow_pos hmt 3
  have hf2 : 0 < jkPhaseSpace y2 :=
    (jk_phase_space_positive_on_unit_interval y2 (lt_trans hy0 hylt) hy1).1
  have hflt : jkPhaseSpace y2 < jkPhaseSpace y1 :=
    jk_phase_space_strictly_decreasing y1 y2 hy0 hylt hy1
  have hprod2 : 0 < 16 * p * v ^ 2 * Gt2 := by
    rw [h2]; exact mul_pos (mul_pos hmt3 hV1) hf2
  have hGt2_pos : 0 < Gt2 := by
    rcases le_or_gt Gt2 0 with hle | hgt
    · have hnp : 16 * p * v ^ 2 * Gt2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · exact hgt
  have hV2_pos : 0 < Vtb2_2 := lt_of_lt_of_le hV1 hVle
  have hstep1 : Vtb2_1 * jkPhaseSpace y2 < Vtb2_2 * jkPhaseSpace y1 := by
    have ha : Vtb2_1 * jkPhaseSpace y2 ≤ Vtb2_2 * jkPhaseSpace y2 :=
      mul_le_mul_of_nonneg_right hVle hf2.le
    have hb : Vtb2_2 * jkPhaseSpace y2 < Vtb2_2 * jkPhaseSpace y1 :=
      mul_lt_mul_of_pos_left hflt hV2_pos
    exact lt_of_le_of_lt ha hb
  have hdiff_prod : 0 < 16 * p * v ^ 2 * (Gt1 - Gt2) := by
    have e : 16 * p * v ^ 2 * (Gt1 - Gt2) =
        mt ^ 3 * (Vtb2_2 * jkPhaseSpace y1 - Vtb2_1 * jkPhaseSpace y2) := by
      linear_combination h1 - h2
    rw [e]; exact mul_pos hmt3 (sub_pos.mpr hstep1)
  have hGt_lt : Gt2 < Gt1 := by
    rcases le_or_gt Gt1 Gt2 with hle | hgt
    · have hnp : 16 * p * v ^ 2 * (Gt1 - Gt2) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hden.le (sub_nonpos.mpr hle)
      linarith
    · exact hgt
  exact ⟨hGt2_pos, hGt_lt⟩

/-- **Jeżabek–Kühn 1-loop QCD correction strictly reduces `Γ_t` below Born while keeping `Γ_NLO > 0`:**
With cleared relation `3 p Γ_NLO = Γ_Born * (3 p - 2 α_s f_JK)`: whenever `0 < p`, `0 < Γ_Born`,
`0 < α_s`, `0 < f_JK`, and `2 α_s f_JK < 3 p`, necessarily `0 < Γ_NLO < Γ_Born`. -/
theorem top_width_qcd_correction_reduces_born (p αs fJK GtBorn GtNLO : K)
    (hp : 0 < p) (hB : 0 < GtBorn) (hα : 0 < αs) (hf : 0 < fJK)
    (hpert : 2 * αs * fJK < 3 * p)
    (hNLO : 3 * p * GtNLO = GtBorn * (3 * p - 2 * αs * fJK)) :
    0 < GtNLO ∧ GtNLO < GtBorn := by
  have h3p : 0 < 3 * p := by linarith
  have hprod : 0 < 3 * p * GtNLO := by
    rw [hNLO]; exact mul_pos hB (sub_pos.mpr hpert)
  have hNLO_pos : 0 < GtNLO := by
    rcases le_or_gt GtNLO 0 with hle | hgt
    · have hnp : 3 * p * GtNLO ≤ 0 := mul_nonpos_of_nonneg_of_nonpos h3p.le hle
      linarith
    · exact hgt
  have hdiff : 3 * p * (GtBorn - GtNLO) = GtBorn * (2 * αs * fJK) := by
    linear_combination -hNLO
  have hdiff_pos : 0 < 3 * p * (GtBorn - GtNLO) := by
    rw [hdiff]; exact mul_pos hB (mul_pos (mul_pos (by norm_num) hα) hf)
  have hlt : GtNLO < GtBorn := by
    rcases le_or_gt GtBorn GtNLO with hle | hgt
    · have hnp : 3 * p * (GtBorn - GtNLO) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos h3p.le (sub_nonpos.mpr hle)
      linarith
    · exact hgt
  exact ⟨hNLO_pos, hlt⟩

/-- **Exact Born `W`-boson helicity fraction sum (`f_0 + f_L = 1`) and longitudinal dominance:**
At Born (`m_b = 0`), cleared helicity fractions `(1 + 2 y) f_0 = 1` and `(1 + 2 y) f_L = 2 y`
satisfy `f_0 + f_L = 1`, `0 < f_0`, `0 < f_L`, and `f_L < f_0` whenever `0 < y` and `2 y < 1`
(satisfied physically at `y = M_W² / m_t² ≈ 0.217 < 0.5`). -/
theorem top_width_helicity_fractions_sum_one (y f0 fL : K)
    (hy0 : 0 < y) (hyhalf : 2 * y < 1)
    (hf0 : (1 + 2 * y) * f0 = 1) (hfL : (1 + 2 * y) * fL = 2 * y) :
    f0 + fL = 1 ∧ 0 < fL ∧ fL < f0 := by
  have hden : 0 < 1 + 2 * y := by linarith
  have hsum : (1 + 2 * y) * (f0 + fL - 1) = 0 := by linear_combination hf0 + hfL
  have hsum1 : f0 + fL = 1 := by
    rcases mul_eq_zero.mp hsum with h | h
    · exact absurd h hden.ne'
    · linarith
  have hfL_pos : 0 < fL := by
    have hprod : 0 < (1 + 2 * y) * fL := by rw [hfL]; linarith
    rcases le_or_gt fL 0 with hle | hgt
    · have hnp : (1 + 2 * y) * fL ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · exact hgt
  have hdiff : (1 + 2 * y) * (f0 - fL) = 1 - 2 * y := by linear_combination hf0 - hfL
  have hfL_lt_f0 : fL < f0 := by
    have hprod : 0 < (1 + 2 * y) * (f0 - fL) := by rw [hdiff]; linarith
    rcases le_or_gt f0 fL with hle | hgt
    · have hnp : (1 + 2 * y) * (f0 - fL) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hden.le (sub_nonpos.mpr hle)
      linarith
    · exact hgt
  exact ⟨hsum1, hfL_pos, hfL_lt_f0⟩

/-! ## Section 4: Bundled Conditional Wave-5 Bridge (`§3b-cond`, NO global instance) -/

/-- **Conditional Wave-5 Bridge Carrier (`§3b-cond`, NO global instance):**
Bundles the cleared Schwinger–Petermann QED relation, 1-loop EW `a_μ^{EW}` relation, and
Jeżabek–Kühn NLO QCD top-quark width relation over an ordered commutative ring `K`. -/
class Wave5LeptonG2TopWidthModel
    (x A2 a1 a2 p v s mmu aEW mt Vtb2 y αs fJK GtBorn GtNLO : K) : Prop where
  x_pos : 0 < x
  A2_neg : A2 < 0
  dom_2L : 0 < 1 + 2 * A2 * x
  a1_eq : 2 * a1 = x
  a2_eq : 2 * a2 = x + 2 * A2 * x ^ 2
  p_pos : 0 < p
  v_pos : 0 < v
  mmu_pos : 0 < mmu
  aEW_eq : 48 * p ^ 2 * v ^ 2 * aEW = mmu ^ 2 * (5 + (1 - 4 * s) ^ 2)
  mt_pos : 0 < mt
  Vtb2_pos : 0 < Vtb2
  y_pos : 0 < y
  y_lt_one : y < 1
  GtBorn_eq : 16 * p * v ^ 2 * GtBorn = mt ^ 3 * Vtb2 * jkPhaseSpace y
  αs_pos : 0 < αs
  fJK_pos : 0 < fJK
  pert_qcd : 2 * αs * fJK < 3 * p
  GtNLO_eq : 3 * p * GtNLO = GtBorn * (3 * p - 2 * αs * fJK)

/-- **Unified Wave-5 Consequences (`Wave5LeptonG2TopWidthModel`):**
Every model satisfying `Wave5LeptonG2TopWidthModel` obeys:
1. `0 < a_2L < a_1L` (Schwinger positivity & Petermann–Sommerfield reduction),
2. `0 < a_μ^{EW,(1)}` (unconditional 1-loop EW positivity),
3. `0 < jkPhaseSpace y < 1` (Jeżabek–Kühn phase space in `(0, 1)`),
4. `0 < Γ_t^{NLO} < Γ_t^{Born}` (positive QCD-dressed top width strictly below Born). -/
theorem wave5_lepton_g2_and_top_width_consequences
    (x A2 a1 a2 p v s mmu aEW mt Vtb2 y αs fJK GtBorn GtNLO : K)
    [h : Wave5LeptonG2TopWidthModel x A2 a1 a2 p v s mmu aEW mt Vtb2 y αs fJK GtBorn GtNLO] :
    (0 < a2 ∧ a2 < a1) ∧
    0 < aEW ∧
    (0 < jkPhaseSpace y ∧ jkPhaseSpace y < 1) ∧
    (0 < GtNLO ∧ GtNLO < GtBorn) := by
  have hqed := schwinger_positive_and_petermann_reduces_below_schwinger x A2 a1 a2
    h.x_pos h.A2_neg h.dom_2L h.a1_eq h.a2_eq
  have hew := (amu_ew_one_loop_strictly_positive p v s mmu aEW h.p_pos h.v_pos h.mmu_pos h.aEW_eq).1
  have hjk := jk_phase_space_positive_on_unit_interval y h.y_pos h.y_lt_one
  have hGtBorn_pos : 0 < GtBorn := by
    have hden : 0 < 16 * p * v ^ 2 := by
      have hp := h.p_pos; have hv := h.v_pos; positivity
    have hprod : 0 < 16 * p * v ^ 2 * GtBorn := by
      rw [h.GtBorn_eq]
      exact mul_pos (mul_pos (pow_pos h.mt_pos 3) h.Vtb2_pos) hjk.1
    rcases le_or_gt GtBorn 0 with hle | hgt
    · have hnp : 16 * p * v ^ 2 * GtBorn ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hden.le hle
      linarith
    · exact hgt
  have htop := top_width_qcd_correction_reduces_born p αs fJK GtBorn GtNLO
    h.p_pos hGtBorn_pos h.αs_pos h.fJK_pos h.pert_qcd h.GtNLO_eq
  exact ⟨hqed, hew, hjk, htop⟩

end TopWidthOrdered

end QOU.StandardModel.LeptonGMinus2AndTopWidthBridge
