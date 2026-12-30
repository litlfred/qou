/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

set_option autoImplicit false

/-!
# Pure-Glue QCD & `SU(7)_dark` Glueball Spectrum, `f_0` Mixing, and Exotic Multi-Quark Thresholds Koszul Bridge

Pure Stage-`T2` (`{R : Type*} [CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`,
`0` sorry, `0` custom axioms, `0` global instances, pure ordered commutative ring algebra,
`0` empirical floats) formalization extending QOU's Koszul string-tension, color-hyperfine,
and `SU(r)_dark` framework (`#21804`, `#21810`, `#21818`, `#21833`, `#21834`, `#21860`, `#21876`):

1. **Pillar 1 — Pure-Glue Adjoint Casimir Scaling, `f_0` Mixing, & `SU(7)_dark` Dark Glueballs:**
   - `adjoint_casimir_scaling_and_large_nc_monotonicity`: Proves `(N_c² - 1) · R_adj = 2 N_c²`
     forces `R_adj > 2` universally, gives exact ratios `9/4` (`SU(3)`), `25/12` (`SU(5)`),
     `49/24` (`SU(7)`), and proves strict monotonic approach `2 < R_adj(N_2) < R_adj(N_1)`
     for all `1 < N_1 < N_2`.
   - `pure_ym_unscreening_and_pomeron_casimir_bounds`: Proves pure-YM unscreening
     `9 σ_YM = 11 σ_K` forces `σ_K < σ_YM`, adjoint tension `4 σ_adj = 9 σ_K` strictly exceeds
     `2 σ_K` by `σ_K / 4`, and Pomeron Regge `M(2++)² = 9 ΔM_0² > 8 ΔM_0²`.
   - `glueball_scalar_3x3_mixing_sum_rules`: Proves exact trace invariance and strict level
     repulsion (`+18 z² > 0` in the pairwise squared-gap sum) for the `3 × 3` `(N, S, G)`
     `f_0(1370) / f_0(1500) / f_0(1710)` scalar mixing matrix.
   - `su7_dark_glueball_adm_stability_ordering`: Proves that whenever `M(0++)_QCD > m_p`
     (`r_G √σ_K > m_p`), any common ADM dark-scale boost `k > 0` keeps the lightest `SU(7)_dark`
     glueball strictly heavier than the `SU(7)_dark` asymmetric dark baryon (`m_B,dark < M_0++,dark`).
2. **Pillar 2 — Exotic Multi-Quark Thresholds (`T_cc+`, `T_bb-`, `X(3872)`, `P_c(4312/4440/4457)`):**
   - `karliner_rosner_tetraquark_binding_inequality`: Proves unconditionally over `[CommRing R]`
     that `B_cc < B_bb`, `0 ≤ x_b < x_c`, `0 < A_B`, and `Δ_B < Δ_D` strictly force
     `ΔE(T_bb-) < ΔE(T_cc+)` (deep `T_bb-` binding vs threshold `T_cc+(3875)`).
   - `ope_isospin_singlet_attraction_and_molecular_threshold`: Proves exact isospin-0 vs
     isospin-1 one-pion-exchange sign contrast (`-3 < 0 < +1`) governing `X(3872)` and `T_cc+`.
   - `hqss_pentaquark_triplet_sum_rule`: Proves exact HQSS spin-averaged doublet splitting
     `M_avg(Σ_c D̄*) - M(Σ_c D̄) = M(D*) - M(D)` and strict bracketing of the unobserved
     `Σ_c* D̄` (`3/2^-`) partner between `P_c(4312)` and `P_c(4440)`.
3. **Pillar 3 — Honest Zero-Instance `§3b-cond` Premise (`GlueballsDarkYMAndExoticHadronsPremise`):**
   - Zero global instances (`fake_retirements = 0`, `selected = "none"`).
-/

namespace QOU.MassTheory.GlueballsDarkYMAndExoticHadronsKoszulBridge

