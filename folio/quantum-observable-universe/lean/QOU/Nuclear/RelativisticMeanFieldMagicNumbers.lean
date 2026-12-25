/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
import QOU.Nuclear.NilssonMuChamberWindow
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Relativistic Mean-Field (`W_SO`, `M*/M_N`) & `7/7` Nuclear Magic Numbers

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Classical`, `0 sorry`, `0` custom
axioms, `0` empirical literals) of the `N43` zero-fit Dirac–Walecka relativistic mean-field (RMF)
mechanism for all `7/7` nuclear magic numbers `[2, 8, 20, 28, 50, 82, 126]` with `0` false
positives up to cumulative occupancy `184`:

1. **§1 — Exact Dirac–Walecka RMF Spin–Orbit Enhancement Algebra (`[CommRing R]` & Ordered Ring):**
   - Polarization identity between the nuclear central potential `U_cent = U_V + U_S` and the
     Dirac spin–orbit depth `W_SO = U_V - U_S`: `W_SO² - U_cent² = -4 U_V U_S`, proving that
     scalar attraction (`U_S < 0`) and vector repulsion (`U_V > 0`) cancel in `U_cent` while
     adding constructively in `W_SO` (`-W_SO < U_cent < W_SO`).
   - Exact Hugenholtz–Van Hove / Walecka QHD-I decomposition `W_SO = 2 M_N - M* - B_sat - E_F*`
     and `U_cent = M* - B_sat - E_F*`.
   - Exact scale cancellation of `M_N`, `ℏc`, and `r_0` in the dimensionless RMF spin–orbit
     coupling `C_SO^RMF` (`16 M_N M* r_0² ħω C_rmf = W_SO (ℏc)²` paired with the `N47` FCC
     oscillator scale `4 M_N r_0² ħω = 5 (ℏc)² cbrt(3/2)`), reducing identically to the
     cleared-denominator cubic polynomial law `12000 * (M*)³ * (C_rmf / ω)³ = W_SO³`.
   - Exact amplification over non-relativistic Thomas precession (`M* C_rmf = M_N C_nr`, hence
     `0 < M* < M_N → C_nr < C_rmf`) and compound amplification over soft RMF models
     (`a M*_1 ≤ M*_2` and `b W_2 ≤ W_1` ⟹ `(a b) C_soft ≤ C_walecka`).
   - Algebraic scalar-response attenuation for soft RMF models: Zimanyi–Moszkowski `ZM1`
     (`y(1 - y) < 1 - y` on `0 < y < 1`) and Guichon QMC bag polarizability
     (`1 - x < 1 - x + (1/2) α x²` for `α, x > 0`).

2. **§2 — Exact `2j + 1` Subshell Degeneracy, Harmonic-Oscillator Ladder, & Intruder Shifts:**
   - Proves `subshellDegeneracy` equals `2j + 1`, is always positive and even, yields the exact
     3D harmonic-oscillator cumulative occupancy `3 * hoCumulativeUpTo N = (N + 1)(N + 2)(N + 3)`
     (`[2, 8, 20, 40, 70, 112, 168, 240]`), and obeys the exact four-intruder closure identity
     `hoCumulativeUpTo (N - 1) + subshellDegeneracy ⟨N, N, true⟩ = mayerJensenCumulative N`
     (`20 + 8 = 28`, `40 + 10 = 50`, `70 + 12 = 82`, `112 + 14 = 126`).

3. **§3 — Explicit Cleared-Rational `7/7` Magic Window & Direct Cubic `W_SO / M*` Bridge:**
   - Proves that for any `(ω, C, D)` with `D` in QOU's `D_Thomas(q_0)` rational slice
     `223 ω < 10000 D ∧ 10000 D < 224 ω` (`0.0223 < D/ω < 0.0224`) and `C` in the explicit
     spin–orbit window `31 ω < 500 C ∧ 2000 C < 147 ω` (`0.062 < C/ω < 0.0735`), `(ω, C, D)` lies
     strictly inside both `InZeroFPSevenMagicGapChamber` and `InMayerJensenIntruderCone`,
     producing all `7/7` magic closures `[2, 8, 20, 28, 50, 82, 126]` with `0` false positives
     across all `30` subshells up to `cum ≤ 184`.
   - Proves the direct zero-`ℝ` cubic RMF bridge: whenever `12000 (M*)³ C³ = W_SO³ ω³` and
     `142 M* < 100 W_SO ∧ 100 W_SO < 168 M*` (`1.42 < W_SO / M* < 1.68`, enclosing zero-fit
     QOU Walecka QHD-I `W_SO / M* ≈ 1.5883`), all `7/7` magic gaps strictly dominate all `22`
     non-magic gaps up to `cum ≤ 184` with `0` false positives.
   - Certifies exact integer/rational representatives of both `C_SO^RMF` (`69375 / 1000000`) and
     `C_K(q_0)` (`67107 / 1000000`) inside the `7/7` zero-FP chamber.

4. **§4 — Exact Closed-Form Magic Gaps & Intruder-Level Crossings (`28, 50, 82, 126`):**
   - Derives exact `[CommRing R]` closed forms for all `7` magic gaps (`2, 8, 20, 28, 50, 82, 126`),
     proving that the three mid-shell intruder gaps `(28, 50, 82)` form an exact arithmetic
     progression `4C + 20D, 4C + 28D, 4C + 36D` with step `8D`, and proves the strict intruder
     ordering including the cross-shell plunge `E(1i_{13/2}) < E(3p_{3/2}) < E(2f_{5/2}) < E(3p_{1/2})`
     that creates `126`.

5. **§5 — Universal Weak Spin–Orbit / Soft-RMF Obstruction (`Exp`, `ZM1`, `Guichon QMC`):**
   - Proves over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 [Field]`) the exact
     universal chamber projections `41 ω < 676 C`, `53 C < 4 ω`, `ω < 53 D`, `430 D < 11 ω`.
   - Proves that any coupling with `676 C ≤ 41 ω` — and in particular any RMF model with
     `100 W_SO ≤ 138 M*` (covering `Exp` at `0.419`, `Guichon QMC` at `0.41–0.49`, `ZM1` at
     `0.285`, and non-relativistic Thomas `M* = M_N` at `≤ 0.85`) — lies strictly outside
     `InZeroFPSevenMagicGapChamber` for every `D`.
   - Explicitly proves the physical collapse mechanism on QOU's `D_Thomas` slice when
     `1000 C ≤ 19 ω`: `gap(28) < gap(40)`, `gap(50) < gap(70)`, `gap(82) < gap(70)`, and
     `E(3p_{3/2}) < E(3p_{1/2}) < E(1i_{13/2})` (the `1i_{13/2}` intruder fails to cross the
     `N = 5` shell, destroying `126`), collapsing the spectrum back to the harmonic-oscillator
     closures `2, 8, 20, 40, 70`.

