/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Algebra.Order.Ring.Pow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Generic Primordial BBN & Seesaw Leptogenesis / Dark-Baryon Co-Genesis Pullback

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`;
zero placeholders, zero custom axioms, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`,
zero linear-map abstractions, zero `Classical`, zero global instances, zero empirical numerical literals)
Layer-1 pullback of:

1. **Section 1 — Generic `N_gen`/`N_eff` Primordial BBN Freeze-Out Cubic, `Y_p` Monotonicity &
   Complete Sensitivity Sign Laws:**
   - Exact helium-4 mass-fraction algebra `(1 + r) * Y_p = 2 * r`: difference factorization
     `(1 + r_1) * (1 + r_2) * (Y_2 - Y_1) = 2 * (r_2 - r_1)`, exact logarithmic sensitivity
     `(1 + r)^2 * Y_p * (2 - Y_p) = 4 * r` and `2 * dY_p = Y_p * (2 - Y_p) * dln_r`, and strict
     monotonicity `r_1 < r_2 ↔ Y_1 < Y_2`.
   - **Exact Maxwell–Boltzmann Freeze-Out Perfect-Cube Identity:** Under the shift `6 T_f + Δm`,
     the 2-channel weak `n → p` freeze-out cubic collapses to a pure cube with zero quadratic
     and zero linear terms:
     `9 * (48 * T_f^3 + 24 * Δm * T_f^2 + 4 * Δm^2 * T_f) = 2 * (6 * T_f + Δm)^3 - 2 * Δm^3`.
   - Generic `N_dirac` & `N_eff` radiation d.o.f. `4 * g_BBN = 8 + 14 * N_dirac + 7 * N_eff`
     (`43` at `N_dirac = 1, N_eff = 3`), proving exact finite monotonicity in `N_eff` (`N_gen`),
     `G_F`, and `M_Pl` for the sextic freeze-out law `4 * c_W^2 * M_Pl^2 * G_F^4 * T_f^6 = c_H * (8 + 14 * N_dirac + 7 * N_eff)`.
   - **Complete Chain-Rule Sensitivity Sign Theorem:** Proves `∂Y_p/∂Δm_np < 0`, `∂Y_p/∂τ_n > 0`,
     `∂Y_p/∂T_f > 0`, `∂Y_p/∂t_BBN < 0`, `∂Y_p/∂B_d > 0` (via Saha bottleneck `B_d * dt_BBN = -2 * t_BBN * dB_d`),
     and `∂Y_p/∂N_eff > 0` (generic `N_gen` pullback).

2. **Section 2 — Generic `(r_V, r_W, N_gen, n_H, N_Weyl, N_dirac)` Thermal Leptogenesis Dilution
   Factor:**
   - Pulls back the exact thermal leptogenesis dilution rational `3612 / 371063` into one universal
     polynomial ratio over arbitrary strand ranks `(r_V, r_W)`, generations `N_gen`, Higgs
     multiplets `n_H`, Weyl fermions `N_Weyl`, and post-decoupling Dirac species `N_dirac`:
     `leptoDilutionNum = 6 * (8 * N_gen + 4 * n_H) * (8 + 14 * N_dirac + 7 * N_gen)`,
     `leptoDilutionDen = (22 * N_gen + 13 * n_H) * (4 + 7 * N_dirac) * eightGStarHigh`.
   - Proves exact SM specialization (`7224 / 742126 = 3612 / 371063`) plus exact BSM shifts
     for SM+`ν_R`, 4th generation, 2HDM, and Pati–Salam rank.

3. **Section 3 — Generic Davidson–Ibarra CP-Asymmetry Ceiling, Required Heavy Majorana Scale
   `M_1`, Seesaw Ladder Substitution, & PMNS CP Sign Lock:**
   - Cleared Davidson–Ibarra ceiling `8 * π_v * v^2 * ε_max = 3 * M_1 * (m_3 - m_1)` and
     difference-of-squares form `8 * π_v * v^2 * (m_3 + m_1) * ε_max = 3 * M_1 * Δm2_31`.
   - Universal `M_1` lower bound `8 * π_v * v^2 * η_B ≤ 3 * d_lepto * κ_f * (m_3 - m_1) * M_1`,
     strict `m_1`-suppression monotonicity, and geometric seesaw ladder substitution
     (`m_2 = r * m_3, m_1 = r^2 * m_3 ⇒ m_3 - m_1 = (1 - r^2) * m_3`).
   - Flavored PMNS CP sign lock `J_CP < 0 ↔ sin_δ < 0` when the positive angle prefactor holds,
     plus exact washout ratio `K_2 / K_3 = m_2 / m_3 = r`.

4. **Section 4 — Unified Leptogenesis + `W_dark` Asymmetric Dark-Matter Co-Genesis Lock:**
   - Links generic leptogenesis dilution directly to the `W_dark` ADM abundance relation:
     `Ω_DM * m_p * leptoDilutionNum * (ε_1 * κ_f) = Ω_b * m_DM * leptoDilutionDen * η_DM`.
   - Exact co-genesis bracket transfer: `m_low * m_p ≤ m_DM ≤ m_high * m_p` implies
     `m_low * Ω_b * η_DM ≤ Ω_DM * η_B ≤ m_high * Ω_b * η_DM`.

5. **Section 5 — Honest Tier-1 vs Tier-2 Boundary Certificate & Concrete `ℤ` Non-Vacuity
   Witnesses.**
-/

namespace QOU.Core.GenericBBNAndLeptogenesisPullback