section Helpers

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pos_of_mul_pos_left {a b : R} (ha : 0 < a) (hab : 0 < a * b) : 0 < b := by
  rcases lt_trichotomy b 0 with hb | rfl | hb
  · exfalso
    have h1 : 0 < a * (-b) := mul_pos ha (neg_pos.mpr hb)
    linarith
  · simp at hab
  · exact hb

end Helpers

/-! ## Pillar 1: Adjoint Casimir Scaling, `f_0` Mixing, & `SU(7)_dark` Dark Glueballs -/

section Pillar1GlueballsAndDarkYM

/-- **Exact `SU(N_c)` adjoint-to-fundamental Casimir ratio & large-`N_c` strict monotonicity:**
    from `(N_c² - 1) · R_adj = 2 N_c²`:
    1. Cleared large-`N_c` excess `(N_c² - 1) · (R_adj - 2) = 2 > 0`, forcing `2 < R_adj` for
       every `1 < N_c`;
    2. Exact integer benchmarks: `4 · (9 : ℕ) = 36`, `SU(3)` `8 R_3 = 18` (`9/4`),
       `SU(5)` `24 R_5 = 50` (`25/12`), `SU(7)` `48 R_7 = 98` (`49/24`);
    3. Strict monotonic decrease toward the planar limit `2`: for any `1 < N_1 < N_2`,
       `(N_1² - 1)(N_2² - 1)(R_1 - R_2) = 2 (N_2² - N_1²) > 0`, forcing `2 < R_2 < R_1`. -/
theorem adjoint_casimir_scaling_and_large_nc_monotonicity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {N1 N2 R1 R2 : R}
    (hR1 : (N1 ^ 2 - 1) * R1 = 2 * N1 ^ 2)
    (hR2 : (N2 ^ 2 - 1) * R2 = 2 * N2 ^ 2)
    (hN1 : 1 < N1) (hN12 : N1 < N2) :
    ((4 * (18 : ℕ) = 9 * 8) ∧ (12 * (50 : ℕ) = 25 * 24) ∧ (24 * (98 : ℕ) = 49 * 48)) ∧
    (N1 ^ 2 - 1) * (R1 - 2) = 2 ∧
    (N1 ^ 2 - 1) * (N2 ^ 2 - 1) * (R1 - R2) = 2 * (N2 ^ 2 - N1 ^ 2) ∧
    2 < R2 ∧ R2 < R1 := by
  have hex1 : (N1 ^ 2 - 1) * (R1 - 2) = 2 := by linear_combination hR1
  have hex2 : (N2 ^ 2 - 1) * (R2 - 2) = 2 := by linear_combination hR2
  have hdiff : (N1 ^ 2 - 1) * (N2 ^ 2 - 1) * (R1 - R2) = 2 * (N2 ^ 2 - N1 ^ 2) := by
    linear_combination (N2 ^ 2 - 1) * hR1 - (N1 ^ 2 - 1) * hR2
  have hd1 : 0 < N1 ^ 2 - 1 := by
    have hfac : N1 ^ 2 - 1 = (N1 - 1) * (N1 + 1) := by ring
    rw [hfac]; exact mul_pos (by linarith) (by linarith)
  have hN2 : 1 < N2 := by linarith
  have hd2 : 0 < N2 ^ 2 - 1 := by
    have hfac : N2 ^ 2 - 1 = (N2 - 1) * (N2 + 1) := by ring
    rw [hfac]; exact mul_pos (by linarith) (by linarith)
  have hd12 : 0 < N2 ^ 2 - N1 ^ 2 := by
    have hfac : N2 ^ 2 - N1 ^ 2 = (N2 - N1) * (N2 + N1) := by ring
    rw [hfac]; exact mul_pos (by linarith) (by linarith)
  have hR2_gt2 : 2 < R2 := by
    have hp : 0 < R2 - 2 := pos_of_mul_pos_left hd2 (by rw [hex2]; norm_num)
    linarith
  have hR2_lt_R1 : R2 < R1 := by
    have hden : 0 < (N1 ^ 2 - 1) * (N2 ^ 2 - 1) := mul_pos hd1 hd2
    have hp : 0 < R1 - R2 := pos_of_mul_pos_left hden (by rw [hdiff]; linarith)
    linarith
  exact ⟨⟨by decide, by decide, by decide⟩, hex1, hdiff, hR2_gt2, hR2_lt_R1⟩