-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970
-- Ref: [haxel-jensen-suess1949] O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766
-- Ref: [walecka1974] J. D. Walecka, Ann. Phys. (N.Y.) 83 (1974) 491–529
-- Ref: [serot-walecka1986] B. D. Serot, J. D. Walecka, Adv. Nucl. Phys. 16 (1986) 1–327
-- Ref: [ring1996] P. Ring, Prog. Part. Nucl. Phys. 37 (1996) 193–263
-/

set_option autoImplicit false

namespace QOU.Nuclear.RelativisticMeanFieldMagicNumbers

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
open QOU.Nuclear.NilssonMuChamberWindow

/-! ## §1. Exact Dirac–Walecka RMF Spin–Orbit Enhancement Algebra -/

section DiracWaleckaAlgebra

variable {R : Type*} [CommRing R]

/-- **Dirac Scalar–Vector Polarization Identity (`[CommRing R]`):**
For central well `U_cent = U_V + U_S` and spin–orbit depth `W_SO = U_V - U_S`,
`W_SO² - U_cent² = -4 * U_V * U_S`, `2 * U_V = W_SO + U_cent`, and `2 * U_S = U_cent - W_SO`. -/
theorem dirac_scalar_vector_polarization (U_S U_V : R) :
    (U_V - U_S) ^ 2 - (U_V + U_S) ^ 2 = -(4 * U_V * U_S) ∧
    2 * U_V = (U_V - U_S) + (U_V + U_S) ∧
    2 * U_S = (U_V + U_S) - (U_V - U_S) := by
  refine ⟨by ring, by ring, by ring⟩

/-- **Walecka QHD-I Hugenholtz–Van Hove Decomposition (`[CommRing R]`):**
Under linear scalar coupling `U_S = M_star - M_N` and Hugenholtz–Van Hove saturation
`U_V = M_N - B_sat - E_F_star`, the spin–orbit depth and central well satisfy
`W_SO = 2 * M_N - M_star - B_sat - E_F_star` and `U_cent = M_star - B_sat - E_F_star`. -/
theorem walecka_hvh_wso_and_central (M_N M_star B_sat E_F_star U_S U_V : R)
    (hS : U_S = M_star - M_N) (hV : U_V = M_N - B_sat - E_F_star) :
    U_V - U_S = 2 * M_N - M_star - B_sat - E_F_star ∧
    U_V + U_S = M_star - B_sat - E_F_star := by
  subst hS hV
  exact ⟨by ring, by ring⟩

/-- **Exact Scale Cancellation Identity (Cleared-Denominator Factor Form, `[CommRing R]`):**
Combining the Dirac RMF spin–orbit relation `16 * M_N * M_star * r0² * hw * C_rmf = W_SO * hc²`
with the `N47` FCC oscillator unit `4 * M_N * r0² * hw = 5 * hc² * cbrt_3_2` factors out `hc²`
identically: `hc² * (20 * M_star * cbrt_3_2 * C_rmf - W_SO) = 0`. -/
theorem rmf_spinOrbit_scale_cancellation_factor
    (M_N M_star r0 hw W_SO hc cbrt_3_2 C_rmf : R)
    (hrmf : 16 * M_N * M_star * r0 ^ 2 * hw * C_rmf = W_SO * hc ^ 2)
    (hhw : 4 * M_N * r0 ^ 2 * hw = 5 * hc ^ 2 * cbrt_3_2) :
    hc ^ 2 * (20 * M_star * cbrt_3_2 * C_rmf - W_SO) = 0 := by
  linear_combination hrmf - 4 * M_star * C_rmf * hhw

/-- **Cleared-Denominator Cubic RMF Law (`[CommRing R]`):**
If `20 * M_star * cbrt_3_2 * C_rmf = W_SO * ω` and `2 * cbrt_3_2³ = 3`, then eliminating the
irrational FCC factor `(3/2)^(1/3)` produces the pure polynomial law
`12000 * M_star³ * C_rmf³ = W_SO³ * ω³`. -/
theorem rmf_spinOrbit_cubic_polynomial_law
    (M_star cbrt_3_2 C_rmf W_SO ω : R)
    (hlin : 20 * M_star * cbrt_3_2 * C_rmf = W_SO * ω)
    (hcub : 2 * cbrt_3_2 ^ 3 = 3) :
    12000 * M_star ^ 3 * C_rmf ^ 3 = W_SO ^ 3 * ω ^ 3 := by
  have h1 : (20 * M_star * cbrt_3_2 * C_rmf) ^ 3 = (W_SO * ω) ^ 3 := congrArg (· ^ 3) hlin
  linear_combination h1 - 4000 * M_star ^ 3 * C_rmf ^ 3 * hcub

end DiracWaleckaAlgebra

section DiracWaleckaOrderedRing

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma lt_of_pow_three_lt {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 3 < b ^ 3) :
    a < b := by
  by_contra hle
  push_neg at hle
  have hsq : b ^ 2 ≤ a ^ 2 := by nlinarith
  have hcub : b ^ 3 ≤ a ^ 3 := by nlinarith
  linarith

/-- **Constructive Addition vs Central Cancellation (`U_S < 0 < U_V`):**
When scalar attraction `U_S < 0` pairs with vector repulsion `0 < U_V`, the spin–orbit depth
`W_SO = U_V - U_S` strictly exceeds both channel magnitudes and strictly bounds the central
well: `0 < W_SO`, `U_V < W_SO`, `-U_S < W_SO`, and `-W_SO < U_V + U_S < W_SO`. -/
theorem dirac_constructive_wso_dominates_central {U_S U_V : R}
    (hS : U_S < 0) (hV : 0 < U_V) :
    0 < U_V - U_S ∧
    U_V < U_V - U_S ∧
    -U_S < U_V - U_S ∧
    -(U_V - U_S) < U_V + U_S ∧
    U_V + U_S < U_V - U_S := by
  refine ⟨by linarith, by linarith, by linarith, by linarith, by linarith⟩

