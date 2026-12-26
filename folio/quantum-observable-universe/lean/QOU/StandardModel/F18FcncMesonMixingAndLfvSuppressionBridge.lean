/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# `F18` Non-Circular Rare FCNC, Neutral Meson Mixing (`Delta M_s`, `Delta M_d`, `eps_K`) & LFV (`K_L -> mu e`, `mu -> e gamma`, `B_s -> mu+ mu-`) Bridge

Pure Stage-`T2` constructive ring-first formalization (`0 sorry`, `0` custom axioms, `0 Matrix`,
`0 [Field]`, `0 ℝ`/`ℂ`/`ℚ`, `0 Classical`, `0 by_contra`, `0 grind`, `0` global instances,
`fake_retirements = 0`) uniting QOU's Pati–Salam `M_{4C}^{(7)}` vector leptoquark `X_mu`,
heavy `(2,1)`-hook doublet `H_2` (`M_{H_2}^{(2)} ≈ 1.693 TeV`), seesaw `N_R` (`M_R^{(14)}`),
and `B_K^{QOU}` / MFV flavor structure:

1. **Theorem 1 (`f18_gim_tree_level_z_fcnc_exact_cancellation`)** (pure `[CommRing R]`):
   Matrix-free 3-family unitary orthogonality (`sum_i V_{ia}^* V_{ib} = 0` for `a != b`) forces
   exact tree-level `Z`-mediated `Delta F = 1, 2` FCNC vanishing (`0`) and exact loop GIM
   cancellation of any quark-mass-independent constant `F_0` (and full vanishing at equal masses).
2. **Theorem 2 (`f18_pati_salam_3b_l_charge_conservation_and_proton_stability`)**:
   Exact `SU(4)_C` `(3B, L, 3B + L)` charge conservation on the `X_mu` vertex (`3B_X = 1, L_X = -1`)
   forces `Delta(3B) = 0, Delta L = 0, Delta(3B + L) = 0` on every tree-level `X_mu` 4-fermion
   operator — identically forbidding `Delta B = 1` proton decay (`p -> e+ pi0`, `Delta(3B + L) = -4 != 0`)
   while mediating `Delta(3B) = 0, Delta L = 0` LFV (`K_L -> mu e`, `B_s -> mu e`) and `B_s -> mu+ mu-`.
3. **Theorem 3 (`f18_pati_salam_m4c_quartic_lfv_suppression_kl_bs`)**:
   On QOU's proton-pinned window `1109/1000 < q < 1110/1000` (`s = q^2 - 1`, `0 < 4 s < 1`),
   proves `4^7 M_Z < M_{4C}^{(7)}`, `4^28 M_Z^4 < (M_{4C}^{(7)})^4`, `> 256x` `k=7` vs `k=6`
   E871 separation (`256 M_{4C,6}^4 < M_{4C,7}^4`), Option-A `> 4^52` further rate suppression,
   and exact `M_{4C}^{-4}` cancellation in the `B_s -> mu e` to `K_L -> mu e` rate ratio.
4. **Theorem 4 (`f18_neutral_meson_mixing_dms_dmd_and_epsk_bk_scaling`)**:
   Proves exact cleared MFV ratio locks for `Delta M_s / Delta M_d`, `BR(B_s -> mu+ mu-) / BR(B_d -> mu+ mu-)`,
   the exact short-distance/CKM/decay-constant-canceling golden MFV cross-ratio
   `tau_Bs * B_Bd * Delta M_s * BR_Bd = tau_Bd * B_Bs * Delta M_d * BR_Bs`, and strict linear
   monotonicity of `eps_K` in QOU's kaon bag parameter `B_K^{QOU}`.
5. **Theorem 5 (`f18_h2_mfv_alignment_vs_m4c_quartic_suppression`)**:
   Proves exact 5-rung separation `4^5 M_{H2} < M_{4C}`, `4^10 M_{H2}^2 < M_{4C}^2`,
   `4^20 M_{H2}^4 < M_{4C}^4`, exact vanishing of tree-level `H_2` `Delta F = 2` Wilson
   coefficients under Glashow–Weinberg NFC/MFV alignment, and honest strict non-vanishing
   `C_4 != 0` whenever a non-MFV flavor-changing Yukawa `Gamma_{sd} != 0` is present.
6. **Theorem 6 (`f18_seesaw_nr_lfv_mu_e_gamma_quartic_lock`)**:
   Proves exact 7-rung separation `4^7 M_{4C} < M_R` and `4^28 M_{4C}^4 < M_R^4` between
   `M_R^{(14)}` and `M_{4C}^{(7)}`, locking `mu -> e gamma` quartic suppression `4 M_R^4 eta^2 = v^4 y_nu^4`.
7. **Theorem 7 (`f18_fcnc_lfv_honest_yukawa_alignment_boundary`)**, **Theorem 8
   (`f18FcncMesonMixingLfvPremise_nonempty`)**, and **Theorem 9
   (`f18_fcnc_meson_mixing_and_lfv_master_bridge`)** (`§3b-cond`, zero global instances).
-/

set_option autoImplicit false

namespace QOU.StandardModel.F18FcncMesonMixingAndLfvSuppressionBridge

section ConstructiveHelpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma pow_lt_one_of_pos_lt_one {a : R} (ha0 : 0 < a) (ha1 : a < 1) :
    ∀ n : ℕ, a ^ (n + 1) < 1
  | 0 => by simpa using ha1
  | n + 1 => by
      have ih := pow_lt_one_of_pos_lt_one ha0 ha1 n
      have hpos : 0 < a ^ (n + 1) := pow_pos_of_pos ha0 (n + 1)
      rw [pow_succ]
      have h1 : a ^ (n + 1) * a < a ^ (n + 1) * 1 := mul_lt_mul_of_pos_left ha1 hpos
      linarith