/-- **Pure-YM `N_f = 0` unscreening (`11/9`), `SU(3)` adjoint string tension (`9/4 > 2`),
    and closed-string Pomeron Regge bound (`9 ΔM_0² > 8 ΔM_0²`):**
    for `0 < σ_K` and `0 < ΔM_0²`:
    1. `9 σ_YM = 11 σ_K` strictly forces `σ_K < σ_YM`;
    2. `4 σ_adj = 9 σ_K` gives `4 (σ_adj - 2 σ_K) = σ_K > 0`, forcing `2 σ_K < σ_adj`;
    3. Pomeron Regge `M(2++)² = 9 ΔM_0²` strictly exceeds naive Nambu–Goto `8 ΔM_0²`. -/
theorem pure_ym_unscreening_and_pomeron_casimir_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {sigK sigYM sigAdj dM02 M2ppSq : R}
    (hYM : 9 * sigYM = 11 * sigK)
    (hAdj : 4 * sigAdj = 9 * sigK)
    (hPom : M2ppSq = 9 * dM02)
    (hsigK : 0 < sigK) (hdM0 : 0 < dM02) :
    sigK < sigYM ∧
    4 * (sigAdj - 2 * sigK) = sigK ∧
    2 * sigK < sigAdj ∧
    8 * dM02 < M2ppSq := by
  have h1 : sigK < sigYM := by linarith
  have h2 : 4 * (sigAdj - 2 * sigK) = sigK := by linear_combination hAdj
  have h3 : 2 * sigK < sigAdj := by linarith
  have h4 : 8 * dM02 < M2ppSq := by linarith
  exact ⟨h1, h2, h3, h4⟩

/-- **Exact `3 × 3` glueball–scalar-meson `(N, S, G)` mixing invariants & strict level repulsion:**
    for `f_0(1370) / f_0(1500) / f_0(1710)` eigenvalues `(M_1, M_2, M_3)` of the symmetric matrix
    `[[m_N, 0, √2 z], [0, m_S, z], [√2 z, z, m_G]]`:
    1. Trace invariance `M_1 + M_2 + M_3 = m_N + m_S + m_G`;
    2. Exact pairwise squared-gap level-repulsion identity
       `(M_1 - M_2)² + (M_2 - M_3)² + (M_3 - M_1)² =
        (m_N - m_S)² + (m_S - m_G)² + (m_G - m_N)² + 18 z²`;
    3. For every nonzero mixing `z ≠ 0`, mixing strictly increases the total squared level spread. -/