/-- **Exact Scale Cancellation (`hc ≠ 0`):**
On any ordered commutative ring with `hc ≠ 0`, `M_N`, `r0`, and `hc` cancel identically from
the dimensionless RMF spin–orbit coupling: `20 * M_star * cbrt_3_2 * C_rmf = W_SO`. -/
theorem rmf_spinOrbit_exact_scale_cancellation
    {M_N M_star r0 hw W_SO hc cbrt_3_2 C_rmf : R} (hhc : hc ≠ 0)
    (hrmf : 16 * M_N * M_star * r0 ^ 2 * hw * C_rmf = W_SO * hc ^ 2)
    (hhw : 4 * M_N * r0 ^ 2 * hw = 5 * hc ^ 2 * cbrt_3_2) :
    20 * M_star * cbrt_3_2 * C_rmf = W_SO := by
  have hfac := rmf_spinOrbit_scale_cancellation_factor M_N M_star r0 hw W_SO hc cbrt_3_2 C_rmf
    hrmf hhw
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_ne_zero hhc
  rcases mul_eq_zero.mp hfac with h0 | h0
  · exact absurd h0 hhc2.ne'
  · linarith

/-- **Exact Relativistic vs Non-Relativistic Spin–Orbit Amplification (`1/(M* M_N)` vs `1/M_N²`):**
Comparing Dirac RMF `16 * M_N * M_star * r0² * hw * C_rmf = W_SO * hc²` against non-relativistic
Thomas `16 * M_N² * r0² * hw * C_nr = W_SO * hc²` at common `W_SO > 0`:
1. `M_star * C_rmf = M_N * C_nr`;
2. `0 < M_star < M_N → C_nr < C_rmf`;
3. For any factor `k`, `k * M_star ≤ M_N → k * C_nr ≤ C_rmf`. -/
theorem rmf_spinOrbit_amplifies_over_nonrel
    {M_N M_star r0 hw W_SO hc C_rmf C_nr k : R}
    (hMN : 0 < M_N) (hMs : 0 < M_star) (hdrop : M_star < M_N)
    (hr0 : r0 ≠ 0) (hhw : 0 < hw) (hW : 0 < W_SO) (hhc : hc ≠ 0)
    (hrmf : 16 * M_N * M_star * r0 ^ 2 * hw * C_rmf = W_SO * hc ^ 2)
    (hnr : 16 * M_N ^ 2 * r0 ^ 2 * hw * C_nr = W_SO * hc ^ 2)
    (hk : k * M_star ≤ M_N) :
    M_star * C_rmf = M_N * C_nr ∧ C_nr < C_rmf ∧ k * C_nr ≤ C_rmf := by
  have hrhs : 0 < W_SO * hc ^ 2 := mul_pos hW (sq_pos_of_ne_zero hhc)
  have hfac : 0 < 16 * M_N * r0 ^ 2 * hw :=
    mul_pos (mul_pos (mul_pos (by norm_num) hMN) (sq_pos_of_ne_zero hr0)) hhw
  have heq : M_star * C_rmf = M_N * C_nr := by
    have hdiff : (16 * M_N * r0 ^ 2 * hw) * (M_star * C_rmf - M_N * C_nr) = 0 := by
      linear_combination hrmf - hnr
    rcases mul_eq_zero.mp hdiff with h | h
    · exact absurd h hfac.ne'
    · linarith
  have hCnr_pos : 0 < C_nr := by
    have hden : 0 < 16 * M_N ^ 2 * r0 ^ 2 * hw :=
      mul_pos (mul_pos (mul_pos (by norm_num) (sq_pos_of_ne_zero hMN.ne'))
        (sq_pos_of_ne_zero hr0)) hhw
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos hden.le hle
    linarith
  have hlt : C_nr < C_rmf := by
    have h1 : M_star * C_nr < M_star * C_rmf := by
      calc M_star * C_nr < M_N * C_nr := mul_lt_mul_of_pos_right hdrop hCnr_pos
        _ = M_star * C_rmf := heq.symm
    exact lt_of_mul_lt_mul_left h1 hMs.le
  have hkl : k * C_nr ≤ C_rmf := by
    have h1 : M_star * (k * C_nr) ≤ M_star * C_rmf := by
      calc M_star * (k * C_nr) = (k * M_star) * C_nr := by ring
        _ ≤ M_N * C_nr := mul_le_mul_of_nonneg_right hk hCnr_pos.le
        _ = M_star * C_rmf := heq.symm
    exact le_of_mul_le_mul_left h1 hMs
  exact ⟨heq, hlt, hkl⟩

/-- **Compound Amplification of Walecka QHD-I over Soft RMF (`Exp`, `ZM1`, `Guichon QMC`):**
Comparing two RMF solutions at common `(M_N, r0, hw, hc)` with `0 < M_star_W < M_star_soft`
and `0 < W_soft < W_W`:
1. `C_soft < C_W`;
2. If `a * M_star_W ≤ M_star_soft` and `b * W_soft ≤ W_W` (`0 < a, 0 < b`), then
   `(a * b) * C_soft ≤ C_W`. -/
theorem rmf_compound_amplification_over_soft
    {M_N r0 hw hc M_star_W W_W C_W M_star_soft W_soft C_soft a b : R}
    (hMN : 0 < M_N) (hr0 : r0 ≠ 0) (hhw : 0 < hw) (hhc : hc ≠ 0)
    (hMsW : 0 < M_star_W) (hMsS : 0 < M_star_soft) (hMs_lt : M_star_W < M_star_soft)
    (hWS : 0 < W_soft) (hW_lt : W_soft < W_W)
    (hb : 0 < b)
    (ha_le : a * M_star_W ≤ M_star_soft) (hb_le : b * W_soft ≤ W_W)
    (heqW : 16 * M_N * M_star_W * r0 ^ 2 * hw * C_W = W_W * hc ^ 2)
    (heqS : 16 * M_N * M_star_soft * r0 ^ 2 * hw * C_soft = W_soft * hc ^ 2) :
    C_soft < C_W ∧ (a * b) * C_soft ≤ C_W := by
  have hfac : 0 < 16 * M_N * r0 ^ 2 * hw :=
    mul_pos (mul_pos (mul_pos (by norm_num) hMN) (sq_pos_of_ne_zero hr0)) hhw
  have hhc2 : 0 < hc ^ 2 := sq_pos_of_ne_zero hhc
  have hCS_pos : 0 < C_soft := by
    have hden : 0 < 16 * M_N * M_star_soft * r0 ^ 2 * hw :=
      mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hMN) hMsS) (sq_pos_of_ne_zero hr0)) hhw
    have hrhs : 0 < W_soft * hc ^ 2 := mul_pos hWS hhc2
    by_contra hle
    push_neg at hle
    have := mul_nonpos_of_nonneg_of_nonpos hden.le hle
    linarith
  have h1 : 16 * M_N * M_star_W * r0 ^ 2 * hw * C_soft <
      16 * M_N * M_star_W * r0 ^ 2 * hw * C_W := by
    calc 16 * M_N * M_star_W * r0 ^ 2 * hw * C_soft
        = (16 * M_N * r0 ^ 2 * hw * C_soft) * M_star_W := by ring
      _ < (16 * M_N * r0 ^ 2 * hw * C_soft) * M_star_soft :=
          mul_lt_mul_of_pos_left hMs_lt (mul_pos hfac hCS_pos)
      _ = W_soft * hc ^ 2 := by linear_combination heqS
      _ < W_W * hc ^ 2 := mul_lt_mul_of_pos_right hW_lt hhc2
      _ = 16 * M_N * M_star_W * r0 ^ 2 * hw * C_W := heqW.symm
  have hdenW : 0 < 16 * M_N * M_star_W * r0 ^ 2 * hw :=
    mul_pos (mul_pos (mul_pos (mul_pos (by norm_num) hMN) hMsW) (sq_pos_of_ne_zero hr0)) hhw
  have hlt : C_soft < C_W := lt_of_mul_lt_mul_left h1 hdenW.le
  have h2 : (16 * M_N * M_star_W * r0 ^ 2 * hw) * ((a * b) * C_soft) ≤
      (16 * M_N * M_star_W * r0 ^ 2 * hw) * C_W := by
    calc (16 * M_N * M_star_W * r0 ^ 2 * hw) * ((a * b) * C_soft)
        = (16 * M_N * r0 ^ 2 * hw * C_soft) * (a * M_star_W) * b := by ring
      _ ≤ (16 * M_N * r0 ^ 2 * hw * C_soft) * M_star_soft * b :=
          mul_le_mul_of_nonneg_right
            (mul_le_mul_of_nonneg_left ha_le (mul_pos hfac hCS_pos).le) hb.le
      _ = (b * W_soft) * hc ^ 2 := by linear_combination b * heqS
      _ ≤ W_W * hc ^ 2 := mul_le_mul_of_nonneg_right hb_le hhc2.le
      _ = (16 * M_N * M_star_W * r0 ^ 2 * hw) * C_W := by linear_combination -heqW
  exact ⟨hlt, le_of_mul_le_mul_left h2 hdenW⟩