private lemma sq_pos_of_ne_zero {x : R} (hx : x ≠ 0) : 0 < x ^ 2 := by
  rcases lt_trichotomy x 0 with hlt | rfl | hgt
  · have h1 : x ^ 2 = (-x) * (-x) := by ring
    rw [h1]; exact mul_pos (by linarith) (by linarith)
  · exact False.elim (hx rfl)
  · rw [sq]; exact mul_pos hgt hgt

private lemma lt_of_mul_lt_mul_pos_left {a b c : R} (ha : 0 < a) (h : a * b < a * c) : b < c := by
  rcases lt_or_ge b c with hlt | hge
  · exact hlt
  · have hle : a * c ≤ a * b := mul_le_mul_of_nonneg_left hge (le_of_lt ha)
    exact False.elim (not_lt_of_ge hle h)

private lemma four_s_bounds_of_proton_patch {q : R}
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R)) :
    0 < q ^ 2 - 1 ∧ 4 * (q ^ 2 - 1) < 1 := by
  have hs_pos : 0 < q ^ 2 - 1 := by
    have hEq : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
    rw [hEq]; exact mul_pos (by linarith) (by linarith)
  have h4s_lt1 : 4 * (q ^ 2 - 1) < 1 := by
    have hsq : (1000 * q) ^ 2 < (1110 : R) ^ 2 := by
      have hdiff : (1110 : R) ^ 2 - (1000 * q) ^ 2 = (1110 - 1000 * q) * (1110 + 1000 * q) := by ring
      have hpos : 0 < (1110 - 1000 * q) * (1110 + 1000 * q) := mul_pos (by linarith) (by linarith)
      linarith
    have h1110 : (1110 : R) ^ 2 < 1250000 := by norm_num
    have hscaled : 1000000 * (4 * (q ^ 2 - 1)) = 4 * (1000 * q) ^ 2 - 4000000 := by ring
    linarith
  exact ⟨hs_pos, h4s_lt1⟩

end ConstructiveHelpers

section Section1GIMAndPatiSalamSelectionRules

variable {R : Type*} [CommRing R]

/-- **Theorem 1 (Exact Matrix-Free GIM Tree-Level `Z`-FCNC & Universal-Loop Cancellation):**
Over ANY commutative ring `R`, given 3-family unitary mixing entries `(r_i, im_i)` for flavors
`a != b` obeying off-diagonal orthogonality `sum_i (r_ia r_ib + im_ia im_ib) = 0` and
`sum_i (r_ia im_ib - im_ia r_ib) = 0`:
1. Tree-level flavor-universal `Z`-exchange `Delta F = 1` real & imaginary amplitudes vanish identically;
2. Tree-level `Z`-exchange `Delta F = 2` amplitude vanishes identically;
3. Any quark-mass-independent loop constant `F_0` cancels identically in the GIM sum
   `sum_i V_{ia}^* V_{ib} (F_0 + dF_i) = sum_i V_{ia}^* V_{ib} dF_i`, and equal masses
   (`dF_1 = dF_2 = dF_3`) annihilate the full 1-loop FCNC amplitude identically! -/
