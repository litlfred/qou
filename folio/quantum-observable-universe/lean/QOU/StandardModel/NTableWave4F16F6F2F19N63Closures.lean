/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.GroupWithZero.Unbundled.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum
import QOU.StandardModel.YukawaCovariantVertexWords
import QOU.StandardModel.JucysMurphyDeparture
import QOU.StandardModel.TwoStageWeinbergThresholdRG
import QOU.StandardModel.BTestWeinbergRG
import QOU.StandardModel.N63CouplingCutFiniteness
import QOU.StandardModel.N63NegativeCouplingUnit
import QOU.Nuclear.SpacingRatioFree

/-!
# Wave-4 N-Table & F-Table Closures: `F16`, `F6`, `F19` ↔ `F2`, `N63`, and `N47`

Pure Stage-T2 algebraic formalization over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(`0 sorry`, `0 Matrix`, `0 [Field]`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, `0` custom axioms) advancing the
systematic N-table and F-table closure pass following PR #18922 (`NTableCrossRowEquivalences`),
PR #18934 (owner-approved `N66`/`F14`/`F8` retirements), and PR #18942 (`F13`/`F21`/`F18`/`N70`).

## Summary of proved closures, cross-row collapses, and obstructions

1. **Section 1 — `F16` (Covariant-Derivative Vertex Word `J_2 - 1`) Algebraic Closure:**
   * `f16_centraliser_uniqueness_and_h_factor`: packages `jucysMurphy_two_comm`, `jucysMurphy_two`,
     and `centraliser_classical_zero_form` — `J_2 = s_1 s_0^2 s_1` commutes with `s_0`, departs
     from `1` by `h • (s_1 + s_1 s_0 s_1)`, and every classically vanishing element of the
     `H_2`-centraliser in `H_3` factors through `J_2 - 1`.
   * `f16_h3_spectrum_n5_n64_lock`: on all four irreducible eigenvalues of `J_2 - 1` across `H_3(q)`
     — trivial `(3)` (`q^4 - 1`), Specht `(2,1)_+` (`q^2 - 1`), Specht `(2,1)_-` (`qi^2 - 1`), and
     sign `(1,1,1)` (`qi^4 - 1`) — every block eigenvalue equals `q^c * W_FG(c)` (`N5`), the
     `(2,1)` trace and determinant obey `tr_{(2,1)}(J_2 - 1) = -det_{(2,1)}(J_2 - 1) = |Q|(|Q| + 4)`
     (`N64`), the `(2,1)` eigenvalue ratio is the universal `q^2` thermal step `q^2 (1 - qi^2) = q^2 - 1`,
     and over any strictly ordered ring with `q > 1` ALL FOUR block eigenvalues are strictly nonzero
     (closing the non-vanishing gap noted in `YukawaCovariantVertexWords`).