/-- **Algebraic Scalar-Response Softening in `ZM1` & Guichon `QMC`:**
1. For every `0 < y < 1` (`y = M*/M_N`), the Zimanyi–Moszkowski `ZM1` scalar-energy factor
   `y * (1 - y)` is strictly smaller than the Walecka linear factor `1 - y` by `(1 - y)² > 0`.
2. For any positive bag polarizability `0 < α` and scalar field `0 < x`, the Guichon QMC
   effective mass `2 * (1 - x) + α * x²` strictly exceeds the linear Walecka mass `2 * (1 - x)`. -/
theorem soft_rmf_scalar_response_attenuation {y α x : R}
    (hy0 : 0 < y) (hy1 : y < 1) (hα : 0 < α) (hx : 0 < x) :
    0 < y * (1 - y) ∧
    y * (1 - y) < 1 - y ∧
    (1 - y) - y * (1 - y) = (1 - y) ^ 2 ∧
    2 * (1 - x) < 2 * (1 - x) + α * x ^ 2 := by
  have h1y : 0 < 1 - y := by linarith
  have hsq : 0 < (1 - y) ^ 2 := sq_pos_of_ne_zero h1y.ne'
  have hqmc : 0 < α * x ^ 2 := mul_pos hα (sq_pos_of_ne_zero hx.ne')
  refine ⟨mul_pos hy0 h1y, ?_, by ring, by linarith⟩
  have hid : (1 - y) - y * (1 - y) = (1 - y) ^ 2 := by ring
  linarith

end DiracWaleckaOrderedRing

/-! ## §2. Exact `2j + 1` Subshell Degeneracy, HO Ladder, & Four-Intruder Shift Identities -/

section ShellDegeneracyAndIntruderShifts

/-- **Exact `2j + 1` Subshell Degeneracy & Evenness:**
Every nuclear subshell `s` has positive even degeneracy (`2` for `s_{1/2}`, `2ℓ + 2` for
`j = ℓ + 1/2`, `2ℓ` for `j = ℓ - 1/2` with `ℓ ≥ 1`), matching `2j + 1` identically. -/
theorem subshellDegeneracy_two_j_plus_one (s : NuclearSubshell)
    (hvalid : s.ell = 0 → s.aligned = true) :
    0 < subshellDegeneracy s ∧
    2 ∣ subshellDegeneracy s ∧
    (s.aligned = true → subshellDegeneracy s = 2 * s.ell + 2) ∧
    (s.aligned = false → subshellDegeneracy s = 2 * s.ell) := by
  rcases s with ⟨n, l, al⟩
  dsimp at hvalid ⊢
  by_cases hl : l = 0
  · subst hl
    have hal : al = true := hvalid rfl
    subst hal
    simp [subshellDegeneracy]
  · cases al
    · refine ⟨?_, ?_, ?_, ?_⟩
      · simp [subshellDegeneracy, hl]; omega
      · simp [subshellDegeneracy, hl]
      · intro h; cases h
      · intro _; simp [subshellDegeneracy, hl]
    · refine ⟨?_, ?_, ?_, ?_⟩
      · simp [subshellDegeneracy, hl]
      · refine ⟨l + 1, ?_⟩; simp [subshellDegeneracy, hl]; ring
      · intro _; simp [subshellDegeneracy, hl]
      · intro h; cases h

/-- **Exact 3D Harmonic-Oscillator Closed Form (`N = 0..7`):**
For every `N ∈ {0..7}`, the degeneracy of oscillator shell `N` equals `(N + 1)(N + 2)`, and the
cumulative occupancy through shell `N` satisfies `3 * hoCumulativeUpTo N = (N + 1)(N + 2)(N + 3)`,
yielding `[2, 8, 20, 40, 70, 112, 168, 240]`. -/
theorem oscillator_shell_degeneracy_closed_form :
    (∀ N ∈ List.range 8,
      ((oscillatorShellSubshells N).map subshellDegeneracy).sum = (N + 1) * (N + 2) ∧
      3 * hoCumulativeUpTo N = (N + 1) * (N + 2) * (N + 3)) ∧
    (List.range 8).map hoCumulativeUpTo = [2, 8, 20, 40, 70, 112, 168, 240] := by
  decide

/-- **Exact Four-Intruder Shift Theorem (`28, 50, 82, 126`):**
Each of the four spin–orbit magic numbers `{28, 50, 82, 126}` equals the pure harmonic-oscillator
closure of shell `N - 1` plus the single highest-`j` intruder subshell `j = N + 1/2` (`⟨N, N, true⟩`)
dropped from shell `N`:
- `20 + 8 = 28` (`1f_{7/2}`),
- `40 + 10 = 50` (`1g_{9/2}`),
- `70 + 12 = 82` (`1h_{11/2}`),
- `112 + 14 = 126` (`1i_{13/2}`). -/
theorem intruder_shift_magic_closure_formula :
    (∀ N ∈ ([3, 4, 5, 6] : List ℕ),
      hoCumulativeUpTo (N - 1) + subshellDegeneracy ⟨N, N, true⟩ = mayerJensenCumulative N) ∧
    hoCumulativeUpTo 2 + subshellDegeneracy ⟨3, 3, true⟩ = 28 ∧
    hoCumulativeUpTo 3 + subshellDegeneracy ⟨4, 4, true⟩ = 50 ∧
    hoCumulativeUpTo 4 + subshellDegeneracy ⟨5, 5, true⟩ = 82 ∧
    hoCumulativeUpTo 5 + subshellDegeneracy ⟨6, 6, true⟩ = 126 := by
  decide

end ShellDegeneracyAndIntruderShifts

/-! ## §3. Explicit Rational `7/7` Magic Window & Direct Cubic `W_SO / M*` Chamber Theorem -/

section MagicWindowAndCubicBridge

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Explicit Cleared-Rational `7/7` Magic Window on QOU's `D_Thomas(q_0)` Slice:**
Whenever `0 < ω`, `D` lies in QOU's `D_Thomas(q_0)` rational bracket `223/10000 < D/ω < 224/10000`
(`D_Thomas(q_0) ≈ 0.022316`), and `C` lies in the explicit spin–orbit window
`31/500 < C/ω < 147/2000` (`0.062 < C/ω < 0.0735`, enclosing both `C_K(q_0) ≈ 0.067107` and
`C_SO^RMF ≈ 0.069375`), `(ω, C, D)` lies strictly inside **both** `InZeroFPSevenMagicGapChamber`
and `InMayerJensenIntruderCone`. -/
theorem seven_of_seven_magic_window_from_D_slice {ω C D : R}
    (hD_lo : 223 * ω < 10000 * D) (hD_hi : 10000 * D < 224 * ω)
    (hC_lo : 31 * ω < 500 * C) (hC_hi : 2000 * C < 147 * ω) :
    InZeroFPSevenMagicGapChamber ω C D ∧ InMayerJensenIntruderCone ω C D := by
  refine ⟨⟨?_, ?_, ?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩ <;> linarith

/-- **Complete `7/7` Zero-False-Positive Magic Closures & Gap Dominance on the QOU RMF Box:**
Every `(ω, C, D)` in the explicit rational box (`0.0223 < D/ω < 0.0224`, `0.062 < C/ω < 0.0735`)
strictly orders all `30` subshells up to `cum ≤ 184`, produces the exact cumulative magic closures
`[2, 8, 20, 28, 50, 82, 126]`, and makes every one of the `7` magic shell gaps strictly exceed
every one of the `22` non-magic gaps (`7/7` magic numbers, `0` false positives). -/
theorem zero_fp_magic_closures_and_gaps_from_rmf_box {ω C D : R}
    (hD_lo : 223 * ω < 10000 * D) (hD_hi : 10000 * D < 224 * ω)
    (hC_lo : 31 * ω < 500 * C) (hC_hi : 2000 * C < 147 * ω) :
    (∀ idx < 29, 0 < chamberStepGap ω C D idx) ∧
    (∀ m ∈ magicCutIndices, ∀ n < 29, n ∉ magicCutIndices →
      chamberStepGap ω C D n < chamberStepGap ω C D m) ∧
    magicCutIndices.map (fun idx =>
      (((chamberOrderedSubshells30.take (idx + 1)).map subshellDegeneracy).sum)) =
        [2, 8, 20, 28, 50, 82, 126] := by
  have hch := (seven_of_seven_magic_window_from_D_slice hD_lo hD_hi hC_lo hC_hi).1
  have hdom := zero_fp_seven_magic_gaps_dominate_all_nonmagic_up_to_184 hch
  exact ⟨hdom.1, hdom.2, chamberOrderedSubshells30_magic_cuts.1⟩

/-- **Direct End-to-End Cubic RMF `W_SO / M*` → `7/7` Zero-FP Magic Numbers Theorem (`0 ℝ`, `0 [Field]`):**
Given the scale-invariant cubic RMF law `12000 * M_star³ * C_rmf³ = W_SO³ * ω³` (`0 < M_star`,
`0 < ω`, `0 < W_SO`, `0 ≤ C_rmf`) and QOU's `D_Thomas(q_0)` slice (`0.0223 < D/ω < 0.0224`),
whenever the relativistic spin–orbit-to-effective-mass ratio lies in `(142/100, 168/100)`
(`142 * M_star < 100 * W_SO ∧ 100 * W_SO < 168 * M_star`, enclosing zero-fit Walecka QHD-I
`W_SO / M* ≈ 1.5883`):
1. `C_rmf` lies strictly in the `7/7` spin–orbit window `31/500 < C_rmf/ω < 147/2000`;
2. `(ω, C_rmf, D)` lies strictly inside `InZeroFPSevenMagicGapChamber ω C_rmf D`;
3. All `7/7` magic gaps `[2, 8, 20, 28, 50, 82, 126]` strictly dominate all `22` non-magic gaps
   up to `cum ≤ 184` with `0` false positives. -/
theorem rmf_cubic_window_implies_seven_of_seven_magic
    {M_star W_SO ω C_rmf D : R}
    (hMs : 0 < M_star) (hW : 0 < W_SO) (hω : 0 < ω) (hC_nn : 0 ≤ C_rmf)
    (hcubic : 12000 * M_star ^ 3 * C_rmf ^ 3 = W_SO ^ 3 * ω ^ 3)
    (hD_lo : 223 * ω < 10000 * D) (hD_hi : 10000 * D < 224 * ω)
    (hrat_lo : 142 * M_star < 100 * W_SO) (hrat_hi : 100 * W_SO < 168 * M_star) :
    (31 * ω < 500 * C_rmf ∧ 2000 * C_rmf < 147 * ω) ∧
    InZeroFPSevenMagicGapChamber ω C_rmf D ∧
    (∀ m ∈ magicCutIndices, ∀ n < 29, n ∉ magicCutIndices →
      chamberStepGap ω C_rmf D n < chamberStepGap ω C_rmf D m) := by
  have hMs3 : 0 < M_star ^ 3 := pow_pos hMs 3
  have hω3 : 0 < ω ^ 3 := pow_pos hω 3
  -- Lower bound: (31 * ω)^3 < (500 * C_rmf)^3
  have hlo_cub : (31 * ω) ^ 3 < (500 * C_rmf) ^ 3 := by
    have h1 : (142 * M_star) ^ 3 < (100 * W_SO) ^ 3 := by
      have ha : 0 < 142 * M_star := mul_pos (by norm_num) hMs
      have hb : 0 < 100 * W_SO := mul_pos (by norm_num) hW
      have hsq : (142 * M_star) ^ 2 < (100 * W_SO) ^ 2 := by nlinarith
      nlinarith
    have h2 : 12000 * M_star ^ 3 * (31 * ω) ^ 3 < 12000 * M_star ^ 3 * (500 * C_rmf) ^ 3 := by
      have hconst : (357492000 : R) < 357911000 := by norm_num
      have hgap : (357492000 : R) * (M_star ^ 3 * ω ^ 3) <
          (357911000 : R) * (M_star ^ 3 * ω ^ 3) :=
        mul_lt_mul_of_pos_right hconst (mul_pos hMs3 hω3)
      have hstep : 125 * (142 * M_star) ^ 3 * ω ^ 3 < 125 * (100 * W_SO) ^ 3 * ω ^ 3 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h1 (by norm_num)) hω3
      have hL : 12000 * M_star ^ 3 * (31 * ω) ^ 3 = 357492000 * (M_star ^ 3 * ω ^ 3) := by ring
      have hM : 125 * (142 * M_star) ^ 3 * ω ^ 3 = 357911000 * (M_star ^ 3 * ω ^ 3) := by ring
      have hR : 12000 * M_star ^ 3 * (500 * C_rmf) ^ 3 = 125 * (100 * W_SO) ^ 3 * ω ^ 3 := by
        linear_combination 125000000 * hcubic
      linarith
    have hpos_fac : 0 < 12000 * M_star ^ 3 := mul_pos (by norm_num) hMs3
    exact lt_of_mul_lt_mul_left h2 hpos_fac.le
  have hC_lo : 31 * ω < 500 * C_rmf :=
    lt_of_pow_three_lt (by linarith) (by linarith) hlo_cub
  -- Upper bound: (2000 * C_rmf)^3 < (147 * ω)^3
  have hhi_cub : (2000 * C_rmf) ^ 3 < (147 * ω) ^ 3 := by
    have h1 : (100 * W_SO) ^ 3 < (168 * M_star) ^ 3 := by
      have ha : 0 < 100 * W_SO := mul_pos (by norm_num) hW
      have hb : 0 < 168 * M_star := mul_pos (by norm_num) hMs
      have hsq : (100 * W_SO) ^ 2 < (168 * M_star) ^ 2 := by nlinarith
      nlinarith
    have h2 : 12000 * M_star ^ 3 * (2000 * C_rmf) ^ 3 < 12000 * M_star ^ 3 * (147 * ω) ^ 3 := by
      have hconst : (37933056000 : R) < 38118276000 := by norm_num
      have hgap : (37933056000 : R) * (M_star ^ 3 * ω ^ 3) <
          (38118276000 : R) * (M_star ^ 3 * ω ^ 3) :=
        mul_lt_mul_of_pos_right hconst (mul_pos hMs3 hω3)
      have hstep : 8000 * (100 * W_SO) ^ 3 * ω ^ 3 < 8000 * (168 * M_star) ^ 3 * ω ^ 3 :=
        mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_left h1 (by norm_num)) hω3
      have hL : 12000 * M_star ^ 3 * (2000 * C_rmf) ^ 3 = 8000 * (100 * W_SO) ^ 3 * ω ^ 3 := by
        linear_combination 8000000000 * hcubic
      have hM : 8000 * (168 * M_star) ^ 3 * ω ^ 3 = 37933056000 * (M_star ^ 3 * ω ^ 3) := by ring
      have hR : 12000 * M_star ^ 3 * (147 * ω) ^ 3 = 38118276000 * (M_star ^ 3 * ω ^ 3) := by ring
      linarith
    have hpos_fac : 0 < 12000 * M_star ^ 3 := mul_pos (by norm_num) hMs3
    exact lt_of_mul_lt_mul_left h2 hpos_fac.le
  have hC_hi : 2000 * C_rmf < 147 * ω :=
    lt_of_pow_three_lt (by linarith) (by linarith) hhi_cub
  have hch := (seven_of_seven_magic_window_from_D_slice hD_lo hD_hi hC_lo hC_hi).1
  exact ⟨⟨hC_lo, hC_hi⟩, hch, (zero_fp_seven_magic_gaps_dominate_all_nonmagic_up_to_184 hch).2⟩