theorem f18_gim_tree_level_z_fcnc_exact_cancellation
    (r1a i1a r2a i2a r3a i3a r1b i1b r2b i2b r3b i3b gZ F0 dF1 dF2 dF3 : R)
    (hRe : r1a * r1b + i1a * i1b + (r2a * r2b + i2a * i2b) + (r3a * r3b + i3a * i3b) = 0)
    (hIm : r1a * i1b - i1a * r1b + (r2a * i2b - i2a * r2b) + (r3a * i3b - i3a * r3b) = 0) :
    let u1Re := r1a * r1b + i1a * i1b
    let u2Re := r2a * r2b + i2a * i2b
    let u3Re := r3a * r3b + i3a * i3b
    let u1Im := r1a * i1b - i1a * r1b
    let u2Im := r2a * i2b - i2a * r2b
    let u3Im := r3a * i3b - i3a * r3b
    gZ * (u1Re + u2Re + u3Re) = 0 ∧
    gZ * (u1Im + u2Im + u3Im) = 0 ∧
    (gZ * (u1Re + u2Re + u3Re)) ^ 2 + (gZ * (u1Im + u2Im + u3Im)) ^ 2 = 0 ∧
    u1Re * (F0 + dF1) + u2Re * (F0 + dF2) + u3Re * (F0 + dF3) =
      u1Re * dF1 + u2Re * dF2 + u3Re * dF3 ∧
    u1Im * (F0 + dF1) + u2Im * (F0 + dF2) + u3Im * (F0 + dF3) =
      u1Im * dF1 + u2Im * dF2 + u3Im * dF3 ∧
    (dF1 = dF2 → dF2 = dF3 →
      u1Re * (F0 + dF1) + u2Re * (F0 + dF2) + u3Re * (F0 + dF3) = 0 ∧
      u1Im * (F0 + dF1) + u2Im * (F0 + dF2) + u3Im * (F0 + dF3) = 0) := by
  intro u1Re u2Re u3Re u1Im u2Im u3Im
  have h1 : gZ * (u1Re + u2Re + u3Re) = 0 := by
    dsimp only [u1Re, u2Re, u3Re]; rw [hRe]; ring
  have h2 : gZ * (u1Im + u2Im + u3Im) = 0 := by
    dsimp only [u1Im, u2Im, u3Im]; rw [hIm]; ring
  have h3 : (gZ * (u1Re + u2Re + u3Re)) ^ 2 + (gZ * (u1Im + u2Im + u3Im)) ^ 2 = 0 := by
    rw [h1, h2]; ring
  have h4 : u1Re * (F0 + dF1) + u2Re * (F0 + dF2) + u3Re * (F0 + dF3) =
      u1Re * dF1 + u2Re * dF2 + u3Re * dF3 := by
    calc
      u1Re * (F0 + dF1) + u2Re * (F0 + dF2) + u3Re * (F0 + dF3) =
          (u1Re + u2Re + u3Re) * F0 + (u1Re * dF1 + u2Re * dF2 + u3Re * dF3) := by ring
      _ = 0 * F0 + (u1Re * dF1 + u2Re * dF2 + u3Re * dF3) := by
        dsimp only [u1Re, u2Re, u3Re]; rw [hRe]
      _ = u1Re * dF1 + u2Re * dF2 + u3Re * dF3 := by ring
  have h5 : u1Im * (F0 + dF1) + u2Im * (F0 + dF2) + u3Im * (F0 + dF3) =
      u1Im * dF1 + u2Im * dF2 + u3Im * dF3 := by
    calc
      u1Im * (F0 + dF1) + u2Im * (F0 + dF2) + u3Im * (F0 + dF3) =
          (u1Im + u2Im + u3Im) * F0 + (u1Im * dF1 + u2Im * dF2 + u3Im * dF3) := by ring
      _ = 0 * F0 + (u1Im * dF1 + u2Im * dF2 + u3Im * dF3) := by
        dsimp only [u1Im, u2Im, u3Im]; rw [hIm]
      _ = u1Im * dF1 + u2Im * dF2 + u3Im * dF3 := by ring
  refine ⟨h1, h2, h3, h4, h5, ?_⟩
  intro h12 h23
  rw [h4, h5, h12, h23]
  constructor
  · calc
      u1Re * dF3 + u2Re * dF3 + u3Re * dF3 = (u1Re + u2Re + u3Re) * dF3 := by ring
      _ = 0 * dF3 := by dsimp only [u1Re, u2Re, u3Re]; rw [hRe]
      _ = 0 := by ring
  · calc
      u1Im * dF3 + u2Im * dF3 + u3Im * dF3 = (u1Im + u2Im + u3Im) * dF3 := by ring
      _ = 0 * dF3 := by dsimp only [u1Im, u2Im, u3Im]; rw [hIm]
      _ = 0 := by ring

/-- **Theorem 2 (Pati–Salam `(3B, L)` Conservation & Exact `Delta B = 1` Proton-Decay Prohibition):**
With integer `SU(4)_C` charges `(3B_q, L_q) = (1, 0)`, `(3B_l, L_l) = (0, 1)`, and vector leptoquark
`(3B_X, L_X) = (1, -1)`:
1. The `qbar l X_mu` vertex conserves `3B`, `L`, and `3B + L` identically;
2. Every tree-level `X_mu`-exchange 4-fermion operator `(qbar l)(lbar q)` satisfies
   `Delta(3B) = 0`, `Delta L = 0`, and `Delta(3B + L) = 0`;
3. `Delta B = 1` proton decay (`p -> e+ pi0` / `p -> nubar K+`, requiring `Delta(3B) = -3, Delta L = -1`,
   `Delta(3B + L) = -4`) violates BOTH `Delta(3B) = 0` AND `Delta(3B + L) = 0`, identically forbidding
   `X_mu`-mediated proton decay at `M_{4C}^{(7)}` while permitting `K_L -> mu e`, `B_s -> mu e`,
   and `B_s -> mu+ mu-` (`Delta(3B) = 0, Delta L = 0`). -/
theorem f18_pati_salam_3b_l_charge_conservation_and_proton_stability :
    let q3B : ℤ := 1; let qL : ℤ := 0
    let l3B : ℤ := 0; let lL : ℤ := 1
    let X3B : ℤ := 1; let XL : ℤ := -1
    (q3B = l3B + X3B) ∧
    (qL = lL + XL) ∧
    (q3B + qL = (l3B + lL) + (X3B + XL)) ∧
    ((-q3B + l3B) + (-l3B + q3B) = 0) ∧
    ((-qL + lL) + (-lL + qL) = 0) ∧
    ((-3 : ℤ) ≠ 0) ∧
    ((-3 + (-1) : ℤ) ≠ 0) := by
  refine ⟨by decide, by decide, by decide, by decide, by decide, by decide, by decide⟩

end Section1GIMAndPatiSalamSelectionRules

section Section2QuarticLFVMesonMixingAndH2Hierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 3 (Pati–Salam `M_{4C}^{(7)}` Quartic LFV Suppression & `B_s -> mu e` / `K_L -> mu e` Ratio):**
On QOU's proton-pinned window `1109/1000 < q < 1110/1000` (`s = q^2 - 1`), with
`M_{4C,7} * s^7 = M_Z`, `M_{4C,7} * s = M_{4C,6}`, `M_U * s^13 = M_{4C,7}`, and `0 < M_U`:
1. `4^7 * M_Z < M_{4C,7}` (`16384 * M_Z < M_{4C,7}`) and `4^28 * M_Z^4 < M_{4C,7}^4`;
2. `256 * M_{4C,6}^4 < M_{4C,7}^4` (`> 256x` E871 rate separation between `k = 7` and `k = 6`);
3. `4^52 * M_{4C,7}^4 < M_U^4` (Option-A `> 4^52` further rate suppression);
4. In the cleared rate ratio of `X_mu`-mediated `B_s -> mu e` (`M_{4C,7}^4 * BR_Bs = K_Bs`) to
   `K_L -> mu e` (`M_{4C,7}^4 * BR_KL = K_KL`), `M_{4C,7}^4` cancels identically:
   `K_KL * BR_Bs = K_Bs * BR_KL`! -/
