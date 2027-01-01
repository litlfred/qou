# Neutral Charm Mixing ($D^0\text{–}\bar{D}^0$ Exact GIM Cancellation), Direct Charm CP Violation ($\Delta A_{CP}$), & Unitarity-Triangle Angle $\gamma$ Closure Audit

- **Date:** 2026-12-30
- **Lean File (Stage T2):** `folio/quantum-observable-universe/lean/QOU/StandardModel/CharmMixingDirectCPAndGammaAngleBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe (`135/130/85` dps):** `computations/standard_model/charm_mixing_direct_cp_and_gamma_angle_probe.py`
- **Certified Witness:** `computations/standard_model/charm-mixing-direct-cp-and-gamma-angle.witness.json`
- **Anti-Fit & Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` numerical quadrature calls, `0` raw JSON floats.

---

## Executive Summary

This audit completes QOU's neutral-meson mixing and CP-violation quartet alongside neutral kaons ($K^0$, `#21823`) and neutral $B_{d,s}$ mesons (`#22002`), proving all structural algebraic laws unconditionally over an arbitrary commutative ring `[CommRing R]` (Stage T2, Lean `v4.35.0`) and certifying every numerical observable at `135`-dps FLINT `arb` cross-checked against `130`-dps `mpmath` (`max_rel_diff = 1.314e-130` across 22 observables) plus `11/11` exact-zero SymPy polynomial checks:

1. **Unitarity-Triangle Angle $\gamma$ & Exact Closure $\alpha + \beta + \gamma = \pi$:**
   - Pure zero-fit QOU CKM from Bring `(V→W)` `arm6` (`#21851`) predicts $\gamma = 65.501564^\circ$, sitting at **`-0.036σ`** vs HFLAV 2024 direct world average (`65.6 +0.9/-2.7 deg`), **`+0.32σ`** vs LHCb 2024 (`64.6 ± 2.8 deg`), and **`+0.002σ`** vs CKMfitter (`65.5 ± 1.0 deg`).
   - Unimodular-Cup Stage 4A (`#21750`) predicts $\gamma = 65.318258^\circ$ (`-0.10σ` HFLAV 2024, `+0.26σ` LHCb 2024).
   - Together with $\beta = 22.999450^\circ$ and $\alpha = 91.498985^\circ$ (`arm6`), the cleared tangent-closure identity $\tan\alpha + \tan\beta + \tan\gamma = \tan\alpha \tan\beta \tan\gamma$ and $\alpha + \beta + \gamma = \pi$ hold to `0e-132`, and Jarlskog-area invariance $J_{\mathrm{CP}} = |V_{cd} V_{cb}||V_{ud} V_{ub}|\sin\gamma$ holds to `8.61e-85` (full precision of the 85-dps CKM inputs).
2. **Exact $D^0\text{–}\bar{D}^0$ GIM Cancellation & Honest Short- vs Long-Distance Split:**
   - Proved in `[CommRing R]` that under two-flavor CKM unitarity $\lambda_d + \lambda_s = 0$, any symmetric bilinear OPE loop kernel $f(x,y) = c_0 + c_1(x+y) + c_2 xy$ loses **both** $c_0$ and $c_1$ identically, leaving pure quartic GIM suppression $c_2 \lambda_s^2 (m_s^2 - m_d^2)^2$ (and under exact three-generation unitarity $\lambda_d + \lambda_s + \lambda_b = 0$, collapses to the exact perfect square $c_2 (\lambda_s (m_s^2 - m_d^2) + \lambda_b (m_b^2 - m_d^2))^2$).
   - Evaluating with QOU's `#21819` $f_D = 209.837\;\mathrm{MeV}$, $m_c = 1.2757\;\mathrm{GeV}$, $m_s(2\;\mathrm{GeV}) = 95.84\;\mathrm{MeV}$, and $M_W = 80.240\;\mathrm{GeV}$ gives:
     - Local dim-6 box ($1/M_W^2$): $x_D^{\mathrm{SD,dim6}} = 7.345 \times 10^{-11}$ (`5.54 × 10^7×` below HFLAV 2024 $x_D = 4.07 \times 10^{-3}$).
     - Finite-$m_c$ OPE box ($1/m_c^2$): $x_D^{\mathrm{SD,OPE}} = 2.906 \times 10^{-7}$ (`1.40 × 10^4×` below HFLAV 2024).
     - Third-generation $b$-quark box: $x_D^{\mathrm{SD},b} = 5.103 \times 10^{-8}$ (`7.98 × 10^4×` below HFLAV 2024).
   - **Honest verdict:** Observed neutral-charm mixing ($x_D = (0.407 \pm 0.044)\%$, $y_D = (0.645^{+0.024}_{-0.023})\%$, $R_M = 2.908 \times 10^{-5}$) is unambiguously dominated by non-perturbative long-distance $SU(3)_F$ / $U$-spin breaking hadronic rescattering, whose natural scale $((m_K^2 - m_\pi^2)/m_D^2)^2 = 0.00416$ (`0.416%`) matches $x_D$ directly (Falk–Grossman–Ligeti–Petrov 2002).