/-- **Rational Witnesses for Both Zero-Fit QOU Couplings (`C_SO^RMF` & `C_K(q_0)`):**
Over any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, exact integer-scaled
representatives of both zero-fit couplings — Walecka RMF `(ω, C, D) = (1000000, 69375, 22316)`
and Kenyon–Reeb `(ω, C, D) = (1000000, 67107, 22316)` — lie strictly inside both
`InZeroFPSevenMagicGapChamber` and `InMayerJensenIntruderCone`. -/
theorem rmf_and_kenyon_rational_witnesses_in_chamber :
    InZeroFPSevenMagicGapChamber (1000000 : R) (69375 : R) (22316 : R) ∧
    InMayerJensenIntruderCone (1000000 : R) (69375 : R) (22316 : R) ∧
    InZeroFPSevenMagicGapChamber (1000000 : R) (67107 : R) (22316 : R) ∧
    InMayerJensenIntruderCone (1000000 : R) (67107 : R) (22316 : R) := by
  have h1 : (0 : R) < 1 := zero_lt_one
  have hrmf := seven_of_seven_magic_window_from_D_slice (ω := (1000000 : R)) (C := (69375 : R))
    (D := (22316 : R)) (by linarith) (by linarith) (by linarith) (by linarith)
  have hck := seven_of_seven_magic_window_from_D_slice (ω := (1000000 : R)) (C := (67107 : R))
    (D := (22316 : R)) (by linarith) (by linarith) (by linarith) (by linarith)
  exact ⟨hrmf.1, hrmf.2, hck.1, hck.2⟩

