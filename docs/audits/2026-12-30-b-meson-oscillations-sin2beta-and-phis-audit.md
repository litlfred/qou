# Neutral $B_{d,s}$ Meson Oscillations ($\Delta m_{B_d}$, $\Delta m_{B_s}$, Golden Ratio $\Delta m_{B_s}/\Delta m_{B_d}$), Time-Integrated Mixing ($\chi_d, \chi_s$), & Indirect CP Violation ($\sin(2\beta)$, $\phi_s$) Audit

- **Date:** 2026-12-30
- **Branch:** `antigravity/w5-b-oscillations-sin2beta-phis-2026-12-30`
- **Lean File (Stage `T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/BMesonOscillationsSin2BetaAndPhiSBridge.lean`
- **Dual-Engine Probe:** `computations/standard_model/b_meson_oscillations_sin2beta_and_phis_probe.py`
- **Certified 85-dps Witness:** `computations/standard_model/b-meson-oscillations-sin2beta-and-phis.witness.json`
- **Anti-Fit Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `allPassed = true` (`5/5` mathematical/numerical assertions; zero empirical pass/fail gates)
- **Dual-Engine Certification:** `22` certified quantities across independent FLINT `arb` (`135` dps) and `mpmath` (`130` dps), max relative discrepancy `2.67e-130`, max FLINT ball radius `8.89e-134`, zero numerical quadrature calls, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha == cde04e6670ca4d85281dd41fc6981d1e45b5bf2c`.

---

## 1. Executive Summary

Extending QOU's neutral-kaon $\varepsilon_K$ (`#21823`), heavy-light decay constant $f_{B_s}/f_B$ & $\xi_{\mathrm{QOU}}$ (`#21819`), unimodular-cup / Bring `(V→W)` CKM closures (`#21750`, `#21851`), and radiative $B \to X_s \gamma$ (`#21986`) bridges, this audit formalizes in pure Stage-`T2` Lean and dual-engine certifies three interconnected $B$-physics pillars:

1. **Neutral $B_{d,s}$ Mass Differences ($\Delta m_{B_d}$, $\Delta m_{B_s}$) & Universal Box Cancellation in $\Delta m_{B_s}/\Delta m_{B_d}$:**
   - Exact cleared Stage-`T2` Lean theorem `bmixing_golden_ratio_universal_box_cancellation` proves that the entire short-distance electroweak Inami–Lim box factor $G_F^2 M_W^2 S_0(x_t) \eta_B |V_{tb}|^2 / (6\pi^2)$ cancels identically in the golden ratio $\Delta m_{B_s}/\Delta m_{B_d} = (m_{B_s}/m_{B_d})\,\xi^2\,|V_{ts}/V_{td}|^2$ (verified numerically to `< 1e-125`).
   - Evaluating the exact Inami–Lim box function at QOU's $x_t = (m_t(\overline{\mathrm{MS}})/M_W^{\mathrm{Planch}})^2 = 4.147558$ gives $S_0(x_t) = 2.326173$.
   - Combining `#21851` Bring `(V→W)` `arm6` ($|V_{ts}/V_{td}| = 4.802438$) with Tier-2 FLAG 2024 hadronic matrix elements ($f_{B_d}\sqrt{\hat B_{B_d}} = 210.6 \pm 5.5\;\mathrm{MeV}$, $f_{B_s}\sqrt{\hat B_{B_s}} = 256.1 \pm 5.7\;\mathrm{MeV}$, $\xi = 1.216 \pm 0.016$, $\eta_B = 0.5510$) yields:
     - $\Delta m_{B_d} = \mathbf{0.4934\;\mathrm{ps}^{-1}}$ (**`-0.51 σ`** including FLAG uncertainty vs HFLAV 2024 `0.5065 ± 0.0019 ps⁻¹`),
     - $\Delta m_{B_s} = \mathbf{17.107\;\mathrm{ps}^{-1}}$ (**`-0.86 σ`** including FLAG uncertainty vs LHCb/HFLAV 2024 `17.765 ± 0.006 ps⁻¹`),
     - **Golden Ratio $\Delta m_{B_s}/\Delta m_{B_d} = \mathbf{34.669}$** (**`-0.44 σ`** incl. FLAG $\xi$ uncertainty vs HFLAV 2024 `35.074 ± 0.132`).
   - Using QOU's own `#21819` $\xi_{\mathrm{QOU}} = 1.212924$ (`-0.19 σ` vs FLAG 2024 `1.216 ± 0.016`) gives the pure-QOU golden ratio **`34.491`** (`-1.66%` vs HFLAV 2024) for `arm6` and **`34.519`** (`-1.58%`) for `#21750` Stage 4A.

2. **Time-Integrated Mixing Saturation ($\chi_d, \chi_s$):**
   - Exact cleared Stage-`T2` Lean theorems prove `(1 + x_q^2)(1 - 2 chi_q) = 1` (`chi_mixing_saturation_deficit_cleared_identity`), strict bounds `0 < chi_q < 1/2` (`chi_mixing_strict_bounds_zero_and_half`), and strict monotonicity `chi_d < chi_s` (`chi_mixing_strict_monotonicity`).
   - For `arm6` (FLAG24): $x_d = 0.7495$, $\chi_d = 0.1799$ (PDG24 `0.1858 ± 0.0011`); $x_s = 26.003$, **$\chi_s = 0.499262$**, pinning the saturation deficit $1/2 - \chi_s = 0.000738$ to **`0.148%`** of $1/2$ (matching PDG24 `0.49931`, exact cleared saturation identity defect `< 1e-125`).

3. **Indirect CP Violation ($\sin(2\beta)$ in $B_d \to J/\psi K_S$ & $\phi_s$ in $B_s \to J/\psi \phi$ — Zero Hadronic Inputs):**
   - Exact cleared Stage-`T2` Lean theorems prove `((1 - rb)^2 + eb^2)(1 - sin(2 beta)) = ((1 - rb) - eb)^2 >= 0` with `0 < sin(2 beta) <= 1` and equality iff `1 - rb = eb` ($\beta = \pi/4$, `sin2beta_pos_and_le_one_with_equality_iff`), plus the Jarlskog `sin(2 beta_s)` and quartic small-angle dominance identity `(2 sin beta_s)^2 - sin(2 beta_s)^2 = 4 sin(beta_s)^4` (`sin2beta_s_jarlskog_and_small_angle_dominance`).
   - Pure zero-fit QOU CKM predictions (zero hadronic matrix elements):
     - **`#21851` `arm6`:** $\sin(2\beta) = \mathbf{0.71933}$ (`+1.20 σ` vs HFLAV 2024 `0.699 ± 0.017`, **`-0.01 σ`** vs Belle II 2024 `0.720 ± 0.064`); $\phi_s = -2\beta_s = \mathbf{-0.03755\;\mathrm{rad}}$ (**`+0.60 σ`** vs LHCb/HFLAV 2024 `-0.049 ± 0.019 rad`).
     - **`#21750` Stage 4A:** $\sin(2\beta) = \mathbf{0.72029}$ (`+1.25 σ` vs HFLAV 2024, **`+0.005 σ`** vs Belle II 2024); $\phi_s = -2\beta_s = \mathbf{-0.03764\;\mathrm{rad}}$ (**`+0.60 σ`** vs LHCb/HFLAV 2024).

---

## 2. Stage-`T2` Lean Formalization & Tier-2 Quarantine Summary

File: `folio/quantum-observable-universe/lean/QOU/StandardModel/BMesonOscillationsSin2BetaAndPhiSBridge.lean` (imported in `folio/quantum-observable-universe/lean/QOU.lean`).

- Pure `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`.
- Verified with Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`; `lean-best-practices-lint --fail-on minor`: `critical=0, major=0, minor=0`; `0` forbidden tokens; `nonexact-compute-audit`: `scan_lean = {}`.
- All `10` cleared polynomial identities independently certified to `0` symbolic defect via SymPy.
- **Zero-Global-Instance Tier-2 Quarantine (§4):** `structure BMesonMixingTier2Premises (R : Type*)` explicitly encapsulates FLAG 2024 $f_{B_{d,s}}\sqrt{\hat B_{B_{d,s}}}$, $\xi = 1.216 \pm 0.016$, NLO QCD $\eta_B = 0.5510$, and HFLAV 2024 / LHCb experimental values (`fake_retirements = 0`).

| Section / Theorem | Algebraic Class | Content Certified |
|---|---|---|
| `bmixing_golden_ratio_universal_box_cancellation` | `[CommRing R]` | Eliminates $G_F^2 M_W^2 S_0(x_t) \eta_B |V_{tb}|^2 / (6\pi^2)$ identically in $\Delta m_{B_s}/\Delta m_{B_d}$ |
| `bmixing_hadronic_matrix_element_scaling` | `[CommRing R]` | Exact cleared ratio scaling between hadronic matrix-element evaluations |
| `chi_mixing_saturation_deficit_cleared_identity` | `[CommRing R]` | $(1 + x_q^2)(1 - 2\chi_q) = 1$ from $2(1 + x_q^2)\chi_q = x_q^2$ |
| `chi_mixing_difference_identity` | `[CommRing R]` | $2(1 + x_1^2)(1 + x_2^2)(\chi_2 - \chi_1) = x_2^2 - x_1^2$ |
| `sin2beta_cleared_identity_and_unit_circle_gap` | `[CommRing R]` | $((1-\bar\rho)^2 + \bar\eta^2)(1 \mp \sin 2\beta) = ((1-\bar\rho) \mp \bar\eta)^2$ |
| `sin2beta_s_jarlskog_and_small_angle_dominance` | `[CommRing R]` | Jarlskog $V_{ts} V_{tb} V_{cs} V_{cb} \sin(2\beta_s) = 2 J_{\mathrm{CP}} \cos\beta_s$ and $(2\sin\beta_s)^2 - \sin^2(2\beta_s) = 4\sin^4\beta_s$ |
| `bmixing_tier2_quarantine_xi_ratio_identity` | `[CommRing R]` | Conditional golden-ratio bridge parameterized explicitly by `BMesonMixingTier2Premises` |
| `chi_mixing_strict_bounds_zero_and_half` & `monotonicity` | `[IsStrictOrderedRing R]` | Strict $0 < \chi_q < 1/2$ and $\chi_d < \chi_s$ for $0 < x_d < x_s$ |
| `sin2beta_pos_and_le_one_with_equality_iff` | `[IsStrictOrderedRing R]` | Strict $0 < \sin(2\beta) \le 1$ with equality iff $1 - \bar\rho = \bar\eta$ ($\beta = \pi/4$) |
| `b_meson_oscillations_master_capstone` & `nonvacuity_int_witness` | `[CommRing R]` / `Int` | Master capstone + explicit `Int` non-vacuity witness |

---

## 3. Zero-Fit $B_{d,s}$ Oscillation, Mixing-Saturation, & CP-Violation Benchmarks (`selected = "none"`)

Upstream QOU inputs: $x_t = 4.147558$, $S_0(x_t) = 2.326173$, `#21819` $f_B = 188.72\;\mathrm{MeV}$, $f_{B_s} = 225.71\;\mathrm{MeV}$, $f_{B_s}/f_B = 1.196017$, $\xi_{\mathrm{QOU}} = 1.212924$ (`-0.19 σ` vs FLAG 2024 `1.216 ± 0.016`).

| Observable | `#21851` `arm6` (FLAG24 $f_B\sqrt{\hat B}$) | `#21750` Stage 4A (FLAG24 $f_B\sqrt{\hat B}$) | QOU `#21819` $f_B$ / $\xi_{\mathrm{QOU}}$ (`arm6`) | Experimental Benchmark (HFLAV24 / LHCb / Belle II) |
|---|---:|---:|---:|---|
| $\Delta m_{B_d}$ [ps⁻¹] | **`0.4934`** (`-0.51 σ` incl. FLAG) | `0.4887` (`-0.70 σ`) | `0.4842` | `0.5065 ± 0.0019` |
| $\Delta m_{B_s}$ [ps⁻¹] | **`17.107`** (`-0.86 σ` incl. FLAG) | `16.955` (`-1.07 σ`) | `16.371` | `17.765 ± 0.006` (LHCb 2021) |
| $\Delta m_{B_s}/\Delta m_{B_d}$ | **`34.669`** (`-0.44 σ` incl. FLAG $\xi$) | `34.697` (`-0.41 σ`) | **`34.491`** ($\xi_{\mathrm{QOU}}$, `-1.66%`) | `35.074 ± 0.132` |
| $x_d$, $\chi_d$ | `0.7495`, `0.1799` | `0.7423`, `0.1776` | `0.7355`, `0.1755` | $\chi_d = 0.1858 \pm 0.0011$ |
| $x_s$, $\chi_s$ ($1/2 - \chi_s$) | `26.003`, **`0.499262`** (`0.148%` of $1/2$) | `25.772`, `0.499248` (`0.150%`) | `24.884`, `0.499194` | $\chi_s = 0.49931$ |
| $\sin(2\beta)$ (pure QOU CKM) | **`0.71933`** (`+1.20 σ` HFLAV, `-0.01 σ` Belle II) | **`0.72029`** (`+1.25 σ` HFLAV, `+0.005 σ` Belle II) | same (hadronic-free) | `0.699 ± 0.017` (HFLAV24); `0.720 ± 0.064` (Belle II 2024) |
| $\phi_s = -2\beta_s$ [rad] (pure QOU CKM) | **`-0.03755`** (**`+0.60 σ`**) | **`-0.03764`** (**`+0.60 σ`**) | same (hadronic-free) | `-0.049 ± 0.019` (LHCb 2023 / HFLAV24) |

### Tier-1 vs Tier-2 Boundary (`fake_retirements = 0`)
- **Tier-1 (zero-fit QOU):** $q_0$ (proton anchor), $G_F$, $m_t(\overline{\mathrm{MS}})$, $M_W^{\mathrm{Planch}}$, $S_0(x_t)$, `#21819` $f_B, f_{B_s}, f_{B_s}/f_B, \xi_{\mathrm{QOU}}$, `#21851` `arm6` & `#21750` Stage 4A CKM elements/phases ($\sin(2\beta)$, $\phi_s = -2\beta_s$), and Stage-`T2` Lean proofs.
- **Tier-2 (explicitly quarantined in `BMesonMixingTier2Premises`, never retired):** FLAG 2024 lattice $f_{B_d}\sqrt{\hat B_{B_d}} = 210.6(5.5)\;\mathrm{MeV}$, $f_{B_s}\sqrt{\hat B_{B_s}} = 256.1(5.7)\;\mathrm{MeV}$, $\xi = 1.216(16)$, $\hat B_{B_d} = 1.222$, $\hat B_{B_s} = 1.232$, Buras–Jamin–Weisz NLO QCD $\eta_B = 0.5510$, PDG meson masses/lifetimes, and HFLAV 2024 / LHCb / Belle II experimental benchmarks.

---

## Literature

Prior art and corpus/external sources consulted before deriving and formalizing this audit:

1. **Inami, T., & Lim, C. S. (1981).** *Effects of Superheavy Quarks and Leptons in Low-Energy Weak Processes $K_L \to \mu\bar\mu$, $K^+ \to \pi^+\nu\bar\nu$ and $K^0 \leftrightarrow \bar K^0$*, Prog. Theor. Phys. **65**, 297–314. (Exact top-quark box loop function $S_0(x_t)$ governing $\Delta m_{B_{d,s}}$.)
2. **Buras, A. J., Jamin, M., & Weisz, P. H. (1990).** *Leading and Next-to-Leading QCD Corrections to $\varepsilon$-Parameter and $B^0\text{–}\bar B^0$ Mixing in the Presence of a Heavy Top Quark*, Nucl. Phys. B **347**, 491–536. (NLO QCD short-distance factor $\eta_B = 0.5510$.)
3. **Carter, A. B., & Sanda, A. I. (1981).** *CP violation in $B$-meson decays*, Phys. Rev. D **23**, 1567–1579; **Bigi, I. I., & Sanda, A. I. (1981).** *Notes on the observability of CP violations in $B$ decays*, Nucl. Phys. B **193**, 85–108. (Golden-mode $B_d \to J/\psi K_S$ indirect CP asymmetry $\sin(2\beta)$.)
4. **LHCb Collaboration — Aaij, R. et al. (2021).** *Precise determination of the $B_s^0\text{–}\bar B_s^0$ oscillation frequency*, Nature Phys. **18**, 1–5 [arXiv:2104.04421] ($\Delta m_{B_s} = 17.7683(51)(32)\;\mathrm{ps}^{-1}$); and **LHCb Collaboration (2023).** *Improved measurement of CP violation parameters in $B_s^0 \to J/\psi K^+ K^-$ decays*, Phys. Rev. Lett. **132**, 051802 [arXiv:2308.01468] ($\phi_s$ world precision).
5. **Belle II Collaboration — Adachi, I. et al. (2024).** *Measurement of decay-time-dependent CP violation in $B^0 \to J/\psi K_S^0$ decays using 2019–2022 Belle II data*, Phys. Rev. D **110**, 012001 [arXiv:2402.17260] ($\sin(2\beta) = 0.720 \pm 0.062 \pm 0.016$).
6. **FLAG Collaboration — Aoki, Y. et al. (2024).** *FLAG Review 2024*, [arXiv:2411.04268]. ($N_f = 2+1+1$ averages $f_{B_d}\sqrt{\hat B_{B_d}} = 210.6(5.5)\;\mathrm{MeV}$, $f_{B_s}\sqrt{\hat B_{B_s}} = 256.1(5.7)\;\mathrm{MeV}$, $\xi = 1.216(16)$.)
7. **Heavy Flavor Averaging Group [HFLAV] (2024)** & **Particle Data Group — Navas, S. et al. (2024)**, Phys. Rev. D **110**, 030001. (World averages $\Delta m_{B_d} = 0.5065(19)\;\mathrm{ps}^{-1}$, $\Delta m_{B_s} = 17.765(6)\;\mathrm{ps}^{-1}$, $\sin(2\beta) = 0.699(17)$, $\phi_s = -0.049(19)\;\mathrm{rad}$.)
8. **QOU Internal Corpus & Upstream Bridges Checked:** PRs `#21750` (unimodular-cup CKM Stage 4A), `#21819` ($f_B, f_{B_s}, \xi_{\mathrm{QOU}} = 1.2129$), `#21823` (neutral kaon $\varepsilon_K$), `#21851` (Bring `(V→W)` `arm6` CKM closure), and `#21986` (radiative $B \to X_s \gamma$ & $K_S \to \gamma\gamma$).
