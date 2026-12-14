/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.BringsSurface.BringMapChain
import QOU.Core.CausalGlideAndSpiroidOpening
import QOU.Core.ElectroweakBosonThresholdsAndWeinberg
import QOU.EightfoldWay.MesonEmEndpointNotQDim
import QOU.EightfoldWay.MesonFusionReadingNotSelected
import QOU.BraidsAndKnots.MesonFusionIndexSelection
import QOU.StandardModel.AlphaEmParabolicCosetDim
import QOU.StandardModel.AnomalyFreeHyperchargeUniqueness
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pre-Fibre 1-Loop Electroweak Weinberg-Angle RG Running & Strange-Meson `(3, 4)` Channel Audit

Bean `qou-ac0w` (parent Wave-3 epic `qou-10v9`).

This pre-fibre `T2` module establishes — purely over `[CommRing R]`, ordered commutative rings,
`ℕ`, `ℤ`, and `ℚ` (`0` `ℝ`/`ℂ` tokens, `0` `[Field]` binders, `0` `field_simp`, `0` `Matrix`,
`0` `ModuleCat`, `0` `classical`, `0 sorry`, `0` custom axioms, `outside boundary: 0`) — two
coupled results for the Standard Model electroweak mixing and strange-meson mass-ratio sectors:

1. **Cleared 1-Loop `SU(3)_c × SU(2)_L × U(1)_Y` Beta Coefficients & Georgi–Quinn–Weinberg Running
   from `sin²θ_W(M_U) = 3/8` (Sections 1–2):**
   - Composing directly with `QOU.StandardModel.AnomalyFreeHypercharge` (`Charges R`), proves that
     simultaneous `U(1)_Y` gauge invariance of the up-quark, down-quark, and charged-lepton Yukawa
     couplings on a chiral anomaly-free generation forces the Higgs hypercharge `yH = 3 yQ`
     (`yH² = 9 yQ²`, `yukawa_invariance_forces_higgs_charge`), while a neutral lepton (`3 + yL = 0`
     or `-3 + yL = 0` in `6 y`-cleared units) forces `yQ² = 1`, the UV trace identity
     `8 · 72 = 3 · (72 + 120)` (`sin²θ_W(M_U) = 3/8`), and `ninetyBeta1 = 3 · (40 nGen + 3 nH)`
     (`anomalyFree_neutral_forces_uv_three_eighths_and_ninetyBeta1`).
   - Derives the cleared 1-loop gauge beta coefficients `(thirtyBeta1, sixBeta2, threeBeta3)` across
     `nGen` chiral generations and `nH` Higgs doublets, proving universal generation cancellation
     `30(b₁ - b₂) = 220 - 2 nH` (`sm_cleared_oneLoop_generation_cancellation`) and the exact
     `(nGen, nH) = (3, 1)` rational values `30 b₁ = 123` (`b₁ = 41/10`), `6 b₂ = -19`
     (`b₂ = -19/6`), `3 b₃ = -21` (`b₃ = -7`), `30(b₁ - b₂) = 218` (`b₁ - b₂ = 109/15`), and
     `18 b_EM = 66` (`b_EM = 11/3`, `sm_cleared_oneLoop_betas_three_gen`).
   - Proves the division-free Georgi–Quinn–Weinberg running identities
     (`georgi_quinn_weinberg_cleared_running`: `24 · invAEM · sinSqW = 9 · invAEM - 109 · t` and
     `24 · invAEM · (1 - sinSqW) = 15 · invAEM + 109 · t`), cleared gauge-boson mass identities
     (`electroweak_boson_masses_gqw_cleared`: `mWSq · (9 invAEM - 109 t) = 24 π v²` and
     `mZSq · (9 invAEM - 109 t)(15 invAEM + 109 t) = 576 π invAEM v²`), ordered-ring single-step
     `α_s(M_Z) < 1/13` and low-Sweedler `sin²θ_W > 33/100` threshold obstructions
     (`sm_orderedRing_rg_threshold_obstructions`), and the `BringMapChain` fibre-dressed genus
     period identity `g(Σ₄) · [2]_q² = 4 · ((q - q⁻¹)² + 4)`.

2. **Division-Free `U_q(sl₃)` Weyl Quantum Dimensions, Minimal `(3, 4)` Channel Uniqueness Without
   `12`, Formal-Group Tangent Cutoff, & `StrangePseudoscalarFusionChannelClass` (Sections 3–4):**
   - Defines `qDimSl3U (q : Rˣ) (a b : ℕ) : R` division-free over any `[CommRing R]` via parity
     factorization `qHalfEven`, proving `[2]_q · qDimSl3U q a b = [a+1]_q [b+1]_q [a+b+2]_q`
     (`qIntU_two_mul_qDimSl3U`) and the split-bundle decompositions `W₃ ⊗ W₃* = 8 ⊕ 1` and
     `W₃* ⊗ W₃* = 3 ⊕ 6̄` (`qDimSl3U_splitBundle_decompositions`).
   - Proves **without inputting the integer `12`** (`minimal_nonsinglet_rankTwo_splitBundle_channel_unique`)
     that among all `U_q(sl₂) × U_q(sl₃)` isotypes `V_n ⊗ W_(a,b)` with non-singlet spin/isospin
     carrier (`2 ≤ n`) and two-body `U_q(sl₃)` Dynkin rank (`2 ≤ a + b`), every channel requires
     tensor degree `k ≥ 3` in `(V₂ ⊕ W₃*)^{⊗ k}`, equality `k = 3` holds **if and only if**
     `(n, a, b) = (2, 0, 2)` (`V₂ ⊗ Sym²_q W₃*`), and its quantum dimension over `[CommRing R]` is
     identically `[3]_q [4]_q = [2]_q + [4]_q + [6]_q` (`= [4]_q! / [2]_q!` two-step Wenzl/Stiefel
     index). Also lifts the four coloured dimension-12 channels and strict factorization ordering
     `12 < [3]_q[4]_q < [2]_q[6]_q < [1]_q[12]_q` to `[CommRing R]` / ordered rings (`0 [Field]`).
   - Connects the additive worldline UV cutoff `1 + ℏ_q = 2 - q⁻¹` to the first-step formal-group
     tangent jet `1 + formalGlide 0 ℏ_q` (`CausalGlideAndSpiroidOpening`), with exact Reeb gap
     `q - (1 + ℏ_q) = q ℏ_q² = [2]_q - 2`, while isolating the unproved physical channel-to-mass
     and proper-time-cutoff identifications in `StrangePseudoscalarFusionChannelClass` (`0` global
     instances + constructive `ℚ` consistency witness).

-- Ref: [georgi-quinn-weinberg1974]
-- Ref: [baez-huerta2010]
-- Ref: [wenzl1988]
-- Ref: [kassel1995]
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel

open QOU.StandardModel.AnomalyFreeHypercharge
  (Charges AnomalyFree IsChiralSolution cubic_factor anomalyFree_iff)
open QOU.StandardModel.AlphaEmParabolicCosetDim
  (qIntU qFactU qHalfEven qIntU_two qIntU_at_one qIntU_telescoping
   qFactU_succ_succ qIntU_two_mul_halfEven qIntU_pos_ordered eq_of_qPow_mul_eq qPow_mul_qIntU)
open QOU.Core.CausalGlideAndSpiroidOpening
  (formalGlide formalGlide_zero_left first_step_q_sub_one)

/-! ## Section 1: Yukawa-Fixed Higgs Hypercharge & Cleared 1-Loop SM Beta Coefficients (`[CommRing R]`) -/

section ClearedHyperchargeAndBetas

variable {R : Type*} [CommRing R]

/-- Sum of `(6 y_f)²` across the `6 + 3 + 3 + 2 + 1 = 15` chiral Weyl states of one generation
`(Q_L = (3,2), u_R^c = (3̄,1), d_R^c = (3̄,1), L_L = (1,2), e_R^c = (1,1))`, where `c : Charges R`
holds the `6`-cleared hypercharges `Y_f = 6 y_f`. -/
def genClearedY2Sum (c : Charges R) : R :=
  6 * c.yQ ^ 2 + 3 * c.yu ^ 2 + 3 * c.yd ^ 2 + 2 * c.yL ^ 2 + c.ye ^ 2

/-- Cleared single-generation `SU(2)_L` third-isospin trace `∑_{15 states} (6 T₃)²`:
each of the `6 + 2 = 8` doublet states carries `6 T₃ = ±3`, giving `6 · 9 + 2 · 9 = 72`. -/
def genClearedT3SqSum : R :=
  6 * (3 : R) ^ 2 + 2 * (3 : R) ^ 2