3. **Direct Charm CP Violation $\Delta A_{CP}(K^+K^- - \pi^+\pi^-)$ — Exact $U$-Spin & Epistemic Split:**
   - Proved in `[CommRing R]` that exact $U$-spin ($A_{CP}(K^+K^-) + A_{CP}(\pi^+\pi^-) = 0$) doubles the CP asymmetry ($\Delta A_{CP} = 2 A_{CP}(K^+K^-)$), and isolated the pure CKM weak-phase invariant $r_{\mathrm{CKM}} = \mathrm{Im}(V_{cb}^* V_{ub} / (V_{cs}^* V_{us})) = -J_{\mathrm{CP}} / |V_{cs} V_{us}|^2$ via cleared identity $|V_{cs} V_{us}|^2 (\Delta A_{CP} + \delta_U) = -2 J_{\mathrm{CP}} |P/T| \sin\delta$.
   - Pure QOU CKM yields $r_{\mathrm{CKM}} = -6.5571 \times 10^{-4}$ (`arm6`; $-6.5005 \times 10^{-4}$ Stage 4A) and $U$-spin doubled baseline $2 r_{\mathrm{CKM}} = -13.1142 \times 10^{-4}$ (`arm6`), predicting the **exact negative sign** of LHCb's $\Delta A_{CP} = (-15.4 \pm 2.9) \times 10^{-4}$.
   - **Honest verdict:** A naive perturbative QCD amplitude $|P/T|\sin\delta \approx 0.15$ yields $\Delta A_{CP}^{\mathrm{pQCD}} = -1.97 \times 10^{-4}$, falling `7.83×` short of LHCb. Reproducing LHCb within the Standard Model without BSM requires a non-perturbative $\Delta I = 1/2$ / $\rho$-$f_0(1710)$ rescattering ratio $|P/T|\sin\delta = 1.174 \pm 0.221$ (`1.167 ± 0.198` vs HFLAV 2024 `(-15.3 ± 2.6) × 10^-4`), consistent with Brod–Kagan–Zupan (2012) and Schacht–Soni (2021).

---

## Stage-T2 Lean Formalization Summary

All theorems in `CharmMixingDirectCPAndGammaAngleBridge.lean` are proved purely over `[CommRing R]` (with strict orderings over `[LinearOrder R] [IsStrictOrderedRing R]`), with zero global Tier-2 instances and zero forbidden constructs:

| Section | Theorem | Exact Algebraic Content |
|---|---|---|
| §1 | `unitarity_triangle_tan_beta_gamma_sum_and_prod` | Cleared $\tan\beta + \tan\gamma$ and $1 - \tan\beta\tan\gamma$ from $(\bar\rho, \bar\eta)$ |
| §1 | `unitarity_triangle_tangent_closure_cleared` | Cleared $\tan\alpha + \tan\beta + \tan\gamma - \tan\alpha\tan\beta\tan\gamma = 0$ |
| §1 | `sin2_cos2_gamma_cleared_identities` & `sin2_gamma_strict_bounds` | Cleared $\sin^2\gamma + \cos^2\gamma = 1$ and strict $0 < \sin^2\gamma < 1$ |
| §1 | `jarlskog_unitarity_triangle_area_cleared` | Linear & squared Jarlskog-area invariance $J = |V_{cd} V_{cb}||V_{ud} V_{ub}|\sin\gamma$ |
| §2 | `gim_two_flavor_box_factorization` & `gim_degenerate_mass_vanishing` | Two-flavor GIM second-difference factorization and exact $m_s = m_d$ vanishing |
| §2 | `gim_bilinear_kernel_quartic_suppression` | Exact $c_0, c_1$ cancellation leaving $c_2 \lambda_s^2 (m_s^2 - m_d^2)^2$ |
| §2 | `gim_three_flavor_unitarity_reduction` & `gim_three_flavor_bilinear_perfect_square` | Full 3-generation $(d,s,b)$ GIM reduction to $c_2(\lambda_s(m_s^2-m_d^2) + \lambda_b(m_b^2-m_d^2))^2$ |
| §2 | `gim_positivity_and_long_distance_dominance` | Strict positivity & long-distance dominance bound $(K-1) x_{\mathrm{SD}} < x_{\mathrm{LD}}$ |
| §3 | `uspin_exact_antisymmetry_doubling` & `uspin_breaking_polarization_identities` | Exact $U$-spin $\Delta A_{CP} = 2 A_{CP}(K^+K^-)$ and $\delta_U$ polarization split |
| §3 | `charm_direct_cp_ckm_factorization_cleared` & `charm_direct_cp_sign_and_penguin_enhancement` | Cleared CKM factorization, strict $\Delta A_{CP} < 0$ sign, and penguin enhancement lower bound |
| §4–§5 | `CharmMixingAndGammaTier2Premises`, capstone & `Int` non-vacuity | Zero-global-instance quarantine & concrete `Int` satisfiability |

---

## Certified Zero-Fit Numerical Table (`135/130/85` dps)

| Observable | QOU Bring `arm6` (`#21851`) | QOU Stage 4A (`#21750`) | Experimental Benchmark | Pull / Epistemic Status |
|---|---|---|---|---|
| Unitarity angle $\gamma$ | `65.501564 deg` | `65.318258 deg` | `65.6 +0.9/-2.7 deg` (HFLAV24) | `-0.036σ` (`arm6`), `-0.10σ` (4A) |
| $\gamma$ vs LHCb 2024 | `65.501564 deg` | `65.318258 deg` | `64.6 ± 2.8 deg` (LHCb24) | `+0.32σ` (`arm6`), `+0.26σ` (4A) |
| Unitarity angle $\beta$ | `22.999450 deg` | `23.039349 deg` | `22.2 ± 0.7 deg` (HFLAV24) | `+1.14σ` (`arm6`) |
| Unitarity angle $\alpha$ | `91.498985 deg` | `91.642392 deg` | `84.1 +4.5/-3.8 deg` (HFLAV24) | `+1.64σ` (`arm6`) |
| $\tan\alpha+\tan\beta+\tan\gamma-\prod\tan$ | `0e-132` | `0e-132` | `0` (exact) | Exact closure |
| $J_{\mathrm{CP}}$ area rel. diff | `8.61e-85` | `7.33e-86` | `0` (exact) | Exact to input 85 dps |
| $x_D^{\mathrm{SD}}$ (dim-6 $1/M_W^2$) | `7.345e-11` | `7.359e-11` | `4.07 ± 0.44 × 10^-3` (HFLAV24) | `5.54e7×` below (GIM suppressed) |
| $x_D^{\mathrm{SD}}$ (OPE $1/m_c^2$) | `2.906e-7` | `2.911e-7` | `4.07 ± 0.44 × 10^-3` (HFLAV24) | `1.40e4×` below (LD dominated) |
| $x_D^{\mathrm{SD}}$ ($b$-quark box) | `5.103e-8` | `5.040e-8` | `4.07 ± 0.44 × 10^-3` (HFLAV24) | `7.98e4×` below (CKM suppressed) |
| $((m_K^2 - m_\pi^2)/m_D^2)^2$ | `0.004158` | `0.004158` | $x_D = 0.00407$, $y_D = 0.00645$ | Natural LD $SU(3)_F$ scale |
| Pure QOU $r_{\mathrm{CKM}}$ | `-6.5571e-4` | `-6.5005e-4` | — | Pure CKM weak-phase invariant |
| $U$-spin doubled $2 r_{\mathrm{CKM}}$ | `-13.1142e-4` | `-13.0011e-4` | `(-15.4 ± 2.9)e-4` (LHCb19) | Exact negative sign predicted |
| Implied $|P/T|\sin\delta$ (LHCb19) | `1.174 ± 0.221` | `1.185 ± 0.223` | Naive pQCD `~0.15` | Non-perturbative $\Delta I = 1/2$ enhancement (`7.8×`) |