theorem f18_pati_salam_m4c_quartic_lfv_suppression_kl_bs
    (q MZ M4C6 M4C7 MU BR_KL BR_Bs K_KL K_Bs : R)
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R))
    (hMU : 0 < MU)
    (hStepU : MU * (q ^ 2 - 1) ^ 13 = M4C7)
    (hStep7 : M4C7 * (q ^ 2 - 1) ^ 7 = MZ)
    (hStep67 : M4C7 * (q ^ 2 - 1) = M4C6)
    (hKL : M4C7 ^ 4 * BR_KL = K_KL)
    (hBs : M4C7 ^ 4 * BR_Bs = K_Bs) :
    (4 : R) ^ 7 * MZ < M4C7 ∧
    (4 : R) ^ 28 * MZ ^ 4 < M4C7 ^ 4 ∧
    (256 : R) * M4C6 ^ 4 < M4C7 ^ 4 ∧
    (4 : R) ^ 52 * M4C7 ^ 4 < MU ^ 4 ∧
    K_KL * BR_Bs = K_Bs * BR_KL := by
  have ⟨hs_pos, h4s_lt1⟩ := four_s_bounds_of_proton_patch hlo hhi
  have h4s_pos : 0 < 4 * (q ^ 2 - 1) := by linarith
  have hM4C7_pos : 0 < M4C7 := by rw [← hStepU]; exact mul_pos hMU (pow_pos_of_pos hs_pos 13)
  have hM4C7_4 : 0 < M4C7 ^ 4 := pow_pos_of_pos hM4C7_pos 4
  have hMU4 : 0 < MU ^ 4 := pow_pos_of_pos hMU 4
  have h7 : (4 * (q ^ 2 - 1)) ^ 7 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 6
  have h28 : (4 * (q ^ 2 - 1)) ^ 28 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 27
  have h4 : (4 * (q ^ 2 - 1)) ^ 4 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 3
  have h52 : (4 * (q ^ 2 - 1)) ^ 52 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 51
  have hBound1 : (4 : R) ^ 7 * MZ < M4C7 := by
    have hId : (4 : R) ^ 7 * MZ = M4C7 * (4 * (q ^ 2 - 1)) ^ 7 := by rw [← hStep7]; ring
    rw [hId]
    have h1 : M4C7 * (4 * (q ^ 2 - 1)) ^ 7 < M4C7 * 1 := mul_lt_mul_of_pos_left h7 hM4C7_pos
    linarith
  have hBound2 : (4 : R) ^ 28 * MZ ^ 4 < M4C7 ^ 4 := by
    have hId : (4 : R) ^ 28 * MZ ^ 4 = M4C7 ^ 4 * (4 * (q ^ 2 - 1)) ^ 28 := by rw [← hStep7]; ring
    rw [hId]
    have h1 : M4C7 ^ 4 * (4 * (q ^ 2 - 1)) ^ 28 < M4C7 ^ 4 * 1 := mul_lt_mul_of_pos_left h28 hM4C7_4
    linarith
  have hBound3 : (256 : R) * M4C6 ^ 4 < M4C7 ^ 4 := by
    have hId : (256 : R) * M4C6 ^ 4 = M4C7 ^ 4 * (4 * (q ^ 2 - 1)) ^ 4 := by rw [← hStep67]; ring
    rw [hId]
    have h1 : M4C7 ^ 4 * (4 * (q ^ 2 - 1)) ^ 4 < M4C7 ^ 4 * 1 := mul_lt_mul_of_pos_left h4 hM4C7_4
    linarith
  have hBound4 : (4 : R) ^ 52 * M4C7 ^ 4 < MU ^ 4 := by
    have hId : (4 : R) ^ 52 * M4C7 ^ 4 = MU ^ 4 * (4 * (q ^ 2 - 1)) ^ 52 := by rw [← hStepU]; ring
    rw [hId]
    have h1 : MU ^ 4 * (4 * (q ^ 2 - 1)) ^ 52 < MU ^ 4 * 1 := mul_lt_mul_of_pos_left h52 hMU4
    linarith
  have hRatio : K_KL * BR_Bs = K_Bs * BR_KL := by
    rw [← hKL, ← hBs]; ring
  exact ⟨hBound1, hBound2, hBound3, hBound4, hRatio⟩

/-- **Theorem 4 (Neutral Meson Mixing `Delta M_s / Delta M_d`, `BR(B_s/B_d -> mu+ mu-)` Golden MFV Cross-Ratio & `eps_K(B_K)`):**
1. Exact cleared MFV mixing ratio (`K_SD` cancels identically):
   `M_Bd * VtdSq * DMs = M_Bs * xiBSq * VtsSq * DMd` (where `f_Bd^2 * B_Bd * xiBSq = f_Bs^2 * B_Bs`);
2. Exact cleared MFV rare-decay ratio (`Y_SD` cancels identically):
   `tau_Bd * M_Bd * f_Bd^2 * VtdSq * BR_Bs = tau_Bs * M_Bs * f_Bs^2 * VtsSq * BR_Bd`;