/-- **Yukawa Gauge-Invariance Uniqueness of Higgs Hypercharge (`yH = 3 yQ`, `yH² = 9 yQ²`):**
On the canonical chiral anomaly-free branch (`yL = -3 yQ`, `ye = 6 yQ`, `yu = -4 yQ`, `yd = 2 yQ`),
simultaneous `U(1)_Y` invariance of the up-quark (`yQ + yu + yH = 0`), down-quark
(`yQ + yd - yH = 0`), and charged-lepton (`yL + ye - yH = 0`) Yukawa couplings holds if and only if
`yH = 3 yQ`. Across either chiral branch (`u^c ↔ d^c` swap negating `yH`), `yH² = 9 yQ²`. -/
theorem yukawa_invariance_forces_higgs_charge (c : Charges R) (yH : R)
    (hL : c.yL = -3 * c.yQ) (he : c.ye = 6 * c.yQ)
    (hu : c.yu = -4 * c.yQ) (hd : c.yd = 2 * c.yQ) :
    ((c.yQ + c.yu + yH = 0 ∧ c.yQ + c.yd - yH = 0 ∧ c.yL + c.ye - yH = 0) ↔
      yH = 3 * c.yQ) ∧
    (yH = 3 * c.yQ → yH ^ 2 = 9 * c.yQ ^ 2) := by
  refine ⟨?_, fun h => by rw [h]; ring⟩
  constructor
  · rintro ⟨h1, _, _⟩
    rw [hu] at h1
    linear_combination h1
  · intro h
    rw [h, hL, he, hu, hd]
    exact ⟨by ring, by ring, by ring⟩

/-- On every chiral anomaly-free hypercharge solution (either `u^c / d^c` assignment),
`genClearedY2Sum c = 120 * c.yQ ^ 2`. -/
theorem genClearedY2Sum_of_chiral (c : Charges R) (hch : IsChiralSolution c) :
    genClearedY2Sum c = 120 * c.yQ ^ 2 := by
  rcases hch with ⟨hL, he, ⟨hu, hd⟩ | ⟨hu, hd⟩⟩ <;>
  · unfold genClearedY2Sum
    rw [hL, he, hu, hd]
    ring

/-- Raw `90`-cleared 1-loop `U(1)₁` (canonical `3/5`-normalized) beta coefficient derived directly
from the chiral Weyl hypercharge sum `genClearedY2Sum c` across `nGen` generations and `nH` complex
Higgs scalar doublets `(1, 2, yH)`:
`90 b₁ = 90 · ((2/3) nGen (genClearedY2Sum / 60) + (1/3) nH (2 yH² / 60)) = nGen · genClearedY2Sum + nH · yH²`. -/
def ninetyBeta1FromCharges (c : Charges R) (yH nGen nH : R) : R :=
  nGen * genClearedY2Sum c + nH * yH ^ 2

/-- Cleared `30 b₁` for `nGen` anomaly-free chiral generations (`yQ² = 1`) and `nH` Higgs doublets
(`yH² = 9`): `30 b₁ = 40 nGen + 3 nH`. -/
def thirtyBeta1 (nGen nH : R) : R :=
  40 * nGen + 3 * nH

/-- Cleared `6 b₂` for `SU(2)_L` (`C_A = 2`, `3 + 1 = 4` Weyl doublets per generation of Dynkin
index `1/2` giving `S₂^(2)(gen) = 2`, plus `nH` complex Higgs doublets of index `1/2`):
`6 b₂ = -22 · 2 + 4 · nGen · 2 + nH = -44 + 8 nGen + nH`. -/
def sixBeta2 (nGen nH : R) : R :=
  -44 + 8 * nGen + nH

/-- Cleared `30 b₂ = 5 · (6 b₂) = -220 + 40 nGen + 5 nH`. -/
def thirtyBeta2 (nGen nH : R) : R :=
  5 * sixBeta2 nGen nH

/-- Cleared `3 b₃` for `SU(3)_c` (`C_A = 3`, `2 + 1 + 1 = 4` Weyl colour triplets/antitriplets per
generation of Dynkin index `1/2` giving `S₂^(3)(gen) = 2`, colourless Higgs `S₂^(3)(H) = 0`):
`3 b₃ = -11 · 3 + 2 · nGen · 2 = -33 + 4 nGen`. -/
def threeBeta3 (nGen : R) : R :=
  -33 + 4 * nGen

/-- Cleared `30 b₃ = 10 · (3 b₃) = -330 + 40 nGen`. -/
def thirtyBeta3 (nGen : R) : R :=
  10 * threeBeta3 nGen

/-- Cleared `18 b_EM` for the electromagnetic 1-loop slope `b_EM = (5/3) b₁ + b₂`:
`18 b_EM = 30 b₁ + 3 · (6 b₂)`. -/
def eighteenBetaEM (nGen nH : R) : R :=
  thirtyBeta1 nGen nH + 3 * sixBeta2 nGen nH

/-- **Domain-level anomaly-freedom + neutral-lepton derivation of `sin²θ_W(M_U) = 3/8` & `90 b₁`:**
Over any integral domain `[CommRing R] [NoZeroDivisors R] [CharZero R]`, if `c : Charges R` is
anomaly-free (`AnomalyFree c`), the lepton doublet contains one electrically neutral state
(`3 + c.yL = 0 ∨ -3 + c.yL = 0` in `6`-cleared charge units `6 Q = 6 T₃ + Y`), and `yH² = 9 c.yQ²`:
1. `c` is chiral (`IsChiralSolution c`) with `c.yQ ^ 2 = 1` (`y_Q = ±1/6`);
2. The UV neutral-current trace ratio satisfies `8 * genClearedT3SqSum = 3 * (genClearedT3SqSum + genClearedY2Sum c)`
   (`8 × 72 = 3 × 192 = 576`, clearing `sin²θ_W(M_U) = Tr(T₃²) / Tr(Q²) = 3 / 8`);
3. `ninetyBeta1FromCharges c yH nGen nH = 3 * thirtyBeta1 nGen nH`. -/
theorem anomalyFree_neutral_forces_uv_three_eighths_and_ninetyBeta1
    [NoZeroDivisors R] [CharZero R]
    (c : Charges R) (yH nGen nH : R)
    (ha : AnomalyFree c)
    (hneut : 3 + c.yL = 0 ∨ -3 + c.yL = 0)
    (hyH : yH ^ 2 = 9 * c.yQ ^ 2) :
    IsChiralSolution c ∧
    c.yQ ^ 2 = 1 ∧
    8 * (genClearedT3SqSum : R) = 3 * (genClearedT3SqSum + genClearedY2Sum c) ∧
    ninetyBeta1FromCharges c yH nGen nH = 3 * thirtyBeta1 nGen nH := by
  have h18 : (18 : R) ≠ 0 := by norm_num
  have h3_ne : (3 : R) ≠ 0 := by norm_num
  have hL : c.yL = -3 * c.yQ := by
    have h2 := ha.2.1
    unfold AnomalyFreeHypercharge.anomSU2 at h2
    linear_combination h2
  have hyQ_sq : c.yQ ^ 2 = 1 := by
    rcases hneut with hn1 | hn2
    · rw [hL] at hn1
      have hfac : (3 : R) * (1 - c.yQ) = 0 := by linear_combination hn1
      rcases mul_eq_zero.mp hfac with h0 | h1
      · exact absurd h0 h3_ne
      · have hq : c.yQ = 1 := by linear_combination -h1
        rw [hq]; ring
    · rw [hL] at hn2
      have hfac : (3 : R) * (1 + c.yQ) = 0 := by linear_combination -hn2
      rcases mul_eq_zero.mp hfac with h0 | h1
      · exact absurd h0 h3_ne
      · have hq : c.yQ = -1 := by linear_combination h1
        rw [hq]; ring
  have hyQ_ne : c.yQ ≠ 0 := by
    intro h0
    rw [h0] at hyQ_sq
    norm_num at hyQ_sq
  have hch : IsChiralSolution c := by
    rcases (anomalyFree_iff h18 c).mp ha with hch | hvec
    · exact hch
    · exact absurd hvec.1 hyQ_ne
  have hsum : genClearedY2Sum c = 120 := by
    rw [genClearedY2Sum_of_chiral c hch, hyQ_sq, mul_one]
  refine ⟨hch, hyQ_sq, ?_, ?_⟩
  · unfold genClearedT3SqSum
    rw [hsum]
    norm_num
  · unfold ninetyBeta1FromCharges thirtyBeta1
    rw [hsum, hyH, hyQ_sq]
    ring

/-- **Universal Generation Cancellation in 1-Loop Differential Running (`[CommRing R]`):**
Because a complete chiral generation contributes universal Weyl Dynkin index `2` to `U(1)₁`,
`SU(2)_L`, and `SU(3)_c`, `nGen` cancels identically out of every 1-loop beta difference over `[CommRing R]`. -/
theorem sm_cleared_oneLoop_generation_cancellation (nGen nH : R) :
    thirtyBeta1 nGen nH - thirtyBeta2 nGen nH = 220 - 2 * nH ∧
    thirtyBeta2 nGen nH - thirtyBeta3 nGen = 110 + 5 * nH ∧
    thirtyBeta3 nGen - thirtyBeta1 nGen nH = -330 - 3 * nH := by
  unfold thirtyBeta1 thirtyBeta2 sixBeta2 thirtyBeta3 threeBeta3
  exact ⟨by ring, by ring, by ring⟩