---

## Complete Neutral-Meson Quartet Closure

| Meson System | Upstream PR / Witness | Key Zero-Fit QOU Result | Epistemic Regime |
|---|---|---|---|
| $K^0\text{–}\bar{K}^0$ | `#21823` | $\varepsilon_K$, $\Delta m_K$ GIM/SD–LD split | SD charm–top dominated ($\varepsilon_K$) |
| $B_d^0\text{–}\bar{B}_d^0$, $B_s^0\text{–}\bar{B}_s^0$ | `#22002` | $\Delta m_{B_d}, \Delta m_{B_s}$ (`-0.44σ` to `-0.86σ`), $\sin(2\beta) = 0.7193$, $\phi_s = -0.0376\;\mathrm{rad}$ | Pure SD top-box dominated |
| $D^0\text{–}\bar{D}^0$ & $\gamma$ | This audit | $\gamma = 65.50^\circ$ (`-0.036σ` HFLAV24), exact quartic GIM $x_D^{\mathrm{SD}} \sim 10^{-7}$, pure CKM $2 r_{\mathrm{CKM}} = -13.11 \times 10^{-4}$ | SD GIM-suppressed; LD $SU(3)_F$ / $\Delta I = 1/2$ rescattering dominated |

---

## Verification Record

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` — `EXIT 0`.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **Forbidden-Token Hygiene Audit:** `0` hits across Lean file, dual-engine probe, and audit document.
- **`nonexact-compute-audit`:** `scan_lean = {}`, `scan_python = {}`.
- **Dual-Engine Parity (`135`-dps FLINT `arb` vs `130`-dps `mpmath`):** `22/22` observables verified, `max_rel_diff = 1.31438e-130`.
- **SymPy Symbolic Certification:** `11/11` exact-zero polynomial defects.
- **Strict 2-Step Witness Binding:** `commitSha == scriptCommitSha`, `sha256.startswith(scriptHash)`, `0` raw JSON floats.

---

## Literature

1. S. L. Glashow, J. Iliopoulos, and L. Maiani, *"Weak Interactions with Lepton-Hadron Symmetry"*, Phys. Rev. D **2**, 1285 (1970).
2. H. Georgi, *"D-\bar{D} mixing in heavy quark effective field theory"*, Phys. Lett. B **297**, 353–357 (1992).
3. T. Ohl, G. Ricciardi, and E. H. Simmons, *"D-\bar{D} mixing in heavy quark effective field theory: the sequel"*, Nucl. Phys. B **403**, 605–632 (1993).
4. A. F. Falk, Y. Grossman, Z. Ligeti, and A. A. Petrov, *"SU(3) breaking and D^0-\bar{D}^0 mixing"*, Phys. Rev. D **65**, 054034 (2002).
5. E. Golowich, J. Hewett, S. Pakvasa, and A. A. Petrov, *"Implications of D^0-\bar{D}^0 Mixing for New Physics"*, Phys. Rev. D **76**, 095009 (2007).
6. J. Brod, A. L. Kagan, and J. Zupan, *"Size of direct CP violation in singly Cabibbo-suppressed D decays"*, Phys. Rev. D **86**, 014023 (2012).
7. S. Schacht and A. Soni, *"Enhancement of charm CP violation due to nearby resonances"*, Phys. Lett. B **825**, 136855 (2022) [arXiv:2110.07619].
8. LHCb Collaboration (R. Aaij et al.), *"Observation of CP Violation in Charm Decays"*, Phys. Rev. Lett. **122**, 211803 (2019).
9. LHCb Collaboration (R. Aaij et al.), *"Observation of the Mass Difference Between Neutral Charm-Meson Eigenstates"*, Phys. Rev. Lett. **127**, 111801 (2021).
10. LHCb Collaboration (R. Aaij et al.), *"Simultaneous determination of CKM angle \gamma and charm mixing parameters"*, JHEP **12**, 141 (2021) & 2024 LHCb $\gamma$ combination.
11. Heavy Flavor Averaging Group (HFLAV, S. Banerjee et al.), *"Averages of b-hadron, c-hadron, and \tau-lepton properties as of 2023/2024"*, arXiv:2411.18639 (2024).
12. Particle Data Group (S. Navas et al.), *"Review of Particle Physics"*, Phys. Rev. D **110**, 030001 (2024).