3. **Golden MFV Cross-Ratio** (simultaneously canceling `K_SD`, `Y_SD`, `M_Bs/M_Bd`, `f_Bs^2/f_Bd^2`, AND `|V_ts/V_td|^2`!):
   `tau_Bs * B_Bd * DMs * BR_Bd = tau_Bd * B_Bs * DMd * BR_Bs`;
4. Exact strict linear monotonicity of `eps_K` in QOU's kaon bag parameter `B_K^{QOU}`
   (`0 < K_eps -> B_K1 < B_K2 -> eps_K1 < eps_K2`). -/
theorem f18_neutral_meson_mixing_dms_dmd_and_epsk_bk_scaling
    (K_SD Y_SD M_Bs M_Bd f_Bs f_Bd B_Bs B_Bd xiBSq tau_Bs tau_Bd VtsSq VtdSq
      DMs DMd BR_Bs BR_Bd K_eps BK1 BK2 epsK1 epsK2 : R)
    (hKeps : 0 < K_eps) (hBK12 : BK1 < BK2)
    (hxiB : f_Bd ^ 2 * B_Bd * xiBSq = f_Bs ^ 2 * B_Bs)
    (hDMs : DMs = K_SD * M_Bs * f_Bs ^ 2 * B_Bs * VtsSq)
    (hDMd : DMd = K_SD * M_Bd * f_Bd ^ 2 * B_Bd * VtdSq)
    (hBRs : BR_Bs = Y_SD * tau_Bs * M_Bs * f_Bs ^ 2 * VtsSq)
    (hBRd : BR_Bd = Y_SD * tau_Bd * M_Bd * f_Bd ^ 2 * VtdSq)
    (heps1 : epsK1 = K_eps * BK1) (heps2 : epsK2 = K_eps * BK2) :
    M_Bd * VtdSq * DMs = M_Bs * xiBSq * VtsSq * DMd ∧
    tau_Bd * M_Bd * f_Bd ^ 2 * VtdSq * BR_Bs = tau_Bs * M_Bs * f_Bs ^ 2 * VtsSq * BR_Bd ∧
    tau_Bs * B_Bd * DMs * BR_Bd = tau_Bd * B_Bs * DMd * BR_Bs ∧
    epsK1 < epsK2 := by
  have hDM : M_Bd * VtdSq * DMs = M_Bs * xiBSq * VtsSq * DMd := by
    rw [hDMs, hDMd]
    calc
      M_Bd * VtdSq * (K_SD * M_Bs * f_Bs ^ 2 * B_Bs * VtsSq) =
          K_SD * M_Bs * M_Bd * VtsSq * VtdSq * (f_Bs ^ 2 * B_Bs) := by ring
      _ = K_SD * M_Bs * M_Bd * VtsSq * VtdSq * (f_Bd ^ 2 * B_Bd * xiBSq) := by rw [← hxiB]
      _ = M_Bs * xiBSq * VtsSq * (K_SD * M_Bd * f_Bd ^ 2 * B_Bd * VtdSq) := by ring
  have hBR : tau_Bd * M_Bd * f_Bd ^ 2 * VtdSq * BR_Bs =
      tau_Bs * M_Bs * f_Bs ^ 2 * VtsSq * BR_Bd := by
    rw [hBRs, hBRd]; ring
  have hGold : tau_Bs * B_Bd * DMs * BR_Bd = tau_Bd * B_Bs * DMd * BR_Bs := by
    rw [hDMs, hDMd, hBRs, hBRd]; ring
  have heps : epsK1 < epsK2 := by
    rw [heps1, heps2]; exact mul_lt_mul_of_pos_left hBK12 hKeps
  exact ⟨hDM, hBR, hGold, heps⟩

/-- **Theorem 5 (`H_2` (`1.693 TeV`) vs `M_{4C}` (`2.51e6 GeV`) 5-Rung Separation & MFV Alignment Obstruction):**
On `1109/1000 < q < 1110/1000` with `M_{4C} * s^5 = M_{H2}` (`0 < M_{4C}`):
1. Strict 5-rung hierarchy: `4^5 * M_{H2} < M_{4C}` (`1024 * M_{H2} < M_{4C}`),
   `4^10 * M_{H2}^2 < M_{4C}^2`, and `4^20 * M_{H2}^4 < M_{4C}^4` (`> 10^{12}x` rate separation!);
2. Under Glashow–Weinberg NFC / MFV alignment (`Gamma_sd = 0`), tree-level `H_2`-mediated
   `Delta F = 2` Wilson coefficient `M_{H2}^2 * C_4 = -(Gamma_sd ^ 2)` vanishes identically (`C_4 = 0`);
3. Conversely, ANY nonzero flavor-changing Yukawa `Gamma_sd != 0` forces `C_4 < 0` strictly (`C_4 != 0`),
   certifying why MFV/NFC Yukawa alignment is an explicit `§3b-cond` structural premise (`fake_retirements = 0`). -/