/-- **Exact Standard Model Cleared 1-Loop Beta Coefficients at `(N_gen, N_H) = (3, 1)` (`[CommRing R]`):**
- `30 b₁ = 123 = 3 · 41` (`b₁ = 41/10`),
- `6 b₂ = -19` and `30 b₂ = -95` (`b₂ = -19/6`),
- `3 b₃ = -21 = 3 · (-7)` and `30 b₃ = -210` (`b₃ = -7`),
- `30 (b₁ - b₂) = 218 = 2 · 109` (`b₁ - b₂ = 109/15`),
- `18 b_EM = 66 = 6 · 11` (`b_EM = (5/3) b₁ + b₂ = 11/3`). -/
theorem sm_cleared_oneLoop_betas_three_gen :
    thirtyBeta1 (3 : R) 1 = 123 ∧
    sixBeta2 (3 : R) 1 = -19 ∧
    thirtyBeta2 (3 : R) 1 = -95 ∧
    threeBeta3 (3 : R) = -21 ∧
    thirtyBeta3 (3 : R) = -210 ∧
    thirtyBeta1 (3 : R) 1 - thirtyBeta2 (3 : R) 1 = 218 ∧
    eighteenBetaEM (3 : R) 1 = 66 := by
  unfold eighteenBetaEM thirtyBeta2 thirtyBeta3 thirtyBeta1 sixBeta2 threeBeta3
  refine ⟨by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩

end ClearedHyperchargeAndBetas

/-! ## Section 2: Cleared Georgi–Quinn–Weinberg Running, `(M_W, M_Z)` Masses & Threshold Obstructions -/

section GeorgiQuinnWeinbergAndBosonMasses

variable {R : Type*} [CommRing R]

/-- **Cleared 1-Loop Georgi–Quinn–Weinberg Running Identities from `sin²θ_W(M_U) = 3/8` (`[CommRing R]`):**
Let `t` denote the 1-loop RG log-interval `ln(M_U / M_Z) / (2π)`. Whenever `α₁⁻¹(M_U) = α₂⁻¹(M_U) = invAU`
evolves via `10 invA1 = 10 invAU + 41 t` (`b₁ = 41/10`) and `6 invA2 = 6 invAU - 19 t` (`b₂ = -19/6`)
with `3 invAEM = 5 invA1 + 3 invA2`:
1. `6 * invAEM = 16 * invAU + 22 * t` (and `48 * invA2 = 18 * invAEM - 218 * t`);
2. Whenever `3 * invAEM = 8 * invAU + 11 * t` and `invAEM * sinSqW = invA2`,
   `24 * invAEM * sinSqW = 9 * invAEM - 109 * t` and
   `24 * invAEM * (1 - sinSqW) = 15 * invAEM + 109 * t`
   (clearing `sin²θ_W(M_Z) = 3/8 - (109/24) · t / α_EM⁻¹(M_Z)` without division). -/
theorem georgi_quinn_weinberg_cleared_running
    (invAU invA1 invA2 invAEM sinSqW t : R)
    (h1 : 10 * invA1 = 10 * invAU + 41 * t)
    (h2 : 6 * invA2 = 6 * invAU - 19 * t)
    (hem : 3 * invAEM = 5 * invA1 + 3 * invA2) :
    6 * invAEM = 16 * invAU + 22 * t ∧
    48 * invA2 = 18 * invAEM - 218 * t ∧
    (3 * invAEM = 8 * invAU + 11 * t → invAEM * sinSqW = invA2 →
      24 * invAEM * sinSqW = 9 * invAEM - 109 * t ∧
      24 * invAEM * (1 - sinSqW) = 15 * invAEM + 109 * t) := by
  have hem6 : 6 * invAEM = 16 * invAU + 22 * t := by
    linear_combination 2 * hem + h1 + h2
  have h48 : 48 * invA2 = 18 * invAEM - 218 * t := by
    linear_combination 8 * h2 - 3 * hem6
  refine ⟨hem6, h48, fun hem3 hsin => ?_⟩
  have h24 : 24 * invAEM * sinSqW = 9 * invAEM - 109 * t := by
    linear_combination 24 * hsin + 4 * h2 - 3 * hem3
  refine ⟨h24, ?_⟩
  linear_combination -h24

/-- **Cleared Projective Two-Coupling Georgi–Quinn–Weinberg Ratio Identity (`[CommRing R]`, `RT-02`):**
Eliminates any external `α_EM(M_Z)` input by expressing the coupled two-coupling projective numerator
`num = 3 · α_U⁻¹ + 3 · b₂ · L` and denominator `den = 8 · α_U⁻¹ + (5 · b₁ + 3 · b₂) · L` (`= 3 · α_EM⁻¹(M_Z)`)
directly from `(α_U⁻¹, L)` over `[CommRing R]`:
`8 · num - 3 · den = -15 · (b₁ - b₂) · L`. -/
theorem gqw_projective_two_coupling_identity (invAU b1 b2 L : R) :
    let num : R := 3 * invAU + 3 * b2 * L
    let den : R := 8 * invAU + (5 * b1 + 3 * b2) * L
    8 * num - 3 * den = -15 * (b1 - b2) * L := by
  dsimp only
  ring

/-- **Cleared Electroweak Gauge-Boson Mass System Linked to Georgi–Quinn–Weinberg Running (`[CommRing R]`):**
From `M_W = ½ g₂ v` (`4 mWSq = g2Sq * vSq`), custodial `M_Z = M_W / cos θ_W`
(`mZSq * (1 - sinSqW) = mWSq`), `e² = g₂² sin²θ_W` (`eSq = g2Sq * sinSqW`),
`e² α_EM⁻¹ = 4π` (`eSq * invAEM = 4 * piVal`), and the cleared GQW relation
`24 * invAEM * sinSqW = 9 * invAEM - 109 * t`:
1. `4 * mWSq * sinSqW = eSq * vSq` and `4 * mZSq * sinSqW * (1 - sinSqW) = eSq * vSq`;
2. `mWSq * (9 * invAEM - 109 * t) = 24 * piVal * vSq`;
3. `mZSq * (9 * invAEM - 109 * t) * (15 * invAEM + 109 * t) = 576 * piVal * invAEM * vSq`. -/
theorem electroweak_boson_masses_gqw_cleared
    (g2Sq vSq eSq piVal invAEM sinSqW t mWSq mZSq : R)
    (hMW : 4 * mWSq = g2Sq * vSq)
    (hMZ : mZSq * (1 - sinSqW) = mWSq)
    (he : eSq = g2Sq * sinSqW)
    (halpha : eSq * invAEM = 4 * piVal)
    (hgqw : 24 * invAEM * sinSqW = 9 * invAEM - 109 * t) :
    4 * mWSq * sinSqW = eSq * vSq ∧
    4 * mZSq * sinSqW * (1 - sinSqW) = eSq * vSq ∧
    mWSq * (9 * invAEM - 109 * t) = 24 * piVal * vSq ∧
    mZSq * (9 * invAEM - 109 * t) * (15 * invAEM + 109 * t) =
      576 * piVal * invAEM * vSq := by
  have hw_sin : 4 * mWSq * sinSqW = eSq * vSq := by
    linear_combination sinSqW * hMW - vSq * he
  have hz_sin : 4 * mZSq * sinSqW * (1 - sinSqW) = eSq * vSq := by
    linear_combination 4 * sinSqW * hMZ + hw_sin
  have hw_gqw : mWSq * (9 * invAEM - 109 * t) = 24 * piVal * vSq := by
    linear_combination -mWSq * hgqw + 6 * invAEM * hw_sin + 6 * vSq * halpha
  have hcos : 24 * invAEM * (1 - sinSqW) = 15 * invAEM + 109 * t := by
    linear_combination -hgqw
  have hz_gqw :
      mZSq * (9 * invAEM - 109 * t) * (15 * invAEM + 109 * t) =
        576 * piVal * invAEM * vSq := by
    calc mZSq * (9 * invAEM - 109 * t) * (15 * invAEM + 109 * t)
        = mZSq * (9 * invAEM - 109 * t) * (24 * invAEM * (1 - sinSqW)) := by rw [← hcos]
      _ = 24 * invAEM * ((mZSq * (1 - sinSqW)) * (9 * invAEM - 109 * t)) := by ring
      _ = 24 * invAEM * (mWSq * (9 * invAEM - 109 * t)) := by rw [hMZ]
      _ = 24 * invAEM * (24 * piVal * vSq) := by rw [hw_gqw]
      _ = 576 * piVal * invAEM * vSq := by ring
  exact ⟨hw_sin, hz_sin, hw_gqw, hz_gqw⟩

/-- Minimal-SM 3-coupling 1-loop RG triangle polynomial `115 α₁⁻¹ - 333 α₂⁻¹ + 218 α₃⁻¹`. -/
def smClearedTriangle (invA1 invA2 invA3 : R) : R :=
  115 * invA1 - 333 * invA2 + 218 * invA3

/-- **Exact 1-Loop RG Invariance of the Minimal-SM Coupling Triangle over `[CommRing R]`:**
Along any 1-loop trajectory `10 invA1 = 10 invA1_0 + 41 t`, `6 invA2 = 6 invA2_0 - 19 t`,
`invA3 = invA3_0 - 7 t`, `30 · smClearedTriangle` is identically independent of `t`, and when
`3 invAEM = 5 invA1 + 3 invA2` satisfies `smClearedTriangle invA1 invA2 invA3 = 69 invAEM - 402 invA2 + 218 invA3`. -/
theorem smClearedTriangle_rg_invariant
    (invA1_0 invA2_0 invA3_0 invA1 invA2 invA3 invAEM t : R)
    (h1 : 10 * invA1 = 10 * invA1_0 + 41 * t)
    (h2 : 6 * invA2 = 6 * invA2_0 - 19 * t)
    (h3 : invA3 = invA3_0 - 7 * t)
    (hem : 3 * invAEM = 5 * invA1 + 3 * invA2) :
    30 * smClearedTriangle invA1 invA2 invA3 =
      30 * smClearedTriangle invA1_0 invA2_0 invA3_0 ∧
    smClearedTriangle invA1 invA2 invA3 =
      69 * invAEM - 402 * invA2 + 218 * invA3 := by
  unfold smClearedTriangle
  refine ⟨?_, ?_⟩
  · linear_combination 345 * h1 - 1665 * h2 + 6540 * h3
  · linear_combination -23 * hem