end MagicWindowAndCubicBridge

/-! ## §4. Exact Closed-Form Magic Gaps & Intruder-Level Crossings (`28, 50, 82, 126`) -/

section IntruderCrossingsAndMagicGaps

/-- **Exact Closed Forms of All `7` Magic Shell Gaps (`[CommRing R]`):**
In `twiceNilssonCentroidEnergy` (`2 * E` units), the `7` magic gaps at `2, 8, 20, 28, 50, 82, 126`
evaluate identically to:
- `gap(2)   = 2ω - 2C`,
- `gap(8)   = 2ω - 8C - 2D`,
- `gap(20)  = 2ω - 12C - 4D`,
- `gap(28)  = 4C + 20D`,
- `gap(50)  = 4C + 28D`,
- `gap(82)  = 4C + 36D`,
- `gap(126) = 2ω - 12C - 22D`. -/
theorem all_seven_magic_gaps_closed_forms {R : Type*} [CommRing R] (ω C D : R) :
    chamberStepGap ω C D 0 = 2 * ω - 2 * C ∧
    chamberStepGap ω C D 2 = 2 * ω - 8 * C - 2 * D ∧
    chamberStepGap ω C D 5 = 2 * ω - 12 * C - 4 * D ∧
    chamberStepGap ω C D 6 = 4 * C + 20 * D ∧
    chamberStepGap ω C D 10 = 4 * C + 28 * D ∧
    chamberStepGap ω C D 15 = 4 * C + 36 * D ∧
    chamberStepGap ω C D 21 = 2 * ω - 12 * C - 22 * D := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; ring)