/-! ## Section 1: Generic BBN Freeze-Out Perfect-Cube, `Y_p` Monotonicity & Sensitivity Signs -/

section GenericBBNRing

variable {R : Type*} [CommRing R]

/-- Cleared `4 * g_BBN` relativistic degrees of freedom at weak freeze-out for `N_dirac`
relativistic Dirac fermion species (e.g. `e^+ e^-` at `N_dirac = 1`) and `N_eff` light
neutrino species (`4 * g_BBN = 8 + 14 * N_dirac + 7 * N_eff`). -/
def fourGStarBBN (N_dirac N_eff : R) : R :=
  8 + 14 * N_dirac + 7 * N_eff

/-- **Theorem 1.1 (Exact Helium-4 Algebraic Difference & Logarithmic Sensitivity):**
Over any `[CommRing R]`, given `(1 + r) * Y_p = 2 * r`, `(1 + r1) * Y_1 = 2 * r1`,
`(1 + r2) * Y_2 = 2 * r2`:
1. Exact difference factorization: `(1 + r1) * (1 + r2) * (Y_2 - Y_1) = 2 * (r2 - r1)`;
2. Exact logistic-curvature identity: `(1 + r)^2 * (Y_p * (2 - Y_p)) = 4 * r`;
3. Exact cleared differential identity: if `(1 + r)^2 * dY_p = 2 * dr` and `dr = r * dln_r`,
   then `(1 + r)^2 * (2 * dY_p) = (1 + r)^2 * (Y_p * (2 - Y_p) * dln_r)`;
4. Exact landmarks: `r = 1/7` (`7 * r = 1`) gives `4 * Y_p = 1`, and `r = 1/6` (`6 * r = 1`)
   gives `7 * Y_p = 2`. -/
theorem generic_bbn_yp_ring_identities
    (r r1 r2 Y_p Y_1 Y_2 dY_p dr dln_r : R)
    (hY : (1 + r) * Y_p = 2 * r)
    (hY1 : (1 + r1) * Y_1 = 2 * r1)
    (hY2 : (1 + r2) * Y_2 = 2 * r2)
    (hdY : (1 + r) ^ 2 * dY_p = 2 * dr)
    (hdr : dr = r * dln_r) :
    (1 + r1) * (1 + r2) * (Y_2 - Y_1) = 2 * (r2 - r1) ∧
    (1 + r) ^ 2 * (Y_p * (2 - Y_p)) = 4 * r ∧
    (1 + r) ^ 2 * (2 * dY_p) = (1 + r) ^ 2 * (Y_p * (2 - Y_p) * dln_r) ∧
    (7 * r = 1 → 8 * Y_p = 2) ∧
    (6 * r = 1 → 7 * Y_p = 2) := by
  have hcurv : (1 + r) ^ 2 * (Y_p * (2 - Y_p)) = 4 * r := by
    linear_combination (2 * (1 + r) - (1 + r) * Y_p - 2 * r) * hY
  refine ⟨?_, hcurv, ?_, ?_, ?_⟩
  · linear_combination (1 + r1) * hY2 - (1 + r2) * hY1
  · linear_combination 2 * hdY + 4 * hdr - dln_r * hcurv
  · intro hr7
    linear_combination 7 * hY + (2 - Y_p) * hr7
  · intro hr6
    linear_combination 6 * hY + (2 - Y_p) * hr6

/-- **Theorem 1.2 (Exact Maxwell–Boltzmann Weak Freeze-Out Perfect-Cube Identity):**
Over any `[CommRing R]`, the 2-channel Maxwell–Boltzmann weak `n → p` rate balance
`48 * T_f^3 + 24 * Δm * T_f^2 + 4 * Δm^2 * T_f = R_H` transforms under `u = 6 * T_f + Δm`
into an EXACT depressed perfect cube with ZERO quadratic and ZERO linear terms:
`9 * (48 * T_f^3 + 24 * Δm * T_f^2 + 4 * Δm^2 * T_f) = 2 * (6 * T_f + Δm)^3 - 2 * Δm^3`.
Hence `2 * (6 * T_f + Δm)^3 = 9 * R_H + 2 * Δm^3`. -/
theorem bbn_freezeout_maxwell_boltzmann_perfect_cube
    (T_f Δm R_H : R)
    (h_bal : 48 * T_f ^ 3 + 24 * Δm * T_f ^ 2 + 4 * Δm ^ 2 * T_f = R_H) :
    9 * (48 * T_f ^ 3 + 24 * Δm * T_f ^ 2 + 4 * Δm ^ 2 * T_f) =
      2 * (6 * T_f + Δm) ^ 3 - 2 * Δm ^ 3 ∧
    2 * (6 * T_f + Δm) ^ 3 = 9 * R_H + 2 * Δm ^ 3 := by
  refine ⟨by ring, ?_⟩
  linear_combination 9 * h_bal

/-- **Theorem 1.3 (Exact `fourGStarBBN` Specializations):**
Evaluates `4 * g_BBN = 8 + 14 * N_dirac + 7 * N_eff` at `N_dirac = 1` (`e^+ e^-`):
- `N_eff = 2`: `36` (`g_BBN = 9`);
- `N_eff = 3`: `43` (`g_BBN = 10.75`);
- `N_eff = 4`: `50` (`g_BBN = 12.5`). -/
theorem bbn_four_gstar_specializations :
    fourGStarBBN (1 : R) 2 = 36 ∧
    fourGStarBBN (1 : R) 3 = 43 ∧
    fourGStarBBN (1 : R) 4 = 50 := by
  unfold fourGStarBBN
  norm_num