/-- **`BringMapChain` Fibre-Dressed Genus Period Identity (`χ(Σ₄) = 2 - 2·4 = -6`, `g(Σ₄)·([2]_q / 2)² = [2]_q²`):**
Composing `BringMapChain.bring_genus` (`χ(Σ₄) = 2 - 2·4`, first Betti number `b₁(Σ₄) = 2 - χ(Σ₄) = 8`)
with `qIntU q 2 = q + q⁻¹` over any `[CommRing R]` and `q : Rˣ`, the Betti-dressed period
`(2 - χ(Σ₄)) · [2]_q²` equals `8 · ((q - q⁻¹)² + 4)` (so dividing by `2 · 2² = 8` gives `[2]_q² = (q - q⁻¹)² + 4`). -/
theorem bring_dressed_genus_period_identity (q : Rˣ) :
    (CombinatorialMapEuler.numCycles QOU.BringsSurface.BringMapChain.σ : ℤ) -
        CombinatorialMapEuler.numCycles QOU.BringsSurface.BringMapChain.α +
        CombinatorialMapEuler.numCycles
          (QOU.BringsSurface.BringMapChain.σ * QOU.BringsSurface.BringMapChain.α) =
      2 - 2 * 4 ∧
    ((2 : R) -
      ((CombinatorialMapEuler.numCycles QOU.BringsSurface.BringMapChain.σ : R) -
        (CombinatorialMapEuler.numCycles QOU.BringsSurface.BringMapChain.α : R) +
        (CombinatorialMapEuler.numCycles
          (QOU.BringsSurface.BringMapChain.σ * QOU.BringsSurface.BringMapChain.α) : R))) *
      (qIntU q 2) ^ 2 =
      8 * (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 4) ∧
    (qIntU q 2) ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 4 := by
  have hsq : (qIntU q 2) ^ 2 = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 4 := by
    rw [qIntU_two]
    have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    linear_combination 4 * hqi
  refine ⟨QOU.BringsSurface.BringMapChain.bring_genus, ?_, hsq⟩
  rw [QOU.BringsSurface.BringMapChain.numCycles_σ,
    QOU.BringsSurface.BringMapChain.numCycles_α,
    QOU.BringsSurface.BringMapChain.numCycles_σα, hsq]
  push_cast
  ring

end GeorgiQuinnWeinbergAndBosonMasses

section OrderedRingThresholdObstructions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Ordered-Ring 1-Loop RG Threshold Obstructions (`0` `[Field]`):**
Over any strict ordered commutative ring `R`:
1. *Single-step minimal-SM unification obstruction:* if `2834000 < 23862 · invAEM`,
   `231 * invAEM < 1000 * invA2`, and `69 * invAEM - 402 * invA2 + 218 * invA3 = 0`, then
   `13 < invA3` (`α_s < 1/13`), proving without field division why naive single-step 3-coupling
   unification undershoots `α_s(M_Z) ≈ 3/25`;
2. *Low-Sweedler 4-hop threshold obstruction (`t ∈ (0, 1)`, covering `M_U / M_Z = (q₀² - 1)⁻⁴`):*
   if `0 < t`, `t < 1`, `10900 ≤ 108 · invAEM`, and `24 * invAEM * sinSqW = 9 * invAEM - 109 * t`,
   then `33 < 100 * sinSqW` (`sin²θ_W > 33/100`), proving why a unit-log Sweedler threshold cannot
   reach `sin²θ_W(M_Z) ≈ 231/1000`.

The two thresholds on `invAEM` (`α_EM⁻¹ > 2834000/23862 ≈ 118.8` and
`α_EM⁻¹ ≥ 10900/108 ≈ 100.9`) are derived from the one-loop coefficients; they are the cases
`s = 231/1000, k = 13` of `rg_unification_invA3_gt_of_window` and `c = 33/100` of
`rg_weinberg_sinSq_gt_of_window`. No measured value enters the statement: the measured
`α_EM⁻¹(M_Z) ≈ 127.9` is compared against these thresholds outside the proof (owner ruling
2026-12-13, bean `qou-r127`). -/
theorem sm_orderedRing_rg_threshold_obstructions
    (invAEM invA2 invA3 sinSqW t : R) :
    (2834000 < 23862 * invAEM →
      231 * invAEM < 1000 * invA2 →
      69 * invAEM - 402 * invA2 + 218 * invA3 = 0 →
      13 < invA3) ∧
    (0 < t → t < 1 → 10900 ≤ 108 * invAEM →
      24 * invAEM * sinSqW = 9 * invAEM - 109 * t →
      33 < 100 * sinSqW) := by
  refine ⟨fun hem hw htri => ?_, fun ht0 ht1 hem hgqw => ?_⟩
  · -- 218000 * invA3 = 402 * (1000 * invA2) - 69000 * invAEM > (402 * 231 - 69000) * invAEM
    -- = 23862 * invAEM > 2834000 = 13 * 218000
    linarith
  · -- 24 * invAEM * (100 * sinSqW - 33) = 108 * invAEM - 10900 * t > 108 * invAEM - 10900 ≥ 0
    have hpos_em : 0 < invAEM := by linarith
    have h24_pos : 0 < 24 * invAEM := by linarith
    have hmul : 0 < (24 * invAEM) * (100 * sinSqW - 33) := by
      have hid : (24 * invAEM) * (100 * sinSqW - 33) = 108 * invAEM - 10900 * t := by
        linear_combination 100 * hgqw
      rw [hid]
      linarith
    exact sub_pos.mp (pos_of_mul_pos_right hmul h24_pos.le)

/-- **Single-step unification lower bound on `α₃⁻¹`, parametric form.**
Over any strict ordered commutative ring, if the one-loop triangle relation
`69 α_EM⁻¹ - 402 α₂⁻¹ + 218 α₃⁻¹ = 0` holds, `s · α_EM⁻¹ < α₂⁻¹`, and
`218 k ≤ (402 s - 69) α_EM⁻¹`, then `k < α₃⁻¹`.

No number from measurement enters: `s` (a lower edge for `α₂⁻¹ / α_EM⁻¹`) and
`k` (the bound sought on `α₃⁻¹`) are free. The first part of
`sm_orderedRing_rg_threshold_obstructions` is the case `s = 231/1000`, `k = 13`,
where the last hypothesis reads `2834000 < 23862 α_EM⁻¹`. -/
theorem rg_unification_invA3_gt_of_window
    (invAEM invA2 invA3 s k : R)
    (hs : s * invAEM < invA2)
    (hk : 218 * k ≤ (402 * s - 69) * invAEM)
    (htri : 69 * invAEM - 402 * invA2 + 218 * invA3 = 0) :
    k < invA3 := by
  -- 218 α₃⁻¹ = 402 α₂⁻¹ - 69 α_EM⁻¹ > (402 s - 69) α_EM⁻¹ ≥ 218 k
  linarith

/-- **One-loop Weinberg-angle lower bound, parametric form.**
Over any strict ordered commutative ring, if `0 < α_EM⁻¹`,
`24 α_EM⁻¹ sin²θ_W = 9 α_EM⁻¹ - 109 t`, and `109 t < (9 - 24 c) α_EM⁻¹`, then
`c < sin²θ_W`.

No number from measurement enters: `c` (the bound sought on `sin²θ_W`) and the
running length `t` are free. The second part of
`sm_orderedRing_rg_threshold_obstructions` is the case `c = 33/100`, where the last
hypothesis reads `10900 t < 108 α_EM⁻¹`; for `0 < t < 1` it holds as soon as
`α_EM⁻¹ ≥ 10900 / 108 ≈ 100.9`. -/
theorem rg_weinberg_sinSq_gt_of_window
    (invAEM sinSqW t c : R)
    (hem : 0 < invAEM)
    (hc : 109 * t < (9 - 24 * c) * invAEM)
    (hgqw : 24 * invAEM * sinSqW = 9 * invAEM - 109 * t) :
    c < sinSqW := by
  have h24 : 0 < 24 * invAEM := by linarith
  have hmul : 0 < (24 * invAEM) * (sinSqW - c) := by
    have hid : (24 * invAEM) * (sinSqW - c) = (9 - 24 * c) * invAEM - 109 * t := by
      linear_combination hgqw
    rw [hid]
    linarith
  exact sub_pos.mp (pos_of_mul_pos_right hmul h24.le)

end OrderedRingThresholdObstructions

/-! ## Section 3: Division-Free `U_q(sl₃)` Quantum Dimensions & Strange-Meson `(3, 4)` Channel Uniqueness -/

section DivisionFreeSl3AndStrangeMesonChannel

variable {R : Type*} [CommRing R]