/-- **Exact Arithmetic Progression of Mid-Shell Intruder Gaps (`28, 50, 82`) & `1i_{13/2}` Crossings
(`[CommRing R]`):**
1. The intruder gaps at `28`, `50`, and `82` increase by exact constant step `8D`:
   `gap(50) - gap(28) = 8D` and `gap(82) - gap(50) = 8D`.
2. The cross-shell plunge of `1i_{13/2}` (`N = 6`) below the three `N = 5` subshells `3p_{3/2}`,
   `2f_{5/2}`, and `3p_{1/2}` is governed identically by:
   - `E₂(3p_{3/2}) - E₂(1i_{13/2}) = 10C + 66D - 2ω`,
   - `E₂(2f_{5/2}) - E₂(1i_{13/2}) = 20C + 46D - 2ω`,
   - `E₂(3p_{1/2}) - E₂(1i_{13/2}) = 16C + 66D - 2ω`. -/
theorem intruder_gap_progression_and_i13_crossings {R : Type*} [CommRing R] (ω C D : R) :
    chamberStepGap ω C D 10 - chamberStepGap ω C D 6 = 8 * D ∧
    chamberStepGap ω C D 15 - chamberStepGap ω C D 10 = 8 * D ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ = 10 * C + 66 * D - 2 * ω ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ = 20 * C + 46 * D - 2 * ω ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ -
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ = 16 * C + 66 * D - 2 * ω := by
  have hg := all_seven_magic_gaps_closed_forms ω C D
  refine ⟨by linear_combination hg.2.2.2.2.1 - hg.2.2.2.1,
    by linear_combination hg.2.2.2.2.2.1 - hg.2.2.2.2.1, ?_, ?_, ?_⟩ <;>
    (unfold twiceNilssonCentroidEnergy; norm_num; ring)