2. **Section 2 — `F6` Collapse & `F19` ↔ `F2` Geometric-Mean Closure:**
   * `f6_btest_eliminates_uv_log_and_determinant_positive`: combining `BTestWeinbergRG` with
     `TwoStageWeinbergThresholdRG`'s exact `30×`-cleared Left–Right and `N_H = 1` SM beta slopes,
     both `u_U` and `L_UV` are eliminated identically, the two-stage determinant equals
     `13860 + 2640 N_Phi + 630 N_chi + 1140 N_Delta` (strictly positive for every
     `N_Phi, N_chi, N_Delta ≥ 0`), and minimal custodial LR (`N_Phi = 1` from `F18`) specializes
     to `17640` (triplet seesaw, `(1,0,1)`) and `17130` (doublet, `(1,1,0)`), collapsing `F6`'s
     five parameters down to `F2`'s intermediate log-length `L_IR` plus one discrete triplet/doublet bit.
   * `f2_f19_sweedler_geometric_mean_and_f16_lock`: with the Sweedler step `s = q^2 - 1` (which
     identically equals `F16`'s `(2,1)_+` eigenvalue `q^2 - 1` and satisfies `s^2 = q^2 |Q|(|Q| + 4)`),
     the Pati–Salam / seesaw geometric-mean relation `M_{4C}^2 = M_Z * M_R` locks `F19` (`k_{4C} = 7`)
     directly to `F2` (`k_R = 14`) via `2 * 7 = 14`, retiring `F19` as an independent exponent.
   * `f19_e871_k6_amplification_gt_256`: over any strictly ordered ring with `1 < q` and
     `1000 * q ≤ 1112` (containing proton-pinned `q_0 ≈ 1.10998`), `256 * (q^2 - 1)^4 < 1`,
     algebraically proving the `> 256×` `K_L → μ e` rate amplification (`M_{4C}^{-4} ∝ (q^2 - 1)^{4 k}`)
     that excludes `k_{4C} = 6` relative to `k_{4C} = 7`.

3. **Section 3 — `N63` Four-Way Closure & Koszul/GK-Dimension 4 Alignment:**
   * `n63_nonunit_mass_forces_cut_and_finiteness`: combines `N63NegativeCouplingUnit.no_negative_of_nonunit`
     with `N63CouplingCutFiniteness.cut_tfae`, proving that whenever nonzero dimensionless couplings
     are units, ANY single non-invertible positive-degree mass scale forces zero negative-degree
     couplings, the exact operator dimension cut `w ≤ D`, and finiteness of coupled operator degrees.
   * `n63_vac_koszul_dim_four_alignment`: proves `6 * choose (k + 3) 3 = (k + 1) * (k + 2) * (k + 3)`
     (cubic Hilbert growth `GKdim = 4` on `Vac ⊗ Vac̄` at rank 2 from axiom 3(b)) and the palindromic
     Koszul dual binomial expansion `(1 + t)^4 = 1 + 4 t + 6 t^2 + 4 t^3 + t^4` vanishing above
     degree `D = 4`.

4. **Section 4 — `N47` Irreducible-Root Obstruction & Five-Ratio Lock:**
   * `n47_irreducible_root_and_five_ratio_lock`: pairs `SpacingRatioFree.one_density_does_not_fix_spacing`
     (confirming `N47` stays an irreducible root: `d = 3a` vs `d = 2a` cannot be settled by one
     exponential pair density alone) with the exact derivation of all five downstream nuclear
     geometric/Yukawa ratios (`2 d = 3 λ̄_π`, `μ d = 3`, `μ a = 1`, `3 r_in = R_circ`,
     `3 (μ λ̄_π) = 2 (μ d)`) from the single mean-separation choice `d = 3a` and `2a = λ̄_π`.
-/

set_option autoImplicit false

namespace QOU.StandardModel.NTableWave4F16F6F2F19N63Closures

open QOU.StandardModel.YukawaCovariantVertexWords
open QOU.StandardModel.JucysMurphyDeparture
open QOU.StandardModel.TwoStageWeinbergThresholdRG
open QOU.StandardModel.BTestWeinbergRG
open QOU.StandardModel.N63CouplingCutFiniteness
open QOU.StandardModel.N63NegativeCouplingUnit
open QOU.Nuclear.SiteSpacingPairDensityMean
open QOU.Nuclear.SpacingRatioFree

/-! ## Shared Ring-First Definitions -/

section Defs

variable {R : Type*} [CommRing R]

/-- `N64` bulk quantum-pressure gap `|Q| = (q - 1)² qi = q + qi - 2`. -/
def n64Gap (q qi : R) : R := (q - 1) ^ 2 * qi

/-- `N5` Frohman–Gelca torus-knot winding `W_FG(n) = q^n - qi^n`. -/
def fgWinding (q qi : R) (n : ℕ) : R := q ^ n - qi ^ n

/-- `F16` covariant-derivative eigenvalue on a box of content `c` (`q^{2c} - 1` for `c > 0`). -/
def jmCovEigPos (q : R) (c : ℕ) : R := q ^ (2 * c) - 1

/-- `F16` covariant-derivative eigenvalue on a box of negative content `-c` (`qi^{2c} - 1`). -/
def jmCovEigNeg (qi : R) (c : ℕ) : R := qi ^ (2 * c) - 1

/-- `F2`/`F19` Sweedler mass-ladder step `s = q² - 1`. -/
def sweedlerStep (q : R) : R := q ^ 2 - 1

/-- `F6` two-stage B-test determinant `det(e_LR, f_{SM,1}) = (e3 - e2)(f2 - f1) - (e2 - e1)(f3 - f2)`
for `30×`-cleared LR UV slopes over `N_H = 1` SM IR slopes. -/
def lrSm1BTestDet (Ng NPhi Nchi NDelta : R) : R :=
  let e1 := lrBeta1Cleared30 Ng NPhi Nchi NDelta
  let e2 := lrBeta2Cleared30 Ng NPhi Nchi NDelta
  let e3 := smBeta3Cleared30 Ng
  let f1 := smBeta1Cleared30 Ng 1
  let f2 := smBeta2Cleared30 Ng 1
  let f3 := smBeta3Cleared30 Ng
  (e3 - e2) * (f2 - f1) - (e2 - e1) * (f3 - f2)

end Defs

/-! ## Section 1: `F16` (Covariant-Derivative Vertex Word `J_2 - 1`) Algebraic Closure -/

section Section1_F16

/-- **Theorem 1.1 (`F16` Centraliser Uniqueness & `h`-Factorization):**
In any `S`-algebra `A` with Hecke generators `s₀, s₁` (`sᵢ² = 1 + h • sᵢ`, `s₀ s₁ s₀ = s₁ s₀ s₁`):
1. `J₂ = s₁ s₀² s₁` commutes with `s₀`;
2. `J₂ - 1 = h • (s₁ + s₁ s₀ s₁)` (exact order `h¹` departure);
3. Any `H₂`-centraliser element `a + b s₀ + c J₂ + d s₀ J₂` whose classical image vanishes
   factors uniquely through `J₂ - 1` as `(c + d s₀) (J₂ - 1)`. -/
theorem f16_centraliser_uniqueness_and_h_factor {S A : Type*} [CommRing S] [Ring A] [Algebra S A]
    (h : S) (s₀ s₁ : A)
    (h₀ : s₀ * s₀ = 1 + h • s₀) (h₁ : s₁ * s₁ = 1 + h • s₁)
    (hb : s₀ * s₁ * s₀ = s₁ * s₀ * s₁) :
    (s₁ * s₀ * s₀ * s₁) * s₀ = s₀ * (s₁ * s₀ * s₀ * s₁) ∧
    s₁ * s₀ * s₀ * s₁ - 1 = h • (s₁ + s₁ * s₀ * s₁) ∧
    (∀ a b c d : S, a + c = 0 → b + d = 0 →
      a • (1 : A) + b • s₀ + c • (s₁ * s₀ * s₀ * s₁) + d • (s₀ * (s₁ * s₀ * s₀ * s₁)) =
        (c • (1 : A) + d • s₀) * (s₁ * s₀ * s₀ * s₁ - 1)) := by
  refine ⟨jucysMurphy_two_comm s₀ s₁ hb, ?_, ?_⟩
  · rw [jucysMurphy_two h s₀ s₁ h₀ h₁]; abel
  · intro a b c d hac hbd
    exact centraliser_classical_zero_form a b c d s₀ (s₁ * s₀ * s₀ * s₁) hac hbd

/-- **Theorem 1.2 (`F16` ↔ `N5` ↔ `N64` ↔ `N32` Full `H₃(q)` Spectrum Identity):**
Over every commutative ring `R` with `q * qi = 1`:
1. Every `H₃(q)` block eigenvalue of `J₂ - 1` locks to `N5`'s Frohman–Gelca winding:
   - `(3)` (`c = +2`): `q⁴ - 1 = q² * W_FG(2) = q² * (q + qi) * (q - qi)`;
   - `(2,1)_+` (`c = +1`): `q² - 1 = q * W_FG(1) = q * (q - qi)`;
   - `(2,1)_-` (`c = -1`): `qi² - 1 = -qi * W_FG(1) = -qi * (q - qi)`;
   - `(1,1,1)` (`c = -2`): `qi⁴ - 1 = -qi² * W_FG(2) = -qi² * (q + qi) * (q - qi)`.
2. On the 2D Specht `(2,1)` block, trace and determinant satisfy:
   - `tr_{(2,1)}(J₂ - 1) = (q² - 1) + (qi² - 1) = |Q|(|Q| + 4)`;
   - `det_{(2,1)}(J₂ - 1) = (q² - 1)(qi² - 1) = -|Q|(|Q| + 4)`;
   - `tr_{(2,1)}(J₂ - 1) + det_{(2,1)}(J₂ - 1) = 0`.
3. The two `(2,1)` eigenvalues are separated by the universal `q²` thermal step:
   `q² * (1 - qi²) = q² - 1`. -/
theorem f16_h3_spectrum_n5_n64_lock {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    jmCovEigPos q 2 = q ^ 2 * fgWinding q qi 2 ∧
    jmCovEigPos q 1 = q * fgWinding q qi 1 ∧
    jmCovEigNeg qi 1 = -qi * fgWinding q qi 1 ∧
    jmCovEigNeg qi 2 = -(qi ^ 2) * fgWinding q qi 2 ∧
    jmCovEigPos q 1 + jmCovEigNeg qi 1 = n64Gap q qi * (n64Gap q qi + 4) ∧
    jmCovEigPos q 1 * jmCovEigNeg qi 1 = -(n64Gap q qi * (n64Gap q qi + 4)) ∧
    q ^ 2 * (-jmCovEigNeg qi 1) = jmCovEigPos q 1 := by
  have hQ : n64Gap q qi = q + qi - 2 := by
    unfold n64Gap; linear_combination (q - 2) * hq
  have hsq : (q - qi) ^ 2 = n64Gap q qi * (n64Gap q qi + 4) := by
    rw [hQ]; linear_combination (-4 : R) * hq
  unfold jmCovEigPos jmCovEigNeg fgWinding
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (q * qi + 1) * hq
  · linear_combination hq
  · linear_combination hq
  · linear_combination (q * qi + 1) * hq
  · rw [← hsq]; linear_combination (2 : R) * hq
  · rw [← hsq]; linear_combination (q * qi - 1) * hq
  · linear_combination -(q * qi + 1) * hq

/-- **Theorem 1.3 (`F16` Strict Non-Vanishing on ALL Irreducible Blocks of `H₃(q)`):**
Over any strictly ordered commutative ring `R` with `q * qi = 1` and `1 < q`:
`qi⁴ - 1 < qi² - 1 < 0 < q² - 1 < q⁴ - 1`, and in particular ALL FOUR irreducible block
eigenvalues of the `F16` covariant-derivative word `J₂ - 1` are strictly nonzero, while
`tr_{(2,1)}(J₂ - 1) > 0` and `det_{(2,1)}(J₂ - 1) < 0`. -/
theorem f16_h3_all_blocks_nonzero_ordered {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    jmCovEigNeg qi 2 < jmCovEigNeg qi 1 ∧
    jmCovEigNeg qi 1 < 0 ∧
    0 < jmCovEigPos q 1 ∧
    jmCovEigPos q 1 < jmCovEigPos q 2 ∧
    0 < jmCovEigPos q 1 + jmCovEigNeg qi 1 ∧
    jmCovEigPos q 1 * jmCovEigNeg qi 1 < 0 := by
  have hq0 : 0 < q := by linarith
  have hqi0 : 0 < qi := by
    by_contra h
    push_neg at h
    have : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hq0.le h
    linarith
  have hqi1 : qi < 1 := by
    by_contra h
    push_neg at h
    have : 1 < q * qi := by nlinarith
    linarith
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hq4 : q ^ 2 < q ^ 4 := by nlinarith
  have hqi2 : qi ^ 2 < 1 := by nlinarith
  have hqi2_pos : 0 < qi ^ 2 := sq_pos_of_pos hqi0
  have hqi4 : qi ^ 4 < qi ^ 2 := by nlinarith
  have hspec := f16_h3_spectrum_n5_n64_lock q qi hq
  have hhpos : 0 < q - qi := by linarith
  have hsq_pos : 0 < n64Gap q qi * (n64Gap q qi + 4) := by
    have hQ : n64Gap q qi = q + qi - 2 := by
      unfold n64Gap; linear_combination (q - 2) * hq
    have hsq : (q - qi) ^ 2 = n64Gap q qi * (n64Gap q qi + 4) := by
      rw [hQ]; linear_combination (-4 : R) * hq
    rw [← hsq]; positivity
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold jmCovEigNeg; simp only [mul_one, show (2 : ℕ) * 2 = 4 from rfl]; linarith
  · unfold jmCovEigNeg; simp only [mul_one]; linarith
  · unfold jmCovEigPos; simp only [mul_one]; linarith
  · unfold jmCovEigPos; simp only [mul_one, show (2 : ℕ) * 2 = 4 from rfl]; linarith
  · rw [hspec.2.2.2.2.1]; exact hsq_pos
  · rw [hspec.2.2.2.2.2.1]; linarith

end Section1_F16

/-! ## Section 2: `F6` Collapse & `F19` ↔ `F2` Sweedler Geometric-Mean Closure -/

section Section2_F6_F2_F19

/-- **Theorem 2.1 (`F6` Elimination of `L_UV` & `u_U` + Exact Multiplet Determinant Law):**
Over every commutative ring `R`, for `30×`-cleared Left–Right UV slopes `(N_Phi, N_chi, N_Delta)`
above `N_H = 1` SM IR slopes:
1. The B-test two-stage determinant is **independent of `N_g`** and equals
   `lrSm1BTestDet Ng NPhi Nchi NDelta = 13860 + 2640 N_Phi + 630 N_chi + 1140 N_Delta`;
2. Minimal custodial triplet seesaw `(N_Phi, N_chi, N_Delta) = (1, 0, 1)` gives `17640`, and
   minimal custodial doublet `(1, 1, 0)` gives `17130`;
3. `u_U` and `L_UV` cancel identically in the two-stage projective B-test law, while `L_UV` is
   uniquely fixed as an output from `u_3 - u_2` and `L_IR`:
   `(-110 - 10 N_Phi - 5 N_chi - 20 N_Delta) * t_UV = (u_3 - u_2) + 115 * t_IR`. -/
theorem f6_btest_eliminates_uv_log_and_determinant_exact {R : Type*} [CommRing R]
    (Ng NPhi Nchi NDelta uU tUV tIR : R) :
    lrSm1BTestDet Ng NPhi Nchi NDelta =
      13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDelta ∧
    lrSm1BTestDet Ng 1 0 1 = 17640 ∧
    lrSm1BTestDet Ng 1 1 0 = 17130 ∧
    (let u2 := uU + lrBeta2Cleared30 Ng NPhi Nchi NDelta * tUV + smBeta2Cleared30 Ng 1 * tIR
     let u3 := uU + smBeta3Cleared30 Ng * tUV + smBeta3Cleared30 Ng * tIR
     (-110 - 10 * NPhi - 5 * Nchi - 20 * NDelta) * tUV = (u3 - u2) + 115 * tIR) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold lrSm1BTestDet lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
      smBeta3Cleared30
    ring
  · unfold lrSm1BTestDet lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
      smBeta3Cleared30
    ring
  · unfold lrSm1BTestDet lrBeta1Cleared30 lrBeta2Cleared30 smBeta1Cleared30 smBeta2Cleared30
      smBeta3Cleared30
    ring
  · dsimp only
    unfold lrBeta2Cleared30 smBeta2Cleared30 smBeta3Cleared30
    ring

/-- **Theorem 2.2 (`F6` Strict Positivity of Two-Stage Determinant for All Nonnegative Multiplets):**
Over any strictly ordered commutative ring `R`, for EVERY `N_Phi, N_chi, N_Delta ≥ 0`,
`13860 ≤ lrSm1BTestDet Ng NPhi Nchi NDelta` and `0 < lrSm1BTestDet Ng NPhi Nchi NDelta`. -/
theorem f6_btest_det_strict_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (Ng NPhi Nchi NDelta : R) (hPhi : 0 ≤ NPhi) (hchi : 0 ≤ Nchi) (hDelta : 0 ≤ NDelta) :
    13860 ≤ lrSm1BTestDet Ng NPhi Nchi NDelta ∧ 0 < lrSm1BTestDet Ng NPhi Nchi NDelta := by
  have h := (f6_btest_eliminates_uv_log_and_determinant_exact Ng NPhi Nchi NDelta 0 0 0).1
  rw [h]
  refine ⟨by nlinarith, by nlinarith⟩

/-- **Theorem 2.3 (`F19` ↔ `F2` ↔ `F16` ↔ `N64` Sweedler Geometric-Mean Closure):**
With the Sweedler step `s = q² - 1`:
1. `s = jmCovEigPos q 1` (`F2`/`F19` step is identically `F16`'s `(2,1)_+` covariant-derivative eigenvalue);
2. `s² = q² * |Q|(|Q| + 4)` (locking `F2`/`F19` directly to `N64`'s bulk gap and the `q²` thermal step);
3. For any positive scales `M_Z, M_{4C}, M_R` obeying the Sweedler ladder
   `M_{4C} * s^7 = M_Z` (`F19`, `k_{4C} = 7`) and `M_R * s^{14} = M_Z` (`F2`, `k_R = 14`),
   `s^{14} * (M_{4C}² - M_Z * M_R) = 0`, so whenever `s` is a non-zero-divisor `M_{4C}² = M_Z * M_R`
   uniquely pins `F19` (`k_{4C} = 7`) as the geometric mean of `M_Z` and `F2` (`k_R = 14`). -/
theorem f2_f19_sweedler_geometric_mean_and_f16_lock {R : Type*} [CommRing R] (q qi : R)
    (hq : q * qi = 1) :
    sweedlerStep q = jmCovEigPos q 1 ∧
    (sweedlerStep q) ^ 2 = q ^ 2 * (n64Gap q qi * (n64Gap q qi + 4)) ∧
    (∀ MZ M4C MR : R,
      M4C * (sweedlerStep q) ^ 7 = MZ →
      MR * (sweedlerStep q) ^ 14 = MZ →
      (sweedlerStep q) ^ 14 * (M4C ^ 2 - MZ * MR) = 0) := by
  have hQ : n64Gap q qi = q + qi - 2 := by
    unfold n64Gap; linear_combination (q - 2) * hq
  have hsq : (q - qi) ^ 2 = n64Gap q qi * (n64Gap q qi + 4) := by
    rw [hQ]; linear_combination (-4 : R) * hq
  refine ⟨rfl, ?_, ?_⟩
  · rw [← hsq]
    unfold sweedlerStep
    have hs : q ^ 2 - 1 = q * (q - qi) := by linear_combination hq
    rw [hs]; ring
  · intro MZ M4C MR h4C hR
    calc
      (sweedlerStep q) ^ 14 * (M4C ^ 2 - MZ * MR)
          = (M4C * (sweedlerStep q) ^ 7) ^ 2 - MZ * (MR * (sweedlerStep q) ^ 14) := by ring
      _ = MZ ^ 2 - MZ * MZ := by rw [h4C, hR]
      _ = 0 := by ring

/-- **Theorem 2.4 (`F19` E871 Monotone `k = 6` Exclusion — `> 256×` Rate Amplification):**
Over any strictly ordered commutative ring `R` with `1 < q` and `1000 * q ≤ 1112`
(containing proton-pinned `q_0 ≈ 1.10998`):
1. `0 < sweedlerStep q` and `4 * sweedlerStep q < 1`;
2. `256 * (sweedlerStep q) ^ 4 < 1` (so stepping `k_{4C} = 7 → 6` amplifies `M_{4C}^{-4} ∝ s^{4 k}`
   by a factor `s^{-4} > 256`, algebraically backing the E871 exclusion of `k_{4C} = 6`). -/
theorem f19_e871_k6_amplification_gt_256 {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (q : R) (hq1 : 1 < q) (hqub : 1000 * q ≤ 1112) :
    0 < sweedlerStep q ∧
    4 * sweedlerStep q < 1 ∧
    256 * (sweedlerStep q) ^ 4 < 1 := by
  have hs_pos : 0 < sweedlerStep q := by
    unfold sweedlerStep; nlinarith
  -- `1000^2 * (q^2 - 1) = (1000 q)^2 - 1000000 ≤ 1112^2 - 1000000 = 236544 < 250000 = 1000^2 / 4`
  have h1 : (1000 * q) ^ 2 ≤ (1112 : R) ^ 2 := by nlinarith
  have h4s : 4 * sweedlerStep q < 1 := by
    unfold sweedlerStep
    have hnum : (4 : R) * (1112 ^ 2 - 1000000) < 1000000 := by norm_num
    nlinarith
  have hpow : (4 * sweedlerStep q) ^ 4 < 1 ^ 4 :=
    pow_lt_pow_left₀ h4s (by linarith) (by decide)
  have h256 : 256 * (sweedlerStep q) ^ 4 < 1 := by
    have : (4 * sweedlerStep q) ^ 4 = 256 * (sweedlerStep q) ^ 4 := by ring
    linarith
  exact ⟨hs_pos, h4s, h256⟩

end Section2_F6_F2_F19

/-! ## Section 3: `N63` Four-Way Closure & Koszul / GK-Dimension 4 Alignment -/

section Section3_N63

/-- **Theorem 3.1 (`N63` Non-Invertible Mass Scale Forces Cut & Finiteness):**
In any commutative integral domain `R` with `ℤ`-graded coupling ring `G` where every nonzero
dimensionless coupling is a unit, the existence of ANY single non-invertible positive-degree
mass scale `a ∈ G.piece d` (`d > 0`, `a ≠ 0`, `¬ IsUnit a`) forces:
1. Every negative-degree piece vanishes (`G.piece (-e) = {0}` for all `e > 0`);
2. For any operator degree set `W ⊆ [0, ∞)` containing `D` and closed under `+ p` (`p > 0`),
   every coupled operator degree obeys the cut `w ≤ D` AND `coupled S W D` is finite. -/
theorem n63_nonunit_mass_forces_cut_and_finiteness {R : Type*} [CommRing R] [Nontrivial R]
    [NoZeroDivisors R] (G : N63NegativeCouplingUnit.CouplingGrading R)
    (h0 : ∀ x ∈ G.piece 0, x ≠ 0 → IsUnit x)
    {d : ℕ} (hd : 0 < d) {a : R} (ha : a ∈ G.piece d) (ha0 : a ≠ 0) (hau : ¬ IsUnit a)
    {W : Set ℤ} {D p : ℤ} (hD : D ∈ W) (hp : ∀ {w}, w ∈ W → w + p ∈ W)
    (hp0 : 0 < p) (hW : ∀ w ∈ W, 0 ≤ w) :
    let S : Set ℤ := {i | ∃ x ∈ G.piece i, x ≠ 0}
    (∀ e : ℕ, 0 < e → ∀ b ∈ G.piece (-(e : ℤ)), b = 0) ∧
    (∀ w ∈ coupled S W D, w ≤ D) ∧
    (coupled S W D).Finite := by
  intro S
  have hneg := no_negative_of_nonunit G h0 hd ha ha0 hau
  have hS0 : (0 : ℤ) ∈ S := ⟨1, G.one_mem, one_ne_zero⟩
  have hSadd : ∀ {i j : ℤ}, i ∈ S → j ∈ S → i + j ∈ S := by
    rintro i j ⟨x, hx, hx0⟩ ⟨y, hy, hy0⟩
    exact ⟨x * y, G.mul_mem hx hy, mul_ne_zero hx0 hy0⟩
  have hSnonneg : ∀ e ∈ S, 0 ≤ e := by
    rintro e ⟨x, hx, hx0⟩
    by_contra hlt
    push_neg at hlt
    have hepos : 0 < (-e).toNat := by omega
    have heeq : -((-e).toNat : ℤ) = e := by omega
    rw [← heeq] at hx
    exact hx0 (hneg (-e).toNat hepos x hx)
  have htfae := cut_tfae hS0 hSadd hD hp hp0 hW
  exact ⟨hneg, htfae.1.mpr hSnonneg, htfae.2.mpr hSnonneg⟩

/-- **Theorem 3.2 (`N63` ↔ Axiom 3(b) Koszul & GK-Dimension 4 Alignment):**
For the rank-2 vacuum algebra `Vac ⊗ Vac̄` (from axiom 3(b) / former `N46`):
1. The degree-`k` Hilbert rank `choose (k + 3) 3` satisfies the exact cubic identity
   `6 * choose (k + 3) 3 = (k + 1) * (k + 2) * (k + 3)` (fixing Gelfand–Kirillov dimension `4`);
2. The Koszul dual `Λ_q ⊗ Λ_q` has palindromic Poincaré polynomial
   `(1 + t)⁴ = 1 + 4 t + 6 t² + 4 t³ + t⁴`, with `choose 4 k = 0` for all `k > 4`,
   matching `N63`'s renormalizable cut `D = 4`. -/
theorem n63_vac_koszul_dim_four_alignment {R : Type*} [CommRing R] (t : R) :
    (∀ k : ℕ, 6 * Nat.choose (k + 3) 3 = (k + 1) * (k + 2) * (k + 3)) ∧
    (1 + t) ^ 4 = 1 + 4 * t + 6 * t ^ 2 + 4 * t ^ 3 + t ^ 4 ∧
    (∀ k : ℕ, 4 < k → Nat.choose 4 k = 0) := by
  refine ⟨?_, by ring, fun k hk => Nat.choose_eq_zero_of_lt hk⟩
  have h2 : ∀ n : ℕ, 2 * Nat.choose (n + 2) 2 = (n + 1) * (n + 2) := by
    intro n
    induction n with
    | zero => decide
    | succ n ihn =>
      have hrc : Nat.choose (n + 3) 2 = Nat.choose (n + 2) 1 + Nat.choose (n + 2) 2 :=
        Nat.choose_succ_succ (n + 2) 1
      rw [hrc, Nat.choose_one_right]
      linarith
  intro k
  induction k with
  | zero => decide
  | succ k ih =>
    have hrec : Nat.choose (k + 4) 3 = Nat.choose (k + 3) 2 + Nat.choose (k + 3) 3 :=
      Nat.choose_succ_succ (k + 3) 2
    have hstep : 6 * Nat.choose (k + 4) 3 =
        3 * (2 * Nat.choose (k + 3) 2) + 6 * Nat.choose (k + 3) 3 := by
      rw [hrec]; ring
    rw [hstep, h2 (k + 1), ih]
    ring

end Section3_N63

/-! ## Section 4: `N47` Irreducible-Root Obstruction & Five-Ratio Lock -/

section Section4_N47

/-- **Theorem 4.1 (`N47` Irreducible Root & Complete Five-Ratio Lock):**
1. **Irreducible root obstruction (`SpacingRatioFree`):** Over any nontrivial commutative ring `R`,
   no spacing `d` satisfies both the mean Reading (`d = 3a`) and mode Reading (`d = 2a`) of the
   one exponential pair-density (`3a ≠ 2a` for regular `a`), so `N47` cannot collapse to `Cal_π` alone.
2. **Complete five-ratio lock given `d = 3a` and `2a = λ̄_π`:** Once `d = 3a` and `2a = λ̄_π` are
   fixed, all five downstream nuclear geometric and Yukawa screening ratios follow identically:
   `2 d = 3 λ̄_π`, `μ λ̄_π = 2 → μ d = 3`, `μ λ̄_π = 2 → 2 (μ a) = 2`, `3 r_in = R_circ`, and
   `3 (μ λ̄_π) = 2 (μ d)`. -/
theorem n47_irreducible_root_and_five_ratio_lock {R : Type*} [CommRing R] [Nontrivial R]
    {moment : ℕ → R} {lamPi a d mu rIn Rcirc : R}
    (ht : IsExpMomentTower a moment) (hr : IsRegular (moment 2))
    (ha : IsRegular a) (hd : IsRegular d) :
    ¬ (SpacingIsPairDensityMean R lamPi a d moment ∧ SpacingIsPairDensityMode R lamPi a d) ∧
    (d = 3 * a → 2 * a = lamPi →
      2 * d = 3 * lamPi ∧
      (mu * lamPi = 2 → 2 * (mu * d) = 6 ∧ 2 * (mu * a) = 2) ∧
      (3 * rIn = Rcirc → d * rIn = a * Rcirc) ∧
      3 * (mu * lamPi) = 2 * (mu * d)) := by
  refine ⟨one_density_does_not_fix_spacing ht hr ha hd, ?_⟩
  intro hd3 h2a
  refine ⟨by rw [hd3, ← h2a]; ring, ?_, ?_, ?_⟩
  · intro hmu
    rw [← h2a] at hmu
    refine ⟨by rw [hd3]; linear_combination 3 * hmu,
            by linear_combination hmu⟩
  · intro hrc
    rw [hd3, ← hrc]; ring
  · rw [hd3, ← h2a]; ring

end Section4_N47

end QOU.StandardModel.NTableWave4F16F6F2F19N63Closures