/-- **Division-Free `U_q(sl₃)` Weyl Quantum Dimension `dim_q W_(a,b)` over `[CommRing R]`:**
For any highest weight `(a, b) ∈ ℕ²`, at least one of `(a + 1, b + 1, a + b + 2)` is even, so
`[a + 1]_q [b + 1]_q [a + b + 2]_q / [2]_q` lies in `ℤ[q, q⁻¹]` and is evaluated without division
via `AlphaEmParabolicCosetDim.qHalfEven`. -/
def qDimSl3U (q : Rˣ) (a b : ℕ) : R :=
  if (a + 1) % 2 = 0 then
    qHalfEven q ((a + 1) / 2) * qIntU q (b + 1) * qIntU q (a + b + 2)
  else if (b + 1) % 2 = 0 then
    qIntU q (a + 1) * qHalfEven q ((b + 1) / 2) * qIntU q (a + b + 2)
  else
    qIntU q (a + 1) * qIntU q (b + 1) * qHalfEven q ((a + b + 2) / 2)

/-- **Universal `[CommRing R]` Weyl Factorization:**
`[2]_q · qDimSl3U q a b = [a + 1]_q · [b + 1]_q · [a + b + 2]_q` for all `a, b : ℕ` without any
invertibility hypothesis on `[2]_q`. -/
theorem qIntU_two_mul_qDimSl3U (q : Rˣ) (a b : ℕ) :
    qIntU q 2 * qDimSl3U q a b =
      qIntU q (a + 1) * qIntU q (b + 1) * qIntU q (a + b + 2) := by
  unfold qDimSl3U
  split_ifs with ha hb
  · have h2a : 2 * ((a + 1) / 2) = a + 1 := by omega
    calc qIntU q 2 * (qHalfEven q ((a + 1) / 2) * qIntU q (b + 1) * qIntU q (a + b + 2))
        = (qIntU q 2 * qHalfEven q ((a + 1) / 2)) * qIntU q (b + 1) * qIntU q (a + b + 2) := by ring
      _ = qIntU q (2 * ((a + 1) / 2)) * qIntU q (b + 1) * qIntU q (a + b + 2) := by
            rw [← qIntU_two_mul_halfEven]
      _ = qIntU q (a + 1) * qIntU q (b + 1) * qIntU q (a + b + 2) := by rw [h2a]
  · have h2b : 2 * ((b + 1) / 2) = b + 1 := by omega
    calc qIntU q 2 * (qIntU q (a + 1) * qHalfEven q ((b + 1) / 2) * qIntU q (a + b + 2))
        = qIntU q (a + 1) * (qIntU q 2 * qHalfEven q ((b + 1) / 2)) * qIntU q (a + b + 2) := by ring
      _ = qIntU q (a + 1) * qIntU q (2 * ((b + 1) / 2)) * qIntU q (a + b + 2) := by
            rw [← qIntU_two_mul_halfEven]
      _ = qIntU q (a + 1) * qIntU q (b + 1) * qIntU q (a + b + 2) := by rw [h2b]
  · have h2ab : 2 * ((a + b + 2) / 2) = a + b + 2 := by omega
    calc qIntU q 2 * (qIntU q (a + 1) * qIntU q (b + 1) * qHalfEven q ((a + b + 2) / 2))
        = qIntU q (a + 1) * qIntU q (b + 1) * (qIntU q 2 * qHalfEven q ((a + b + 2) / 2)) := by ring
      _ = qIntU q (a + 1) * qIntU q (b + 1) * qIntU q (2 * ((a + b + 2) / 2)) := by
            rw [← qIntU_two_mul_halfEven]
      _ = qIntU q (a + 1) * qIntU q (b + 1) * qIntU q (a + b + 2) := by rw [h2ab]

/-- **Split-Bundle `F = V₂ ⊕ W₃*` Quantum Dimensions & Clebsch–Gordan Identities over `[CommRing R]`:**
1. `qDimSl3U q 0 0 = 1`, `qDimSl3U q 1 0 = [3]_q`, `qDimSl3U q 0 1 = [3]_q`;
2. `qDimSl3U q 1 1 = [2]_q [4]_q` and `qDimSl3U q 1 1 + qDimSl3U q 0 0 = [3]_q²` (`3 ⊗ 3̄ = 8 ⊕ 1`);
3. `qDimSl3U q 1 0 + qDimSl3U q 0 2 = [3]_q²` (`3̄ ⊗ 3̄ = 3 ⊕ 6̄`);
4. `[2]_q · qDimSl3U q 0 2 = [3]_q [4]_q` and `[3]_q [4]_q = [2]_q + [4]_q + [6]_q`;
5. Two-step Wenzl / Stiefel 4-strand coset identity `[4]_q! = [2]_q! · ([3]_q [4]_q)`. -/
theorem qDimSl3U_splitBundle_decompositions (q : Rˣ) :
    qDimSl3U q 0 0 = 1 ∧
    qDimSl3U q 1 0 = qIntU q 3 ∧
    qDimSl3U q 0 1 = qIntU q 3 ∧
    qDimSl3U q 1 1 = qIntU q 2 * qIntU q 4 ∧
    qDimSl3U q 1 1 + qDimSl3U q 0 0 = (qIntU q 3) ^ 2 ∧
    qDimSl3U q 1 0 + qDimSl3U q 0 2 = (qIntU q 3) ^ 2 ∧
    qIntU q 2 * qDimSl3U q 0 2 = qIntU q 3 * qIntU q 4 ∧
    qIntU q 3 * qIntU q 4 = qIntU q 2 + qIntU q 4 + qIntU q 6 ∧
    qFactU q 4 = qFactU q 2 * (qIntU q 3 * qIntU q 4) := by
  have h00 : qDimSl3U q 0 0 = 1 := by
    simp [qDimSl3U, qIntU, qHalfEven]
  have h10 : qDimSl3U q 1 0 = qIntU q 3 := by
    simp [qDimSl3U, qIntU, qHalfEven]
  have h01 : qDimSl3U q 0 1 = qIntU q 3 := by
    simp [qDimSl3U, qIntU, qHalfEven]
  have h11 : qDimSl3U q 1 1 = qIntU q 2 * qIntU q 4 := by
    apply eq_of_qPow_mul_eq q 4
    have hdef : qDimSl3U q 1 1 = qHalfEven q 1 * qIntU q 2 * qIntU q 4 := by
      simp [qDimSl3U]
    have hqhe1 : qHalfEven q 1 = 1 := by simp [qHalfEven]
    rw [hdef, hqhe1, one_mul]
  have hq2 : (q : R) * qIntU q 2 = (q : R) ^ 2 + 1 := by
    rw [qIntU_two]
    linear_combination Units.mul_inv q
  have h24_add_1 : qIntU q 2 * qIntU q 4 + 1 = (qIntU q 3) ^ 2 := by
    apply eq_of_qPow_mul_eq q 4
    have hL : (q : R) ^ 4 * (qIntU q 2 * qIntU q 4 + 1) =
        ((q : R) * qIntU q 2) * ((q : R) ^ 3 * qIntU q 4) + (q : R) ^ 4 := by ring
    have hR : (q : R) ^ 4 * (qIntU q 3) ^ 2 = ((q : R) ^ 2 * qIntU q 3) ^ 2 := by ring
    rw [hL, hR, hq2, qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega)]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    ring
  have h2_02 : qIntU q 2 * qDimSl3U q 0 2 = qIntU q 3 * qIntU q 4 := by
    rw [qIntU_two_mul_qDimSl3U]
    simp [qIntU]
  have h02_add : qIntU q 3 + qDimSl3U q 0 2 = (qIntU q 3) ^ 2 := by
    have hdef02 : qDimSl3U q 0 2 = qIntU q 1 * qIntU q 3 * qHalfEven q 2 := by
      simp [qDimSl3U]
    rw [hdef02]
    apply eq_of_qPow_mul_eq q 4
    have h1 : qIntU q 1 = 1 := by simp [qIntU]
    have hhe2 : (q : R) ^ 2 * qHalfEven q 2 = (q : R) ^ 4 + 1 := by
      simp only [qHalfEven, Finset.sum_range_succ, Finset.sum_range_zero]
      have hqi2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by
        rw [← mul_pow, Units.mul_inv, one_pow]
      linear_combination hqi2
    have hL : (q : R) ^ 4 * (qIntU q 3 + 1 * qIntU q 3 * qHalfEven q 2) =
        ((q : R) ^ 2 * qIntU q 3) * ((q : R) ^ 2 + (q : R) ^ 2 * qHalfEven q 2) := by ring
    have hR : (q : R) ^ 4 * (qIntU q 3) ^ 2 = ((q : R) ^ 2 * qIntU q 3) ^ 2 := by ring
    rw [h1, hL, hR, hhe2, qPow_mul_qIntU q (by omega)]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    ring
  have hcg34 : qIntU q 3 * qIntU q 4 = qIntU q 2 + qIntU q 4 + qIntU q 6 := by
    apply eq_of_qPow_mul_eq q 5
    have hL : (q : R) ^ 5 * (qIntU q 3 * qIntU q 4) =
        ((q : R) ^ 2 * qIntU q 3) * ((q : R) ^ 3 * qIntU q 4) := by ring
    have hR : (q : R) ^ 5 * (qIntU q 2 + qIntU q 4 + qIntU q 6) =
        (q : R) ^ 5 * qIntU q 2 + (q : R) ^ 5 * qIntU q 4 + (q : R) ^ 5 * qIntU q 6 := by ring
    rw [hL, hR, qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega),
      qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega)]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    ring
  refine ⟨h00, h10, h01, h11, ?_, ?_, h2_02, hcg34, qFactU_succ_succ q 2⟩
  · rw [h11, h00]; exact h24_add_1
  · rw [h10]; exact h02_add