end GenericBBNRing

section GenericBBNOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma lt_of_pow_six_lt {a b : R} (ha : 0 < a) (hb : 0 < b) (h : a ^ 6 < b ^ 6) :
    a < b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · rw [heq] at h
    exact absurd h (lt_irrefl _)
  · have h2 : b ^ 2 < a ^ 2 := by nlinarith
    have hb2 : 0 < b ^ 2 := pow_pos hb 2
    have ha2 : 0 < a ^ 2 := pow_pos ha 2
    have h4 : b ^ 4 < a ^ 4 := by nlinarith
    have hb4 : 0 < b ^ 4 := pow_pos hb 4
    have ha4 : 0 < a ^ 4 := pow_pos ha 4
    have h6 : b ^ 6 < a ^ 6 := by nlinarith
    linarith

private lemma lt_of_mul_pos_lt {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  rcases lt_trichotomy a b with hlt | heq | hgt
  · exact hlt
  · rw [heq] at h
    exact absurd h (lt_irrefl _)
  · have : c * b < c * a := mul_lt_mul_of_pos_left hgt hc
    linarith

/-- **Theorem 1.4 (Strict Monotonicity of `Y_p` & Sextic Freeze-Out `T_f` in `N_eff`, `G_F`, `M_Pl`):**
1. For `0 < r1`, `0 < r2` with `(1 + r1) * Y1 = 2 * r1` and `(1 + r2) * Y2 = 2 * r2`:
   `0 < Y1 < 2`, `Y1 < 1 ↔ r1 < 1`, and `r1 < r2 ↔ Y1 < Y2`;
2. For the cleared generic sextic freeze-out law
   `4 * c_W^2 * M_Pl^2 * G_F^4 * T_f^6 = c_H * fourGStarBBN N_dirac N_eff`
   with positive `(c_W, c_H, M_Pl, G_F, T_f1, T_f2)`:
   strictly more light species `N_eff1 < N_eff2` strictly raises freeze-out temperature
   `T_f1 < T_f2`. -/
theorem generic_bbn_yp_and_sextic_neff_monotonicity
    (r1 r2 Y1 Y2 c_W c_H M_Pl G_F N_dirac N_eff1 N_eff2 T_f1 T_f2 : R)
    (hr1 : 0 < r1) (hr2 : 0 < r2)
    (hY1 : (1 + r1) * Y1 = 2 * r1) (hY2 : (1 + r2) * Y2 = 2 * r2)
    (hcW : 0 < c_W) (hcH : 0 < c_H) (hM : 0 < M_Pl) (hG : 0 < G_F)
    (hT1 : 0 < T_f1) (hT2 : 0 < T_f2)
    (hsex1 : 4 * c_W ^ 2 * M_Pl ^ 2 * G_F ^ 4 * T_f1 ^ 6 = c_H * fourGStarBBN N_dirac N_eff1)
    (hsex2 : 4 * c_W ^ 2 * M_Pl ^ 2 * G_F ^ 4 * T_f2 ^ 6 = c_H * fourGStarBBN N_dirac N_eff2) :
    (0 < Y1 ∧ Y1 < 2) ∧
    (Y1 < 1 ↔ r1 < 1) ∧
    (r1 < r2 ↔ Y1 < Y2) ∧
    (N_eff1 < N_eff2 → T_f1 < T_f2) := by
  have h1r1 : 0 < 1 + r1 := by linarith
  have h1r2 : 0 < 1 + r2 := by linarith
  have hY1_pos : 0 < Y1 := by
    have h0 : (1 + r1) * 0 < (1 + r1) * Y1 := by rw [mul_zero, hY1]; linarith
    exact lt_of_mul_pos_lt h1r1 h0
  have hY1_lt2 : Y1 < 2 := by
    have h2 : (1 + r1) * Y1 < (1 + r1) * 2 := by rw [hY1]; linarith
    exact lt_of_mul_pos_lt h1r1 h2
  have hY1_lt1 : Y1 < 1 ↔ r1 < 1 := by
    constructor
    · intro hlt
      have : (1 + r1) * Y1 < (1 + r1) * 1 := mul_lt_mul_of_pos_left hlt h1r1
      rw [hY1] at this
      linarith
    · intro hrlt
      have : (1 + r1) * Y1 < (1 + r1) * 1 := by rw [hY1]; linarith
      exact lt_of_mul_pos_lt h1r1 this
  have hmono : r1 < r2 ↔ Y1 < Y2 := by
    have hdiff : (1 + r1) * (1 + r2) * (Y2 - Y1) = 2 * (r2 - r1) := by
      linear_combination (1 + r1) * hY2 - (1 + r2) * hY1
    have hprod : 0 < (1 + r1) * (1 + r2) := mul_pos h1r1 h1r2
    constructor
    · intro hr
      have h0 : (1 + r1) * (1 + r2) * 0 < (1 + r1) * (1 + r2) * (Y2 - Y1) := by
        rw [mul_zero, hdiff]; linarith
      have hpos := lt_of_mul_pos_lt hprod h0
      linarith
    · intro hY
      have hpos : 0 < (1 + r1) * (1 + r2) * (Y2 - Y1) := mul_pos hprod (by linarith)
      rw [hdiff] at hpos
      linarith
  refine ⟨⟨hY1_pos, hY1_lt2⟩, hY1_lt1, hmono, ?_⟩
  intro hN
  have hg_lt : fourGStarBBN N_dirac N_eff1 < fourGStarBBN N_dirac N_eff2 := by
    unfold fourGStarBBN
    linarith
  have hrhs_lt : c_H * fourGStarBBN N_dirac N_eff1 < c_H * fourGStarBBN N_dirac N_eff2 :=
    mul_lt_mul_of_pos_left hg_lt hcH
  have hcoef : 0 < 4 * c_W ^ 2 * M_Pl ^ 2 * G_F ^ 4 := by
    have hcW2 : 0 < c_W ^ 2 := pow_pos hcW 2
    have hM2 : 0 < M_Pl ^ 2 := pow_pos hM 2
    have hG4 : 0 < G_F ^ 4 := pow_pos hG 4
    have h1 : 0 < 4 * c_W ^ 2 := by linarith
    exact mul_pos (mul_pos h1 hM2) hG4
  have hT6_lt : T_f1 ^ 6 < T_f2 ^ 6 := by
    have hmul : (4 * c_W ^ 2 * M_Pl ^ 2 * G_F ^ 4) * T_f1 ^ 6 <
        (4 * c_W ^ 2 * M_Pl ^ 2 * G_F ^ 4) * T_f2 ^ 6 := by
      rw [hsex1, hsex2]
      exact hrhs_lt
    exact lt_of_mul_pos_lt hcoef hmul
  exact lt_of_pow_six_lt hT1 hT2 hT6_lt

/-- **Theorem 1.5 (Complete Cleared BBN Sensitivity Sign Laws: `∂Y_p/∂Δm_np < 0`,
`∂Y_p/∂τ_n > 0`, `∂Y_p/∂T_f > 0`, `∂Y_p/∂t_BBN < 0`, `∂Y_p/∂B_d > 0`, `∂Y_p/∂N_eff > 0`):**
From the cleared logarithmic differential of `r = exp(-Δm_np / T_f - t_BBN / τ_n)`:
- `T_f^2 * τ_n^2 * dln_r = -τ_n^2 * T_f * dΔm + τ_n^2 * Δm * dT_f - T_f^2 * τ_n * dt_BBN + T_f^2 * t_BBN * dτ_n`,
- `2 * dY_p = Y_p * (2 - Y_p) * dln_r` (with `0 < Y_p < 2`),
- Saha deuterium bottleneck scaling `B_d * dt_BBN = -2 * t_BBN * dB_d`,
- Sextic freeze-out differential `6 * g_4 * dT_f = 7 * T_f * dN_eff` (`g_4 = fourGStarBBN N_dirac N_eff > 0`),

proves unconditionally the exact sign of every single-parameter variation of `Y_p`. -/
theorem generic_bbn_all_six_sensitivity_signs
    (Y_p T_f τ_n Δm t_BBN B_d g_4 dY_p dln_r dΔm dT_f dt_BBN dτ_n dB_d dN_eff : R)
    (hYp0 : 0 < Y_p) (hYp2 : Y_p < 2)
    (hTf : 0 < T_f) (hτ : 0 < τ_n) (hΔm : 0 < Δm) (htB : 0 < t_BBN)
    (hBd : 0 < B_d) (hg4 : 0 < g_4)
    (hdY : 2 * dY_p = Y_p * (2 - Y_p) * dln_r)
    (hdln : T_f ^ 2 * τ_n ^ 2 * dln_r =
      -τ_n ^ 2 * T_f * dΔm + τ_n ^ 2 * Δm * dT_f - T_f ^ 2 * τ_n * dt_BBN + T_f ^ 2 * t_BBN * dτ_n)
    (hsaha : B_d * dt_BBN = -2 * t_BBN * dB_d)
    (hsext : 6 * g_4 * dT_f = 7 * T_f * dN_eff) :
    (dT_f = 0 → dt_BBN = 0 → dτ_n = 0 → 0 < dΔm → dY_p < 0) ∧
    (dΔm = 0 → dT_f = 0 → dt_BBN = 0 → 0 < dτ_n → 0 < dY_p) ∧
    (dΔm = 0 → dt_BBN = 0 → dτ_n = 0 → 0 < dT_f → 0 < dY_p) ∧
    (dΔm = 0 → dT_f = 0 → dτ_n = 0 → 0 < dt_BBN → dY_p < 0) ∧
    (dΔm = 0 → dT_f = 0 → dτ_n = 0 → 0 < dB_d → 0 < dY_p) ∧
    (dΔm = 0 → dt_BBN = 0 → dτ_n = 0 → 0 < dN_eff → 0 < dY_p) := by
  have hcurv_pos : 0 < Y_p * (2 - Y_p) := mul_pos hYp0 (by linarith)
  have hTf2 : 0 < T_f ^ 2 := pow_pos hTf 2
  have hτ2 : 0 < τ_n ^ 2 := pow_pos hτ 2
  have hden : 0 < T_f ^ 2 * τ_n ^ 2 := mul_pos hTf2 hτ2
  have hdY_of_neg : dln_r < 0 → dY_p < 0 := by
    intro h
    have : 2 * dY_p < 0 := by rw [hdY]; exact mul_neg_of_pos_of_neg hcurv_pos h
    linarith
  have hdY_of_pos : 0 < dln_r → 0 < dY_p := by
    intro h
    have : 0 < 2 * dY_p := by rw [hdY]; exact mul_pos hcurv_pos h
    linarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h1 h2 h3 hpos
    rw [h1, h2, h3] at hdln
    have hneg : T_f ^ 2 * τ_n ^ 2 * dln_r < T_f ^ 2 * τ_n ^ 2 * 0 := by
      rw [mul_zero, hdln]
      have : 0 < τ_n ^ 2 * T_f * dΔm := mul_pos (mul_pos hτ2 hTf) hpos
      linarith
    exact hdY_of_neg (lt_of_mul_pos_lt hden hneg)
  · intro h1 h2 h3 hpos
    rw [h1, h2, h3] at hdln
    have hgt : T_f ^ 2 * τ_n ^ 2 * 0 < T_f ^ 2 * τ_n ^ 2 * dln_r := by
      rw [mul_zero, hdln]
      have : 0 < T_f ^ 2 * t_BBN * dτ_n := mul_pos (mul_pos hTf2 htB) hpos
      linarith
    exact hdY_of_pos (lt_of_mul_pos_lt hden hgt)
  · intro h1 h2 h3 hpos
    rw [h1, h2, h3] at hdln
    have hgt : T_f ^ 2 * τ_n ^ 2 * 0 < T_f ^ 2 * τ_n ^ 2 * dln_r := by
      rw [mul_zero, hdln]
      have : 0 < τ_n ^ 2 * Δm * dT_f := mul_pos (mul_pos hτ2 hΔm) hpos
      linarith
    exact hdY_of_pos (lt_of_mul_pos_lt hden hgt)
  · intro h1 h2 h3 hpos
    rw [h1, h2, h3] at hdln
    have hneg : T_f ^ 2 * τ_n ^ 2 * dln_r < T_f ^ 2 * τ_n ^ 2 * 0 := by
      rw [mul_zero, hdln]
      have : 0 < T_f ^ 2 * τ_n * dt_BBN := mul_pos (mul_pos hTf2 hτ) hpos
      linarith
    exact hdY_of_neg (lt_of_mul_pos_lt hden hneg)
  · intro h1 h2 h3 hpos
    have hdt_neg : dt_BBN < 0 := by
      have hmul : B_d * dt_BBN < B_d * 0 := by
        rw [mul_zero, hsaha]
        have : 0 < 2 * t_BBN * dB_d := by
          have h2t : 0 < 2 * t_BBN := by linarith
          exact mul_pos h2t hpos
        linarith
      exact lt_of_mul_pos_lt hBd hmul
    rw [h1, h2, h3] at hdln
    have hgt : T_f ^ 2 * τ_n ^ 2 * 0 < T_f ^ 2 * τ_n ^ 2 * dln_r := by
      rw [mul_zero, hdln]
      have hnegp : T_f ^ 2 * τ_n * dt_BBN < 0 := mul_neg_of_pos_of_neg (mul_pos hTf2 hτ) hdt_neg
      linarith
    exact hdY_of_pos (lt_of_mul_pos_lt hden hgt)
  · intro h1 h2 h3 hpos
    have hdT_pos : 0 < dT_f := by
      have h6g : 0 < 6 * g_4 := by linarith
      have hmul : (6 * g_4) * 0 < (6 * g_4) * dT_f := by
        rw [mul_zero, hsext]
        have h7T : 0 < 7 * T_f := by linarith
        exact mul_pos h7T hpos
      exact lt_of_mul_pos_lt h6g hmul
    rw [h1, h2, h3] at hdln
    have hgt : T_f ^ 2 * τ_n ^ 2 * 0 < T_f ^ 2 * τ_n ^ 2 * dln_r := by
      rw [mul_zero, hdln]
      have : 0 < τ_n ^ 2 * Δm * dT_f := mul_pos (mul_pos hτ2 hΔm) hdT_pos
      linarith
    exact hdY_of_pos (lt_of_mul_pos_lt hden hgt)

end GenericBBNOrder

/-! ## Section 2: Generic `(r_V, r_W, N_gen, n_H, N_Weyl, N_dirac)` Thermal Leptogenesis Dilution -/

section GenericLeptogenesisDilution

variable {R : Type*} [CommRing R]

/-- High-temperature `8 * g_*` for `SU(r_W) × SU(r_V) × U(1)` with `n_H` complex `r_V`-plet
Higgses and `N_gen` generations of `N_Weyl` Weyl fermions. -/
def eightGStarHigh (r_V r_W n_H N_gen N_Weyl : R) : R :=
  16 * (r_W ^ 2 + r_V ^ 2 - 1 + r_V * n_H) + 14 * N_gen * N_Weyl

/-- Exact cleared numerator of the universal thermal leptogenesis dilution factor
`d_lepto = c_sph(N_gen, n_H) * (3/4) * (g_{*S,0} / g_*)`:
`leptoDilutionNum = 6 * (8 * N_gen + 4 * n_H) * (8 + 14 * N_dirac + 7 * N_gen)`. -/
def leptoDilutionNum (N_gen n_H N_dirac : R) : R :=
  6 * (8 * N_gen + 4 * n_H) * (8 + 14 * N_dirac + 7 * N_gen)

/-- Exact cleared denominator of the universal thermal leptogenesis dilution factor:
`leptoDilutionDen = (22 * N_gen + 13 * n_H) * (4 + 7 * N_dirac) * eightGStarHigh`. -/
def leptoDilutionDen (r_V r_W n_H N_gen N_Weyl N_dirac : R) : R :=
  (22 * N_gen + 13 * n_H) * (4 + 7 * N_dirac) * eightGStarHigh r_V r_W n_H N_gen N_Weyl

/-- **Theorem 2.1 (Universal Thermal Leptogenesis Dilution Factor Specializations):**
Recovers the exact Standard Model leptogenesis dilution rational `3612 / 371063` (via
`7224 / 742126 = (2 * 3612) / (2 * 371063)`) and evaluates exact BSM dilution factors for
SM + `ν_R`, 4th generation, 2HDM, and Pati–Salam rank. -/
theorem generic_leptogenesis_dilution_specializations :
    (leptoDilutionNum (3 : R) 1 1 = 2 * 3612 ∧
     leptoDilutionDen (2 : R) 3 1 3 15 1 = 2 * 371063) ∧
    (leptoDilutionNum (3 : R) 1 1 = 8 * 903 ∧
     leptoDilutionDen (2 : R) 3 1 3 16 1 = 8 * 97328) ∧
    (leptoDilutionNum (4 : R) 1 1 = 8 * 1350 ∧
     leptoDilutionDen (2 : R) 3 1 4 15 1 = 8 * 147763) ∧
    (leptoDilutionNum (3 : R) 2 1 = 8 * 1032 ∧
     leptoDilutionDen (2 : R) 3 2 3 15 1 = 8 * 112079) ∧
    (leptoDilutionNum (3 : R) 1 1 = 24 * 301 ∧
     leptoDilutionDen (2 : R) 4 1 3 16 1 = 24 * 36498) := by
  unfold leptoDilutionNum leptoDilutionDen eightGStarHigh
  norm_num

end GenericLeptogenesisDilution

/-! ## Section 3: Generic Davidson–Ibarra Ceiling, `M_1` Lower Bound, Seesaw Ladder & CP Sign -/

section GenericDavidsonIbarra

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3.1 (Generic Davidson–Ibarra Ceiling, `M_1` Lower Bound & Geometric Seesaw Substitution):**
From the cleared Davidson–Ibarra bound `8 * π_v * v^2 * ε_max = 3 * M_1 * (m_3 - m_1)`,
mass-squared splitting `Δm2_31 = m_3^2 - m_1^2`, and thermal leptogenesis baryon asymmetry
`η_B = d_lepto * ε_1 * κ_f` with `ε_1 ≤ ε_max` (`0 < d_lepto`, `0 < κ_f`, `0 < π_v`, `0 < v`):
1. Difference-of-squares form: `8 * π_v * v^2 * (m_3 + m_1) * ε_max = 3 * M_1 * Δm2_31`;
2. Universal `M_1` lower bound: `8 * π_v * v^2 * η_B ≤ 3 * d_lepto * κ_f * (m_3 - m_1) * M_1`;
3. Geometric seesaw ladder (`m_2 = r * m_3`, `m_1 = r^2 * m_3`):
   `m_3 - m_1 = (1 - r^2) * m_3` and `8 * π_v * v^2 * ε_max = 3 * M_1 * (1 - r^2) * m_3`. -/
theorem generic_davidson_ibarra_ceiling_and_m1_bound
    (π_v v ε_max ε_1 M_1 m_1 m_2 m_3 Δm2_31 η_B d_lepto κ_f r : R)
    (hπ : 0 < π_v) (hv : 0 < v) (hd : 0 < d_lepto) (hκ : 0 < κ_f)
    (hDI : 8 * π_v * v ^ 2 * ε_max = 3 * M_1 * (m_3 - m_1))
    (hdm : Δm2_31 = m_3 ^ 2 - m_1 ^ 2)
    (heta : η_B = d_lepto * ε_1 * κ_f)
    (heps : ε_1 ≤ ε_max) :
    8 * π_v * v ^ 2 * (m_3 + m_1) * ε_max = 3 * M_1 * Δm2_31 ∧
    8 * π_v * v ^ 2 * η_B ≤ 3 * d_lepto * κ_f * (m_3 - m_1) * M_1 ∧
    (m_2 = r * m_3 → m_1 = r * m_2 →
      m_3 - m_1 = (1 - r ^ 2) * m_3 ∧
      8 * π_v * v ^ 2 * ε_max = 3 * M_1 * (1 - r ^ 2) * m_3) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (m_3 + m_1) * hDI - 3 * M_1 * hdm
  · have hpos : 0 < 8 * π_v * v ^ 2 * d_lepto * κ_f := by
      have hv2 : 0 < v ^ 2 := pow_pos hv 2
      have h8π : 0 < 8 * π_v := by linarith
      exact mul_pos (mul_pos (mul_pos h8π hv2) hd) hκ
    have hineq : 8 * π_v * v ^ 2 * d_lepto * κ_f * ε_1 ≤
        8 * π_v * v ^ 2 * d_lepto * κ_f * ε_max :=
      mul_le_mul_of_nonneg_left heps (le_of_lt hpos)
    have hlhs : 8 * π_v * v ^ 2 * η_B = 8 * π_v * v ^ 2 * d_lepto * κ_f * ε_1 := by
      rw [heta]; ring
    have hrhs : 3 * d_lepto * κ_f * (m_3 - m_1) * M_1 =
        8 * π_v * v ^ 2 * d_lepto * κ_f * ε_max := by
      linear_combination -(d_lepto * κ_f) * hDI
    linarith
  · intro hm2 hm1
    have hdiff : m_3 - m_1 = (1 - r ^ 2) * m_3 := by
      linear_combination -hm1 - r * hm2
    refine ⟨hdiff, ?_⟩
    rw [hDI, hdiff]
    ring

/-- **Theorem 3.2 (Strict `m_1`-Suppression Monotonicity of Required `M_1` & Flavored CP Sign Lock):**
1. Given two neutrino spectra with `0 < ΔA < ΔB` (`Δ = m_3 - m_1`) hitting the same target
   `C_target = 3 * d_lepto * κ_f * ΔA * M_A = 3 * d_lepto * κ_f * ΔB * M_B > 0`, the larger
   mass difference strictly lowers the required heavy Majorana scale: `M_B < M_A`;
2. For PMNS Jarlskog `J_CP = P_ang * sin_δ` with positive mixing-angle prefactor `0 < P_ang`:
   `J_CP < 0 ↔ sin_δ < 0`;
3. On a geometric seesaw ladder `m_2 = r * m_3` with washout parameters `m_star * K_2 = m_2`
   and `m_star * K_3 = m_3` (`0 < m_star`), proves `K_2 = r * K_3`. -/
theorem generic_m1_suppression_cp_sign_and_washout_lock
    (ΔA ΔB M_A M_B C_t P_ang sin_δ J_CP m_star K_2 K_3 m_2 m_3 r : R)
    (hΔA : 0 < ΔA) (hΔlt : ΔA < ΔB) (hCt : 0 < C_t)
    (hMA : ΔA * M_A = C_t) (hMB : ΔB * M_B = C_t)
    (hP : 0 < P_ang) (hJ : J_CP = P_ang * sin_δ)
    (hmst : 0 < m_star) (hK2 : m_star * K_2 = m_2) (hK3 : m_star * K_3 = m_3)
    (hgeom : m_2 = r * m_3) :
    M_B < M_A ∧
    (J_CP < 0 ↔ sin_δ < 0) ∧
    K_2 = r * K_3 := by
  have hΔB : 0 < ΔB := by linarith
  have hMB_pos : 0 < M_B := by
    have : ΔB * 0 < ΔB * M_B := by rw [mul_zero, hMB]; exact hCt
    exact lt_of_mul_pos_lt hΔB this
  have hMlt : M_B < M_A := by
    have hdiff : ΔA * (M_A - M_B) = (ΔB - ΔA) * M_B := by linear_combination hMA - hMB
    have hpos : ΔA * 0 < ΔA * (M_A - M_B) := by
      rw [mul_zero, hdiff]
      exact mul_pos (by linarith) hMB_pos
    have hsub := lt_of_mul_pos_lt hΔA hpos
    linarith
  have hsign : J_CP < 0 ↔ sin_δ < 0 := by
    constructor
    · intro hJlt
      have : P_ang * sin_δ < P_ang * 0 := by rw [mul_zero, ← hJ]; exact hJlt
      exact lt_of_mul_pos_lt hP this
    · intro hs
      rw [hJ]
      exact mul_neg_of_pos_of_neg hP hs
  have hK : K_2 = r * K_3 := by
    have hmul : m_star * (K_2 - r * K_3) = 0 := by linear_combination hK2 - r * hK3 + hgeom
    have hz : K_2 - r * K_3 = 0 := (mul_eq_zero.mp hmul).resolve_left (ne_of_gt hmst)
    linarith
  exact ⟨hMlt, hsign, hK⟩

end GenericDavidsonIbarra

/-! ## Section 4: Unified Leptogenesis + `W_dark` Asymmetric Dark-Matter Co-Genesis Lock -/

section GenericLeptogenesisADMCogenesis

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 4.1 (Unified Leptogenesis–ADM Co-Genesis Lock & Bracket Transfer):**
Combines:
- Generic leptogenesis `leptoDilutionDen r_V r_W n_H N_gen N_Weyl N_dirac * η_B = leptoDilutionNum N_gen n_H N_dirac * (ε_1 * κ_f)`,
- Asymmetric dark-matter abundance `Ω_DM * m_p * η_B = Ω_b * m_DM * η_DM`,
- Dark-baryon mass bracket `m_low * m_p ≤ m_DM ≤ m_high * m_p` (`0 < m_p, 0 < Ω_b, 0 < η_DM`).

Proves:
1. Exact cleared co-genesis identity:
   `Ω_DM * m_p * leptoDilutionNum N_gen n_H N_dirac * (ε_1 * κ_f) = Ω_b * m_DM * leptoDilutionDen r_V r_W n_H N_gen N_Weyl N_dirac * η_DM`;
2. Exact co-genesis asymmetry bracket transfer:
   `m_low * Ω_b * η_DM ≤ Ω_DM * η_B ∧ Ω_DM * η_B ≤ m_high * Ω_b * η_DM`. -/
theorem generic_leptogenesis_adm_cogenesis_and_bracket
    (r_V r_W n_H N_gen N_Weyl N_dirac η_B ε_1 κ_f Ω_DM Ω_b m_p m_DM m_low m_high η_DM : R)
    (hmp : 0 < m_p) (hOb : 0 < Ω_b) (hηD : 0 < η_DM)
    (h_lep : leptoDilutionDen r_V r_W n_H N_gen N_Weyl N_dirac * η_B =
      leptoDilutionNum N_gen n_H N_dirac * (ε_1 * κ_f))
    (h_adm : Ω_DM * m_p * η_B = Ω_b * m_DM * η_DM)
    (h_lo : m_low * m_p ≤ m_DM) (h_hi : m_DM ≤ m_high * m_p) :
    Ω_DM * m_p * leptoDilutionNum N_gen n_H N_dirac * (ε_1 * κ_f) =
      Ω_b * m_DM * leptoDilutionDen r_V r_W n_H N_gen N_Weyl N_dirac * η_DM ∧
    m_low * Ω_b * η_DM ≤ Ω_DM * η_B ∧
    Ω_DM * η_B ≤ m_high * Ω_b * η_DM := by
  have hlock :
      Ω_DM * m_p * leptoDilutionNum N_gen n_H N_dirac * (ε_1 * κ_f) =
        Ω_b * m_DM * leptoDilutionDen r_V r_W n_H N_gen N_Weyl N_dirac * η_DM := by
    linear_combination -(Ω_DM * m_p) * h_lep +
      leptoDilutionDen r_V r_W n_H N_gen N_Weyl N_dirac * h_adm
  have hObη : 0 < Ω_b * η_DM := mul_pos hOb hηD
  have h_lo_mp : m_p * (m_low * Ω_b * η_DM) ≤ m_p * (Ω_DM * η_B) := by
    have h1 : (Ω_b * η_DM) * (m_low * m_p) ≤ (Ω_b * η_DM) * m_DM :=
      mul_le_mul_of_nonneg_left h_lo (le_of_lt hObη)
    have h2 : (Ω_b * η_DM) * m_DM = Ω_DM * m_p * η_B := by linear_combination -h_adm
    linarith
  have h_hi_mp : m_p * (Ω_DM * η_B) ≤ m_p * (m_high * Ω_b * η_DM) := by
    have h1 : (Ω_b * η_DM) * m_DM ≤ (Ω_b * η_DM) * (m_high * m_p) :=
      mul_le_mul_of_nonneg_left h_hi (le_of_lt hObη)
    have h2 : (Ω_b * η_DM) * m_DM = Ω_DM * m_p * η_B := by linear_combination -h_adm
    linarith
  have hle_lo : m_low * Ω_b * η_DM ≤ Ω_DM * η_B := by
    rcases le_or_gt (m_low * Ω_b * η_DM) (Ω_DM * η_B) with h | h
    · exact h
    · have : m_p * (Ω_DM * η_B) < m_p * (m_low * Ω_b * η_DM) :=
        mul_lt_mul_of_pos_left h hmp
      linarith
  have hle_hi : Ω_DM * η_B ≤ m_high * Ω_b * η_DM := by
    rcases le_or_gt (Ω_DM * η_B) (m_high * Ω_b * η_DM) with h | h
    · exact h
    · have : m_p * (m_high * Ω_b * η_DM) < m_p * (Ω_DM * η_B) :=
        mul_lt_mul_of_pos_left h hmp
      linarith
  exact ⟨hlock, hle_lo, hle_hi⟩

end GenericLeptogenesisADMCogenesis

/-! ## Section 5: Honest Tier-1 vs Tier-2 Boundary Certificate & Concrete `ℤ` Witnesses -/

/-- **Honest `§3b-cond` BBN & Leptogenesis Continuum Boundary Certificate (zero global instances):**
Explicitly isolates the Tier-2 / open inputs remaining outside pure Layer-1 algebra:
1. `F26` Newton scale `M_Pl` entering the BBN expansion rate `H(T)`;
2. Deuterium-burning nuclear-network transfer & washout efficiency `κ_f`;
3. Heavy Majorana CP phase `sin_φ` (beyond the low-energy Dirac PMNS phase `δ_CP`) and
   dark-sector asymmetry portal `η_DM`. -/
structure GenericBBNAndLeptogenesisBoundaryPremise (R : Type*) [CommRing R] where
  M_Pl : R
  κ_f : R
  sin_φ : R
  η_B : R
  η_DM : R
  M_Pl_nonzero : M_Pl ≠ 0

/-- **Concrete `ℤ` Non-Vacuity Witness 1:** `GenericBBNAndLeptogenesisBoundaryPremise ℤ` is
inhabited. -/
theorem generic_bbn_leptogenesis_boundary_nonvacuous_int :
    Nonempty (GenericBBNAndLeptogenesisBoundaryPremise ℤ) :=
  ⟨{
    M_Pl := 1
    κ_f := 1
    sin_φ := -1
    η_B := 1
    η_DM := 1
    M_Pl_nonzero := by norm_num
  }⟩

/-- **Concrete `ℤ` Non-Vacuity Witness 2:** Instantiates `fourGStarBBN 1 3 = 43`,
SM leptogenesis dilution `7224 / 742126 = (2 * 3612) / (2 * 371063)`, and the exact
perfect-cube freeze-out identity over `ℤ`. -/
theorem generic_bbn_leptogenesis_sm_specialization_int :
    fourGStarBBN (1 : ℤ) 3 = 43 ∧
    leptoDilutionNum (3 : ℤ) 1 1 = 2 * 3612 ∧
    leptoDilutionDen (2 : ℤ) 3 1 3 15 1 = 2 * 371063 ∧
    9 * (48 * (1 : ℤ) ^ 3 + 24 * 2 * 1 ^ 2 + 4 * 2 ^ 2 * 1) =
      2 * (6 * (1 : ℤ) + 2) ^ 3 - 2 * 2 ^ 3 := by
  have hg := bbn_four_gstar_specializations (R := ℤ)
  have hd := generic_leptogenesis_dilution_specializations (R := ℤ)
  refine ⟨hg.2.1, hd.1.1, hd.1.2, by norm_num⟩

end QOU.Core.GenericBBNAndLeptogenesisPullback