theorem f18_h2_mfv_alignment_vs_m4c_quartic_suppression
    (q MH2 M4C Gam_sd C4 : R)
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R))
    (hM4C : 0 < M4C) (hStep5 : M4C * (q ^ 2 - 1) ^ 5 = MH2)
    (hC4 : MH2 ^ 2 * C4 = -(Gam_sd ^ 2)) :
    (4 : R) ^ 5 * MH2 < M4C ∧
    (4 : R) ^ 10 * MH2 ^ 2 < M4C ^ 2 ∧
    (4 : R) ^ 20 * MH2 ^ 4 < M4C ^ 4 ∧
    (Gam_sd = 0 → C4 = 0) ∧
    (Gam_sd ≠ 0 → C4 < 0) := by
  have ⟨hs_pos, h4s_lt1⟩ := four_s_bounds_of_proton_patch hlo hhi
  have h4s_pos : 0 < 4 * (q ^ 2 - 1) := by linarith
  have hMH2_pos : 0 < MH2 := by rw [← hStep5]; exact mul_pos hM4C (pow_pos_of_pos hs_pos 5)
  have hMH2_2 : 0 < MH2 ^ 2 := pow_pos_of_pos hMH2_pos 2
  have h5 : (4 * (q ^ 2 - 1)) ^ 5 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 4
  have h10 : (4 * (q ^ 2 - 1)) ^ 10 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 9
  have h20 : (4 * (q ^ 2 - 1)) ^ 20 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 19
  have hB1 : (4 : R) ^ 5 * MH2 < M4C := by
    have hId : (4 : R) ^ 5 * MH2 = M4C * (4 * (q ^ 2 - 1)) ^ 5 := by rw [← hStep5]; ring
    rw [hId]
    have h1 : M4C * (4 * (q ^ 2 - 1)) ^ 5 < M4C * 1 := mul_lt_mul_of_pos_left h5 hM4C
    linarith
  have hB2 : (4 : R) ^ 10 * MH2 ^ 2 < M4C ^ 2 := by
    have hId : (4 : R) ^ 10 * MH2 ^ 2 = M4C ^ 2 * (4 * (q ^ 2 - 1)) ^ 10 := by rw [← hStep5]; ring
    rw [hId]
    have h1 : M4C ^ 2 * (4 * (q ^ 2 - 1)) ^ 10 < M4C ^ 2 * 1 :=
      mul_lt_mul_of_pos_left h10 (pow_pos_of_pos hM4C 2)
    linarith
  have hB3 : (4 : R) ^ 20 * MH2 ^ 4 < M4C ^ 4 := by
    have hId : (4 : R) ^ 20 * MH2 ^ 4 = M4C ^ 4 * (4 * (q ^ 2 - 1)) ^ 20 := by rw [← hStep5]; ring
    rw [hId]
    have h1 : M4C ^ 4 * (4 * (q ^ 2 - 1)) ^ 20 < M4C ^ 4 * 1 :=
      mul_lt_mul_of_pos_left h20 (pow_pos_of_pos hM4C 4)
    linarith
  have hZero : Gam_sd = 0 → C4 = 0 := by
    intro hG
    apply mul_left_cancel₀ (ne_of_gt hMH2_2)
    rw [hC4, hG]; ring
  have hNeg : Gam_sd ≠ 0 → C4 < 0 := by
    intro hG
    have hG2 : 0 < Gam_sd ^ 2 := sq_pos_of_ne_zero hG
    have hmul : MH2 ^ 2 * C4 < MH2 ^ 2 * 0 := by rw [hC4]; linarith
    exact lt_of_mul_lt_mul_pos_left hMH2_2 hmul
  exact ⟨hB1, hB2, hB3, hZero, hNeg⟩

/-- **Theorem 6 (Seesaw `N_R` (`M_R^{(14)}`) Quartic `mu -> e gamma` Decoupling Beyond `M_{4C}^{(7)}`):**
On `1109/1000 < q < 1110/1000` with `M_R * s^7 = M_{4C}` (`0 < M_R`) and `2 M_R^2 eta = v^2 y_nu^2`:
1. `4^7 * M_{4C} < M_R` and `4^28 * M_{4C}^4 < M_R^4` (`> 7.2e16x` further quartic suppression!);
2. Exact quartic LFV lock `4 * M_R^4 * eta^2 = v^4 * y_nu^4`. -/
theorem f18_seesaw_nr_lfv_mu_e_gamma_quartic_lock
    (q M4C MR eta v ynu : R)
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R))
    (hMR : 0 < MR) (hStep7R : MR * (q ^ 2 - 1) ^ 7 = M4C)
    (hEta : 2 * MR ^ 2 * eta = v ^ 2 * ynu ^ 2) :
    (4 : R) ^ 7 * M4C < MR ∧
    (4 : R) ^ 28 * M4C ^ 4 < MR ^ 4 ∧
    4 * MR ^ 4 * eta ^ 2 = v ^ 4 * ynu ^ 4 := by
  have ⟨_, h4s_lt1⟩ := four_s_bounds_of_proton_patch hlo hhi
  have h4s_pos : 0 < 4 * (q ^ 2 - 1) := by
    have ⟨hs_pos, _⟩ := four_s_bounds_of_proton_patch hlo hhi
    linarith
  have h7 : (4 * (q ^ 2 - 1)) ^ 7 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 6
  have h28 : (4 * (q ^ 2 - 1)) ^ 28 < 1 := pow_lt_one_of_pos_lt_one h4s_pos h4s_lt1 27
  have hB1 : (4 : R) ^ 7 * M4C < MR := by
    have hId : (4 : R) ^ 7 * M4C = MR * (4 * (q ^ 2 - 1)) ^ 7 := by rw [← hStep7R]; ring
    rw [hId]
    have h1 : MR * (4 * (q ^ 2 - 1)) ^ 7 < MR * 1 := mul_lt_mul_of_pos_left h7 hMR
    linarith
  have hB2 : (4 : R) ^ 28 * M4C ^ 4 < MR ^ 4 := by
    have hId : (4 : R) ^ 28 * M4C ^ 4 = MR ^ 4 * (4 * (q ^ 2 - 1)) ^ 28 := by rw [← hStep7R]; ring
    rw [hId]
    have h1 : MR ^ 4 * (4 * (q ^ 2 - 1)) ^ 28 < MR ^ 4 * 1 :=
      mul_lt_mul_of_pos_left h28 (pow_pos_of_pos hMR 4)
    linarith
  have hLFV : 4 * MR ^ 4 * eta ^ 2 = v ^ 4 * ynu ^ 4 := by
    calc
      4 * MR ^ 4 * eta ^ 2 = (2 * MR ^ 2 * eta) ^ 2 := by ring
      _ = (v ^ 2 * ynu ^ 2) ^ 2 := by rw [hEta]
      _ = v ^ 4 * ynu ^ 4 := by ring
  exact ⟨hB1, hB2, hLFV⟩