/-- Minimal tensor degree `k` in `(V₂ ⊕ W₃*)^{⊗ k}` at which the `U_q(sl₂) × U_q(sl₃)` isotype
`V_n ⊗ W_(a,b)` (`n ≥ 1`) first appears: `V_n = Sym^{n-1} V₂` uses `n - 1` factors of `V₂`, each
`W_(1,0) ≅ Λ² W₃*` uses `2` factors of `W₃*`, and each `W_(0,1) = W₃*` uses `1` factor of `W₃*`. -/
def splitBundleMinDeg (n a b : ℕ) : ℕ :=
  (n - 1) + 2 * a + b

/-- **First-Principles Strange-Meson `(3, 4)` Channel Uniqueness Without Inputting `12`:**
Among **all** `U_q(sl₂) × U_q(sl₃)` isotypes `V_n ⊗ W_(a,b)` carrying:
1. a non-singlet weak-isospin / spin-flavour factor (`2 ≤ n`, as required for the `(K⁺, K⁰)` doublet), and
2. a genuine two-body `U_q(sl₃)` Dynkin rank (`2 ≤ a + b`, excluding colourless `W_(0,0)` and
   single-quark `W_(1,0), W_(0,1)` of rank `1`),
every channel requires tensor degree `k ≥ 3` in `(V₂ ⊕ W₃*)^{⊗ k}`, equality `k = 3` holds **if and
only if** `(n, a, b) = (2, 0, 2)` (`V₂ ⊗ Sym²_q W₃*`), and its division-free quantum dimension over
every `[CommRing R]` is forcibly `[3]_q · [4]_q = [2]_q + [4]_q + [6]_q`! -/
theorem minimal_nonsinglet_rankTwo_splitBundle_channel_unique
    (q : Rˣ) (n a b : ℕ) (hn : 2 ≤ n) (hrank : 2 ≤ a + b) :
    3 ≤ splitBundleMinDeg n a b ∧
    (splitBundleMinDeg n a b = 3 ↔ (n = 2 ∧ a = 0 ∧ b = 2)) ∧
    (splitBundleMinDeg n a b = 3 →
      qIntU q n * qDimSl3U q a b = qIntU q 3 * qIntU q 4 ∧
      qIntU q n * qDimSl3U q a b = qIntU q 2 + qIntU q 4 + qIntU q 6) := by
  unfold splitBundleMinDeg
  refine ⟨by omega, ?_, ?_⟩
  · constructor
    · intro h3
      omega
    · rintro ⟨rfl, rfl, rfl⟩
      rfl
  · intro h3
    have hnab : n = 2 ∧ a = 0 ∧ b = 2 := by omega
    rcases hnab with ⟨rfl, rfl, rfl⟩
    have hsp := qDimSl3U_splitBundle_decompositions q
    exact ⟨hsp.2.2.2.2.2.2.1, hsp.2.2.2.2.2.2.1.trans hsp.2.2.2.2.2.2.2.1⟩

/-- **Ring-Level Upgrade of `MesonTwelveDimChannels` (`0` `[Field]`):**
Over **every `[CommRing R]`**, all four coloured (`a + b ≠ 0`) `U_q(sl₂) × U_q(sl₃)` isotypes of
classical dimension `12` (`n · (a+1)(b+1)(a+b+2) = 24`) have division-free quantum dimension
identically equal to `[3]_q · [4]_q`. -/
theorem all_coloured_twelve_channels_eq_3x4_ring
    (q : Rˣ) (n a b : ℕ)
    (h12 : n * ((a + 1) * (b + 1) * (a + b + 2)) = 24)
    (hcol : a + b ≠ 0) :
    qIntU q n * qDimSl3U q a b = qIntU q 3 * qIntU q 4 := by
  have hn_pos : 1 ≤ n := by
    rcases Nat.eq_zero_or_pos n with rfl | hp
    · simp at h12
    · exact hp
  have hle24 : (a + 1) * (b + 1) * (a + b + 2) ≤ 24 := by
    calc (a + 1) * (b + 1) * (a + b + 2)
        ≤ n * ((a + 1) * (b + 1) * (a + b + 2)) := Nat.le_mul_of_pos_left _ hn_pos
      _ = 24 := h12
  have ha3 : a ≤ 3 := by
    by_contra hc; push_neg at hc
    have h1 : a + 1 ≤ (a + 1) * (b + 1) := Nat.le_mul_of_pos_right _ (Nat.succ_pos b)
    have h2 : (a + 1) * (a + 2) ≤ (a + 1) * (b + 1) * (a + b + 2) := Nat.mul_le_mul h1 (by omega)
    nlinarith
  have hb3 : b ≤ 3 := by
    by_contra hc; push_neg at hc
    have h1 : b + 1 ≤ (a + 1) * (b + 1) := Nat.le_mul_of_pos_left _ (Nat.succ_pos a)
    have h2 : (b + 1) * (b + 2) ≤ (a + 1) * (b + 1) * (a + b + 2) := Nat.mul_le_mul h1 (by omega)
    nlinarith
  have hcases :
      (n = 2 ∧ a = 2 ∧ b = 0) ∨ (n = 2 ∧ a = 0 ∧ b = 2) ∨
      (n = 4 ∧ a = 1 ∧ b = 0) ∨ (n = 4 ∧ a = 0 ∧ b = 1) := by
    interval_cases a <;> interval_cases b <;> omega
  have hsp := qDimSl3U_splitBundle_decompositions q
  rcases hcases with ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl⟩
  · -- (2, 2, 0): qIntU q 2 * qDimSl3U q 2 0 = qIntU q 3 * qIntU q 1 * qIntU q 4 = qIntU q 3 * qIntU q 4
    rw [qIntU_two_mul_qDimSl3U]
    simp [qIntU]
  · exact hsp.2.2.2.2.2.2.1
  · rw [hsp.2.1]; ring
  · rw [hsp.2.2.1]; ring

/-- **Division-Free Cyclotomic Curvature-Gap Identities for `12 = a · b` over `[CommRing R]`:**
1. `[2]_q [6]_q - [3]_q [4]_q = ([2]_q - 2) · [2]_q · [3]_q · ([2]_q + [3]_q)`,
2. `[1]_q [12]_q - [2]_q [6]_q = ([2]_q - 2) · [6]_q · ([2]_q + [3]_q) · ([3]_q + [4]_q)`. -/
theorem twelve_factorizations_cyclotomic_gaps_ring (q : Rˣ) :
    qIntU q 2 * qIntU q 6 - qIntU q 3 * qIntU q 4 =
      (qIntU q 2 - 2) * qIntU q 2 * qIntU q 3 * (qIntU q 2 + qIntU q 3) ∧
    qIntU q 1 * qIntU q 12 - qIntU q 2 * qIntU q 6 =
      (qIntU q 2 - 2) * qIntU q 6 * (qIntU q 2 + qIntU q 3) * (qIntU q 3 + qIntU q 4) := by
  have hq2 : (q : R) * qIntU q 2 = (q : R) ^ 2 + 1 := by
    rw [qIntU_two]
    linear_combination Units.mul_inv q
  refine ⟨?_, ?_⟩
  · apply eq_of_qPow_mul_eq q 6
    have hL : (q : R) ^ 6 * (qIntU q 2 * qIntU q 6 - qIntU q 3 * qIntU q 4) =
        ((q : R) * qIntU q 2) * ((q : R) ^ 5 * qIntU q 6) -
          (q : R) * ((q : R) ^ 2 * qIntU q 3) * ((q : R) ^ 3 * qIntU q 4) := by ring
    have hR : (q : R) ^ 6 * ((qIntU q 2 - 2) * qIntU q 2 * qIntU q 3 * (qIntU q 2 + qIntU q 3)) =
        ((q : R) * qIntU q 2 - 2 * (q : R)) * ((q : R) * qIntU q 2) * ((q : R) ^ 2 * qIntU q 3) *
          ((q : R) * ((q : R) * qIntU q 2) + ((q : R) ^ 2 * qIntU q 3)) := by ring
    rw [hL, hR, hq2, qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega),
      qPow_mul_qIntU q (by omega)]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    ring
  · apply eq_of_qPow_mul_eq q 11
    have hL : (q : R) ^ 11 * (qIntU q 1 * qIntU q 12 - qIntU q 2 * qIntU q 6) =
        qIntU q 1 * ((q : R) ^ 11 * qIntU q 12) -
          (q : R) ^ 5 * ((q : R) * qIntU q 2) * ((q : R) ^ 5 * qIntU q 6) := by ring
    have hR : (q : R) ^ 11 * ((qIntU q 2 - 2) * qIntU q 6 * (qIntU q 2 + qIntU q 3) * (qIntU q 3 + qIntU q 4)) =
        ((q : R) * qIntU q 2 - 2 * (q : R)) * ((q : R) ^ 5 * qIntU q 6) *
          ((q : R) * ((q : R) * qIntU q 2) + ((q : R) ^ 2 * qIntU q 3)) *
          ((q : R) * ((q : R) ^ 2 * qIntU q 3) + ((q : R) ^ 3 * qIntU q 4)) := by ring
    rw [hL, hR, show qIntU q 1 = 1 by simp [qIntU], hq2,
      qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega),
      qPow_mul_qIntU q (by omega), qPow_mul_qIntU q (by omega)]
    simp only [Finset.sum_range_succ, Finset.sum_range_zero]
    ring

