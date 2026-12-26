# Gap #9 Wave-9 Audit: Zero-Fit Neutron Beta-Decay Angular Correlations ($a_0, A_0, B_0, C_0, D_{\mathrm{FSI}}, b$) — PERKEO III / UCNA / aSPECT / aCORN & Exact Mostovoi Sum Rules

**Date:** 2026-12-24  
**Branch:** `antigravity/gap9-wave9-neutron-beta-angular-correlations-and-fierz`  
**Anti-Fit Declaration:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`  
**Lean 4.24.0 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/NeutronBetaCorrelationsAndFierzBridge.lean` (`22` declarations, pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` boundary hits)  
**High-Precision Producer & Witness:** `computations/standard_model/neutron_beta_correlations_and_fierz_bridge_probe.py` $\to$ `computations/standard_model/neutron-beta-correlations-and-fierz-bridge.witness.json` (`115/85-dps` `flint.arb` + `flint.acb.integral`, `14/14` assertions PASS, `0` `float64`)

---

## 1. Executive Summary

Wave 9 unites **six merged zero-fit QOU sectors** (`#18924` Cloudy Bag $g_A = 1.26562$ & two-body pion-cloud magnetic moments $\mu_p, \mu_n$; `#18915` Pathway A1 $\Delta m_{np} = 1.293368\;\mathrm{MeV}$; `#18932` unified $\tau_n = 878.261\;\mathrm{s}$; `#18950/#18992` custodial $SU(2)_R$ scale $M_R = 4.6286 \times 10^{10}\;\mathrm{GeV}$; 2-loop $M_W = 80.3553\;\mathrm{GeV}$; and Master Atlas Form C $1/\alpha_{\mathrm{EM}}, m_e, m_p, m_\pi$) across the complete angular-correlation, recoil-order, final-state interaction, and Fierz/right-handed-current sector of free-neutron beta decay:

1. **Zero-Fit Angular Correlations ($a_0, A_0, B_0, C_0$):**
   - **100% Zero-Fit QOU (`#18924` Cloudy Bag $g_A = 1.26562$ & $\kappa_V = 3.7395$ + `#18915` Pathway A1):**
     - Electron-neutrino correlation **$a_0 = -0.103662$**: **`+0.76σ`** vs aSPECT (2020) `-0.10430 ± 0.00084` and **`+0.80σ`** vs aCORN (2021) `-0.1059 ± 0.0028`!
     - Proton asymmetry **$C_0 = -0.239670$**: **`-0.76σ`** vs PERKEO II (2008) `-0.2377 ± 0.0026`!
     - Neutrino asymmetry **$B_0 = 0.987847$** (within `0.075%` of PDG theory `0.987101`; `+2.38σ` vs PDG exp `0.9807 ± 0.0030`).
     - Beta asymmetry **$A_0 = -0.115815$** (transparently diagnosing the `-0.77%` Cloudy Bag $g_A$ offset against ultra-precision PERKEO III `-0.11985 ± 0.00021` / UCNA `-0.12015 ± 0.00058`; at PDG $g_A = 1.2754$, $A_0 = -0.119472$ sits at `+1.80σ` vs PERKEO III and `C_0 = -0.238460` sits at `-0.29σ` vs PERKEO II).
2. **Exact Mostovoi–Frank–Wilkinson Sum Rules (`flint.arb` & Stage-T2 Lean):**
   - Both $1 + A_0 - B_0 - a_0 = 0$ and $a_0 B_0 - A_0^2 - A_0 = 0$ are proved over arbitrary `[CommRing R]` and certified to exact `0` across all 4 numerical arms (`max resid = 0`); experimental PERKEO III + aSPECT + PDG $B_0$ gives $1 + A_0 - B_0 - a_0 = +0.00375 \pm 0.00312$ (`+1.20σ`).
3. **First-Principles Proof & Closed Form of Glück's (1996) Proton-Asymmetry Factor $x_C(E_0)$:**
   - Using the entire-function hyperbolic rapidity map $E = \cosh t,\; p = \sinh t$ (crossing point $t_x = \ln E_0$), `flint.acb.integral` certifies $x_A(E_0) = x_B(E_0) = x_C^{\mathrm{closed}}(E_0) = \frac{E_0^6 - 6 E_0^4 + 3 E_0^2 + 2 + 12 E_0^2 \ln E_0}{96 E_0 f_0(E_0)} = \mathbf{0.2748413123}$ to **`1.36 × 10⁻¹¹⁴`** (`max acb rad = 4.48 × 10⁻¹¹⁴`), with a **`496.77×` error collapse** on $x_C$ from pre-swarm `R2` (`0.273919`) to Pathway A1 (`0.274841` vs CODATA `0.274839`).
4. **Wilkinson (1982) Recoil-Order & Callan–Treiman / Ando–McGovern–Sato (2009) $D_{\mathrm{FSI}}$:**
   - Exact 4D Dirac-trace recoil-order beta asymmetry gives $A_1 = -14.182$, $A_2 = +29.297$, $A_3 = +2.653$, $\Delta A / A_0(1.5\,m_e) = +0.534\%$ (`+0.680%` spectrum-averaged), $\langle \Delta a_{\mathrm{rec}} \rangle = -0.002671$, and SM recoil $1/E$ distortion $b_{\mathrm{SM}} = -1.369 \times 10^{-3}$ (matching PDG/CODATA `-1.354 × 10⁻³` to `1.06%`).
   - Exact Callan–Treiman + N3LO pion-exchange QED final-state interaction gives $c_{\mathrm{lin}} = 1.0900 \times 10^{-5}$ (`+0.65%` vs Ando–McGovern–Sato 2009 `1.083 × 10⁻⁵`), $c_{\mathrm{inv}} = 0.2316 \times 10^{-5}$, $D_\pi = -5.88 \times 10^{-8}$, endpoint $D_{\mathrm{FSI}}(p_{\max}) = 1.3157 \times 10^{-5}$, and spectrum average $\langle D_{\mathrm{FSI}} \rangle = \mathbf{1.0954 \times 10^{-5}}$ (fully consistent with emiT II `(-0.94 ± 2.12) × 10⁻⁴`).
5. **Exact BSM Fierz Vanishing ($b_{\mathrm{BSM}} = 0$) & Custodial Right-Handed $W_R$ Suppression:**
   - With $g_S = g_T = 0$, $b_{\mathrm{BSM}} = 0$ identically; at QOU's `#18950/#18992` custodial scale $M_R = 4.6286 \times 10^{10}\;\mathrm{GeV}$ and 2-loop $M_W = 80.3553\;\mathrm{GeV}$, the Left–Right mixing-free contamination obeys $\delta_{LR} = (M_W/M_R)^2 = 3.014 \times 10^{-18}$ and **$(M_W / M_R)^4 = 9.083 \times 10^{-36}$** ($\Delta A_{W_R} = +2.10 \times 10^{-36}$, $\Delta B_{W_R} = -1.79 \times 10^{-35}$ — **31 orders of magnitude** below `10⁻⁴` experimental sensitivity!).

---

## 2. Multi-Arm Zero-Fit Correlation Comparison Table (`selected = "none"`)

| Arm | $g = |g_A/g_V|$ | $a_0$ (aSPECT `-0.10430(84)` / aCORN `-0.1059(28)`) | $A_0$ (PERKEO III `-0.11985(21)` / UCNA `-0.12015(58)`) | $B_0$ (PDG `0.9807(30)`) | $C_0$ (PERKEO II `-0.2377(26)`) |
| --- | ---: | ---: | ---: | ---: | ---: |
| **`qou_full_zero_fit_CB_gA_mu_A1`** | `1.265621` | **`-0.103662`** (`+0.76σ` / `+0.80σ`) | `-0.115815` (`+19.2σ` / `+7.5σ`) | `0.987847` (`+2.38σ`) | **`-0.239670`** (`-0.76σ`) |
| `qou_mu_A1_with_PDG_gA` | `1.275400` | `-0.106573` (`-2.71σ` / `-0.24σ`) | **`-0.119472`** (`+1.80σ` / `+1.17σ`) | `0.987101` (`+2.13σ`) | **`-0.238460`** (`-0.29σ`) |
| `pdg2024_codata_benchmark` | `1.275400` | `-0.106573` (`-2.71σ` / `-0.24σ`) | `-0.119472` (`+1.80σ` / `+1.17σ`) | `0.987101` (`+2.13σ`) | `-0.238459` (`-0.29σ`) |
| `pure_VA_fixed_point_g1` | `1.000000` | `0.0` (exact) | `0.0` (exact) | `1.0` (exact) | `-0.274841` |

---

## 3. Recoil-Order Weak Magnetism, Glück $x_C$ & Callan–Treiman $D_{\mathrm{FSI}}$

| Observable | Zero-Fit QOU (`CB g_A, #18924 μ, #18915 A1`) | PDG / CODATA Benchmark | Literature Reference |
| --- | ---: | ---: | --- |
| Glück proton factor $x_C(E_0)$ | **`0.2748413123`** (`496.77×` collapse vs `R2` `0.273919`) | `0.2748394595` | Glück (1996) `0.27484` |
| Wilkinson $A_1, A_2, A_3$ | `-14.1825, +29.2973, +2.6529` | `-13.5665, +28.0503, +2.6303` | Wilkinson (1982) Eq. (20) |
| $\Delta A_{\mathrm{rec}}/A_0$ at $1.5\,m_e$ (spectrum avg) | `+0.5343%` (`+0.6800%`) | `+0.5166%` (`+0.6560%`) | PERKEO III (2019) / UCNA (2018) |
| $\langle \Delta a_{\mathrm{rec}} \rangle$ | `-0.002671` | `-0.002663` | Gardner–Plaster (2013) Eq. (7) |
| SM recoil $b_{\mathrm{SM}}$ | `-1.3686 × 10⁻³` | `-1.3542 × 10⁻³` | Gardner–Plaster (2013) Eq. (11) |
| Callan–Treiman $c_{\mathrm{lin}}$ ($p/p_{\max}$) | **`1.0900 × 10⁻⁵`** | `1.0872 × 10⁻⁵` | Ando–McGovern–Sato (2009) `1.083 × 10⁻⁵` |
| Callan–Treiman $c_{\mathrm{inv}}$ ($p_{\max}/p$) | **`0.2316 × 10⁻⁵`** | `0.2268 × 10⁻⁵` | Ando–McGovern–Sato (2009) `0.228 × 10⁻⁵` |
| N3LO pion $D_\pi$ ($p_{\max}/p$) | **`-5.876 × 10⁻⁸`** | `-5.891 × 10⁻⁸` | Ando–McGovern–Sato (2009) `-5.88 × 10⁻⁸` |
| Spectrum-averaged $\langle D_{\mathrm{FSI}} \rangle$ (`D(p_max)`) | **`1.0954 × 10⁻⁵`** (`1.3157 × 10⁻⁵`) | `1.0826 × 10⁻⁵` (`1.3081 × 10⁻⁵`) | emiT II `(-0.94 ± 2.12) × 10⁻⁴` |
| BSM Fierz $b_{\mathrm{BSM}}$ & Custodial $(M_W/M_R)^4$ | **`0`** & **`9.083 × 10⁻³⁶`** | `0` | PERKEO III `b = 0.017(21)` |

---

## 4. Stage-T2 Lean 4.24.0 Formalization (`NeutronBetaCorrelationsAndFierzBridge.lean`)

All **22 declarations** compile cleanly over pure Stage-`T2` `[CommRing R]` / `[IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0/0/0` lint, `0` half-power hits, `0` transcendental-boundary hits):

