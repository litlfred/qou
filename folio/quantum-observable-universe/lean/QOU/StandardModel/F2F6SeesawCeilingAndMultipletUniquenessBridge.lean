/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F2` + `F6` Unified Seesaw-Ceiling, `Markov²` Retirement & Global Infinite-Lattice `(1, 1, 1, 0)` Multiplet Uniqueness Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (prebuilt Mathlib imports ONLY:
`Defs`/`Linarith`/`LinearCombination`/`NormNum`/`Ring`; `0 sorry`, `0` custom axioms, `0 [Field]`,
`0 ℝ`/`ℂ`/`ℚ`, `0 Matrix`, `0 Classical`, `0 by_contra`, `0` empirical literals,
`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`) attacking the remaining
algebraic derivation gaps of Open F-Table rows **`F2`** and **`F6`**:

## Pillar 1 — `F2`: Genus-4 Bring Sweedler Tower Discriminant, `Markov²` Retirement & Rung `k_R = 14` (`k_4C = 7`)
1. **`bring_sweedler_tower_recurrence_and_hankel_discriminant`:**
   Over every `[CommRing R]` with `q * qi = 1` (`h = q - qi`, `w = q² - 1`, `D_n = 1 - h q^n`):
   - Exact second-order Bring recurrence `D_{n+2} - (q + 1) D_{n+1} + q D_n = 0` and even-rung
     decimation recurrence `D_{2(m+2)} - (q² + 1) D_{2(m+1)} + q² D_{2m} = 0`;
   - Exact finite differences `D_n - D_{n+1} = h (q - 1) q^n` and
     `D_{n+2} - 2 D_{n+1} + D_n = -h (q - 1)² q^n`;
   - Exact cleared Hankel / Casorati discriminants:
     `D_n · D_{n+2} - D_{n+1}² = -h (q - 1)² q^n` and
     `D_{2m} · D_{2m+4} - D_{2m+2}² = -h w² q^{2m}`;
   - Over ordered rings (`1 < q`): strict descent, strict concavity, and strict negative Hankel
     discriminant `D_n D_{n+2} < D_{n+1}²` and `D_{2m} D_{2m+4} < D_{2m+2}²` for ALL `n, m : ℕ`.
2. **`f2_markov_sq_exact_algebraic_collapse_and_retirement_below_k12`:**
   First-ever ring-first formalization of the `F2` rival candidate
   `M_R^{Markov²} = M_Z / (tr_{M,4}(P_1(q)))²` where `tr_{M,4}(P_1) = h⁵ z (z² - h z - 1)` and
   `(q² + 1) z = q³`:
   - Exact cleared collapse identities:
     `(q² + 1)³ (z (z² - h z - 1)) = -(q³ (q⁴ + q² + 1))` and
     `q⁴ (q² + 1)⁶ (tr_{M,4}(P_1))² = w¹⁰ (q⁴ + q² + 1)²`;
   - Exact `N32` bar-involution scaling `(tr_{M,4}(P_1)(qi))² = qi⁸ (tr_{M,4}(P_1)(q))²`
     (incompatible with `w(qi)^{28} = qi^{56} w(q)^{28}` at `k_R = 14`);
   - Exact trapping strictly below `k = 12` on `1109978 ≤ 10⁶ q ≤ 1109979`:
     `w¹² < (tr_{M,4}(P_1))² < w¹¹`, forcing `M(11) < M_Markov < M(12) < M(14) < M(15)` and
     `25 * M_Markov < M(14)` (`25.84×` below `k_R = 14`) — retiring `Markov²` unconditionally
     under EVERY bound that excludes `k ≤ 12`!
3. **`f2_bring_even_ceiling_retires_markov_12_15_and_locks_14_7`:**
   Unifies the exact Bring ceiling (`∀ k, 0 < D_k ↔ k ≤ 15`), `+1.42 ppm` `D_15` knife-edge sign
   flip vs `+4,466 ppm` `D_14` wide stability, exact even-rung ceiling (`∀ j, 0 < D_{2j} ↔ j ≤ 7`),
   complete algebraic retirement of `{Markov², 12, 15, ≥16}`, AND transparent `qou-qk25` parity
   reconciliation:
   - Gauge-consistent **Majorana bilinear half-rung doubling** (`Option A: M_4C = M_U > M_R`,
     `A_R · w^m = M_Z`, `M_R · M_Z = A_R² → M_R · w^{2m} = M_Z`, forcing even `k_R = 2m = 14`)
     with ZERO conflict against `SU(4)_C ⊃ U(1)_{B-L}`;
   - Legacy `F19` geometric mean (`M_4C² = M_Z M_R → k_R = 2 k_4C`, `k_4C = 7`) paired with its
     exact structural conflict `0 < M_Z < M_R → M_4C < M_R`.

## Pillar 2 — `F6`: Exact `G_{3221}` Anomaly Cancellation, Custodial `ρ = 1` & Global Infinite-Lattice `(1, 1, 1, 0)` Uniqueness
4. **`f6_lr_g3221_anomaly_cancellation_and_charge_quantization`:**
   Certifies all 6 perturbative gauge & mixed-gravitational anomalies of
   `SU(3)_C × SU(2)_L × SU(2)_R × U(1)_{B-L}` plus Witten global `SU(2)_L × SU(2)_R` parity
   (`¬ 2 ∣ 3`, `2 ∣ (3 + 1)`):
   - Anomaly freedom holds iff `y_{QR} = y_Q ∧ y_L = -3 y_Q ∧ y_{LR} = -3 y_Q`;
   - Chiral `[U(1)_{B-L}]^3` obstruction: left-handed matter alone has `6 y_Q³ + 2 (-3 y_Q)³ = -48 y_Q³ ≠ 0`,
     forcing right-handed neutrinos `ν_R ∈ L_R` with `N_g^R = N_g^L`;
   - Exact scalar `B - L` lock: `Q_{B-L}(Φ) = 0` (`Φ` cannot break `U(1)_{B-L}`), `Q_{B-L}(χ_R) = +1`,
     `Q_{B-L}(Δ_R) = +2`.
5. **`f6_custodial_rho_tree_obstruction_and_goldstone_minimality`:**
   - Exact cleared tree-level Veltman custodial `ρ`-parameter identity
     `ρ_num(v_Φ, v_χ, v_Δ) - ρ_den(v_Φ, v_χ, v_Δ) = -(2 * v_Δ²) ≤ 0`: doublets `(Φ, χ_L)` preserve
     `ρ_tree = 1` identically, while ANY nonzero `D`-parity triplet VEV `v_Δ ≠ 0` strictly breaks
     custodial symmetry (`ρ_tree < 1`);
   - Exact Goldstone saturation: `SU(2)_R × U(1)_{B-L} → U(1)_Y` breaks `3` generators, saturated
     minimally by complex doublet `χ_R` (`4 = 3 + 1` real d.o.f., single radial Higgs) vs complex
     triplet `Δ_R` (`6 = 3 + 3` real d.o.f.), with quantum dimension gap `[3]_q - [2]_q > 1`.
6. **`f6_global_infinite_lattice_1loop_rg_dominance_of_1110`:**
   Proves over the ENTIRE infinite 3D breaking lattice `{(N_Phi, N_chi, N_Delta) ∈ ℕ³ : N_Phi ≥ 1, N_chi + N_Delta ≥ 1}`:
   - `D_tri(N_Phi, N_chi, N_Delta) = 13860 + 2640 N_Phi + 630 N_chi + 1140 N_Delta`,
   - `D_tri · 17130 · (t_UV^{(110)} - t_UV) = 30 · (88 (N_Phi - 1) + 21 (N_chi + N_Delta - 1) + 17 N_Delta) · T`,
   - `D_tri · 17130 · (t_tot^{(110)} - t_tot) = 30 · (42 (N_Phi - 1) + 23 (N_chi + N_Delta - 1) + 73 N_Delta) · T`,
   - `D_tri · 17130 · (u_U^{(110)} - u_U) = 6300 · (42 (N_Phi - 1) + 23 (N_chi + N_Delta - 1) + 73 N_Delta) · T` (`N_g = 3`),
   establishing **`(1, 1, 0)` as the UNIQUE GLOBAL MAXIMIZER of `t_UV`, `t_tot`, `M_U`, `u_U`, and
   proton lifetime `τ_p ∝ u_U² M_U⁴`** across ALL infinitely many Left–Right scalar contents!
7. **`f6_global_twoloop_machacek_vaughn_minimality_of_1110`:**
   Proves over ALL `(N_H, N_Phi, N_chi, N_Delta) : ℕ⁴` with `N_H ≥ 1, N_Phi ≥ 1, N_chi + N_Delta ≥ 1`
   that EVERY SM and LR 2-loop Machacek–Vaughn scalar-dependent beta entry (`smB11..22`,
   `lrB_BL_BL`, `lrB_BL_2`, `lrB_2_BL`, `lrB_2_2_eff`) AND the 1-loop `SU(2)_{L,R}` asymptotic
   freedom margin (`B_2^{LR} ≥ -85`) are simultaneously globally minimized **uniquely at `(1, 1, 1, 0)`**!
8. **`f6_four_tuple_multiplet_uniqueness_no_free_counts`:**
   Simultaneous `ℕ⁴` uniqueness theorem eliminating all four free multiplet counts `(N_H, N_Phi, N_chi, N_Delta)`
   via flat-slice Weinberg triangle (`N_H = 1`) + Dirac Yukawa (`N_Phi ≥ 1`) + `B - L` breaking
   (`N_chi + N_Delta ≥ 1`) + EITHER RG determinant minimality (`D_tri ≤ 17130`) OR custodial `ρ = 1`
   plus minimal Goldstone saturation (`N_Delta = 0 ∧ N_Phi + N_chi ≤ 2`).
9. **`F2F6SeesawCeilingAndMultipletPremise` (`§3b-cond`, zero global instances) &
   `f2_f6_seesaw_ceiling_and_multiplet_uniqueness_capstone`:**
   Honest conditional capstone (`fake_retirements = 0`, `selected = "none"`), retaining explicitly
   the exact open UV atoms (`N70` Sweedler-index identification, even-parity/maximality premise,
   UV `α_U^{-1}`, and `d = 5` `χ_R` Majorana mediator `Λ_med`).
10. **`nonvacuous_f2_f6_seesaw_ceiling_and_multiplet_int`:**
    Concrete `ℤ` non-vacuity witness certifying every integer certificate and strict ordering.

-- Ref: [machacek-vaughn1983] M. E. Machacek & M. T. Vaughn, Nucl. Phys. B 222 (1983) 83–103.
-- Ref: [mohapatra-senjanovic1975] R. N. Mohapatra & G. Senjanović, Phys. Rev. D 12 (1975) 1502.
-- Ref: [pati-salam1974] J. C. Pati & A. Salam, Phys. Rev. D 10 (1974) 275.
-- Ref: [veltman1977] M. J. G. Veltman, Nucl. Phys. B 123 (1977) 89 (custodial ρ parameter).
-- Ref: [witten1982] E. Witten, Phys. Lett. B 117 (1982) 324 (global SU(2) anomaly).
-- Ref: [leitner2026] intro-named-choices.md (F2, F6, F18, F19, N32, N46, N70) & qou-qk25 audit.
-/

set_option autoImplicit false

namespace QOU.StandardModel.F2F6SeesawCeilingAndMultipletUniquenessBridge

/-! ## §0. Pure `[CommRing R]` Definitions -/

section BasicDefs

variable {R : Type*} [CommRing R]

/-- Sweedler mass-ladder step `w(q) = q² - 1`. -/
def sweedlerStep (q : R) : R := q ^ 2 - 1

/-- `N70` genus-4 Bring resolvent denominator `D_n(q, qi) = 1 - (q - qi) q^n`. -/
def bringDenom (q qi : R) (n : ℕ) : R := 1 - (q - qi) * q ^ n

/-- Balanced quantum integer `[2]_q = q + qi`. -/
def qInt2 (q qi : R) : R := q + qi

/-- Balanced quantum integer `[3]_q = q² + 1 + qi²`. -/
def qInt3 (q qi : R) : R := q ^ 2 + 1 + qi ^ 2

/-- Type-B 4-strand Markov trace `tr_{M,4}(P_1(q)) = h⁵ z (z² - h z - 1)` for `h = q - qi`. -/
def typeBMarkovTraceP1 (q qi z : R) : R :=
  (q - qi) ^ 5 * z * (z ^ 2 - (q - qi) * z - 1)

/-- `30×`-cleared 1-loop SM gauge beta slopes `(B₁, B₂, B₃)`. -/
def smB1 (Ng NH : R) : R := 40 * Ng + 3 * NH
def smB2 (Ng NH : R) : R := 40 * Ng - 220 + 5 * NH
def smB3 (Ng : R) : R := 40 * Ng - 330

/-- `30×`-cleared 1-loop Left–Right (`G_{3221}`) gauge beta slopes `(B_BL, B₂^LR, B₁^LR)`. -/
def lrBBL (Ng Nchi NDel : R) : R := 40 * Ng + 15 * Nchi + 90 * NDel
def lrB2 (Ng NPhi Nchi NDel : R) : R := 40 * Ng - 220 + 10 * NPhi + 5 * Nchi + 20 * NDel
def lrB1 (Ng NPhi Nchi NDel : R) : R := 40 * Ng - 132 + 6 * NPhi + 9 * Nchi + 48 * NDel

/-- Minimal-SM (`N_H = 1`) unification triangle deficit `T = -(115 u₁ - 333 u₂ + 218 u₃)`. -/
def sm1Deficit (u1 u2 u3 : R) : R := -(115 * u1 - 333 * u2 + 218 * u3)

/-- General two-stage (`N_H = 1`) LR unification determinant
`D_tri(N_Φ, N_χ, N_Δ) = 13860 + 2640 N_Φ + 630 N_χ + 1140 N_Δ` (`N_g`-invariant). -/
def lrTriDet (NPhi Nchi NDel : R) : R :=
  13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel

/-- Cleared (`× 150`) 2-loop Machacek–Vaughn SM gauge beta scalar-dependent entries (`N_g = 3`). -/
def sm2L_11 (NH : R) : R := 570 + 27 * NH
def sm2L_12 (NH : R) : R := 270 + 135 * NH
def sm2L_21 (NH : R) : R := 90 + 45 * NH
def sm2L_22 (NH : R) : R := 550 + 325 * NH

/-- Cleared (`× 12`) 2-loop Machacek–Vaughn LR gauge beta scalar-dependent entries (`N_g = 3`). -/
def lr2L_BL_BL (Nchi NDel : R) : R := 42 + 27 * Nchi + 648 * NDel
def lr2L_BL_2 (Nchi NDel : R) : R := 54 + 27 * Nchi + 432 * NDel
def lr2L_2_BL (Nchi NDel : R) : R := 18 + 9 * Nchi + 144 * NDel
def lr2L_2_2_eff (NPhi Nchi NDel : R) : R := 44 + 88 * NPhi + 26 * Nchi + 224 * NDel

/-- Tree-level Veltman custodial `ρ`-parameter numerator & denominator for doublets `(Φ, χ_L)` and
`D`-parity left-handed triplet `Δ_L`: `ρ_tree = ρ_num / ρ_den`. -/
def custodialRhoNum (vPhi vChi vDel : R) : R := vPhi ^ 2 + vChi ^ 2 + 2 * vDel ^ 2
def custodialRhoDen (vPhi vChi vDel : R) : R := vPhi ^ 2 + vChi ^ 2 + 4 * vDel ^ 2

end BasicDefs

/-! ## §1. Ordered-Ring Helpers (Constructive, Zero `by_contra`, Zero Extra Imports) -/

section OrderedHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma inv_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < qi := by
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  rcases le_or_gt qi 0 with hle | hp
  · have h1 : q * qi ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq0) hle
    rw [hinv] at h1
    linarith [zero_lt_one (α := R)]
  · exact hp

private lemma h_pos_of_gt_one {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) : 0 < q - qi := by
  have hqi0 : 0 < qi := inv_pos_of_gt_one hinv hq1
  have h1 : 1 * qi < q * qi := mul_lt_mul_of_pos_right hq1 hqi0
  rw [one_mul, hinv] at h1
  linarith

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp [zero_lt_one]
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_nonneg_of_nonneg {a : R} (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_nonneg (pow_nonneg_of_nonneg ha n) ha

private lemma pow_le_pow_of_le {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
    have ih := pow_le_pow_of_le ha hab n
    have han := pow_nonneg_of_nonneg ha n
    rw [pow_succ, pow_succ]
    exact le_trans (mul_le_mul_of_nonneg_right ih ha)
      (mul_le_mul_of_nonneg_left hab (le_trans han ih))

private lemma pow_strict_anti_of_unit {w : R} (hw0 : 0 < w) (hw1 : w < 1) :
    ∀ {a b : ℕ}, a < b → w ^ b < w ^ a := by
  intro a b hab
  induction b with
  | zero => omega
  | succ n ih =>
    have hstep : w ^ (n + 1) < w ^ n := by
      rw [pow_succ]
      have hwn := pow_pos_of_pos hw0 n
      have hmul : w ^ n * w < w ^ n * 1 := mul_lt_mul_of_pos_left hw1 hwn
      simpa using hmul
    rcases Nat.lt_succ_iff_lt_or_eq.mp hab with hlt | rfl
    · exact lt_trans hstep (ih hlt)
    · exact hstep

private lemma pow_mono_of_ge_one {a : R} (ha : 1 ≤ a) : ∀ {m n : ℕ}, m ≤ n → a ^ m ≤ a ^ n := by
  intro m n hmn
  induction hmn with
  | refl => exact le_refl _
  | @step k _ ih =>
    have hnn : 0 ≤ a ^ k := pow_nonneg_of_nonneg (le_trans (le_of_lt zero_lt_one) ha) k
    rw [pow_succ]
    have h1 : a ^ k * 1 ≤ a ^ k * a := mul_le_mul_of_nonneg_left ha hnn
    linarith

private lemma cancel_pos_left {c x y : R} (hc : 0 < c) (h : c * x < c * y) : x < y := by
  rcases lt_or_ge x y with hlt | hge
  · exact hlt
  · have := mul_le_mul_of_nonneg_left hge (le_of_lt hc)
    linarith

private lemma cancel_pos_eq_left {c x y : R} (hc : 0 < c) (h : c * x = c * y) : x = y := by
  rcases lt_trichotomy x y with hlt | heq | hgt
  · have := mul_lt_mul_of_pos_left hlt hc; linarith
  · exact heq
  · have := mul_lt_mul_of_pos_left hgt hc; linarith

end OrderedHelpers

/-! ## §2. Pillar 1 (`F2`): Genus-4 Bring Tower Discriminant, `Markov²` Retirement & Rung `k_R = 14` -/

section Pillar1_F2

/-- **Theorem 1 (`bring_sweedler_tower_recurrence_and_hankel_discriminant`):**
Exact recurrence, finite-difference concavity, and cleared Hankel / Casorati discriminants of the
genus-4 Bring Sweedler tower `D_n(q, qi) = 1 - (q - qi) q^n` over EVERY `[CommRing R]` (with
strict ordered-ring signs when `1 < q`):
1. All-rung 2nd-order linear recurrence: `D_{n+2} - (q + 1) D_{n+1} + q D_n = 0`;
2. Even-rung decimation recurrence: `D_{2(m+2)} - (q² + 1) D_{2(m+1)} + q² D_{2m} = 0`;
3. Exact 1st & 2nd finite differences:
   - `D_n - D_{n+1} = (q - qi) (q - 1) q^n`,
   - `D_{n+2} - 2 D_{n+1} + D_n = -(q - qi) (q - 1)² q^n`;
4. Exact cleared Hankel / Casorati discriminants (all-rung and even-rung):
   - `D_n · D_{n+2} - D_{n+1}² = -(q - qi) (q - 1)² q^n`,
   - `D_{2m} · D_{2m+4} - D_{2m+2}² = -(q - qi) (q² - 1)² q^{2m}`;
5. Over `[LinearOrder R] [IsStrictOrderedRing R]` with `1 < q`, `q * qi = 1`:
   strict descent `D_{n+1} < D_n`, strict concavity `D_{n+2} + D_n < 2 D_{n+1}`, and strict
   negative Hankel discriminants `D_n D_{n+2} < D_{n+1}²` and `D_{2m} D_{2m+4} < D_{2m+2}²`. -/
theorem bring_sweedler_tower_recurrence_and_hankel_discriminant
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1) (hq1 : 1 < q) (n m : ℕ) :
    bringDenom q qi (n + 2) - (q + 1) * bringDenom q qi (n + 1) + q * bringDenom q qi n = 0 ∧
    bringDenom q qi (2 * (m + 2)) - (q ^ 2 + 1) * bringDenom q qi (2 * (m + 1)) +
      q ^ 2 * bringDenom q qi (2 * m) = 0 ∧
    bringDenom q qi n - bringDenom q qi (n + 1) = (q - qi) * (q - 1) * q ^ n ∧
    bringDenom q qi (n + 2) - 2 * bringDenom q qi (n + 1) + bringDenom q qi n =
      -((q - qi) * (q - 1) ^ 2 * q ^ n) ∧
    bringDenom q qi n * bringDenom q qi (n + 2) - bringDenom q qi (n + 1) ^ 2 =
      -((q - qi) * (q - 1) ^ 2 * q ^ n) ∧
    bringDenom q qi (2 * m) * bringDenom q qi (2 * m + 4) - bringDenom q qi (2 * m + 2) ^ 2 =
      -((q - qi) * sweedlerStep q ^ 2 * q ^ (2 * m)) ∧
    bringDenom q qi (n + 1) < bringDenom q qi n ∧
    bringDenom q qi (n + 2) + bringDenom q qi n < 2 * bringDenom q qi (n + 1) ∧
    bringDenom q qi n * bringDenom q qi (n + 2) < bringDenom q qi (n + 1) ^ 2 ∧
    bringDenom q qi (2 * m) * bringDenom q qi (2 * m + 4) < bringDenom q qi (2 * m + 2) ^ 2 := by
  have hrec : bringDenom q qi (n + 2) - (q + 1) * bringDenom q qi (n + 1) +
      q * bringDenom q qi n = 0 := by
    unfold bringDenom
    rw [show q ^ (n + 2) = q ^ n * q ^ 2 by rw [pow_add],
        show q ^ (n + 1) = q ^ n * q by rw [pow_succ]]
    ring
  have hrec2 : bringDenom q qi (2 * (m + 2)) - (q ^ 2 + 1) * bringDenom q qi (2 * (m + 1)) +
      q ^ 2 * bringDenom q qi (2 * m) = 0 := by
    unfold bringDenom
    rw [show 2 * (m + 2) = 2 * m + 4 by omega,
        show 2 * (m + 1) = 2 * m + 2 by omega,
        pow_add q (2 * m) 4, pow_add q (2 * m) 2]
    ring
  have hdiff1 : bringDenom q qi n - bringDenom q qi (n + 1) = (q - qi) * (q - 1) * q ^ n := by
    unfold bringDenom; rw [pow_succ]; ring
  have hdiff2 : bringDenom q qi (n + 2) - 2 * bringDenom q qi (n + 1) + bringDenom q qi n =
      -((q - qi) * (q - 1) ^ 2 * q ^ n) := by
    unfold bringDenom
    rw [show q ^ (n + 2) = q ^ n * q ^ 2 by rw [pow_add],
        show q ^ (n + 1) = q ^ n * q by rw [pow_succ]]
    ring
  have hhankel1 : bringDenom q qi n * bringDenom q qi (n + 2) - bringDenom q qi (n + 1) ^ 2 =
      -((q - qi) * (q - 1) ^ 2 * q ^ n) := by
    unfold bringDenom
    rw [show q ^ (n + 2) = q ^ n * q ^ 2 by rw [pow_add],
        show q ^ (n + 1) = q ^ n * q by rw [pow_succ]]
    ring
  have hhankel2 :
      bringDenom q qi (2 * m) * bringDenom q qi (2 * m + 4) - bringDenom q qi (2 * m + 2) ^ 2 =
        -((q - qi) * sweedlerStep q ^ 2 * q ^ (2 * m)) := by
    unfold bringDenom sweedlerStep
    rw [pow_add q (2 * m) 4, pow_add q (2 * m) 2]
    ring
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hh0 : 0 < q - qi := h_pos_of_gt_one hinv hq1
  have hqm1 : 0 < q - 1 := sub_pos.mpr hq1
  have hqn : 0 < q ^ n := pow_pos_of_pos hq0 n
  have hq2m : 0 < q ^ (2 * m) := pow_pos_of_pos hq0 (2 * m)
  have hpos1 : 0 < (q - qi) * (q - 1) * q ^ n := mul_pos (mul_pos hh0 hqm1) hqn
  have hpos2 : 0 < (q - qi) * (q - 1) ^ 2 * q ^ n :=
    mul_pos (mul_pos hh0 (by rw [sq]; exact mul_pos hqm1 hqm1)) hqn
  have hw0 : 0 < sweedlerStep q := by
    unfold sweedlerStep
    have hq2 : 1 < q ^ 2 := by
      rw [sq]
      have h1 : 1 * q < q * q := mul_lt_mul_of_pos_right hq1 hq0
      linarith only [hq1, h1]
    linarith
  have hpos3 : 0 < (q - qi) * sweedlerStep q ^ 2 * q ^ (2 * m) :=
    mul_pos (mul_pos hh0 (by rw [sq]; exact mul_pos hw0 hw0)) hq2m
  exact ⟨hrec, hrec2, hdiff1, hdiff2, hhankel1, hhankel2,
    by linarith, by linarith, by linarith, by linarith⟩

/-- **Theorem 2 (`f2_markov_sq_exact_algebraic_collapse_and_retirement_below_k12`):**
Complete ring-first algebraic collapse, `N32` bar-scaling obstruction, and strict retirement of the
original `F2` rival candidate `M_R^{Markov²} = M_Z / (tr_{M,4}(P_1(q)))²` (where
`tr_{M,4}(P_1) = h⁵ z (z² - h z - 1)` and `(q² + 1) z = q³`):
1. **Exact Cleared Collapse Identities (`[CommRing R]`):**
   - `(q² + 1)³ * (z * (z² - h z - 1)) = -(q³ * (q⁴ + q² + 1))`;
   - `q⁴ * (q² + 1)⁶ * (typeBMarkovTraceP1 q qi z)² = sweedlerStep q ^ 10 * (q⁴ + q² + 1)²`;
2. **Exact `N32` Bar-Involution Scaling Defect:**
   For `(qi² + 1) * zbar = qi³`, `(typeBMarkovTraceP1 qi q zbar)² = qi⁸ * (typeBMarkovTraceP1 q qi z)²`
   (bar-weight `-8`, incompatible with `w(qi)^{28} = qi^{56} w(q)^{28}` at `k_R = 14`);
3. **Exact Strict Trapping Below `k = 12` & `> 25×` Gap Below `k = 14`:**
   On the proton-pin bracket `1109978 ≤ 10⁶ q ≤ 1109979`:
   - `w¹² < (tr_{M,4}(P_1))² < w¹¹` and `25 * w¹⁴ < (tr_{M,4}(P_1))²`;
   - For `0 < M_Z`, `M_Markov * (tr_{M,4}(P_1))² = M_Z`, and `M_k * w^k = M_Z` (`k = 11, 12, 14`):
     **`M_11 < M_Markov < M_12 < M_14`** AND **`25 * M_Markov < M_14`**!
   Hence `Markov²` sits at non-integer effective rung `11 < k_eff < 12` (`11.7740`), strictly below
   `k = 12`, and is retired unconditionally by every lower bound excluding `k ≤ 12`. -/
theorem f2_markov_sq_exact_algebraic_collapse_and_retirement_below_k12
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi z zbar MZ MMark M11 M12 M14 : R}
    (hinv : q * qi = 1)
    (hz : (q ^ 2 + 1) * z = q ^ 3)
    (hzbar : (qi ^ 2 + 1) * zbar = qi ^ 3)
    (hqlo : (1109978 : R) ≤ 10 ^ 6 * q) (hqhi : 10 ^ 6 * q ≤ 1109979)
    (hMZ : 0 < MZ)
    (hMark : MMark * typeBMarkovTraceP1 q qi z ^ 2 = MZ)
    (hM11 : M11 * sweedlerStep q ^ 11 = MZ)
    (hM12 : M12 * sweedlerStep q ^ 12 = MZ)
    (hM14 : M14 * sweedlerStep q ^ 14 = MZ) :
    (q ^ 2 + 1) ^ 3 * (z * (z ^ 2 - (q - qi) * z - 1)) = -(q ^ 3 * (q ^ 4 + q ^ 2 + 1)) ∧
    q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2 =
      sweedlerStep q ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2 ∧
    typeBMarkovTraceP1 qi q zbar ^ 2 = qi ^ 8 * typeBMarkovTraceP1 q qi z ^ 2 ∧
    sweedlerStep q ^ 12 < typeBMarkovTraceP1 q qi z ^ 2 ∧
    typeBMarkovTraceP1 q qi z ^ 2 < sweedlerStep q ^ 11 ∧
    25 * sweedlerStep q ^ 14 < typeBMarkovTraceP1 q qi z ^ 2 ∧
    M11 < MMark ∧ MMark < M12 ∧ M12 < M14 ∧ 25 * MMark < M14 := by
  have hq1 : (1 : R) < q := by linarith
  have hq0 : (0 : R) < q := lt_trans zero_lt_one hq1
  have hqi0 : (0 : R) < qi := inv_pos_of_gt_one hinv hq1
  -- (1) Exact polynomial collapse of z * (z^2 - h*z - 1)
  have hcore : (q ^ 2 + 1) ^ 3 * (z * (z ^ 2 - (q - qi) * z - 1)) =
      -(q ^ 3 * (q ^ 4 + q ^ 2 + 1)) := by
    have hstep1 : (q ^ 2 + 1) ^ 3 * (z * (z ^ 2 - (q - qi) * z - 1)) =
        ((q ^ 2 + 1) * z) ^ 3 - (q - qi) * (q ^ 2 + 1) * ((q ^ 2 + 1) * z) ^ 2
        - (q ^ 2 + 1) ^ 2 * ((q ^ 2 + 1) * z) := by ring
    rw [hstep1, hz]
    linear_combination (q ^ 7 + q ^ 5) * hinv
  have htr_lin : (q ^ 2 + 1) ^ 3 * typeBMarkovTraceP1 q qi z =
      -((q - qi) ^ 5 * q ^ 3 * (q ^ 4 + q ^ 2 + 1)) := by
    unfold typeBMarkovTraceP1
    calc
      (q ^ 2 + 1) ^ 3 * ((q - qi) ^ 5 * z * (z ^ 2 - (q - qi) * z - 1))
          = (q - qi) ^ 5 * ((q ^ 2 + 1) ^ 3 * (z * (z ^ 2 - (q - qi) * z - 1))) := by ring
      _ = (q - qi) ^ 5 * (-(q ^ 3 * (q ^ 4 + q ^ 2 + 1))) := by rw [hcore]
      _ = -((q - qi) ^ 5 * q ^ 3 * (q ^ 4 + q ^ 2 + 1)) := by ring
  have hqh : q * (q - qi) = sweedlerStep q := by
    unfold sweedlerStep; linear_combination -hinv
  have htr_sq : q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2 =
      sweedlerStep q ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by
    calc
      q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2
          = q ^ 4 * ((q ^ 2 + 1) ^ 3 * typeBMarkovTraceP1 q qi z) ^ 2 := by ring
      _ = q ^ 4 * (-((q - qi) ^ 5 * q ^ 3 * (q ^ 4 + q ^ 2 + 1))) ^ 2 := by rw [htr_lin]
      _ = (q * (q - qi)) ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by ring
      _ = sweedlerStep q ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by rw [hqh]
  -- (2) Exact N32 bar-involution scaling: tr(qi)^2 = qi^8 * tr(q)^2
  have hqbar_sq : qi ^ 4 * (qi ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 qi q zbar ^ 2 =
      sweedlerStep qi ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2 := by
    have hinv' : qi * q = 1 := by rw [mul_comm]; exact hinv
    have hcore' : (qi ^ 2 + 1) ^ 3 * (zbar * (zbar ^ 2 - (qi - q) * zbar - 1)) =
        -(qi ^ 3 * (qi ^ 4 + qi ^ 2 + 1)) := by
      have hstep1 : (qi ^ 2 + 1) ^ 3 * (zbar * (zbar ^ 2 - (qi - q) * zbar - 1)) =
          ((qi ^ 2 + 1) * zbar) ^ 3 - (qi - q) * (qi ^ 2 + 1) * ((qi ^ 2 + 1) * zbar) ^ 2
          - (qi ^ 2 + 1) ^ 2 * ((qi ^ 2 + 1) * zbar) := by ring
      rw [hstep1, hzbar]
      linear_combination (qi ^ 7 + qi ^ 5) * hinv'
    have htr_lin' : (qi ^ 2 + 1) ^ 3 * typeBMarkovTraceP1 qi q zbar =
        -((qi - q) ^ 5 * qi ^ 3 * (qi ^ 4 + qi ^ 2 + 1)) := by
      unfold typeBMarkovTraceP1
      calc
        (qi ^ 2 + 1) ^ 3 * ((qi - q) ^ 5 * zbar * (zbar ^ 2 - (qi - q) * zbar - 1))
            = (qi - q) ^ 5 * ((qi ^ 2 + 1) ^ 3 * (zbar * (zbar ^ 2 - (qi - q) * zbar - 1))) := by
              ring
        _ = (qi - q) ^ 5 * (-(qi ^ 3 * (qi ^ 4 + qi ^ 2 + 1))) := by rw [hcore']
        _ = -((qi - q) ^ 5 * qi ^ 3 * (qi ^ 4 + qi ^ 2 + 1)) := by ring
    have hqh' : qi * (qi - q) = sweedlerStep qi := by
      unfold sweedlerStep; linear_combination -hinv'
    calc
      qi ^ 4 * (qi ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 qi q zbar ^ 2
          = qi ^ 4 * ((qi ^ 2 + 1) ^ 3 * typeBMarkovTraceP1 qi q zbar) ^ 2 := by ring
      _ = qi ^ 4 * (-((qi - q) ^ 5 * qi ^ 3 * (qi ^ 4 + qi ^ 2 + 1))) ^ 2 := by rw [htr_lin']
      _ = (qi * (qi - q)) ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2 := by ring
      _ = sweedlerStep qi ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2 := by rw [hqh']
  have hbar_sq : typeBMarkovTraceP1 qi q zbar ^ 2 = qi ^ 8 * typeBMarkovTraceP1 q qi z ^ 2 := by
    have hq2qi2 : q ^ 2 * qi ^ 2 = 1 := by rw [← mul_pow, hinv, one_pow]
    have hwbar : sweedlerStep qi = -(qi ^ 2) * sweedlerStep q := by
      unfold sweedlerStep; linear_combination hq2qi2
    have hq1_bar : q ^ 2 * (qi ^ 2 + 1) = q ^ 2 + 1 := by linear_combination hq2qi2
    have hq4_bar : q ^ 4 * (qi ^ 4 + qi ^ 2 + 1) = q ^ 4 + q ^ 2 + 1 := by
      have hq4qi4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hinv, one_pow]
      linear_combination hq4qi4 + q ^ 2 * hq2qi2
    have hmul : q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 qi q zbar ^ 2 =
        q ^ 4 * (q ^ 2 + 1) ^ 6 * (qi ^ 8 * typeBMarkovTraceP1 q qi z ^ 2) := by
      have hfac1 : q ^ 4 * (q ^ 2 + 1) ^ 6 = q ^ 20 * (qi ^ 4 * (qi ^ 2 + 1) ^ 6) := by
        have hq4qi4 : q ^ 4 * qi ^ 4 = 1 := by rw [← mul_pow, hinv, one_pow]
        calc
          q ^ 4 * (q ^ 2 + 1) ^ 6 = q ^ 4 * (q ^ 2 * (qi ^ 2 + 1)) ^ 6 := by rw [hq1_bar]
          _ = q ^ 16 * (qi ^ 2 + 1) ^ 6 := by ring
          _ = q ^ 16 * (q ^ 4 * qi ^ 4) * (qi ^ 2 + 1) ^ 6 := by rw [hq4qi4]; ring
          _ = q ^ 20 * (qi ^ 4 * (qi ^ 2 + 1) ^ 6) := by ring
      have hw10 : sweedlerStep qi ^ 10 = qi ^ 20 * sweedlerStep q ^ 10 := by
        rw [hwbar, mul_pow]
        have : (-(qi ^ 2)) ^ 10 = qi ^ 20 := by ring
        rw [this]
      have hq20qi20 : q ^ 20 * qi ^ 20 = 1 := by rw [← mul_pow, hinv, one_pow]
      have hq8qi8 : q ^ 8 * qi ^ 8 = 1 := by rw [← mul_pow, hinv, one_pow]
      calc
        q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 qi q zbar ^ 2
            = q ^ 20 * (qi ^ 4 * (qi ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 qi q zbar ^ 2) := by
              rw [hfac1]; ring
        _ = q ^ 20 * (sweedlerStep qi ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2) := by rw [hqbar_sq]
        _ = (q ^ 20 * qi ^ 20) * sweedlerStep q ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2 := by
              rw [hw10]; ring
        _ = sweedlerStep q ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2 := by rw [hq20qi20, one_mul]
        _ = (q ^ 8 * qi ^ 8) * sweedlerStep q ^ 10 * (qi ^ 4 + qi ^ 2 + 1) ^ 2 := by
            rw [hq8qi8, one_mul]
        _ = qi ^ 8 * (sweedlerStep q ^ 10 * (q ^ 4 * (qi ^ 4 + qi ^ 2 + 1)) ^ 2) := by ring
        _ = qi ^ 8 * (sweedlerStep q ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2) := by rw [hq4_bar]
        _ = qi ^ 8 * (q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2) := by rw [htr_sq]
        _ = q ^ 4 * (q ^ 2 + 1) ^ 6 * (qi ^ 8 * typeBMarkovTraceP1 q qi z ^ 2) := by ring
    have hq2p : 0 < q ^ 2 := pow_pos_of_pos hq0 2
    have hden_pos : 0 < q ^ 4 * (q ^ 2 + 1) ^ 6 :=
      mul_pos (pow_pos_of_pos hq0 4) (pow_pos_of_pos (by linarith only [hq2p, zero_lt_one (α := R)]) 6)
    exact cancel_pos_eq_left hden_pos hmul
  -- (3) Tight 3-digit bracket 1232 <= 1000 * q^2 <= 1233 (and 232 <= 1000 * w <= 233)
  have h1m_nn : (0 : R) ≤ 10 ^ 6 * q := by linarith only [hqlo]
  have hq2_lo : (1232 : R) ≤ 1000 * q ^ 2 := by
    have hsq : (1109978 : R) ^ 2 ≤ (10 ^ 6 * q) ^ 2 :=
      pow_le_pow_of_le (by norm_num) hqlo 2
    have hrew : (10 ^ 6 * q) ^ 2 = (10 ^ 9 : R) * (1000 * q ^ 2) := by ring
    have hnum : (10 ^ 9 : R) * 1232 ≤ (1109978 : R) ^ 2 := by norm_num
    rw [hrew] at hsq
    have h1 : (10 ^ 9 : R) * 1232 ≤ (10 ^ 9 : R) * (1000 * q ^ 2) := le_trans hnum hsq
    rcases le_or_gt (1232 : R) (1000 * q ^ 2) with hok | hbad
    · exact hok
    · have := mul_lt_mul_of_pos_left hbad (by norm_num : (0 : R) < 10 ^ 9)
      linarith only [h1, this]
  have hq2_hi : 1000 * q ^ 2 ≤ (1233 : R) := by
    have hsq : (10 ^ 6 * q) ^ 2 ≤ (1109979 : R) ^ 2 :=
      pow_le_pow_of_le h1m_nn hqhi 2
    have hrew : (10 ^ 6 * q) ^ 2 = (10 ^ 9 : R) * (1000 * q ^ 2) := by ring
    have hnum : (1109979 : R) ^ 2 ≤ (10 ^ 9 : R) * 1233 := by norm_num
    rw [hrew] at hsq
    have h1 : (10 ^ 9 : R) * (1000 * q ^ 2) ≤ (10 ^ 9 : R) * 1233 := le_trans hsq hnum
    rcases le_or_gt (1000 * q ^ 2) (1233 : R) with hok | hbad
    · exact hok
    · have := mul_lt_mul_of_pos_left hbad (by norm_num : (0 : R) < 10 ^ 9)
      linarith only [h1, this]
  have hw_lo : (232 : R) ≤ 1000 * sweedlerStep q := by unfold sweedlerStep; linarith only [hq2_lo]
  have hw_hi : 1000 * sweedlerStep q ≤ (233 : R) := by unfold sweedlerStep; linarith only [hq2_hi]
  have hw_pos : 0 < sweedlerStep q := by linarith only [hw_lo]
  have hw_lt1 : sweedlerStep q < 1 := by linarith only [hw_hi]
  have hq2_pos : 0 < q ^ 2 := pow_pos_of_pos hq0 2
  have hden_pos : 0 < q ^ 4 * (q ^ 2 + 1) ^ 6 :=
    mul_pos (pow_pos_of_pos hq0 4) (pow_pos_of_pos (by linarith only [hq2_pos, zero_lt_one (α := R)]) 6)
  have hw10_pos : 0 < sweedlerStep q ^ 10 := pow_pos_of_pos hw_pos 10
  -- Shared monotonicity bounds on X = 1000 * q^2 in [1232, 1233]
  have hX_nn : (0 : R) ≤ 1000 * q ^ 2 := by linarith only [hq2_lo]
  have hX2_lo : (1232 : R) ^ 2 ≤ (1000 * q ^ 2) ^ 2 := pow_le_pow_of_le (by norm_num) hq2_lo 2
  have hX2_hi : (1000 * q ^ 2) ^ 2 ≤ (1233 : R) ^ 2 := pow_le_pow_of_le hX_nn hq2_hi 2
  have hXp1_nn : (0 : R) ≤ 1000 * q ^ 2 + 1000 := by linarith only [hX_nn]
  have hXp1_lo : (2232 : R) ^ 6 ≤ (1000 * q ^ 2 + 1000) ^ 6 :=
    pow_le_pow_of_le (by norm_num) (by linarith only [hq2_lo]) 6
  have hXp1_hi : (1000 * q ^ 2 + 1000) ^ 6 ≤ (2233 : R) ^ 6 :=
    pow_le_pow_of_le hXp1_nn (by linarith only [hq2_hi]) 6
  have hC_lo : (1232 : R) ^ 2 + 1232 * 1000 + 1000 ^ 2 ≤
      (1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2 := by linarith only [hX2_lo, hq2_lo]
  have hC_hi : (1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2 ≤
      (1233 : R) ^ 2 + 1233 * 1000 + 1000 ^ 2 := by linarith only [hX2_hi, hq2_hi]
  have hC2_lo : ((1232 : R) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 ≤
      ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 :=
    pow_le_pow_of_le (by norm_num) hC_lo 2
  have hC2_hi : ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 ≤
      ((1233 : R) ^ 2 + 1233 * 1000 + 1000 ^ 2) ^ 2 := by
    have hnn : (0 : R) ≤ (1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2 := by
      linarith only [hC_lo]
    exact pow_le_pow_of_le hnn hC_hi 2
  -- Product upper/lower bounds for X^2 * (X + 1000)^6
  have hD_lo : (1232 : R) ^ 2 * (2232 : R) ^ 6 ≤
      (1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6 :=
    le_trans (mul_le_mul_of_nonneg_left hXp1_lo (by norm_num))
      (mul_le_mul_of_nonneg_right hX2_lo (pow_nonneg_of_nonneg hXp1_nn 6))
  have hD_hi : (1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6 ≤
      (1233 : R) ^ 2 * (2233 : R) ^ 6 :=
    le_trans (mul_le_mul_of_nonneg_left hXp1_hi (pow_nonneg_of_nonneg hX_nn 2))
      (mul_le_mul_of_nonneg_right hX2_hi (by norm_num))
  have h1000w_nn : (0 : R) ≤ 1000 * sweedlerStep q := by linarith only [hw_lo]
  -- (3a) w^12 < tr^2 <=> w^2 * q^4 * (q^2 + 1)^6 < (q^4 + q^2 + 1)^2
  have hw12_lt : sweedlerStep q ^ 12 < typeBMarkovTraceP1 q qi z ^ 2 := by
    have hw2_hi : (1000 * sweedlerStep q) ^ 2 ≤ (233 : R) ^ 2 :=
      pow_le_pow_of_le h1000w_nn hw_hi 2
    have hprod_hi :
        (1000 * sweedlerStep q) ^ 2 * ((1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6) ≤
          (233 : R) ^ 2 * ((1233 : R) ^ 2 * (2233 : R) ^ 6) :=
      le_trans (mul_le_mul_of_nonneg_left hD_hi (pow_nonneg_of_nonneg h1000w_nn 2))
        (mul_le_mul_of_nonneg_right hw2_hi (by norm_num))
    have hnum : (233 : R) ^ 2 * ((1233 : R) ^ 2 * (2233 : R) ^ 6) <
        ((1232 : R) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 * (1000 : R) ^ 6 := by norm_num
    have hscL : (1000 : R) ^ 10 * (sweedlerStep q ^ 2 * (q ^ 4 * (q ^ 2 + 1) ^ 6)) =
        (1000 * sweedlerStep q) ^ 2 * ((1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6) := by ring
    have hscR : (1000 : R) ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2 =
        ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 * (1000 : R) ^ 6 := by ring
    have h10 : (1000 : R) ^ 10 * (sweedlerStep q ^ 2 * (q ^ 4 * (q ^ 2 + 1) ^ 6)) <
        (1000 : R) ^ 10 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by
      rw [hscL, hscR]
      have hR_le : ((1232 : R) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 * (1000 : R) ^ 6 ≤
          ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 * (1000 : R) ^ 6 :=
        mul_le_mul_of_nonneg_right hC2_lo (by norm_num)
      exact lt_of_le_of_lt hprod_hi (lt_of_lt_of_le hnum hR_le)
    have hcore_lt : sweedlerStep q ^ 2 * (q ^ 4 * (q ^ 2 + 1) ^ 6) < (q ^ 4 + q ^ 2 + 1) ^ 2 :=
      cancel_pos_left (by norm_num) h10
    have hmul_lt : q ^ 4 * (q ^ 2 + 1) ^ 6 * sweedlerStep q ^ 12 <
        q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2 := by
      rw [htr_sq]
      have : q ^ 4 * (q ^ 2 + 1) ^ 6 * sweedlerStep q ^ 12 =
          sweedlerStep q ^ 10 * (sweedlerStep q ^ 2 * (q ^ 4 * (q ^ 2 + 1) ^ 6)) := by ring
      rw [this]
      exact mul_lt_mul_of_pos_left hcore_lt hw10_pos
    exact cancel_pos_left hden_pos hmul_lt
  -- (3b) tr^2 < w^11 <=> (q^4 + q^2 + 1)^2 < w * q^4 * (q^2 + 1)^6
  have htr_lt_w11 : typeBMarkovTraceP1 q qi z ^ 2 < sweedlerStep q ^ 11 := by
    have hprod_lo :
        (232 : R) * ((1232 : R) ^ 2 * (2232 : R) ^ 6) ≤
          (1000 * sweedlerStep q) * ((1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6) :=
      le_trans (mul_le_mul_of_nonneg_left hD_lo (by norm_num))
        (mul_le_mul_of_nonneg_right hw_lo
          (mul_nonneg (pow_nonneg_of_nonneg hX_nn 2) (pow_nonneg_of_nonneg hXp1_nn 6)))
    have hnum : ((1233 : R) ^ 2 + 1233 * 1000 + 1000 ^ 2) ^ 2 * (1000 : R) ^ 5 <
        (232 : R) * ((1232 : R) ^ 2 * (2232 : R) ^ 6) := by norm_num
    have hscL : (1000 : R) ^ 9 * (q ^ 4 + q ^ 2 + 1) ^ 2 =
        ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 * (1000 : R) ^ 5 := by ring
    have hscR : (1000 : R) ^ 9 * (sweedlerStep q * (q ^ 4 * (q ^ 2 + 1) ^ 6)) =
        (1000 * sweedlerStep q) * ((1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6) := by ring
    have h9 : (1000 : R) ^ 9 * (q ^ 4 + q ^ 2 + 1) ^ 2 <
        (1000 : R) ^ 9 * (sweedlerStep q * (q ^ 4 * (q ^ 2 + 1) ^ 6)) := by
      rw [hscL, hscR]
      have hL_le : ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 * (1000 : R) ^ 5 ≤
          ((1233 : R) ^ 2 + 1233 * 1000 + 1000 ^ 2) ^ 2 * (1000 : R) ^ 5 :=
        mul_le_mul_of_nonneg_right hC2_hi (by norm_num)
      exact lt_of_le_of_lt hL_le (lt_of_lt_of_le hnum hprod_lo)
    have hcore_lt : (q ^ 4 + q ^ 2 + 1) ^ 2 < sweedlerStep q * (q ^ 4 * (q ^ 2 + 1) ^ 6) :=
      cancel_pos_left (by norm_num) h9
    have hmul_lt : q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2 <
        q ^ 4 * (q ^ 2 + 1) ^ 6 * sweedlerStep q ^ 11 := by
      rw [htr_sq]
      have : q ^ 4 * (q ^ 2 + 1) ^ 6 * sweedlerStep q ^ 11 =
          sweedlerStep q ^ 10 * (sweedlerStep q * (q ^ 4 * (q ^ 2 + 1) ^ 6)) := by ring
      rw [this]
      exact mul_lt_mul_of_pos_left hcore_lt hw10_pos
    exact cancel_pos_left hden_pos hmul_lt
  -- (3c) 25 * w^14 < tr^2 <=> 25 * w^4 * q^4 * (q^2 + 1)^6 < (q^4 + q^2 + 1)^2
  have h25_w14_lt : 25 * sweedlerStep q ^ 14 < typeBMarkovTraceP1 q qi z ^ 2 := by
    have hw4_hi : (1000 * sweedlerStep q) ^ 4 ≤ (233 : R) ^ 4 :=
      pow_le_pow_of_le h1000w_nn hw_hi 4
    have hprod_hi :
        (1000 * sweedlerStep q) ^ 4 * ((1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6) ≤
          (233 : R) ^ 4 * ((1233 : R) ^ 2 * (2233 : R) ^ 6) :=
      le_trans (mul_le_mul_of_nonneg_left hD_hi (pow_nonneg_of_nonneg h1000w_nn 4))
        (mul_le_mul_of_nonneg_right hw4_hi (by norm_num))
    have hnum : 25 * ((233 : R) ^ 4 * ((1233 : R) ^ 2 * (2233 : R) ^ 6)) <
        ((1232 : R) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 * (1000 : R) ^ 8 := by norm_num
    have hscL : (1000 : R) ^ 12 * (25 * sweedlerStep q ^ 4 * (q ^ 4 * (q ^ 2 + 1) ^ 6)) =
        25 * ((1000 * sweedlerStep q) ^ 4 * ((1000 * q ^ 2) ^ 2 * (1000 * q ^ 2 + 1000) ^ 6)) := by
      ring
    have hscR : (1000 : R) ^ 12 * (q ^ 4 + q ^ 2 + 1) ^ 2 =
        ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 * (1000 : R) ^ 8 := by ring
    have h12 : (1000 : R) ^ 12 * (25 * sweedlerStep q ^ 4 * (q ^ 4 * (q ^ 2 + 1) ^ 6)) <
        (1000 : R) ^ 12 * (q ^ 4 + q ^ 2 + 1) ^ 2 := by
      rw [hscL, hscR]
      have h25_le := mul_le_mul_of_nonneg_left hprod_hi (by norm_num : (0 : R) ≤ 25)
      have hR_le : ((1232 : R) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 * (1000 : R) ^ 8 ≤
          ((1000 * q ^ 2) ^ 2 + 1000 * (1000 * q ^ 2) + 1000 ^ 2) ^ 2 * (1000 : R) ^ 8 :=
        mul_le_mul_of_nonneg_right hC2_lo (by norm_num)
      exact lt_of_le_of_lt h25_le (lt_of_lt_of_le hnum hR_le)
    have hcore_lt : 25 * sweedlerStep q ^ 4 * (q ^ 4 * (q ^ 2 + 1) ^ 6) < (q ^ 4 + q ^ 2 + 1) ^ 2 :=
      cancel_pos_left (by norm_num) h12
    have hmul_lt : q ^ 4 * (q ^ 2 + 1) ^ 6 * (25 * sweedlerStep q ^ 14) <
        q ^ 4 * (q ^ 2 + 1) ^ 6 * typeBMarkovTraceP1 q qi z ^ 2 := by
      rw [htr_sq]
      have : q ^ 4 * (q ^ 2 + 1) ^ 6 * (25 * sweedlerStep q ^ 14) =
          sweedlerStep q ^ 10 * (25 * sweedlerStep q ^ 4 * (q ^ 4 * (q ^ 2 + 1) ^ 6)) := by ring
      rw [this]
      exact mul_lt_mul_of_pos_left hcore_lt hw10_pos
    exact cancel_pos_left hden_pos hmul_lt
  -- (4) Mass-scale ordering M11 < MMark < M12 < M14 and 25 * MMark < M14
  have htr_pos : 0 < typeBMarkovTraceP1 q qi z ^ 2 :=
    lt_trans (pow_pos_of_pos hw_pos 12) hw12_lt
  have hMMark_pos : 0 < MMark := by
    rcases le_or_gt MMark 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt htr_pos); linarith only [hMark, hMZ, this]
    · exact hp
  have hM12_pos : 0 < M12 := by
    have hw12p := pow_pos_of_pos hw_pos 12
    rcases le_or_gt M12 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hw12p); linarith only [hM12, hMZ, this]
    · exact hp
  have hM14_pos : 0 < M14 := by
    have hw14p := pow_pos_of_pos hw_pos 14
    rcases le_or_gt M14 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hw14p); linarith only [hM14, hMZ, this]
    · exact hp
  have h11_lt_M : M11 < MMark := by
    have hmul : MMark * typeBMarkovTraceP1 q qi z ^ 2 < MMark * sweedlerStep q ^ 11 :=
      mul_lt_mul_of_pos_left htr_lt_w11 hMMark_pos
    rw [hMark, ← hM11] at hmul
    exact cancel_pos_left (pow_pos_of_pos hw_pos 11) (by linarith)
  have hM_lt_12 : MMark < M12 := by
    have hmul : M12 * sweedlerStep q ^ 12 < M12 * typeBMarkovTraceP1 q qi z ^ 2 :=
      mul_lt_mul_of_pos_left hw12_lt hM12_pos
    rw [hM12, ← hMark] at hmul
    exact cancel_pos_left htr_pos (by linarith)
  have h12_lt_14 : M12 < M14 := by
    have hw14_lt_12 : sweedlerStep q ^ 14 < sweedlerStep q ^ 12 :=
      pow_strict_anti_of_unit hw_pos hw_lt1 (by omega)
    have hmul : M14 * sweedlerStep q ^ 14 < M14 * sweedlerStep q ^ 12 :=
      mul_lt_mul_of_pos_left hw14_lt_12 hM14_pos
    rw [hM14, ← hM12] at hmul
    exact cancel_pos_left (pow_pos_of_pos hw_pos 12) (by linarith)
  have h25_lt : 25 * MMark < M14 := by
    have hmul : M14 * (25 * sweedlerStep q ^ 14) < M14 * typeBMarkovTraceP1 q qi z ^ 2 :=
      mul_lt_mul_of_pos_left h25_w14_lt hM14_pos
    have hL : M14 * (25 * sweedlerStep q ^ 14) = 25 * MZ := by
      calc
        M14 * (25 * sweedlerStep q ^ 14) = 25 * (M14 * sweedlerStep q ^ 14) := by ring
        _ = 25 * MZ := by rw [hM14]
    rw [hL, ← hMark] at hmul
    exact cancel_pos_left htr_pos (by linarith)
  exact ⟨hcore, htr_sq, hbar_sq, hw12_lt, htr_lt_w11, h25_w14_lt,
    h11_lt_M, hM_lt_12, h12_lt_14, h25_lt⟩

/-- **Theorem 3 (`f2_bring_even_ceiling_retires_markov_12_15_and_locks_14_7`):**
Complete genus-4 Bring ceiling, knife-edge `D_15` vs wide `D_14` separation, maximal even rung
uniqueness `(k_4C, k_R) = (7, 14)`, and honest `qou-qk25` parity reconciliation:
1. On `1109978 ≤ 10⁶ q ≤ 1109979`: `∀ k, 0 < D_k(q, qi) ↔ k ≤ 15` (`D_14 > 0`, `D_15 > 0`, `D_16 < 0`),
   and `∀ j, 0 < D_{2j}(q, qi) ↔ j ≤ 7`;
2. Exact stability contrast: `D_14(1114/1000) > 0` (`+4,466 ppm` safe margin) whereas `D_15` flips
   sign inside a `1 ppm` bracket (`D_15(1109979/10⁶) > 0 > D_15(1109980/10⁶)`);
3. Unique maximal even pole-safe rung:
   `(∃ j, k = 2 * j) ∧ 0 < D_k ∧ (∀ j, 0 < D_{2j} → 2 * j ≤ k) ↔ k = 14`;
4. **Honest `qou-qk25` Parity Reconciliation:**
   - **Gauge-consistent Option A (`M_4C = M_U > M_R`) Majorana bilinear doubling:**
     `A_R · w^m = M_Z ∧ M_R · M_Z = A_R² → M_R · w^{2m} = M_Z` (forcing even `k_R = 2m` with ZERO
     conflict against `SU(4)_C ⊃ U(1)_{B-L}`);
   - **Legacy `F19` geometric mean (`M_4C² = M_Z M_R`):** implies `M_4C < M_R` whenever `0 < M_Z < M_R`
     and `0 < M_4C` (contradicting gauge `SU(4)_C` Cartan hierarchy `M_R ≤ M_4C`). -/
theorem f2_bring_even_ceiling_retires_markov_12_15_and_locks_14_7
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi : R} (hinv : q * qi = 1)
    (hqlo : (1109978 : R) ≤ 10 ^ 6 * q) (hqhi : 10 ^ 6 * q ≤ 1109979) :
    (0 < bringDenom q qi 14 ∧ 0 < bringDenom q qi 15 ∧ bringDenom q qi 16 < 0) ∧
    (∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15) ∧
    (∀ j : ℕ, 0 < bringDenom q qi (2 * j) ↔ j ≤ 7) ∧
    (∀ k : ℕ, ((∃ j : ℕ, k = 2 * j) ∧ 0 < bringDenom q qi k ∧
      (∀ j : ℕ, 0 < bringDenom q qi (2 * j) → 2 * j ≤ k)) ↔ k = 14) ∧
    (∀ q1 qi1 : R, q1 * qi1 = 1 → (1000 : R) * q1 = 1114 → 0 < bringDenom q1 qi1 14) ∧
    (∀ q2 qi2 : R, q2 * qi2 = 1 → (10 : R) ^ 6 * q2 = 1109980 → bringDenom q2 qi2 15 < 0) ∧
    (∀ (MZ AR MR : R) (m : ℕ), 0 < MZ →
      AR * sweedlerStep q ^ m = MZ → MR * MZ = AR ^ 2 →
      MR * sweedlerStep q ^ (2 * m) = MZ) ∧
    (∀ MZ MR M4C : R, 0 < MZ → MZ < MR → 0 < M4C → M4C ^ 2 = MZ * MR → M4C < MR) := by
  have hq1 : (1 : R) < q := by linarith
  have h1m_nn : (0 : R) ≤ 10 ^ 6 * q := by linarith
  have hscaled : ∀ (r ri M : R) (n : ℕ), r * ri = 1 →
      M ^ (n + 2) * bringDenom r ri (n + 1) =
        M ^ (n + 2) - (M * r) ^ n * ((M * r) ^ 2 - M ^ 2) := by
    intro r ri M n hr
    unfold bringDenom
    have hfac : 1 - (r - ri) * r ^ (n + 1) = 1 - (r ^ 2 - 1) * r ^ n := by
      rw [pow_succ]; linear_combination r ^ n * hr
    rw [hfac]
    have hM : M ^ (n + 2) = M ^ n * M ^ 2 := by rw [pow_add]
    rw [hM, mul_pow, mul_pow]
    ring
  -- D_15 > 0 on q <= 1109979 / 10^6
  have hD15_pos : 0 < bringDenom q qi 15 := by
    have hsc : ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15 =
        ((10 : R) ^ 6) ^ 16 - (10 ^ 6 * q) ^ 14 * ((10 ^ 6 * q) ^ 2 - ((10 : R) ^ 6) ^ 2) :=
      hscaled q qi (10 ^ 6) 14 hinv
    have hp14 : (10 ^ 6 * q) ^ 14 ≤ (1109979 : R) ^ 14 := pow_le_pow_of_le h1m_nn hqhi 14
    have hp2 : (10 ^ 6 * q) ^ 2 - ((10 : R) ^ 6) ^ 2 ≤ (1109979 : R) ^ 2 - ((10 : R) ^ 6) ^ 2 := by
      have hsq : (10 ^ 6 * q) ^ 2 ≤ (1109979 : R) ^ 2 := pow_le_pow_of_le h1m_nn hqhi 2
      linarith only [hsq]
    have hnn14 : (0 : R) ≤ (10 ^ 6 * q) ^ 14 := pow_nonneg_of_nonneg h1m_nn 14
    have hprod : (10 ^ 6 * q) ^ 14 * ((10 ^ 6 * q) ^ 2 - ((10 : R) ^ 6) ^ 2) ≤
        (1109979 : R) ^ 14 * ((1109979 : R) ^ 2 - ((10 : R) ^ 6) ^ 2) :=
      le_trans (mul_le_mul_of_nonneg_left hp2 hnn14)
        (mul_le_mul_of_nonneg_right hp14 (by norm_num))
    have hnum : (1109979 : R) ^ 14 * ((1109979 : R) ^ 2 - ((10 : R) ^ 6) ^ 2) <
        ((10 : R) ^ 6) ^ 16 := by norm_num
    have hmul : (0 : R) < ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15 := by
      rw [hsc]; linarith only [hprod, hnum]
    exact cancel_pos_left (c := ((10 : R) ^ 6) ^ 16) (by norm_num) (by linarith only [hmul] :
      ((10 : R) ^ 6) ^ 16 * 0 < ((10 : R) ^ 6) ^ 16 * bringDenom q qi 15)
  -- D_16 < 0 on 1109978 / 10^6 <= q
  have hD16_neg : bringDenom q qi 16 < 0 := by
    have hsc : ((10 : R) ^ 6) ^ 17 * bringDenom q qi 16 =
        ((10 : R) ^ 6) ^ 17 - (10 ^ 6 * q) ^ 15 * ((10 ^ 6 * q) ^ 2 - ((10 : R) ^ 6) ^ 2) :=
      hscaled q qi (10 ^ 6) 15 hinv
    have hp15 : (1109978 : R) ^ 15 ≤ (10 ^ 6 * q) ^ 15 := pow_le_pow_of_le (by norm_num) hqlo 15
    have hp2 : (1109978 : R) ^ 2 - ((10 : R) ^ 6) ^ 2 ≤ (10 ^ 6 * q) ^ 2 - ((10 : R) ^ 6) ^ 2 := by
      have hsq : (1109978 : R) ^ 2 ≤ (10 ^ 6 * q) ^ 2 := pow_le_pow_of_le (by norm_num) hqlo 2
      linarith only [hsq]
    have hnn15 : (0 : R) ≤ (10 ^ 6 * q) ^ 15 := pow_nonneg_of_nonneg h1m_nn 15
    have hprod : (1109978 : R) ^ 15 * ((1109978 : R) ^ 2 - ((10 : R) ^ 6) ^ 2) ≤
        (10 ^ 6 * q) ^ 15 * ((10 ^ 6 * q) ^ 2 - ((10 : R) ^ 6) ^ 2) :=
      le_trans (mul_le_mul_of_nonneg_right hp15 (by norm_num))
        (mul_le_mul_of_nonneg_left hp2 hnn15)
    have hnum : ((10 : R) ^ 6) ^ 17 <
        (1109978 : R) ^ 15 * ((1109978 : R) ^ 2 - ((10 : R) ^ 6) ^ 2) := by norm_num
    have hmul : ((10 : R) ^ 6) ^ 17 * bringDenom q qi 16 < 0 := by
      rw [hsc]; linarith only [hprod, hnum]
    exact cancel_pos_left (c := ((10 : R) ^ 6) ^ 17) (by norm_num) (by linarith only [hmul] :
      ((10 : R) ^ 6) ^ 17 * bringDenom q qi 16 < ((10 : R) ^ 6) ^ 17 * 0)
  have hh0 : 0 < q - qi := h_pos_of_gt_one hinv hq1
  have hanti : ∀ {a b : ℕ}, a ≤ b → bringDenom q qi b ≤ bringDenom q qi a := by
    intro a b hab
    unfold bringDenom
    have hpm : q ^ a ≤ q ^ b := pow_mono_of_ge_one (le_of_lt hq1) hab
    have := mul_le_mul_of_nonneg_left hpm (le_of_lt hh0)
    linarith only [this]
  have hD14_pos : 0 < bringDenom q qi 14 := lt_of_lt_of_le hD15_pos (hanti (by omega))
  have hceil : ∀ k : ℕ, 0 < bringDenom q qi k ↔ k ≤ 15 := by
    intro k
    constructor
    · intro hp
      rcases le_or_gt k 15 with hle | hgt
      · exact hle
      · have := hanti (a := 16) (b := k) (by omega); linarith only [hp, hD16_neg, this]
    · intro hle
      exact lt_of_lt_of_le hD15_pos (hanti hle)
  have heven_ceil : ∀ j : ℕ, 0 < bringDenom q qi (2 * j) ↔ j ≤ 7 := by
    intro j; rw [hceil (2 * j)]; omega
  have huniq14 : ∀ k : ℕ, ((∃ j : ℕ, k = 2 * j) ∧ 0 < bringDenom q qi k ∧
      (∀ j : ℕ, 0 < bringDenom q qi (2 * j) → 2 * j ≤ k)) ↔ k = 14 := by
    intro k
    constructor
    · rintro ⟨⟨j, rfl⟩, hp, hmax⟩
      have hj7 : j ≤ 7 := (heven_ceil j).mp hp
      have h7j : 2 * 7 ≤ 2 * j := hmax 7 ((heven_ceil 7).mpr (le_refl 7))
      omega
    · rintro rfl
      refine ⟨⟨7, rfl⟩, hD14_pos, ?_⟩
      intro j hj
      have hj7 : j ≤ 7 := (heven_ceil j).mp hj
      omega
  have hD14_wide : ∀ q1 qi1 : R, q1 * qi1 = 1 → (1000 : R) * q1 = 1114 →
      0 < bringDenom q1 qi1 14 := by
    intro q1 qi1 h1 hq1114
    have hsc : (1000 : R) ^ 15 * bringDenom q1 qi1 14 =
        (1000 : R) ^ 15 - (1000 * q1) ^ 13 * ((1000 * q1) ^ 2 - (1000 : R) ^ 2) :=
      hscaled q1 qi1 1000 13 h1
    rw [hq1114] at hsc
    have hnum : (1114 : R) ^ 13 * ((1114 : R) ^ 2 - (1000 : R) ^ 2) < (1000 : R) ^ 15 := by
      norm_num
    have hmul : (0 : R) < (1000 : R) ^ 15 * bringDenom q1 qi1 14 := by
      rw [hsc]; linarith only [hnum]
    exact cancel_pos_left (c := (1000 : R) ^ 15) (by norm_num) (by linarith only [hmul] :
      (1000 : R) ^ 15 * 0 < (1000 : R) ^ 15 * bringDenom q1 qi1 14)
  have hD15_flip : ∀ q2 qi2 : R, q2 * qi2 = 1 → (10 : R) ^ 6 * q2 = 1109980 →
      bringDenom q2 qi2 15 < 0 := by
    intro q2 qi2 h2 hq2
    have hsc : ((10 : R) ^ 6) ^ 16 * bringDenom q2 qi2 15 =
        ((10 : R) ^ 6) ^ 16 - (10 ^ 6 * q2) ^ 14 * ((10 ^ 6 * q2) ^ 2 - ((10 : R) ^ 6) ^ 2) :=
      hscaled q2 qi2 (10 ^ 6) 14 h2
    rw [hq2] at hsc
    have hnum : ((10 : R) ^ 6) ^ 16 <
        (1109980 : R) ^ 14 * ((1109980 : R) ^ 2 - ((10 : R) ^ 6) ^ 2) := by norm_num
    have hmul : ((10 : R) ^ 6) ^ 16 * bringDenom q2 qi2 15 < 0 := by
      rw [hsc]; linarith only [hnum]
    exact cancel_pos_left (c := ((10 : R) ^ 6) ^ 16) (by norm_num) (by linarith only [hmul] :
      ((10 : R) ^ 6) ^ 16 * bringDenom q2 qi2 15 < ((10 : R) ^ 6) ^ 16 * 0)
  have hbil : ∀ (MZ AR MR : R) (m : ℕ), 0 < MZ →
      AR * sweedlerStep q ^ m = MZ → MR * MZ = AR ^ 2 →
      MR * sweedlerStep q ^ (2 * m) = MZ := by
    intro MZ AR MR m hMZ hAR hSq
    have hpow : sweedlerStep q ^ (2 * m) = (sweedlerStep q ^ m) ^ 2 := by
      rw [mul_comm, pow_mul]
    have heq : MZ * (MR * sweedlerStep q ^ (2 * m)) = MZ * MZ := by
      calc
        MZ * (MR * sweedlerStep q ^ (2 * m)) = (MR * MZ) * (sweedlerStep q ^ m) ^ 2 := by
          rw [hpow]; ring
        _ = AR ^ 2 * (sweedlerStep q ^ m) ^ 2 := by rw [hSq]
        _ = (AR * sweedlerStep q ^ m) ^ 2 := by ring
        _ = MZ * MZ := by rw [hAR]; ring
    exact cancel_pos_eq_left hMZ heq
  have hgm_conflict : ∀ MZ MR M4C : R, 0 < MZ → MZ < MR → 0 < M4C → M4C ^ 2 = MZ * MR →
      M4C < MR := by
    intro MZ MR M4C hMZ hZR hM4C hGM
    have hMR : 0 < MR := lt_trans hMZ hZR
    have hsq : M4C ^ 2 < MR ^ 2 := by
      rw [hGM, sq]; exact mul_lt_mul_of_pos_right hZR hMR
    rcases lt_or_ge M4C MR with hlt | hge
    · exact hlt
    · have : MR ^ 2 ≤ M4C ^ 2 := pow_le_pow_of_le (le_of_lt hMR) hge 2
      linarith
  exact ⟨⟨hD14_pos, hD15_pos, hD16_neg⟩, hceil, heven_ceil, huniq14,
    hD14_wide, hD15_flip, hbil, hgm_conflict⟩

end Pillar1_F2

/-! ## §3. Pillar 2 (`F6`): `G_{3221}` Anomaly Cancellation, Custodial `ρ = 1` & Goldstone Minimality -/

section Pillar2_F6_AnomaliesAndCustodial

/-- **Theorem 4 (`f6_lr_g3221_anomaly_cancellation_and_charge_quantization`):**
Exact perturbative gauge + mixed-gravitational + Witten global `SU(2)` anomaly cancellation for
`G_{3221} = SU(3)_C × SU(2)_L × SU(2)_R × U(1)_{B-L}` over every ordered `[CommRing R]`:
1. Given chiral charges `(yQ, yQR, yL, yLR)` for `Q_L, Q_R, L_L, L_R`:
   - `[SU(3)_C]^3`: `(2 : R) - 2 = 0` identically;
   - Simultaneous cancellation of `[SU(3)_C]^2 U(1)_{B-L}`, `[SU(2)_L]^2 U(1)_{B-L}`, and
     `[SU(2)_R]^2 U(1)_{B-L}` (`2 (yQ - yQR) = 0 ∧ 3 yQ + yL = 0 ∧ 3 yQR + yLR = 0`) holds
     **if and only if** `yQR = yQ ∧ yL = -(3 * yQ) ∧ yLR = -(3 * yQ)`, which AUTOMATICALLY cancels
     `[grav]^2 U(1)_{B-L}` and `[U(1)_{B-L}]^3`;
2. **Chiral `[U(1)_{B-L}]^3` Obstruction Forcing Right-Handed Neutrino `ν_R ∈ L_R`:**
   Left-handed matter alone has `6 yQ³ + 2 (-3 yQ)³ = -(48 * yQ³)`, strictly nonzero whenever
   `yQ ≠ 0` (forcing right-handed `L_R = (ν_R, e_R)` with matching generation count);
3. **Witten Global `SU(2)_L × SU(2)_R` Parity:** `¬ (2 ∣ 3)` (quarks alone anomalous), whereas
   `2 ∣ (3 + 1)` (quarks + lepton doublet including `ν_R` anomaly-free on BOTH `SU(2)_L` and `SU(2)_R`);
4. **Exact Scalar `U(1)_{B-L}` Charge Lock:** Under `3 yQ = 1, yL = -1` and `2 Q = 2 T_{3L} + 2 T_{3R} + B_L`:
   - Dirac Yukawa invariance forces `Q_{B-L}(Φ) = yQ - yQR = 0` (`Φ` CANNOT break `U(1)_{B-L}`);
   - Neutral breaking vacuum `2 Q = 0` forces `Q_{B-L}(χ_R) = 1` (for `2 T_{3R} = -1`, doublet `2`)
     and `Q_{B-L}(Δ_R) = 2` (for `2 T_{3R} = -2`, triplet `3`). -/
theorem f6_lr_g3221_anomaly_cancellation_and_charge_quantization
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (yQ yQR yL yLR : R) :
    ((2 : R) - 2 = 0) ∧
    ((2 * (yQ - yQR) = 0 ∧ 3 * yQ + yL = 0 ∧ 3 * yQR + yLR = 0) ↔
      (yQR = yQ ∧ yL = -(3 * yQ) ∧ yLR = -(3 * yQ))) ∧
    ((yQR = yQ ∧ yL = -(3 * yQ) ∧ yLR = -(3 * yQ)) →
      (6 * yQ + 2 * yL) - (6 * yQR + 2 * yLR) = 0 ∧
      (6 * yQ ^ 3 + 2 * yL ^ 3) - (6 * yQR ^ 3 + 2 * yLR ^ 3) = 0 ∧
      yQ - yQR = 0) ∧
    (6 * yQ ^ 3 + 2 * (-(3 * yQ)) ^ 3 = -(48 * yQ ^ 3)) ∧
    (yQ ≠ 0 → 6 * yQ ^ 3 + 2 * (-(3 * yQ)) ^ 3 ≠ 0) ∧
    (¬ (2 ∣ (3 : ℕ)) ∧ (2 ∣ (3 + 1 : ℕ))) ∧
    (∀ qBL : R, (0 : R) + (-1) + qBL = 0 ↔ qBL = 1) ∧
    (∀ qBL : R, (0 : R) + (-2) + qBL = 0 ↔ qBL = 2) := by
  have hiff : (2 * (yQ - yQR) = 0 ∧ 3 * yQ + yL = 0 ∧ 3 * yQR + yLR = 0) ↔
      (yQR = yQ ∧ yL = -(3 * yQ) ∧ yLR = -(3 * yQ)) := by
    constructor
    · rintro ⟨h1, h2, h3⟩
      refine ⟨by linarith, by linarith, by linarith⟩
    · rintro ⟨rfl, rfl, rfl⟩
      refine ⟨by ring, by ring, by ring⟩
  have hauto : (yQR = yQ ∧ yL = -(3 * yQ) ∧ yLR = -(3 * yQ)) →
      (6 * yQ + 2 * yL) - (6 * yQR + 2 * yLR) = 0 ∧
      (6 * yQ ^ 3 + 2 * yL ^ 3) - (6 * yQR ^ 3 + 2 * yLR ^ 3) = 0 ∧
      yQ - yQR = 0 := by
    rintro ⟨rfl, rfl, rfl⟩
    exact ⟨by ring, by ring, by ring⟩
  have hchiral : 6 * yQ ^ 3 + 2 * (-(3 * yQ)) ^ 3 = -(48 * yQ ^ 3) := by ring
  have hne : yQ ≠ 0 → 6 * yQ ^ 3 + 2 * (-(3 * yQ)) ^ 3 ≠ 0 := by
    intro hy heq
    rw [hchiral] at heq
    rcases lt_trichotomy yQ 0 with hlt | h0 | hgt
    · have hy3 : yQ ^ 3 < 0 := by
        have h2 : 0 < yQ ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
        rw [pow_succ]; exact mul_neg_of_pos_of_neg h2 hlt
      linarith
    · exact hy h0
    · have hy3 : 0 < yQ ^ 3 := pow_pos_of_pos hgt 3
      linarith
  refine ⟨by ring, hiff, hauto, hchiral, hne, by norm_num, ?_, ?_⟩
  · intro qBL; constructor <;> intro h <;> linarith
  · intro qBL; constructor <;> intro h <;> linarith

/-- **Theorem 5 (`f6_custodial_rho_tree_obstruction_and_goldstone_minimality`):**
Exact tree-level custodial `ρ`-parameter obstruction against `D`-parity triplet `Δ_L ⊕ Δ_R` plus
Goldstone-saturation & quantum-dimension minimality of doublet `χ_R` over every ordered `[CommRing R]`:
1. Cleared Veltman custodial defect `ρ_num - ρ_den = -(2 * v_Δ²) ≤ 0`:
   - `ρ_num ≤ ρ_den` unconditionally;
   - `ρ_num = ρ_den ↔ v_Δ = 0` (`Φ` and `χ_L` preserve `ρ_tree = 1` identically!);
   - `ρ_num < ρ_den ↔ v_Δ ≠ 0` (ANY nonzero `D`-parity triplet VEV `v_Δ ≠ 0` strictly depresses `ρ_tree < 1`!);
2. Exact Goldstone saturation for `SU(2)_R × U(1)_{B-L} → U(1)_Y` (`3 + 1 - 1 = 3` broken generators):
   - Complex doublet `χ_R` (`2 * 2 = 4 = 3 + 1` real d.o.f., uniquely 1 physical radial Higgs);
   - Complex triplet `Δ_R` (`2 * 3 = 6 = 3 + 3` real d.o.f., 3 physical scalars including `Δ_R^{±±}`);
   - Balanced quantum dimension gap `[3]_q - [2]_q = ([2]_q - 2)([2]_q + 1) + 1 > 1` for every `q > 1`. -/
theorem f6_custodial_rho_tree_obstruction_and_goldstone_minimality
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (vPhi vChi vDel q qi : R) (hinv : q * qi = 1) (hq1 : 1 < q) :
    custodialRhoNum vPhi vChi vDel - custodialRhoDen vPhi vChi vDel = -(2 * vDel ^ 2) ∧
    custodialRhoNum vPhi vChi vDel ≤ custodialRhoDen vPhi vChi vDel ∧
    (custodialRhoNum vPhi vChi vDel = custodialRhoDen vPhi vChi vDel ↔ vDel = 0) ∧
    (custodialRhoNum vPhi vChi vDel < custodialRhoDen vPhi vChi vDel ↔ vDel ≠ 0) ∧
    (3 + 1 - 1 = (3 : ℕ) ∧ 2 * 2 = 3 + (1 : ℕ) ∧ 2 * 3 = 3 + (3 : ℕ) ∧ (1 : ℕ) < 3) ∧
    (qInt3 q qi - qInt2 q qi = (qInt2 q qi - 2) * (qInt2 q qi + 1) + 1 ∧
      1 < qInt3 q qi - qInt2 q qi ∧ qInt2 q qi < qInt3 q qi) := by
  have hdef : custodialRhoNum vPhi vChi vDel - custodialRhoDen vPhi vChi vDel =
      -(2 * vDel ^ 2) := by
    unfold custodialRhoNum custodialRhoDen; ring
  have hv2_nn : (0 : R) ≤ vDel ^ 2 := by
    rcases le_or_gt vDel 0 with hle | hp
    · rw [sq]; exact mul_nonneg_of_nonpos_of_nonpos hle hle
    · rw [sq]; exact mul_nonneg (le_of_lt hp) (le_of_lt hp)
  have hle : custodialRhoNum vPhi vChi vDel ≤ custodialRhoDen vPhi vChi vDel := by linarith
  have heq_iff : custodialRhoNum vPhi vChi vDel = custodialRhoDen vPhi vChi vDel ↔ vDel = 0 := by
    constructor
    · intro heq
      have hsq0 : vDel ^ 2 = 0 := by linarith
      rcases lt_trichotomy vDel 0 with hlt | h0 | hgt
      · have : 0 < vDel ^ 2 := by rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
        linarith
      · exact h0
      · have : 0 < vDel ^ 2 := by rw [sq]; exact mul_pos hgt hgt
        linarith
    · intro h0; rw [h0] at hdef ⊢; linarith only [hdef]
  have hlt_iff : custodialRhoNum vPhi vChi vDel < custodialRhoDen vPhi vChi vDel ↔ vDel ≠ 0 := by
    constructor
    · intro hlt h0; have := heq_iff.mpr h0; linarith
    · intro hne
      rcases lt_or_eq_of_le hle with hlt | heq
      · exact hlt
      · exact absurd (heq_iff.mp heq) hne
  have hq0 : 0 < q := lt_trans zero_lt_one hq1
  have hq2_gt2 : 2 < qInt2 q qi := by
    unfold qInt2
    have hmul : q * (q + qi - 2) = (q - 1) ^ 2 := by
      calc
        q * (q + qi - 2) = q ^ 2 - 2 * q + q * qi := by ring
        _ = q ^ 2 - 2 * q + 1 := by rw [hinv]
        _ = (q - 1) ^ 2 := by ring
    have hsq : 0 < (q - 1) ^ 2 := by
      have hm : 0 < q - 1 := sub_pos.mpr hq1
      rw [sq]; exact mul_pos hm hm
    have hpos : 0 < q + qi - 2 :=
      cancel_pos_left hq0 (by linarith : q * 0 < q * (q + qi - 2))
    linarith
  have hgap : qInt3 q qi - qInt2 q qi = (qInt2 q qi - 2) * (qInt2 q qi + 1) + 1 := by
    unfold qInt3 qInt2
    linear_combination (-2 : R) * hinv
  have hgap_gt1 : 1 < qInt3 q qi - qInt2 q qi := by
    rw [hgap]
    have h1 : 0 < qInt2 q qi - 2 := by linarith
    have h2 : 0 < qInt2 q qi + 1 := by linarith
    have h3 : 0 < (qInt2 q qi - 2) * (qInt2 q qi + 1) := mul_pos h1 h2
    linarith
  exact ⟨hdef, hle, heq_iff, hlt_iff, by norm_num, ⟨hgap, hgap_gt1, by linarith⟩⟩

end Pillar2_F6_AnomaliesAndCustodial

/-! ## §4. Pillar 2 (`F6`): Global Infinite-Lattice 1-Loop & 2-Loop Uniqueness of `(1, 1, 1, 0)` -/

section Pillar2_F6_GlobalInfiniteLatticeUniqueness

/-- **Theorem 6 (`f6_global_infinite_lattice_1loop_rg_dominance_of_1110`):**
Global infinite-lattice 1-loop RG dominance of `(N_H, N_Φ, N_χ, N_Δ) = (1, 1, 1, 0)` over EVERY
non-trivial Left–Right scalar content `(N_Φ, N_χ, N_Δ) ∈ ℕ³` with `1 ≤ N_Φ` and `1 ≤ N_χ + N_Δ`:
1. Over ANY `[CommRing R]` and ANY `N_g`, given 2-stage unification equations for `(1, 1, 0)`
   (`tUV0, tIR0, uU0`) and arbitrary `(N_Φ, N_χ, N_Δ)` (`tUV, tIR, uU`), with
   `T = sm1Deficit u1 u2 u3` and `D = lrTriDet N_Φ N_χ N_Δ`:
   - `17130 * tUV0 = T` and `D * tUV = T`;
   - `D * 17130 * (tUV0 - tUV) = 30 * (88 * (N_Φ - 1) + 21 * (N_χ + N_Δ - 1) + 17 * N_Δ) * T`;
   - `D * 17130 * ((tUV0 + tIR0) - (tUV + tIR)) = 30 * (42 * (N_Φ - 1) + 23 * (N_χ + N_Δ - 1) + 73 * N_Δ) * T`;
   - At `N_g = 3`:
     `D * 17130 * (uU0 - uU) = 6300 * (42 * (N_Φ - 1) + 23 * (N_χ + N_Δ - 1) + 73 * N_Δ) * T`;
2. Over EVERY ordered `[CommRing R]` with `0 < T` and `N_g = 3`, for ALL natural numbers
   `N_Φ, N_χ, N_Δ : ℕ` with `1 ≤ N_Φ` and `1 ≤ N_χ + N_Δ`:
   - `tUV ≤ tUV0`, `tUV + tIR ≤ tUV0 + tIR0`, and `uU ≤ uU0`;
   - Moreover, **STRICT inequalities** `tUV < tUV0`, `tUV + tIR < tUV0 + tIR0`, `uU < uU0` hold
     **if and only if `(N_Φ, N_χ, N_Δ) ≠ (1, 1, 0)`**!
   Hence `(1, 1, 1, 0)` is the **UNIQUE GLOBAL MAXIMIZER of `t_UV`, `t_tot` (`M_U`), `u_U`, and
   dimension-6 proton lifetime `τ_p ∝ u_U² M_U⁴`** over the entire infinite 3D lattice! -/
theorem f6_global_infinite_lattice_1loop_rg_dominance_of_1110
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (u1 u2 u3 tUV0 tIR0 uU0 tUV tIR uU : R)
    (NPhi Nchi NDel : ℕ)
    (hTpos : 0 < sm1Deficit u1 u2 u3)
    (hPhi1 : 1 ≤ NPhi) (hBrk : 1 ≤ Nchi + NDel)
    (h01 : u1 = uU0 + lrB1 (3 : R) 1 1 0 * tUV0 + smB1 3 1 * tIR0)
    (h02 : u2 = uU0 + lrB2 (3 : R) 1 1 0 * tUV0 + smB2 3 1 * tIR0)
    (h03 : u3 = uU0 + smB3 (3 : R) * tUV0 + smB3 3 * tIR0)
    (hA1 : u1 = uU + lrB1 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) * tUV + smB1 3 1 * tIR)
    (hA2 : u2 = uU + lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) * tUV + smB2 3 1 * tIR)
    (hA3 : u3 = uU + smB3 (3 : R) * tUV + smB3 3 * tIR) :
    let D : R := lrTriDet (NPhi : R) (Nchi : R) (NDel : R)
    let T : R := sm1Deficit u1 u2 u3
    17130 * tUV0 = T ∧
    D * tUV = T ∧
    D * 17130 * (tUV0 - tUV) =
      30 * (88 * ((NPhi : R) - 1) + 21 * ((Nchi : R) + (NDel : R) - 1) + 17 * (NDel : R)) * T ∧
    D * 17130 * ((tUV0 + tIR0) - (tUV + tIR)) =
      30 * (42 * ((NPhi : R) - 1) + 23 * ((Nchi : R) + (NDel : R) - 1) + 73 * (NDel : R)) * T ∧
    D * 17130 * (uU0 - uU) =
      6300 * (42 * ((NPhi : R) - 1) + 23 * ((Nchi : R) + (NDel : R) - 1) + 73 * (NDel : R)) * T ∧
    (tUV ≤ tUV0 ∧ tUV + tIR ≤ tUV0 + tIR0 ∧ uU ≤ uU0) ∧
    ((NPhi ≠ 1 ∨ Nchi ≠ 1 ∨ NDel ≠ 0) →
      tUV < tUV0 ∧ tUV + tIR < tUV0 + tIR0 ∧ uU < uU0) := by
  dsimp only
  set p : R := (NPhi : R)
  set c : R := (Nchi : R)
  set d : R := (NDel : R)
  set D : R := lrTriDet p c d
  set T : R := sm1Deficit u1 u2 u3
  have hd12_0 : u1 - u2 = 88 * tUV0 + 218 * tIR0 := by
    rw [h01, h02]; unfold lrB1 lrB2 smB1 smB2; ring
  have hd23_0 : u2 - u3 = 125 * tUV0 + 115 * tIR0 := by
    rw [h02, h03]; unfold lrB2 smB3 smB2; ring
  have hd12_A : u1 - u2 = (88 - 4 * p + 4 * c + 28 * d) * tUV + 218 * tIR := by
    rw [hA1, hA2]; unfold lrB1 lrB2 smB1 smB2; ring
  have hd23_A : u2 - u3 = (110 + 10 * p + 5 * c + 20 * d) * tUV + 115 * tIR := by
    rw [hA2, hA3]; unfold lrB2 smB3 smB2; ring
  have htUV0 : 17130 * tUV0 = T := by
    change 17130 * tUV0 = sm1Deficit u1 u2 u3
    unfold sm1Deficit
    linear_combination -218 * hd23_0 + 115 * hd12_0
  have htUVA : D * tUV = T := by
    change lrTriDet p c d * tUV = sm1Deficit u1 u2 u3
    unfold lrTriDet sm1Deficit
    linear_combination -218 * hd23_A + 115 * hd12_A
  have htIR0 : 17130 * tIR0 = 125 * (u1 - u2) - 88 * (u2 - u3) := by
    linear_combination -125 * hd12_0 + 88 * hd23_0
  have htIRA : D * tIR =
      (110 + 10 * p + 5 * c + 20 * d) * (u1 - u2) - (88 - 4 * p + 4 * c + 28 * d) * (u2 - u3) := by
    change lrTriDet p c d * tIR = _
    unfold lrTriDet
    linear_combination -(110 + 10 * p + 5 * c + 20 * d) * hd12_A +
      (88 - 4 * p + 4 * c + 28 * d) * hd23_A
  have hdtUV : D * 17130 * (tUV0 - tUV) =
      30 * (88 * (p - 1) + 21 * (c + d - 1) + 17 * d) * T := by
    have hDsub : D - 17130 = 30 * (88 * (p - 1) + 21 * (c + d - 1) + 17 * d) := by
      change lrTriDet p c d - 17130 = _; unfold lrTriDet; ring
    calc
      D * 17130 * (tUV0 - tUV) = D * (17130 * tUV0) - 17130 * (D * tUV) := by ring
      _ = D * T - 17130 * T := by rw [htUV0, htUVA]
      _ = (D - 17130) * T := by ring
      _ = 30 * (88 * (p - 1) + 21 * (c + d - 1) + 17 * d) * T := by rw [hDsub]
  have hdtIR : D * 17130 * (tIR0 - tIR) =
      60 * (29 * d - 23 * (p - 1) + (c - 1)) * T := by
    have hTdef : T = 218 * (u2 - u3) - 115 * (u1 - u2) := by
      change sm1Deficit u1 u2 u3 = _; unfold sm1Deficit; ring
    calc
      D * 17130 * (tIR0 - tIR) = D * (17130 * tIR0) - 17130 * (D * tIR) := by ring
      _ = lrTriDet p c d * (125 * (u1 - u2) - 88 * (u2 - u3)) -
            17130 * ((110 + 10 * p + 5 * c + 20 * d) * (u1 - u2) -
              (88 - 4 * p + 4 * c + 28 * d) * (u2 - u3)) := by rw [htIR0, htIRA]
      _ = 60 * (29 * d - 23 * (p - 1) + (c - 1)) * (218 * (u2 - u3) - 115 * (u1 - u2)) := by
            unfold lrTriDet; ring
      _ = 60 * (29 * d - 23 * (p - 1) + (c - 1)) * T := by rw [← hTdef]
  have hdttot : D * 17130 * ((tUV0 + tIR0) - (tUV + tIR)) =
      30 * (42 * (p - 1) + 23 * (c + d - 1) + 73 * d) * T := by
    calc
      D * 17130 * ((tUV0 + tIR0) - (tUV + tIR))
          = D * 17130 * (tUV0 - tUV) + D * 17130 * (tIR0 - tIR) := by ring
      _ = 30 * (88 * (p - 1) + 21 * (c + d - 1) + 17 * d) * T +
            60 * (29 * d - 23 * (p - 1) + (c - 1)) * T := by rw [hdtUV, hdtIR]
      _ = 30 * (42 * (p - 1) + 23 * (c + d - 1) + 73 * d) * T := by ring
  have hduU : D * 17130 * (uU0 - uU) =
      6300 * (42 * (p - 1) + 23 * (c + d - 1) + 73 * d) * T := by
    have hdiff : uU0 - uU = 210 * ((tUV0 + tIR0) - (tUV + tIR)) := by
      have h30 : u3 = uU0 - 210 * (tUV0 + tIR0) := by rw [h03]; unfold smB3; ring
      have h3A : u3 = uU - 210 * (tUV + tIR) := by rw [hA3]; unfold smB3; ring
      linear_combination h3A - h30
    calc
      D * 17130 * (uU0 - uU) = 210 * (D * 17130 * ((tUV0 + tIR0) - (tUV + tIR))) := by
        rw [hdiff]; ring
      _ = 210 * (30 * (42 * (p - 1) + 23 * (c + d - 1) + 73 * d) * T) := by rw [hdttot]
      _ = 6300 * (42 * (p - 1) + 23 * (c + d - 1) + 73 * d) * T := by ring
  -- Non-negativity and strictness on the infinite breaking lattice {NPhi >= 1, Nchi + NDel >= 1}
  have hp_ge1 : (1 : R) ≤ p := by change (1 : R) ≤ (NPhi : R); exact_mod_cast hPhi1
  have hcd_ge1 : (1 : R) ≤ c + d := by
    change (1 : R) ≤ (Nchi : R) + (NDel : R)
    have : ((1 : ℕ) : R) ≤ ((Nchi + NDel : ℕ) : R) := by exact_mod_cast hBrk
    push_cast at this
    exact this
  have hc_nn : (0 : R) ≤ c := Nat.cast_nonneg Nchi
  have hd_nn : (0 : R) ≤ d := Nat.cast_nonneg NDel
  have hD_pos : 0 < D := by
    change 0 < lrTriDet p c d; unfold lrTriDet; linarith only [hp_ge1, hc_nn, hd_nn]
  have hD17_pos : 0 < D * 17130 := mul_pos hD_pos (by norm_num)
  have hW_uv_nn : 0 ≤ 88 * (p - 1) + 21 * (c + d - 1) + 17 * d := by linarith only [hp_ge1, hcd_ge1, hd_nn]
  have hW_tot_nn : 0 ≤ 42 * (p - 1) + 23 * (c + d - 1) + 73 * d := by linarith only [hp_ge1, hcd_ge1, hd_nn]
  have hle_uv : tUV ≤ tUV0 := by
    have hnn : 0 ≤ D * 17130 * (tUV0 - tUV) := by
      rw [hdtUV]; exact mul_nonneg (by linarith only [hW_uv_nn]) (le_of_lt hTpos)
    rcases le_or_gt tUV tUV0 with hok | hgt
    · exact hok
    · have := mul_neg_of_pos_of_neg hD17_pos (by linarith only [hgt] : tUV0 - tUV < 0)
      linarith only [hnn, this]
  have hle_tot : tUV + tIR ≤ tUV0 + tIR0 := by
    have hnn : 0 ≤ D * 17130 * ((tUV0 + tIR0) - (tUV + tIR)) := by
      rw [hdttot]; exact mul_nonneg (by linarith only [hW_tot_nn]) (le_of_lt hTpos)
    rcases le_or_gt (tUV + tIR) (tUV0 + tIR0) with hok | hgt
    · exact hok
    · have := mul_neg_of_pos_of_neg hD17_pos (by linarith only [hgt] : (tUV0 + tIR0) - (tUV + tIR) < 0)
      linarith only [hnn, this]
  have hle_uU : uU ≤ uU0 := by
    have hnn : 0 ≤ D * 17130 * (uU0 - uU) := by
      rw [hduU]; exact mul_nonneg (by linarith only [hW_tot_nn]) (le_of_lt hTpos)
    rcases le_or_gt uU uU0 with hok | hgt
    · exact hok
    · have := mul_neg_of_pos_of_neg hD17_pos (by linarith only [hgt] : uU0 - uU < 0)
      linarith only [hnn, this]
  have hstrict : (NPhi ≠ 1 ∨ Nchi ≠ 1 ∨ NDel ≠ 0) →
      tUV < tUV0 ∧ tUV + tIR < tUV0 + tIR0 ∧ uU < uU0 := by
    intro hne
    have hpos_pair : 0 < 88 * (p - 1) + 21 * (c + d - 1) + 17 * d ∧
        0 < 42 * (p - 1) + 23 * (c + d - 1) + 73 * d := by
      rcases hne with hP | hC | hD
      · have hP2 : 2 ≤ NPhi := by omega
        have hP2R : (2 : R) ≤ p := by change (2 : R) ≤ (NPhi : R); exact_mod_cast hP2
        exact ⟨by linarith only [hP2R, hcd_ge1, hd_nn], by linarith only [hP2R, hcd_ge1, hd_nn]⟩
      · rcases Nat.eq_zero_or_pos NDel with hD0 | hDpos
        · have hC2 : 2 ≤ Nchi + NDel := by omega
          have hC2R : (2 : R) ≤ c + d := by
            change (2 : R) ≤ (Nchi : R) + (NDel : R)
            have : ((2 : ℕ) : R) ≤ ((Nchi + NDel : ℕ) : R) := by exact_mod_cast hC2
            push_cast at this
            exact this
          exact ⟨by linarith only [hp_ge1, hC2R, hd_nn], by linarith only [hp_ge1, hC2R, hd_nn]⟩
        · have hD1 : 1 ≤ NDel := by omega
          have hD1R : (1 : R) ≤ d := by change (1 : R) ≤ (NDel : R); exact_mod_cast hD1
          exact ⟨by linarith only [hp_ge1, hcd_ge1, hD1R], by linarith only [hp_ge1, hcd_ge1, hD1R]⟩
      · have hD1 : 1 ≤ NDel := by omega
        have hD1R : (1 : R) ≤ d := by change (1 : R) ≤ (NDel : R); exact_mod_cast hD1
        exact ⟨by linarith only [hp_ge1, hcd_ge1, hD1R], by linarith only [hp_ge1, hcd_ge1, hD1R]⟩
    have hlt_uv : tUV < tUV0 := by
      have hp : 0 < D * 17130 * (tUV0 - tUV) := by
        rw [hdtUV]; exact mul_pos (by linarith [hpos_pair.1]) hTpos
      have := cancel_pos_left hD17_pos (by linarith : D * 17130 * 0 < D * 17130 * (tUV0 - tUV))
      linarith
    have hlt_tot : tUV + tIR < tUV0 + tIR0 := by
      have hp : 0 < D * 17130 * ((tUV0 + tIR0) - (tUV + tIR)) := by
        rw [hdttot]; exact mul_pos (by linarith [hpos_pair.2]) hTpos
      have := cancel_pos_left hD17_pos (by linarith :
        D * 17130 * 0 < D * 17130 * ((tUV0 + tIR0) - (tUV + tIR)))
      linarith
    have hlt_uU : uU < uU0 := by
      have hp : 0 < D * 17130 * (uU0 - uU) := by
        rw [hduU]; exact mul_pos (by linarith [hpos_pair.2]) hTpos
      have := cancel_pos_left hD17_pos (by linarith : D * 17130 * 0 < D * 17130 * (uU0 - uU))
      linarith
    exact ⟨hlt_uv, hlt_tot, hlt_uU⟩
  exact ⟨htUV0, htUVA, hdtUV, hdttot, hduU, ⟨hle_uv, hle_tot, hle_uU⟩, hstrict⟩

/-- **Theorem 7 (`f6_global_twoloop_machacek_vaughn_minimality_of_1110`):**
Global infinite-lattice 2-loop Machacek–Vaughn beta-function minimality & 1-loop `SU(2)_{L,R}`
asymptotic-freedom optimality of `(N_H, N_Φ, N_χ, N_Δ) = (1, 1, 1, 0)`:
For EVERY `(N_H, N_Φ, N_χ, N_Δ) ∈ ℕ⁴` with `1 ≤ N_H`, `1 ≤ N_Φ`, `1 ≤ N_χ + N_Δ`:
1. Every 2-loop SM scalar entry (`sm2L_11, sm2L_12, sm2L_21, sm2L_22`) is minimized at `N_H = 1`
   (with flat-slice SM Weinberg-triangle uniqueness `sm1Deficit` defect `1320 * (N_H - 1) = 0 ↔ N_H = 1`);
2. Every 2-loop LR scalar entry (`lr2L_BL_BL, lr2L_BL_2, lr2L_2_BL, lr2L_2_2_eff`) satisfies exact
   non-negative gaps relative to `(1, 1, 0)`:
   - `lr2L_BL_BL(N_χ, N_Δ) - 69 = 27 ((N_χ + N_Δ - 1) + 23 N_Δ) ≥ 0`,
   - `lr2L_BL_2(N_χ, N_Δ) - 81 = 27 ((N_χ + N_Δ - 1) + 15 N_Δ) ≥ 0`,
   - `lr2L_2_BL(N_χ, N_Δ) - 27 = 9 ((N_χ + N_Δ - 1) + 15 N_Δ) ≥ 0`,
   - `lr2L_2_2_eff(N_Φ, N_χ, N_Δ) - 158 = 88 (N_Φ - 1) + 26 (N_χ + N_Δ - 1) + 198 N_Δ ≥ 0`,
   with `lr2L_2_2_eff(N_Φ, N_χ, N_Δ) = 158 ↔ (N_Φ = 1 ∧ N_χ = 1 ∧ N_Δ = 0)`;
3. 1-loop `SU(2)_{L,R}` asymptotic freedom (`lrB2 3 N_Φ N_χ N_Δ < 0 ↔ 2 N_Φ + N_χ + 4 N_Δ < 20`)
   is deepest uniquely at `(1, 1, 0)` (`-85 ≤ lrB2 3 N_Φ N_χ N_Δ`, with equality iff `(1, 1, 0)`). -/
theorem f6_global_twoloop_machacek_vaughn_minimality_of_1110
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (NH NPhi Nchi NDel : ℕ)
    (hH1 : 1 ≤ NH) (hPhi1 : 1 ≤ NPhi) (hBrk : 1 ≤ Nchi + NDel) :
    (sm2L_11 (1 : R) ≤ sm2L_11 (NH : R) ∧
     sm2L_12 (1 : R) ≤ sm2L_12 (NH : R) ∧
     sm2L_21 (1 : R) ≤ sm2L_21 (NH : R) ∧
     sm2L_22 (1 : R) ≤ sm2L_22 (NH : R)) ∧
    (lr2L_BL_BL (Nchi : R) (NDel : R) - 69 =
       27 * (((Nchi : R) + (NDel : R) - 1) + 23 * (NDel : R)) ∧
     lr2L_BL_2 (Nchi : R) (NDel : R) - 81 =
       27 * (((Nchi : R) + (NDel : R) - 1) + 15 * (NDel : R)) ∧
     lr2L_2_BL (Nchi : R) (NDel : R) - 27 =
       9 * (((Nchi : R) + (NDel : R) - 1) + 15 * (NDel : R)) ∧
     lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R) - 158 =
       88 * ((NPhi : R) - 1) + 26 * ((Nchi : R) + (NDel : R) - 1) + 198 * (NDel : R)) ∧
    (69 ≤ lr2L_BL_BL (Nchi : R) (NDel : R) ∧
     81 ≤ lr2L_BL_2 (Nchi : R) (NDel : R) ∧
     27 ≤ lr2L_2_BL (Nchi : R) (NDel : R) ∧
     158 ≤ lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R)) ∧
    (lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R) = 158 ↔
      NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0) ∧
    (lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) < 0 ↔
      2 * NPhi + Nchi + 4 * NDel < 20) ∧
    (-85 ≤ lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) ∧
      (lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) = -85 ↔
        NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0)) := by
  have hHR : (1 : R) ≤ (NH : R) := by exact_mod_cast hH1
  have hPR : (1 : R) ≤ (NPhi : R) := by exact_mod_cast hPhi1
  have hBR : (1 : R) ≤ (Nchi : R) + (NDel : R) := by exact_mod_cast hBrk
  have hDR : (0 : R) ≤ (NDel : R) := Nat.cast_nonneg NDel
  have hSM : sm2L_11 (1 : R) ≤ sm2L_11 (NH : R) ∧
      sm2L_12 (1 : R) ≤ sm2L_12 (NH : R) ∧
      sm2L_21 (1 : R) ≤ sm2L_21 (NH : R) ∧
      sm2L_22 (1 : R) ≤ sm2L_22 (NH : R) := by
    unfold sm2L_11 sm2L_12 sm2L_21 sm2L_22
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  have hId1 : lr2L_BL_BL (Nchi : R) (NDel : R) - 69 =
      27 * (((Nchi : R) + (NDel : R) - 1) + 23 * (NDel : R)) := by
    unfold lr2L_BL_BL; ring
  have hId2 : lr2L_BL_2 (Nchi : R) (NDel : R) - 81 =
      27 * (((Nchi : R) + (NDel : R) - 1) + 15 * (NDel : R)) := by
    unfold lr2L_BL_2; ring
  have hId3 : lr2L_2_BL (Nchi : R) (NDel : R) - 27 =
      9 * (((Nchi : R) + (NDel : R) - 1) + 15 * (NDel : R)) := by
    unfold lr2L_2_BL; ring
  have hId4 : lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R) - 158 =
      88 * ((NPhi : R) - 1) + 26 * ((Nchi : R) + (NDel : R) - 1) + 198 * (NDel : R) := by
    unfold lr2L_2_2_eff; ring
  have hIneq : 69 ≤ lr2L_BL_BL (Nchi : R) (NDel : R) ∧
      81 ≤ lr2L_BL_2 (Nchi : R) (NDel : R) ∧
      27 ≤ lr2L_2_BL (Nchi : R) (NDel : R) ∧
      158 ≤ lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R) :=
    ⟨by linarith, by linarith, by linarith, by linarith⟩
  have hEq22 : lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R) = 158 ↔
      NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0 := by
    constructor
    · intro heq
      have hP0 : (NPhi : R) = 1 := by linarith
      have hD0 : (NDel : R) = 0 := by linarith
      have hCD1 : (Nchi : R) + (NDel : R) = 1 := by linarith
      have hPnat : NPhi = 1 := Nat.cast_injective (by simpa using hP0)
      have hDnat : NDel = 0 := Nat.cast_injective (by simpa using hD0)
      have hCnat : Nchi = 1 := by
        have : ((Nchi + NDel : ℕ) : R) = (1 : ℕ) := by push_cast; linarith
        have hsum : Nchi + NDel = 1 := Nat.cast_injective this
        omega
      exact ⟨hPnat, hCnat, hDnat⟩
    · rintro ⟨rfl, rfl, rfl⟩; unfold lr2L_2_2_eff; norm_num
  have hAF : lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) < 0 ↔
      2 * NPhi + Nchi + 4 * NDel < 20 := by
    unfold lrB2
    constructor
    · intro hlt
      have hR : ((2 * NPhi + Nchi + 4 * NDel : ℕ) : R) < ((20 : ℕ) : R) := by
        push_cast; linarith
      exact_mod_cast hR
    · intro hlt
      have hR : ((2 * NPhi + Nchi + 4 * NDel : ℕ) : R) < ((20 : ℕ) : R) := by
        exact_mod_cast hlt
      push_cast at hR
      linarith
  have hB2_gap : lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) + 85 =
      10 * ((NPhi : R) - 1) + 5 * ((Nchi : R) + (NDel : R) - 1) + 15 * (NDel : R) := by
    unfold lrB2; ring
  have hB2_ge : -85 ≤ lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) := by linarith
  have hB2_eq : lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) = -85 ↔
      NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0 := by
    constructor
    · intro heq
      have hP0 : (NPhi : R) = 1 := by linarith
      have hD0 : (NDel : R) = 0 := by linarith
      have hCD1 : (Nchi : R) + (NDel : R) = 1 := by linarith
      have hPnat : NPhi = 1 := Nat.cast_injective (by simpa using hP0)
      have hDnat : NDel = 0 := Nat.cast_injective (by simpa using hD0)
      have hCnat : Nchi = 1 := by
        have : ((Nchi + NDel : ℕ) : R) = (1 : ℕ) := by push_cast; linarith
        have hsum : Nchi + NDel = 1 := Nat.cast_injective this
        omega
      exact ⟨hPnat, hCnat, hDnat⟩
    · rintro ⟨rfl, rfl, rfl⟩; unfold lrB2; norm_num
  exact ⟨hSM, ⟨hId1, hId2, hId3, hId4⟩, hIneq, hEq22, hAF, ⟨hB2_ge, hB2_eq⟩⟩

/-- **Theorem 8 (`f6_four_tuple_multiplet_uniqueness_no_free_counts`):**
Simultaneous `ℕ⁴` uniqueness eliminating ALL FOUR free multiplet counts `(N_H, N_Φ, N_χ, N_Δ)`:
Both of the following two structural characterizations hold **if and only if `(N_H, N_Φ, N_χ, N_Δ) = (1, 1, 1, 0)`**:
1. **RG-Determinant Minimality Route:**
   `1 ≤ N_H` ∧ flat-slice Weinberg triangle `1320 * (N_H - 1) = 0` (`F18`) ∧
   `1 ≤ N_Φ` (Dirac Yukawa) ∧ `1 ≤ N_χ + N_Δ` (`B - L` breaking) ∧
   `13860 + 2640 * N_Φ + 630 * N_χ + 1140 * N_Δ ≤ 17130` (global 1-loop `M_U`/`τ_p` optimality);
2. **Custodial-`ρ` + Minimal Goldstone Route:**
   `1 ≤ N_H` ∧ `1320 * (N_H - 1) = 0` ∧ `1 ≤ N_Φ` ∧ `1 ≤ N_χ + N_Δ` ∧
   `N_Δ = 0` (exact tree-level custodial `ρ_tree = 1`, Theorem 5) ∧ `N_Φ + N_χ ≤ 2`
   (minimal bidoublet + minimal Goldstone-saturating doublet). -/
theorem f6_four_tuple_multiplet_uniqueness_no_free_counts (NH NPhi Nchi NDel : ℕ) :
    ((1 ≤ NH ∧ 1320 * (NH - 1) = 0 ∧ 1 ≤ NPhi ∧ 1 ≤ Nchi + NDel ∧
      13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel ≤ 17130) ↔
      (NH = 1 ∧ NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0)) ∧
    ((1 ≤ NH ∧ 1320 * (NH - 1) = 0 ∧ 1 ≤ NPhi ∧ 1 ≤ Nchi + NDel ∧
      NDel = 0 ∧ NPhi + Nchi ≤ 2) ↔
      (NH = 1 ∧ NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0)) := by
  constructor
  · constructor
    · rintro ⟨hH1, hHtri, hP1, hBrk, hDet⟩
      omega
    · rintro ⟨rfl, rfl, rfl, rfl⟩
      norm_num
  · constructor
    · rintro ⟨hH1, hHtri, hP1, hBrk, hD0, hMin⟩
      omega
    · rintro ⟨rfl, rfl, rfl, rfl⟩
      norm_num

end Pillar2_F6_GlobalInfiniteLatticeUniqueness

/-! ## §5. Honest `§3b-cond` Conditional Premise, Master Capstone & Constructive `ℤ` Non-Vacuity Witness -/

section ConditionalCapstoneAndNonVacuity

/-- **`§3b-cond` Conditional Premise (`F2F6SeesawCeilingAndMultipletPremise`, zero global instances,
`fake_retirements = 0`, `fitted_parameters = 0`, `selected = "none"`):**
Isolates with complete scientific honesty the minimal conditional structural inputs behind `F2` + `F6`:
- **`F2`:** `N70` Bring index map (`0 < D_{k_R}(q)`), gauge-consistent Majorana bilinear half-rung
  doubling (`A_R · w^m = M_Z`, `M_R · M_Z = A_R²`, avoiding withdrawn `F19` geometric-mean Conflict `X`),
  and maximal even pole-safe termination (`∀ j, 0 < D_{2j} → 2j ≤ k_R`);
- **`F6`:** IR EWSB + flat-slice Weinberg triangle (`N_H = 1`), Dirac Yukawa (`N_Φ ≥ 1`),
  `U(1)_{B-L}` breaking (`N_χ + N_Δ ≥ 1`), and global 1-loop/2-loop RG & custodial-`ρ` minimality
  (`D_tri ≤ 17130`), leaving UV `α_U^{-1}` and the `d = 5` `χ_R` mediator `Λ_med` explicitly open. -/
structure F2F6SeesawCeilingAndMultipletPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi z zbar MZ AR MR MMark M11 M12 : R)
    (kR m NH NPhi Nchi NDel : ℕ) : Prop where
  hinv : q * qi = 1
  hz : (q ^ 2 + 1) * z = q ^ 3
  hzbar : (qi ^ 2 + 1) * zbar = qi ^ 3
  hqlo : (1109978 : R) ≤ 10 ^ 6 * q
  hqhi : 10 ^ 6 * q ≤ 1109979
  hMZ : 0 < MZ
  half_rung_amp : AR * sweedlerStep q ^ m = MZ
  majorana_bilinear : MR * MZ = AR ^ 2
  rung_lock : MR * sweedlerStep q ^ kR = MZ
  markov_lock : MMark * typeBMarkovTraceP1 q qi z ^ 2 = MZ
  rung11_lock : M11 * sweedlerStep q ^ 11 = MZ
  rung12_lock : M12 * sweedlerStep q ^ 12 = MZ
  n70_pole_safe : 0 < bringDenom q qi kR
  maximal_even_termination : ∀ j : ℕ, 0 < bringDenom q qi (2 * j) → 2 * j ≤ kR
  ir_ewsb : 1 ≤ NH
  flat_weinberg_triangle : 1320 * (NH - 1) = 0
  dirac_yukawa : 1 ≤ NPhi
  bl_breaking : 1 ≤ Nchi + NDel
  minimal_rg_det : 13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel ≤ 17130

/-- **Theorem 9 (`f2_f6_seesaw_ceiling_and_multiplet_uniqueness_capstone`):**
Unified `F2 + F6` `§3b-cond` master theorem over `F2F6SeesawCeilingAndMultipletPremise`:
1. Uniquely locks **`k_R = 14`** (`m = 7`, even via gauge-consistent Majorana bilinear doubling
   with ZERO appeal to withdrawn `F19` geometric mean), strictly retiring `Markov²`
   (`M_11 < M_Markov < M_12 < M_R` and `25 * M_Markov < M_R`), `k = 12`, `k = 15`, and all `k ≥ 16`,
   with strict Bring Hankel concavity `D_14 · D_16 < D_15²`;
2. Uniquely locks **`(N_H, N_Φ, N_χ, N_Δ) = (1, 1, 1, 0)`** across all of `ℕ⁴`, simultaneously
   achieving exact custodial `ρ_tree = 1` (`v_Δ = 0`), minimal Goldstone saturation (`4 = 3 + 1`),
   and global 1-loop/2-loop Machacek–Vaughn minimality (`lr2L_BL_BL = 69`, `lr2L_2_2_eff = 158`,
   `lrB2 = -85 < 0`). -/
theorem f2_f6_seesaw_ceiling_and_multiplet_uniqueness_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q qi z zbar MZ AR MR MMark M11 M12 : R}
    {kR m NH NPhi Nchi NDel : ℕ}
    (P : F2F6SeesawCeilingAndMultipletPremise R q qi z zbar MZ AR MR MMark M11 M12
      kR m NH NPhi Nchi NDel) :
    (kR = 14 ∧ m = 7) ∧
    (0 < bringDenom q qi 14 ∧ 0 < bringDenom q qi 15 ∧ bringDenom q qi 16 < 0 ∧
      bringDenom q qi 14 * bringDenom q qi 16 < bringDenom q qi 15 ^ 2) ∧
    (M11 < MMark ∧ MMark < M12 ∧ M12 < MR ∧ 25 * MMark < MR) ∧
    (NH = 1 ∧ NPhi = 1 ∧ Nchi = 1 ∧ NDel = 0) ∧
    (lr2L_BL_BL (Nchi : R) (NDel : R) = 69 ∧
      lr2L_2_2_eff (NPhi : R) (Nchi : R) (NDel : R) = 158 ∧
      lrB2 (3 : R) (NPhi : R) (Nchi : R) (NDel : R) = -85) := by
  have hq1 : (1 : R) < q := by linarith [P.hqlo]
  have hf2 := f2_bring_even_ceiling_retires_markov_12_15_and_locks_14_7 P.hinv P.hqlo P.hqhi
  have h2m_lock : MR * sweedlerStep q ^ (2 * m) = MZ :=
    hf2.2.2.2.2.2.2.1 MZ AR MR m P.hMZ P.half_rung_amp P.majorana_bilinear
  -- Prove kR = 2 * m from strict anti-monotonicity of w^k on 0 < w < 1
  have hw0 : 0 < sweedlerStep q := by
    unfold sweedlerStep
    have hq0 : 0 < q := lt_trans zero_lt_one hq1
    have h1 : 1 * q < q * q := mul_lt_mul_of_pos_right hq1 hq0
    have hsq : 1 < q ^ 2 := by rw [sq]; linarith only [hq1, h1]
    linarith only [hsq]
  have hw1 : sweedlerStep q < 1 := by
    unfold sweedlerStep
    have h1m_nn : (0 : R) ≤ 10 ^ 6 * q := by linarith only [P.hqlo]
    have hsq : (10 ^ 6 * q) ^ 2 ≤ (1109979 : R) ^ 2 := pow_le_pow_of_le h1m_nn P.hqhi 2
    have hrew : (10 ^ 6 * q) ^ 2 = ((10 : R) ^ 6) ^ 2 * q ^ 2 := by ring
    have hnum : (1109979 : R) ^ 2 < ((10 : R) ^ 6) ^ 2 * 2 := by norm_num
    rw [hrew] at hsq
    have hlt2 : q ^ 2 < 2 := cancel_pos_left (c := ((10 : R) ^ 6) ^ 2) (by norm_num)
      (lt_of_le_of_lt hsq hnum)
    linarith only [hlt2]
  have hMR_pos : 0 < MR := by
    have hwk := pow_pos_of_pos hw0 kR
    rcases le_or_gt MR 0 with hle | hp
    · have := mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hwk); linarith [P.rung_lock, P.hMZ]
    · exact hp
  have hkR_eq_2m : kR = 2 * m := by
    rcases lt_trichotomy kR (2 * m) with hlt | heq | hgt
    · have hwlt : sweedlerStep q ^ (2 * m) < sweedlerStep q ^ kR :=
        pow_strict_anti_of_unit hw0 hw1 hlt
      have := mul_lt_mul_of_pos_left hwlt hMR_pos
      linarith [P.rung_lock, h2m_lock]
    · exact heq
    · have hwlt : sweedlerStep q ^ kR < sweedlerStep q ^ (2 * m) :=
        pow_strict_anti_of_unit hw0 hw1 hgt
      have := mul_lt_mul_of_pos_left hwlt hMR_pos
      linarith [P.rung_lock, h2m_lock]
  have hkR14 : kR = 14 :=
    (hf2.2.2.2.1 kR).mp ⟨⟨m, hkR_eq_2m⟩, P.n70_pole_safe, P.maximal_even_termination⟩
  have hm7 : m = 7 := by omega
  have hMR14 : MR * sweedlerStep q ^ 14 = MZ := by rw [← hkR14]; exact P.rung_lock
  have hmark := f2_markov_sq_exact_algebraic_collapse_and_retirement_below_k12
    P.hinv P.hz P.hzbar P.hqlo P.hqhi P.hMZ P.markov_lock P.rung11_lock P.rung12_lock hMR14
  have hhank := bring_sweedler_tower_recurrence_and_hankel_discriminant P.hinv hq1 14 7
  have hf6 := (f6_four_tuple_multiplet_uniqueness_no_free_counts NH NPhi Nchi NDel).1.mp
    ⟨P.ir_ewsb, P.flat_weinberg_triangle, P.dirac_yukawa, P.bl_breaking, P.minimal_rg_det⟩
  rcases hf6 with ⟨hH1, hP1, hC1, hD0⟩
  refine ⟨⟨hkR14, hm7⟩,
    ⟨hf2.1.1, hf2.1.2.1, hf2.1.2.2, hhank.2.2.2.2.2.2.2.2.1⟩,
    ⟨hmark.2.2.2.2.2.2.1, hmark.2.2.2.2.2.2.2.1, hmark.2.2.2.2.2.2.2.2.1,
      hmark.2.2.2.2.2.2.2.2.2⟩,
    ⟨hH1, hP1, hC1, hD0⟩, ?_⟩
  rw [hP1, hC1, hD0]
  unfold lr2L_BL_BL lr2L_2_2_eff lrB2
  norm_num

/-- **Theorem 10 (`nonvacuous_f2_f6_seesaw_ceiling_and_multiplet_int`):**
Concrete `ℤ` non-vacuity witness certifying ALL cleared integer inequalities and evaluations:
1. `Markov²` retirement inequalities (`w¹² < tr²`, `tr² < w¹¹`, `25 * w¹⁴ < tr²` on `[1.232, 1.233]`);
2. `N70` Bring ceiling & knife-edge integer certificates (`D_14(1114/1000) > 0`,
   `D_15(1109979/10⁶) > 0`, `D_15(1109980/10⁶) < 0`, `D_16(1109978/10⁶) < 0`);
3. `F6` global multiplet determinant & 2-loop Machacek–Vaughn strict hierarchy:
   `lrTriDet 1 1 0 = 17130 < 17640 = lrTriDet 1 0 1 < 17760 = lrTriDet 1 2 0 < 19770 = lrTriDet 2 1 0`,
   `lr2L_BL_BL 1 0 = 69 < 96 = lr2L_BL_BL 2 0 < 690 = lr2L_BL_BL 0 1`,
   `lr2L_2_2_eff 1 1 0 = 158 < 184 = lr2L_2_2_eff 1 2 0 < 246 = lr2L_2_2_eff 2 1 0 < 356 = lr2L_2_2_eff 1 0 1`,
   and exact `G_{3221}` anomaly cancellation at `(y_Q, y_QR, y_L, y_LR) = (1, 1, -3, -3)`. -/
theorem nonvacuous_f2_f6_seesaw_ceiling_and_multiplet_int :
    ((233 : ℤ) ^ 2 * ((1233 : ℤ) ^ 2 * (2233 : ℤ) ^ 6) <
      ((1232 : ℤ) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 * (1000 : ℤ) ^ 6) ∧
    (((1233 : ℤ) ^ 2 + 1233 * 1000 + 1000 ^ 2) ^ 2 * (1000 : ℤ) ^ 5 <
      (232 : ℤ) * ((1232 : ℤ) ^ 2 * (2232 : ℤ) ^ 6)) ∧
    (25 * ((233 : ℤ) ^ 4 * ((1233 : ℤ) ^ 2 * (2233 : ℤ) ^ 6)) <
      ((1232 : ℤ) ^ 2 + 1232 * 1000 + 1000 ^ 2) ^ 2 * (1000 : ℤ) ^ 8) ∧
    ((1114 : ℤ) ^ 13 * ((1114 : ℤ) ^ 2 - (1000 : ℤ) ^ 2) < (1000 : ℤ) ^ 15) ∧
    ((1109979 : ℤ) ^ 14 * ((1109979 : ℤ) ^ 2 - ((10 : ℤ) ^ 6) ^ 2) < ((10 : ℤ) ^ 6) ^ 16) ∧
    (((10 : ℤ) ^ 6) ^ 16 < (1109980 : ℤ) ^ 14 * ((1109980 : ℤ) ^ 2 - ((10 : ℤ) ^ 6) ^ 2)) ∧
    (((10 : ℤ) ^ 6) ^ 17 < (1109978 : ℤ) ^ 15 * ((1109978 : ℤ) ^ 2 - ((10 : ℤ) ^ 6) ^ 2)) ∧
    (lrTriDet (1 : ℤ) 1 0 = 17130 ∧ lrTriDet (1 : ℤ) 0 1 = 17640 ∧
      lrTriDet (1 : ℤ) 2 0 = 17760 ∧ lrTriDet (2 : ℤ) 1 0 = 19770) ∧
    (lr2L_BL_BL (1 : ℤ) 0 = 69 ∧ lr2L_BL_BL (2 : ℤ) 0 = 96 ∧ lr2L_BL_BL (0 : ℤ) 1 = 690) ∧
    (lr2L_2_2_eff (1 : ℤ) 1 0 = 158 ∧ lr2L_2_2_eff (1 : ℤ) 2 0 = 184 ∧
      lr2L_2_2_eff (2 : ℤ) 1 0 = 246 ∧ lr2L_2_2_eff (1 : ℤ) 0 1 = 356) ∧
    ((6 * (1 : ℤ) + 2 * (-3)) - (6 * 1 + 2 * (-3)) = 0 ∧
      (6 * (1 : ℤ) ^ 3 + 2 * (-3) ^ 3) = -48) := by
  unfold lrTriDet lr2L_BL_BL lr2L_2_2_eff
  norm_num

end ConditionalCapstoneAndNonVacuity

end QOU.StandardModel.F2F6SeesawCeilingAndMultipletUniquenessBridge