/-- **Formal-Group Tangent UV Cutoff Identity (`CausalGlideAndSpiroidOpening` Bridge, `[CommRing R]`):**
For `q : Rˣ` and asymmetric Jackson/Planck deformation coordinate `s = ℏ_q = 1 - q⁻¹`:
1. `(1 - s) · q = 1` and `q - 1 = q · s` (`first_step_q_sub_one`);
2. The first-step formal-group tangent cutoff `1 + formalGlide 0 s` equals `1 + ℏ_q = 2 - q⁻¹`;
3. Its exact remainder below the multiplicative Reeb step `q` is
   `q - (1 + formalGlide 0 s) = q · s² = [2]_q - 2`. -/
theorem formalGlide_tangent_uv_cutoff_and_gap (q : Rˣ) :
    let s : R := 1 - ((q⁻¹ : Rˣ) : R)
    (1 - s) * (q : R) = 1 ∧
    (q : R) - 1 = (q : R) * s ∧
    1 + formalGlide (0 : R) s = 2 - ((q⁻¹ : Rˣ) : R) ∧
    (q : R) - (1 + formalGlide (0 : R) s) = (q : R) * s ^ 2 ∧
    (q : R) - (1 + formalGlide (0 : R) s) = qIntU q 2 - 2 := by
  intro s
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have h1ms : (1 - s) * (q : R) = 1 := by
    dsimp only [s]
    linear_combination hqi
  have hqm1 : (q : R) - 1 = (q : R) * s := first_step_q_sub_one h1ms
  rw [formalGlide_zero_left, qIntU_two]
  refine ⟨h1ms, hqm1, by dsimp only [s]; ring, ?_, ?_⟩
  · dsimp only [s]
    linear_combination (2 - ((q⁻¹ : Rˣ) : R)) * hqi
  · dsimp only [s]
    ring

end DivisionFreeSl3AndStrangeMesonChannel

/-! ## Section 4: Ordered-Ring Factorization Minimum, `StrangePseudoscalarFusionChannelClass` & Package -/

section OrderedChannelAndConditionalPremise

/-- **Strict Factorization Minimum `12 < [3]_q [4]_q < [2]_q [6]_q < [1]_q [12]_q` over Ordered Rings (`0` `[Field]`):**
For any strict ordered commutative ring `R` and `q : Rˣ` with `(1 : R) < q`, `(3, 4)` achieves the
strict minimum among all classical factorizations of `12` while strictly exceeding `12`. -/
theorem twelve_factorizations_strict_ordering_orderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (hq1 : (1 : R) < (q : R)) :
    (12 : R) < qIntU q 3 * qIntU q 4 ∧
    qIntU q 3 * qIntU q 4 < qIntU q 2 * qIntU q 6 ∧
    qIntU q 2 * qIntU q 6 < qIntU q 1 * qIntU q 12 := by
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one hq1
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hqi_pos : (0 : R) < ((q⁻¹ : Rˣ) : R) :=
    pos_of_mul_pos_right (by rw [hqi]; exact zero_lt_one) hq_pos.le
  have hhab_eq : (q : R) * (qIntU q 2 - 2) = ((q : R) - 1) ^ 2 := by
    rw [qIntU_two]
    linear_combination hqi
  have hhab_pos : (0 : R) < qIntU q 2 - 2 := by
    have hsq_pos : (0 : R) < ((q : R) - 1) ^ 2 := sq_pos_of_pos (sub_pos.mpr hq1)
    rw [← hhab_eq] at hsq_pos
    exact pos_of_mul_pos_right hsq_pos hq_pos.le
  have hdiff_pos : (0 : R) < (q : R) - ((q⁻¹ : Rˣ) : R) := by
    have hmul : (q : R) * ((q : R) - ((q⁻¹ : Rˣ) : R)) = ((q : R) - 1) * ((q : R) + 1) := by
      linear_combination -hqi
    have hrhs : (0 : R) < ((q : R) - 1) * ((q : R) + 1) :=
      mul_pos (sub_pos.mpr hq1) (by linarith)
    rw [← hmul] at hrhs
    exact pos_of_mul_pos_right hrhs hq_pos.le
  have h3_gt : (3 : R) < qIntU q 3 := by
    have h3_eq : qIntU q 3 = ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 3 := by
      apply eq_of_qPow_mul_eq q 2
      rw [qPow_mul_qIntU q (by omega)]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero]
      have hqi2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by
        rw [← mul_pow, Units.mul_inv, one_pow]
      linear_combination 2 * (q : R) ^ 2 * hqi - hqi2
    rw [h3_eq]
    have : (0 : R) < ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 := sq_pos_of_pos hdiff_pos
    linarith
  have h2_gt : (2 : R) < qIntU q 2 := by linarith
  have h4_gt : (4 : R) < qIntU q 4 := by
    have h4_eq : qIntU q 4 = qIntU q 2 * (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 2) := by
      apply eq_of_qPow_mul_eq q 3
      have hq2 : (q : R) * qIntU q 2 = (q : R) ^ 2 + 1 := by
        rw [qIntU_two]
        linear_combination hqi
      have hR : (q : R) ^ 3 * (qIntU q 2 * (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 2)) =
          ((q : R) * qIntU q 2) * ((q : R) ^ 2 * (((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 + 2)) := by ring
      rw [qPow_mul_qIntU q (by omega), hR, hq2]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero]
      have hqi2 : (q : R) ^ 2 * ((q⁻¹ : Rˣ) : R) ^ 2 = 1 := by
        rw [← mul_pow, Units.mul_inv, one_pow]
      linear_combination (2 * (q : R) ^ 4 + 2 * (q : R) ^ 2) * hqi - ((q : R) ^ 2 + 1) * hqi2
    rw [h4_eq]
    have hsq : (0 : R) < ((q : R) - ((q⁻¹ : Rˣ) : R)) ^ 2 := sq_pos_of_pos hdiff_pos
    nlinarith
  have h6_pos : (0 : R) < qIntU q 6 := qIntU_pos_ordered hq_pos (by decide)
  obtain ⟨hgap1, hgap2⟩ := twelve_factorizations_cyclotomic_gaps_ring q
  have hd1 : (0 : R) < qIntU q 2 * qIntU q 6 - qIntU q 3 * qIntU q 4 := by
    rw [hgap1]
    exact mul_pos (mul_pos (mul_pos hhab_pos (by linarith)) (by linarith)) (by linarith)
  have hd2 : (0 : R) < qIntU q 1 * qIntU q 12 - qIntU q 2 * qIntU q 6 := by
    rw [hgap2]
    exact mul_pos (mul_pos (mul_pos hhab_pos h6_pos) (by linarith)) (by linarith)
  exact ⟨by nlinarith, by linarith, by linarith⟩

/-- **Non-Vacuous Conditional Premise Carrier (`§3b-cond`, `0` Global Instances):**
Isolates the two unproved physical identifications required to pass from the proved algebraic
uniqueness of `V₂ ⊗ Sym²_q W₃*` (`minimal_nonsinglet_rankTwo_splitBundle_channel_unique`) and the
proved formal-group tangent UV cutoff `1 + formalGlide 0 ℏ_q = 2 - q⁻¹`
(`formalGlide_tangent_uv_cutoff_and_gap`) to the charged kaon-to-pion mass-squared relation:
1. *Channel-to-mass bridge:* the strong pseudoscalar `m_K² / m_π²` core evaluates the minimal
   non-singlet rank-2 split-bundle quantum dimension `dim_q(V₂ ⊗ W_(0,2)) = qIntU q 2 * qDimSl3U q 0 2`
   (rather than a closed-word convention-D Markov trace ratio, which `MesonJonesTraceUnitRatio`
   proves collapses to `±2^m ≠ 12` at `q = 1`);
2. *Tangent worldline proper-time cutoff:* the electromagnetic proper-time excursion `logOneAddHbar`
   satisfies the strict Padé/concavity bracket `2 ℏ_q < (2 + ℏ_q) · logOneAddHbar` and
   `logOneAddHbar < ℏ_q` of `ln(1 + ℏ_q)` (`ℏ_q = 1 - q⁻¹`) and enters additively as
   `mKSq = mpiSq * (qIntU q 2 * qDimSl3U q 0 2 + alphaOverPi * (1 + logOneAddHbar))`. -/
class StrangePseudoscalarFusionChannelClass
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (mpiSq mKSq alphaOverPi logOneAddHbar : R) : Prop where
  /-- Hyperbolic substrate regime `1 < q`. -/
  one_lt_q : (1 : R) < (q : R)
  /-- Strictly positive charged-pion mass-squared scale `0 < m_π²`. -/
  mpiSq_pos : (0 : R) < mpiSq
  /-- Strictly positive electromagnetic loop factor `0 < α_EM / π`. -/
  alphaOverPi_pos : (0 : R) < alphaOverPi
  /-- Strict lower Padé bound `2 ℏ_q < (2 + ℏ_q) · ln(1 + ℏ_q)` for `ℏ_q = 1 - q⁻¹ > 0`. -/
  log_gt_pade_lower :
    2 * (1 - ((q⁻¹ : Rˣ) : R)) < (2 + (1 - ((q⁻¹ : Rˣ) : R))) * logOneAddHbar
  /-- Strict upper tangent concavity bound `ln(1 + ℏ_q) < ℏ_q`. -/
  log_lt_hbar : logOneAddHbar < 1 - ((q⁻¹ : Rˣ) : R)
  /-- Conditional pseudoscalar strange-meson mass-squared relation on the unique minimal `k = 3`
  non-singlet rank-2 channel `V₂ ⊗ W_(0,2)` with first-step formal-group tangent UV cutoff. -/
  strange_meson_mass_sq_eq :
    mKSq = mpiSq * (qIntU q 2 * qDimSl3U q 0 2 + alphaOverPi * (1 + logOneAddHbar))

/-- **Consequences of `StrangePseudoscalarFusionChannelClass` over Any Strict Ordered Commutative Ring:**
Under `[StrangePseudoscalarFusionChannelClass q mpiSq mKSq alphaOverPi logOneAddHbar]`, the channel
core equals `[3]_q [4]_q`, strictly exceeds `12 · m_π²`, and brackets `m_K²` strictly between the
pure strong core `m_π² [3]_q [4]_q` and the linearized tangent upper bound
`m_π² ([3]_q [4]_q + (α_EM / π)(2 - q⁻¹))`. -/
theorem strange_meson_bounds_of_channel_class
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : Rˣ) (mpiSq mKSq alphaOverPi logOneAddHbar : R)
    [inst : StrangePseudoscalarFusionChannelClass q mpiSq mKSq alphaOverPi logOneAddHbar] :
    mKSq = mpiSq * (qIntU q 3 * qIntU q 4 + alphaOverPi * (1 + logOneAddHbar)) ∧
    12 * mpiSq < mpiSq * (qIntU q 3 * qIntU q 4) ∧
    mpiSq * (qIntU q 3 * qIntU q 4) < mKSq ∧
    mKSq < mpiSq * (qIntU q 3 * qIntU q 4 + alphaOverPi * (2 - ((q⁻¹ : Rˣ) : R))) := by
  have hsp := (qDimSl3U_splitBundle_decompositions q).2.2.2.2.2.2.1
  have hord := twelve_factorizations_strict_ordering_orderedRing q inst.one_lt_q
  have heq : mKSq = mpiSq * (qIntU q 3 * qIntU q 4 + alphaOverPi * (1 + logOneAddHbar)) := by
    rw [inst.strange_meson_mass_sq_eq, hsp]
  have hq_pos : (0 : R) < (q : R) := lt_trans zero_lt_one inst.one_lt_q
  have hqi : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
  have hhbar_pos : (0 : R) < 1 - ((q⁻¹ : Rˣ) : R) := by
    have hmul : (q : R) * (1 - ((q⁻¹ : Rˣ) : R)) = (q : R) - 1 := by linear_combination -hqi
    have hsub : (0 : R) < (q : R) - 1 := sub_pos.mpr inst.one_lt_q
    rw [← hmul] at hsub
    exact pos_of_mul_pos_right hsub hq_pos.le
  have h2ph_pos : (0 : R) < 2 + (1 - ((q⁻¹ : Rˣ) : R)) := by linarith
  have hlog_pos : (0 : R) < logOneAddHbar :=
    pos_of_mul_pos_right (lt_trans (by linarith) inst.log_gt_pade_lower) h2ph_pos.le
  have h1plog_pos : (0 : R) < 1 + logOneAddHbar := by linarith
  have hem_pos : (0 : R) < alphaOverPi * (1 + logOneAddHbar) :=
    mul_pos inst.alphaOverPi_pos h1plog_pos
  have hem_lt : alphaOverPi * (1 + logOneAddHbar) < alphaOverPi * (2 - ((q⁻¹ : Rˣ) : R)) := by
    refine mul_lt_mul_of_pos_left ?_ inst.alphaOverPi_pos
    linarith [inst.log_lt_hbar]
  refine ⟨heq, ?_, ?_, ?_⟩
  · nlinarith [hord.1, inst.mpiSq_pos]
  · rw [heq]
    nlinarith [inst.mpiSq_pos, hem_pos]
  · rw [heq]
    nlinarith [inst.mpiSq_pos, hem_lt]