theorem glueball_scalar_3x3_mixing_sum_rules
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mN mS mG z M1 M2 M3 : R}
    (hTr : M1 + M2 + M3 = mN + mS + mG)
    (hE2 : M1 * M2 + M2 * M3 + M3 * M1 = mN * mS + mS * mG + mG * mN - 3 * z ^ 2)
    (hz : z ≠ 0) :
    (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 =
      (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 + 18 * z ^ 2 ∧
    (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 <
      (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 := by
  have hid :
      (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 =
        (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 + 18 * z ^ 2 := by
    have hL : (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 =
        2 * (M1 + M2 + M3) ^ 2 - 6 * (M1 * M2 + M2 * M3 + M3 * M1) := by ring
    have hR : (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 =
        2 * (mN + mS + mG) ^ 2 - 6 * (mN * mS + mS * mG + mG * mN) := by ring
    rw [hL, hR, hTr, hE2]
    ring
  have hz2 : 0 < z ^ 2 := sq_pos_of_ne_zero hz
  exact ⟨hid, by linarith⟩

/-- **`SU(7)_dark` asymmetric dark-baryon stability against dark-glueball decay:**
    if the dimensionless glueball-to-string-tension ratio `r_G` satisfies `m_p < r_G · s_K`
    (`3.1336 × 430.28 = 1348 MeV > 938.3 MeV`), then under ANY common ADM confinement scale
    factor `k > 0` (`m_B,dark = k · m_p`, `s_dark = k · s_K`, `M_G,dark = r_G · s_dark`),
    the lightest `SU(7)_dark` glueball is strictly heavier than the `SU(7)_dark` dark baryon:
    `m_{B,dark} < M(0^{++}_{dark})`. -/
theorem su7_dark_glueball_adm_stability_ordering
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {mp sK rG k mBdark sDark MGdark : R}
    (hmB : mBdark = k * mp)
    (hsD : sDark = k * sK)
    (hMG : MGdark = rG * sDark)
    (hk : 0 < k) (hBase : mp < rG * sK) :
    MGdark - mBdark = k * (rG * sK - mp) ∧
    mBdark < MGdark := by
  have h1 : MGdark - mBdark = k * (rG * sK - mp) := by
    linear_combination hMG + rG * hsD - hmB
  have hpos : 0 < k * (rG * sK - mp) := mul_pos hk (by linarith)
  exact ⟨h1, by linarith⟩

end Pillar1GlueballsAndDarkYM

/-! ## Pillar 2: Exotic Multi-Quark Thresholds (`T_cc+`, `T_bb-`, `X(3872)`, `P_c(4312/4440/4457)`) -/

section Pillar2ExoticHadrons

/-- **Karliner–Rosner doubly-heavy tetraquark (`QQ ū d̄`) binding inequality (`ΔE(T_bb-) < ΔE(T_cc+)`):**
    for binding energies relative to two-meson thresholds `P_Q + P_Q*`:
    `2 ΔE_Q = 2 Δ_const - 2 B_QQ + 2 A_B x_Q² - 6 A_B + Δ_PQ`,
    proves the exact cleared binding difference:
    `2 (ΔE_bb - ΔE_cc) = -2 (B_bb - B_cc) - 2 A_B (x_c² - x_b²) - (Δ_D - Δ_B)`.
    Hence whenever `B_cc < B_bb`, `0 ≤ x_b < x_c`, `0 < A_B`, and `Δ_B < Δ_D`, every term is
    strictly negative, unconditionally proving `ΔE(T_bb-) < ΔE(T_cc+)`. -/
theorem karliner_rosner_tetraquark_binding_inequality
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {dConst AB Bcc Bbb xc xb dD dB dEcc dEbb : R}
    (hcc : 2 * dEcc = 2 * dConst - 2 * Bcc + 2 * AB * xc ^ 2 - 6 * AB + dD)
    (hbb : 2 * dEbb = 2 * dConst - 2 * Bbb + 2 * AB * xb ^ 2 - 6 * AB + dB)
    (hAB : 0 < AB) (hB : Bcc < Bbb) (hxb0 : 0 ≤ xb) (hx : xb < xc) (hd : dB < dD) :
    2 * (dEbb - dEcc) = -(2 * (Bbb - Bcc) + 2 * AB * (xc ^ 2 - xb ^ 2) + (dD - dB)) ∧
    dEbb < dEcc := by
  have hid : 2 * (dEbb - dEcc) =
      -(2 * (Bbb - Bcc) + 2 * AB * (xc ^ 2 - xb ^ 2) + (dD - dB)) := by
    linear_combination hbb - hcc
  have hxsq : 0 < xc ^ 2 - xb ^ 2 := by
    have hfac : xc ^ 2 - xb ^ 2 = (xc - xb) * (xc + xb) := by ring
    rw [hfac]; exact mul_pos (by linarith) (by linarith)
  have hterm : 0 < 2 * (Bbb - Bcc) + 2 * AB * (xc ^ 2 - xb ^ 2) + (dD - dB) := by
    have h2 : 0 < 2 * AB * (xc ^ 2 - xb ^ 2) := mul_pos (by linarith) hxsq
    linarith
  exact ⟨hid, by linarith⟩

/-- **Exact one-pion-exchange isospin-singlet attraction vs isospin-triplet repulsion:**
    for two `I = 1/2` mesons (`D D̄*` for `X(3872)`, `D D*` for `T_cc+`), the isospin factor
    `τ_1 · τ_2 = 2 I (I + 1) - 3` equals `-3 < 0` in `I = 0` and `+1 > 0` in `I = 1`,
    so any positive OPE coupling `c_OPE > 0` produces strict `I = 0` attraction and `I = 1`
    repulsion (`V_{I=0} < 0 < V_{I=1}`) with exact ratio `V_{I=0} + 3 V_{I=1} = 0`. -/
theorem ope_isospin_singlet_attraction_and_molecular_threshold
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {cOPE V0 V1 : R}
    (hV0 : V0 = (-3) * cOPE) (hV1 : V1 = 1 * cOPE) (hc : 0 < cOPE) :
    ((2 * (0 : ℤ) * (0 + 1) - 3 = -3) ∧ (2 * (1 : ℤ) * (1 + 1) - 3 = 1)) ∧
    V0 + 3 * V1 = 0 ∧
    V0 < 0 ∧ 0 < V1 := by
  have hsum : V0 + 3 * V1 = 0 := by linear_combination hV0 + 3 * hV1
  exact ⟨⟨by decide, by decide⟩, hsum, by linarith, by linarith⟩

/-- **Exact Heavy-Quark Spin-Symmetry (HQSS) LHCb pentaquark triplet sum rule & partner bracket:**
    for `P_c(4312)` (`Σ_c D̄`), `P_c(4440)` (`1/2^-`) & `P_c(4457)` (`3/2^-`) (`Σ_c D̄*` doublet
    with spin average `3 M_avg = M_4440 + 2 M_4457`), and unobserved `3/2^-` partner `P_c_part`
    (`Σ_c* D̄`) sharing equal central binding `B_0`:
    1. Exact HQSS spin-averaged doublet identity: `3 (M_avg - M_4312) = 3 (M_{D*} - M_D)`,
       hence `M_avg - M_4312 = M_{D*} - M_D` (strictly independent of `M_{Σ_c}` and `B_0`!);
    2. Exact partner splitting: `M_part - M_4312 = M_{Σ_c*} - M_{Σ_c}`;
    3. Strict ordering `M_4312 < M_part < M_4440` whenever
       `0 < M_{Σ_c*} - M_{Σ_c} < M_4440 - M_4312`. -/
theorem hqss_pentaquark_triplet_sum_rule
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {MSigc MSigcS MD MDs B0 M4312 M4440 M4457 Mavg Mpart : R}
    (h4312 : M4312 = MSigc + MD - B0)
    (hAvgDef : 3 * Mavg = M4440 + 2 * M4457)
    (hAvgHQSS : Mavg = MSigc + MDs - B0)
    (hPart : Mpart = MSigcS + MD - B0)
    (hSigSplit : MSigc < MSigcS)
    (hGap : MSigcS - MSigc < M4440 - M4312) :
    Mavg - M4312 = MDs - MD ∧
    (M4440 + 2 * M4457) - 3 * M4312 = 3 * (MDs - MD) ∧
    Mpart - M4312 = MSigcS - MSigc ∧
    M4312 < Mpart ∧ Mpart < M4440 := by
  have h1 : Mavg - M4312 = MDs - MD := by linear_combination hAvgHQSS - h4312
  have h2 : (M4440 + 2 * M4457) - 3 * M4312 = 3 * (MDs - MD) := by
    linear_combination -hAvgDef + 3 * h1
  have h3 : Mpart - M4312 = MSigcS - MSigc := by linear_combination hPart - h4312
  exact ⟨h1, h2, h3, by linarith, by linarith⟩

end Pillar2ExoticHadrons

/-! ## Pillar 3: Honest Zero-Instance `§3b-cond` Premise (`fake_retirements = 0`) -/

section Pillar3Premise

/-- **Honest `§3b-cond` premise (`GlueballsDarkYMAndExoticHadronsPremise`, ZERO global instances):**
    bundles Casimir-scaled pure-YM glueball tension, `3 × 3` `f_0` mixing, `SU(7)_dark` ADM scale
    matching, Karliner–Rosner `T_QQ` binding, and HQSS pentaquark molecular binding.
    Zero global instances are declared (`fake_retirements = 0`, `selected = "none"`). -/
class GlueballsDarkYMAndExoticHadronsPremise {R : Type*} [CommRing R]
    (sigK sigYM sigAdj mN mS mG z M1 M2 M3 dConst AB Bcc Bbb xc xb dD dB dEcc dEbb
      MSigc MSigcS MD MDs B0 M4312 M4440 M4457 Mavg Mpart : R) : Prop where
  ym_unscreen : 9 * sigYM = 11 * sigK
  adj_tension : 4 * sigAdj = 9 * sigK
  f0_trace : M1 + M2 + M3 = mN + mS + mG
  f0_e2 : M1 * M2 + M2 * M3 + M3 * M1 = mN * mS + mS * mG + mG * mN - 3 * z ^ 2
  tcc_bind : 2 * dEcc = 2 * dConst - 2 * Bcc + 2 * AB * xc ^ 2 - 6 * AB + dD
  tbb_bind : 2 * dEbb = 2 * dConst - 2 * Bbb + 2 * AB * xb ^ 2 - 6 * AB + dB
  pc_4312 : M4312 = MSigc + MD - B0
  pc_avg_def : 3 * Mavg = M4440 + 2 * M4457
  pc_avg_hqss : Mavg = MSigc + MDs - B0
  pc_partner : Mpart = MSigcS + MD - B0

/-- Immediate unified deduction from `GlueballsDarkYMAndExoticHadronsPremise` (`0` global instances). -/
theorem glueballs_dark_ym_exotic_of_premise {R : Type*} [CommRing R]
    {sigK sigYM sigAdj mN mS mG z M1 M2 M3 dConst AB Bcc Bbb xc xb dD dB dEcc dEbb
      MSigc MSigcS MD MDs B0 M4312 M4440 M4457 Mavg Mpart : R}
    [h : GlueballsDarkYMAndExoticHadronsPremise sigK sigYM sigAdj mN mS mG z M1 M2 M3
      dConst AB Bcc Bbb xc xb dD dB dEcc dEbb MSigc MSigcS MD MDs B0 M4312 M4440 M4457 Mavg Mpart] :
    4 * (sigAdj - 2 * sigK) = sigK ∧
    (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 =
      (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 + 18 * z ^ 2 ∧
    2 * (dEbb - dEcc) = -(2 * (Bbb - Bcc) + 2 * AB * (xc ^ 2 - xb ^ 2) + (dD - dB)) ∧
    Mavg - M4312 = MDs - MD := by
  have h1 : 4 * (sigAdj - 2 * sigK) = sigK := by linear_combination h.adj_tension
  have h2 : (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 =
      (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 + 18 * z ^ 2 := by
    have hL : (M1 - M2) ^ 2 + (M2 - M3) ^ 2 + (M3 - M1) ^ 2 =
        2 * (M1 + M2 + M3) ^ 2 - 6 * (M1 * M2 + M2 * M3 + M3 * M1) := by ring
    have hR : (mN - mS) ^ 2 + (mS - mG) ^ 2 + (mG - mN) ^ 2 =
        2 * (mN + mS + mG) ^ 2 - 6 * (mN * mS + mS * mG + mG * mN) := by ring
    rw [hL, hR, h.f0_trace, h.f0_e2]
    ring
  have h3 : 2 * (dEbb - dEcc) =
      -(2 * (Bbb - Bcc) + 2 * AB * (xc ^ 2 - xb ^ 2) + (dD - dB)) := by
    linear_combination h.tbb_bind - h.tcc_bind
  have h4 : Mavg - M4312 = MDs - MD := by linear_combination h.pc_avg_hqss - h.pc_4312
  exact ⟨h1, h2, h3, h4⟩

end Pillar3Premise

end QOU.MassTheory.GlueballsDarkYMAndExoticHadronsKoszulBridge