- **JTW Numerators & Mostovoi Sum Rules:** `betaDenom`, `betaCorrANum`, `betaAsymANum`, `betaAsymBNum`, `betaProtonSumNum`, `mostovoi_linear_sum_rule`, `mostovoi_linear_sum_rule_cleared` ($1 + A_0 - B_0 - a_0 = 0$), `mostovoi_quadratic_identity`, `mostovoi_quadratic_identity_cleared` ($a_0 B_0 - A_0^2 - A_0 = 0$), `proton_asymmetry_sum_and_diff_identities`.
- **Fixed Point, Bounds & Monotonicity:** `pure_VA_fixed_point_g_eq_1`, `neutrino_asymmetry_deficit_square` ($1 - B_0 = (g - 1)^2/(1 + 3 g^2)$), `beta_corr_strict_ordering_bounds` ($-1/3 < a_0 < 0$, $-1/3 < A_0 < 0$, $2/3 < B_0 < 1$, $0 < A_0 + B_0 < 1$ on $1 < g < 2$), `beta_corr_a0_strict_decrease`, `beta_asym_A0_strict_decrease`, `beta_asym_B0_strict_decrease`.
- **Exact Structural & Suppression Laws:** `gluck_proton_asymmetry_xA_eq_xB_cancellation`, `callan_treiman_D_FSI_mup_cancellation`, `wilkinson_recoil_A1_weak_magnetism_identity`, `fierz_bsm_vanishes_and_sm_recoil_positive`, `right_handed_WR_quartic_suppression`, `neutron_beta_correlations_nonvacuous_Z`.