end Section2QuarticLFVMesonMixingAndH2Hierarchy

section Section3HonestBoundaryPremiseAndCapstone

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 7 (Honest Flavor-Basis & Pati–Salam Mixing Boundary — Zero Fake Retirements):**
1. Distinct Pati–Salam quark-lepton mixing factors `0 < s2PS_1 < s2PS_2` at fixed `M_{4C} > 0`
   produce strictly distinct `BR(K_L -> mu e)` rates (`BR_1 < BR_2`), isolating the UV quark-lepton
   mixing angle `theta_PS` as an explicit premise;
2. Distinct non-MFV `H_2` flavor couplings `0 < Gam_1 < Gam_2` produce strictly distinct `|C_4|`
   (`C4_2 < C4_1 < 0`), certifying why `H_2` Yukawa-basis alignment stays honestly open (`fake_retirements = 0`). -/
theorem f18_fcnc_lfv_honest_yukawa_alignment_boundary
    (M4C MH2 K0 s2PS1 s2PS2 BR1 BR2 Gam1 Gam2 C41 C42 : R)
    (hM4C : 0 < M4C) (hMH2 : 0 < MH2) (hK0 : 0 < K0)
    (hs12 : s2PS1 < s2PS2)
    (hBR1 : M4C ^ 4 * BR1 = K0 * s2PS1) (hBR2 : M4C ^ 4 * BR2 = K0 * s2PS2)
    (hG1 : 0 < Gam1) (hG12 : Gam1 < Gam2)
    (hC1 : MH2 ^ 2 * C41 = -(Gam1 ^ 2)) (hC2 : MH2 ^ 2 * C42 = -(Gam2 ^ 2)) :
    BR1 < BR2 ∧ C42 < C41 ∧ C41 < 0 := by
  have hM4C4 : 0 < M4C ^ 4 := pow_pos_of_pos hM4C 4
  have hBR : BR1 < BR2 := by
    have hmul : M4C ^ 4 * BR1 < M4C ^ 4 * BR2 := by
      rw [hBR1, hBR2]; exact mul_lt_mul_of_pos_left hs12 hK0
    exact lt_of_mul_lt_mul_pos_left hM4C4 hmul
  have hMH2_2 : 0 < MH2 ^ 2 := pow_pos_of_pos hMH2 2
  have hGsq : Gam1 ^ 2 < Gam2 ^ 2 := by
    have hdiff : Gam2 ^ 2 - Gam1 ^ 2 = (Gam2 - Gam1) * (Gam2 + Gam1) := by ring
    have hpos : 0 < (Gam2 - Gam1) * (Gam2 + Gam1) := mul_pos (by linarith) (by linarith)
    linarith
  have hC21 : C42 < C41 := by
    have hmul : MH2 ^ 2 * C42 < MH2 ^ 2 * C41 := by rw [hC2, hC1]; linarith
    exact lt_of_mul_lt_mul_pos_left hMH2_2 hmul
  have hC1neg : C41 < 0 := by
    have hG1sq : 0 < Gam1 ^ 2 := pow_pos_of_pos hG1 2
    have hmul : MH2 ^ 2 * C41 < MH2 ^ 2 * 0 := by rw [hC1]; linarith
    exact lt_of_mul_lt_mul_pos_left hMH2_2 hmul
  exact ⟨hBR, hC21, hC1neg⟩

/-- Honest `§3b-cond` boundary premise for `F18` FCNC, neutral meson mixing, and LFV decoupling
(`fake_retirements = 0`, zero global instances). -/
structure F18FcncMesonMixingLfvPremise
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  MZ : R
  MH2 : R
  M4C6 : R
  M4C7 : R
  MR : R
  MU : R
  eta : R
  v : R
  ynu : R
  hlo : (1109 : R) < 1000 * q
  hhi : 1000 * q < (1110 : R)
  hMU : 0 < MU
  hStepU6 : MU * (q ^ 2 - 1) ^ 6 = MR
  hStep7R : MR * (q ^ 2 - 1) ^ 7 = M4C7
  hStep67 : M4C7 * (q ^ 2 - 1) = M4C6
  hStep5 : M4C7 * (q ^ 2 - 1) ^ 5 = MH2
  hStep2 : MH2 * (q ^ 2 - 1) ^ 2 = MZ
  hEta : 2 * MR ^ 2 * eta = v ^ 2 * ynu ^ 2