/-- **Constructive `ℚ` Non-Vacuity Witness for `StrangePseudoscalarFusionChannelClass`:**
Instantiates `StrangePseudoscalarFusionChannelClass` explicitly at `q = 2 ∈ ℚˣ` (`ℏ_q = 1/2`,
`logOneAddHbar = 9/20 ∈ (2/5, 1/2)`, `mpiSq = 1`, `alphaOverPi = 1/400`), certifying that the
conditional premise class is satisfiable without registering any global instance. -/
theorem strangePseudoscalarFusionChannelClass_nonvacuous_rat :
    let q2 : ℚˣ := Units.mk0 (2 : ℚ) (by norm_num)
    let logVal : ℚ := 9 / 20
    let alphaPi : ℚ := 1 / 400
    let mKSqVal : ℚ := 1 * (qIntU q2 2 * qDimSl3U q2 0 2 + alphaPi * (1 + logVal))
    StrangePseudoscalarFusionChannelClass q2 1 mKSqVal alphaPi logVal := by
  intro q2 logVal alphaPi mKSqVal
  refine
    { one_lt_q := by change (1 : ℚ) < 2; norm_num
      mpiSq_pos := by norm_num
      alphaOverPi_pos := by dsimp only [alphaPi]; norm_num
      log_gt_pade_lower := by
        change (2 : ℚ) * (1 - (2 : ℚ)⁻¹) < (2 + (1 - (2 : ℚ)⁻¹)) * (9 / 20)
        norm_num
      log_lt_hbar := by
        change (9 / 20 : ℚ) < 1 - (2 : ℚ)⁻¹
        norm_num
      strange_meson_mass_sq_eq := rfl }

/-- **Unified Pre-Fibre `T2` Theorem Package (`weinberg_rg_and_strange_meson_channel_package`):**
Bundles the cleared 1-loop `SU(2)_L × U(1)_Y` beta-function derivation, Georgi–Quinn–Weinberg
running and `(M_W, M_Z)` mass identities, and the minimal non-singlet rank-2 `(3, 4)` strange-meson
channel uniqueness + formal-group tangent UV cutoff over `[CommRing R]`. -/
theorem weinberg_rg_and_strange_meson_channel_package
    {R : Type*} [CommRing R] (q : Rˣ) :
    (thirtyBeta1 (3 : R) 1 = 123 ∧
      sixBeta2 (3 : R) 1 = -19 ∧
      thirtyBeta1 (3 : R) 1 - thirtyBeta2 (3 : R) 1 = 218 ∧
      eighteenBetaEM (3 : R) 1 = 66) ∧
    (∀ invAU invA1 invA2 invAEM sinSqW t : R,
      10 * invA1 = 10 * invAU + 41 * t →
      6 * invA2 = 6 * invAU - 19 * t →
      3 * invAEM = 5 * invA1 + 3 * invA2 →
      3 * invAEM = 8 * invAU + 11 * t →
      invAEM * sinSqW = invA2 →
      6 * invAEM = 16 * invAU + 22 * t ∧
      24 * invAEM * sinSqW = 9 * invAEM - 109 * t ∧
      24 * invAEM * (1 - sinSqW) = 15 * invAEM + 109 * t) ∧
    (∀ n a b : ℕ, 2 ≤ n → 2 ≤ a + b →
      3 ≤ splitBundleMinDeg n a b ∧
      (splitBundleMinDeg n a b = 3 ↔ (n = 2 ∧ a = 0 ∧ b = 2))) ∧
    (qIntU q 2 * qDimSl3U q 0 2 = qIntU q 3 * qIntU q 4 ∧
      qIntU q 3 * qIntU q 4 = qIntU q 2 + qIntU q 4 + qIntU q 6 ∧
      qFactU q 4 = qFactU q 2 * (qIntU q 3 * qIntU q 4) ∧
      (q : R) - (1 + formalGlide (0 : R) (1 - ((q⁻¹ : Rˣ) : R))) =
        (q : R) * (1 - ((q⁻¹ : Rˣ) : R)) ^ 2) := by
  have hb := sm_cleared_oneLoop_betas_three_gen (R := R)
  have hsp := qDimSl3U_splitBundle_decompositions q
  have hfg := formalGlide_tangent_uv_cutoff_and_gap q
  refine ⟨⟨hb.1, hb.2.1, hb.2.2.2.2.2.1, hb.2.2.2.2.2.2⟩, ?_, ?_,
    ⟨hsp.2.2.2.2.2.2.1, hsp.2.2.2.2.2.2.2.1, hsp.2.2.2.2.2.2.2.2, hfg.2.2.2.1⟩⟩
  · intro invAU invA1 invA2 invAEM sinSqW t h1 h2 hem hem3 hsin
    have hg := georgi_quinn_weinberg_cleared_running invAU invA1 invA2 invAEM sinSqW t h1 h2 hem
    exact ⟨hg.1, (hg.2.2 hem3 hsin).1, (hg.2.2 hem3 hsin).2⟩
  · intro n a b hn hrank
    have hm := minimal_nonsinglet_rankTwo_splitBundle_channel_unique q n a b hn hrank
    exact ⟨hm.1, hm.2.1⟩

end OrderedChannelAndConditionalPremise

end QOU.StandardModel.WeinbergAngleRgAndStrangeMesonChannel