---

## 5. Literature & Benchmark References

1. **Jackson, Treiman & Wyld**, *Possible Tests of Time Reversal Invariance in Beta Decay*, Phys. Rev. **106**, 517 (1957); Nucl. Phys. **4**, 206 (1957).
2. **Mostovoi**, *Measuring the Correlation Coefficients in Neutron Beta Decay*, Phys. At. Nucl. **59**, 968 (1996).
3. **Wilkinson**, *Analysis of Neutron $\beta$-Decay*, Nucl. Phys. A **377**, 474 (1982).
4. **Glück**, *Order-$\alpha$ Radiative Correction to Neutron, Pion and Allowed Nuclear $\beta$-Decays*, Phys. Lett. B **376**, 25 (1996) [$x_C = 0.27484$].
5. **Märkisch et al. (PERKEO III)**, *Measurement of the Weak Axial-Vector Coupling Constant in the Decay of Free Neutrons Using a Pulsed Cold Neutron Beam*, Phys. Rev. Lett. **122**, 242501 (2019) [$A_0 = -0.11985 \pm 0.00021$].
6. **Brown et al. (UCNA)**, *New Result for the Neutron $\beta$-Asymmetry Parameter $A_0$ from UCNA*, Phys. Rev. C **97**, 035505 (2018) [$A_0 = -0.12015 \pm 0.00058$].
7. **Beck et al. (aSPECT)**, *Improved Determination of the $\beta$-$\bar{\nu}_e$ Angular Correlation Coefficient $a$ in Free Neutron Decay with the aSPECT Spectrometer*, Phys. Rev. C **101**, 055506 (2020) [$a_0 = -0.10430 \pm 0.00084$].
8. **Hassan et al. (aCORN)**, *Measurement of the Neutron Decay Electron-Antineutrino Angular Correlation by the aCORN Experiment*, Phys. Rev. C **103**, 045502 (2021) [$a_0 = -0.1059 \pm 0.0028$].
9. **Schumann et al. (PERKEO II)**, *Measurement of the Proton Asymmetry Parameter in Neutron Beta Decay*, Phys. Rev. Lett. **100**, 151801 (2008) [$C_0 = -0.2377 \pm 0.0026$].
10. **Callan & Treiman**, *Electromagnetic Simulation of $T$ Violation in Beta Decay*, Phys. Rev. **162**, 1494 (1967); **Ando, McGovern & Sato**, *The $D$ Coefficient in Neutron Beta Decay in Effective Field Theory*, Phys. Lett. B **677**, 109 (2009).
11. **Mumm et al. (emiT II)**, Phys. Rev. Lett. **107**, 102301 (2011); **Chupp et al.**, Phys. Rev. C **86**, 035505 (2012) [$D = (-0.94 \pm 2.12) \times 10^{-4}$].
12. **Gardner & Plaster**, *Framework for Maximum Likelihood Analysis of Neutron $\beta$ Decay Observables*, Phys. Rev. D **87**, 065004 (2013); **Ivanov, Pitschmann & Troitskaya**, Phys. Rev. D **88**, 073002 (2013).
13. **Saul et al. (PERKEO III)**, *Limit on the Fierz Interference Term $b$ from a Measurement of the Beta Asymmetry in Neutron Decay*, Phys. Rev. Lett. **125**, 112501 (2020) [$b = 0.017 \pm 0.021$].
14. **Severijns, Beck & Naviliat-Cuncic**, *Tests of the Standard Electroweak Model in Nuclear Beta Decay*, Rev. Mod. Phys. **78**, 991 (2006); **PDG (Navas et al.)**, Phys. Rev. D **110**, 030001 (2024).