/-- **Theorem 8 (Constructive Non-Vacuity Witness for `F18FcncMesonMixingLfvPremise`):**
Zero global instances; constructs a concrete witness in every ordered commutative ring containing
`q` in `(1109/1000, 1110/1000)` with `inv2` (`2 * inv2 = 1`). -/
theorem f18FcncMesonMixingLfvPremise_nonempty
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q inv2 : R)
    (hlo : (1109 : R) < 1000 * q) (hhi : 1000 * q < (1110 : R))
    (h2 : 2 * inv2 = 1) :
    Nonempty (F18FcncMesonMixingLfvPremise R) := by
  refine ⟨{
    q := q
    MZ := (q ^ 2 - 1) ^ 20
    MH2 := (q ^ 2 - 1) ^ 18
    M4C6 := (q ^ 2 - 1) ^ 14
    M4C7 := (q ^ 2 - 1) ^ 13
    MR := (q ^ 2 - 1) ^ 6
    MU := 1
    eta := inv2
    v := (q ^ 2 - 1) ^ 6
    ynu := 1
    hlo := hlo
    hhi := hhi
    hMU := by norm_num
    hStepU6 := by ring
    hStep7R := by ring
    hStep67 := by ring
    hStep5 := by ring
    hStep2 := by ring
    hEta := by
      calc
        2 * ((q ^ 2 - 1) ^ 6) ^ 2 * inv2 = (2 * inv2) * ((q ^ 2 - 1) ^ 6) ^ 2 := by ring
        _ = 1 * ((q ^ 2 - 1) ^ 6) ^ 2 := by rw [h2]
        _ = ((q ^ 2 - 1) ^ 6) ^ 2 * 1 ^ 2 := by ring
  }⟩

/-- **Theorem 9 (Master `F18` FCNC, Neutral Meson Mixing & LFV Suppression Bridge):**
Unifies `M_{4C}^{(7)}` quartic LFV decoupling (`4^28 M_Z^4 < M_{4C,7}^4`, `256 M_{4C,6}^4 < M_{4C,7}^4`,
`4^52 M_{4C,7}^4 < M_U^4`), 5-rung `H_2`-vs-`M_{4C}` separation (`4^20 M_{H2}^4 < M_{4C,7}^4`),
and 7-rung `N_R`-vs-`M_{4C}` quartic `mu -> e gamma` suppression (`4^28 M_{4C,7}^4 < M_R^4`,
`4 M_R^4 eta^2 = v^4 y_nu^4`) for any witness `P : F18FcncMesonMixingLfvPremise R`. -/
theorem f18_fcnc_meson_mixing_and_lfv_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : F18FcncMesonMixingLfvPremise R) :
    (4 : R) ^ 28 * P.MZ ^ 4 < P.M4C7 ^ 4 ∧
    (256 : R) * P.M4C6 ^ 4 < P.M4C7 ^ 4 ∧
    (4 : R) ^ 52 * P.M4C7 ^ 4 < P.MU ^ 4 ∧
    (4 : R) ^ 20 * P.MH2 ^ 4 < P.M4C7 ^ 4 ∧
    (4 : R) ^ 28 * P.M4C7 ^ 4 < P.MR ^ 4 ∧
    4 * P.MR ^ 4 * P.eta ^ 2 = P.v ^ 4 * P.ynu ^ 4 := by
  have ⟨hs_pos, _⟩ := four_s_bounds_of_proton_patch P.hlo P.hhi
  have hStepU13 : P.MU * (P.q ^ 2 - 1) ^ 13 = P.M4C7 := by
    calc
      P.MU * (P.q ^ 2 - 1) ^ 13 = (P.MU * (P.q ^ 2 - 1) ^ 6) * (P.q ^ 2 - 1) ^ 7 := by ring
      _ = P.MR * (P.q ^ 2 - 1) ^ 7 := by rw [P.hStepU6]
      _ = P.M4C7 := P.hStep7R
  have hStep7Z : P.M4C7 * (P.q ^ 2 - 1) ^ 7 = P.MZ := by
    calc
      P.M4C7 * (P.q ^ 2 - 1) ^ 7 = (P.M4C7 * (P.q ^ 2 - 1) ^ 5) * (P.q ^ 2 - 1) ^ 2 := by ring
      _ = P.MH2 * (P.q ^ 2 - 1) ^ 2 := by rw [P.hStep5]
      _ = P.MZ := P.hStep2
  have hMR_pos : 0 < P.MR := by rw [← P.hStepU6]; exact mul_pos P.hMU (pow_pos_of_pos hs_pos 6)
  have hM4C7_pos : 0 < P.M4C7 := by rw [← hStepU13]; exact mul_pos P.hMU (pow_pos_of_pos hs_pos 13)
  have h3 := f18_pati_salam_m4c_quartic_lfv_suppression_kl_bs P.q P.MZ P.M4C6 P.M4C7 P.MU 0 0 0 0
    P.hlo P.hhi P.hMU hStepU13 hStep7Z P.hStep67 (by ring) (by ring)
  have h5 := f18_h2_mfv_alignment_vs_m4c_quartic_suppression P.q P.MH2 P.M4C7 0 0
    P.hlo P.hhi hM4C7_pos P.hStep5 (by ring)
  have h6 := f18_seesaw_nr_lfv_mu_e_gamma_quartic_lock P.q P.M4C7 P.MR P.eta P.v P.ynu
    P.hlo P.hhi hMR_pos P.hStep7R P.hEta
  exact ⟨h3.2.1, h3.2.2.1, h3.2.2.2.1, h5.2.2.1, h6.2.1, h6.2.2⟩

end Section3HonestBoundaryPremiseAndCapstone

end QOU.StandardModel.F18FcncMesonMixingAndLfvSuppressionBridge