/-- **Strict Four-Intruder Ordering on the `7/7` Chamber:**
On `InZeroFPSevenMagicGapChamber ω C D`, all four spin–orbit intruders lie strictly below their
spin–orbit partners and below the competing subshells that define `28`, `50`, `82`, and `126`,
including the cross-shell plunge `E₂(1i_{13/2}) < E₂(3p_{3/2}) < E₂(2f_{5/2}) < E₂(3p_{1/2})`. -/
theorem intruder_plunge_order_on_chamber {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {ω C D : R} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    twiceNilssonCentroidEnergy ω C D ⟨3, 3, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨3, 1, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨4, 4, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨4, 2, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 5, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 3, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 3, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨6, 4, true⟩ := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h5 := hc.facet_5; have h6 := hc.facet_6
  obtain ⟨_, hC, hD⟩ := hc.pos
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
    (unfold twiceNilssonCentroidEnergy; norm_num; linarith)

end IntruderCrossingsAndMagicGaps

/-! ## §5. Universal Weak Spin–Orbit / Soft-RMF Obstructions (`Exp`, `ZM1`, `Guichon QMC`) -/

section SoftRMFObstructions

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Universal Cleared-Denominator Chamber Projections (`0 [Field]`):**
Every point `(ω, C, D)` of `InZeroFPSevenMagicGapChamber` satisfies:
`41 * ω < 676 * C`, `53 * C < 4 * ω`, `ω < 53 * D`, and `430 * D < 11 * ω`. -/
theorem chamber_universal_cleared_bounds {ω C D : R}
    (hc : InZeroFPSevenMagicGapChamber ω C D) :
    41 * ω < 676 * C ∧ 53 * C < 4 * ω ∧ ω < 53 * D ∧ 430 * D < 11 * ω := by
  have h1 := hc.facet_1; have h2 := hc.facet_2; have h3 := hc.facet_3
  have h4 := hc.facet_4; have h6 := hc.facet_6
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- **Universal Weak Spin–Orbit Obstruction:**
For every `D`, if `676 * C ≤ 41 * ω` (`C/ω ≤ 41/676 ≈ 0.06065`), then `(ω, C, D)` cannot lie in
the `7/7` zero-false-positive magic chamber `InZeroFPSevenMagicGapChamber`. -/
theorem weak_spinOrbit_not_in_chamber {ω C : R} (D : R) (hweak : 676 * C ≤ 41 * ω) :
    ¬ InZeroFPSevenMagicGapChamber ω C D := by
  intro hc
  have hlo := (chamber_universal_cleared_bounds hc).1
  linarith

/-- **Direct Soft-RMF `W_SO / M*` Obstruction (`Exp`, `ZM1`, `Guichon QMC`, & Non-Relativistic Thomas):**
Given the scale-invariant cubic RMF law `12000 * M_star³ * C³ = W_SO³ * ω³` (`0 < M_star`,
`0 < ω`, `0 ≤ W_SO`, `0 ≤ C`), whenever `100 * W_SO ≤ 138 * M_star` (`W_SO / M* ≤ 1.38`, covering
`Exp ≈ 0.419`, `Guichon QMC ≈ 0.41–0.49`, `ZM1 ≈ 0.285`, and non-relativistic `M* = M_N` at
`W_SO / M_N ≤ 0.85`):
1. `676 * C < 41 * ω`;
2. `¬ InZeroFPSevenMagicGapChamber ω C D` for every `D`. -/
theorem soft_rmf_wso_mstar_obstruction {M_star W_SO ω C : R} (D : R)
    (hMs : 0 < M_star) (hW : 0 ≤ W_SO) (hω : 0 < ω) (hC_nn : 0 ≤ C)
    (hcubic : 12000 * M_star ^ 3 * C ^ 3 = W_SO ^ 3 * ω ^ 3)
    (hsoft : 100 * W_SO ≤ 138 * M_star) :
    676 * C < 41 * ω ∧ ¬ InZeroFPSevenMagicGapChamber ω C D := by
  have hMs3 : 0 < M_star ^ 3 := pow_pos hMs 3
  have hω3 : 0 < ω ^ 3 := pow_pos hω 3
  have hcub_le : (100 * W_SO) ^ 3 ≤ (138 * M_star) ^ 3 := by
    have ha : 0 ≤ 100 * W_SO := by linarith
    have hb : 0 ≤ 138 * M_star := by linarith
    have hsq : (100 * W_SO) ^ 2 ≤ (138 * M_star) ^ 2 := by nlinarith
    nlinarith
  have hlt_cub : (676 * C) ^ 3 < (41 * ω) ^ 3 := by
    have h2 : 12000 * M_star ^ 3 * (676 * C) ^ 3 < 12000 * M_star ^ 3 * (41 * ω) ^ 3 := by
      -- 676^3 = 308915776; 308915776 * 138^3 = 811852901263872 < 1000000 * 12000 * 41^3 = 827052000000000
      have hconst : (811852901263872 : R) < 827052000000000 := by norm_num
      have hgap : (811852901263872 : R) * (M_star ^ 3 * ω ^ 3) <
          (827052000000000 : R) * (M_star ^ 3 * ω ^ 3) :=
        mul_lt_mul_of_pos_right hconst (mul_pos hMs3 hω3)
      have hstep : 308915776 * (100 * W_SO) ^ 3 * ω ^ 3 ≤
          308915776 * (138 * M_star) ^ 3 * ω ^ 3 :=
        mul_le_mul_of_nonneg_right
          (mul_le_mul_of_nonneg_left hcub_le (by norm_num)) hω3.le
      have hL : 1000000 * (12000 * M_star ^ 3 * (676 * C) ^ 3) =
          308915776 * (100 * W_SO) ^ 3 * ω ^ 3 := by
        linear_combination 308915776000000 * hcubic
      have hM : 308915776 * (138 * M_star) ^ 3 * ω ^ 3 =
          811852901263872 * (M_star ^ 3 * ω ^ 3) := by ring
      have hR : 1000000 * (12000 * M_star ^ 3 * (41 * ω) ^ 3) =
          827052000000000 * (M_star ^ 3 * ω ^ 3) := by ring
      linarith
    have hpos_fac : 0 < 12000 * M_star ^ 3 := mul_pos (by norm_num) hMs3
    exact lt_of_mul_lt_mul_left h2 hpos_fac.le
  have hlt : 676 * C < 41 * ω :=
    lt_of_pow_three_lt (by linarith) (by linarith) hlt_cub
  exact ⟨hlt, weak_spinOrbit_not_in_chamber D hlt.le⟩

/-- **Explicit Collapse of `{28, 50, 82, 126}` Under Weak / Soft-RMF Spin–Orbit Coupling:**
On QOU's `D_Thomas(q_0)` slice (`10000 * D < 224 * ω`, `0 < ω`), whenever `1000 * C ≤ 19 * ω`
(covering `Exp ≈ 0.0183`, `Guichon QMC (R_B = d_FCC/2) ≈ 0.0178`, `ZM1 ≈ 0.0124`, and `C = 0`):
1. `gap(28) < gap(40)` (harmonic-oscillator `40` beats magic `28`);
2. `gap(50) < gap(70)` (harmonic-oscillator `70` beats magic `50`);
3. `gap(82) < gap(70)` (harmonic-oscillator `70` beats magic `82`);
4. `E₂(3p_{3/2}) < E₂(1i_{13/2})` and `E₂(3p_{1/2}) < E₂(1i_{13/2})` (the `1i_{13/2}` intruder
   from `N = 6` fails to cross the `N = 5` shell, destroying `126`). -/
theorem soft_rmf_loses_28_50_82_126_to_ho_closures {ω C D : R}
    (hω : 0 < ω) (hD_hi : 10000 * D < 224 * ω) (hC_weak : 1000 * C ≤ 19 * ω) :
    chamberStepGap ω C D 6 < chamberStepGap ω C D 9 ∧
    chamberStepGap ω C D 10 < chamberStepGap ω C D 14 ∧
    chamberStepGap ω C D 15 < chamberStepGap ω C D 14 ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, true⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ ∧
    twiceNilssonCentroidEnergy ω C D ⟨5, 1, false⟩ <
      twiceNilssonCentroidEnergy ω C D ⟨6, 6, true⟩ := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
  · unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
  · unfold chamberStepGap chamberOrderedSubshell twiceNilssonCentroidEnergy; norm_num; linarith
  · unfold twiceNilssonCentroidEnergy; norm_num; linarith
  · unfold twiceNilssonCentroidEnergy; norm_num; linarith

end SoftRMFObstructions

end QOU.Nuclear.RelativisticMeanFieldMagicNumbers
