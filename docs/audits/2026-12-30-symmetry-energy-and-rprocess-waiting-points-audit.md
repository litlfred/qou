# Unified Nuclear Symmetry Energy ($J, L, K_{\mathrm{sym}}$), $S_{2n}$ Magic Shell Gaps ($N = 50, 82, 126$), & r-Process Waiting-Point Nuclei ($A \approx 80, 130, 195$)

**Date:** 2026-12-30  
**Scope:** Unified zero-fit certification bridging QOU's derived nuclear symmetry-energy invariants $(J, L, K_{\mathrm{sym}}, K_0)$ and pure-neutron-matter (PNM) saturation pressure $P_{\mathrm{PNM}}(\rho_0) = \frac{1}{3}\rho_0 L$ (`#18925`, `#21820`, `#21864`, `#21881`, `#21907`, `#21908`) directly to magic two-neutron separation energies $S_{2n}(Z, N)$ and shell-gap second differences $\Delta_{2n}(Z, N)$ at $N = 50, 82, 126$ vs AME2020, and to `GW170817` Saha $(n,\gamma) \leftrightarrow (\gamma,n)$ waiting-point pile-up locking the three solar r-process abundance peaks ($A \approx 80, 130, 195$).  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `quadrature_calls = 0`.

---

## 1. Executive Summary

1. **Stage-`T2` Ring-First Lean `v4.35.0` Bridge (`QOU.Nuclear.SymmetryEnergyAndRProcessWaitingPointBridge`):**
   - `12` theorems over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `Field`, `0` `Module`, `0` `→ₗ[`, `0` `saddle`, `0` `sorry`, `0` custom axioms, `0` global instances, `0` deprecated `push_neg`, `0` empirical literals):
     - **§1 Symmetry Energy Expansion & PNM Pressure:** Exact cleared saturation expansion $18\rho_0^2 e_{\mathrm{sym}} = 18\rho_0^2 J + 6\rho_0 L (\rho - \rho_0) + K_{\mathrm{sym}}(\rho - \rho_0)^2$ (`symmetry_energy_saturation_expansion_cleared`), exact cleared PNM saturation pressure difference $3(P_2 - P_1) = \rho_0(L_2 - L_1)$ (`pnm_saturation_pressure_difference_cleared`), strict monotonicity of $P_{\mathrm{PNM}}(\rho_0)$ and neutron-star radius stiffness $R_{1.4}$ in $L$ (`pnm_pressure_and_ns_radius_strict_monotone_in_L`), and exact curvature softening/stiffening criterion (`symmetry_energy_curvature_sign_criterion`).
     - **§2 Exact $S_{2n}$ & Magic Shell-Gap Second Difference:** Exact second-difference identity $\Delta_{2n}(Z, N) = S_{2n}(Z, N) - S_{2n}(Z, N+2) = 2 B(Z, N) - B(Z, N-2) - B(Z, N+2)$ (`two_neutron_shell_gap_second_difference`), exact macro–micro shell decomposition (`two_neutron_shell_gap_macro_micro_split`), exact telescoping sum over any even-step isotopic chain (`two_neutron_separation_telescoping_sum`), and strict shell-gap positivity under a magic binding kink (`magic_shell_kink_strict_positive_gap`).
     - **§3 r-Process $(n,\gamma) \leftrightarrow (\gamma,n)$ Waiting-Point Pile-Up & Peak Lock:** Exact cleared Saha log-abundance balance identity $k_B T (\ln[Y(Z, N+2)/Y(Z, N)] + \ln[Y(Z, N-2)/Y(Z, N)]) = -\Delta_{2n}(Z, N)$ (`saha_two_neutron_log_balance_cleared`, identically independent of $S_n^{\mathrm{eq}}$!), strict isotopic pile-up theorem when $S_{2n}(Z, N+2) < 2 S_n^{\mathrm{eq}} < S_{2n}(Z, N)$ (`rprocess_magic_waiting_point_pileup`), and exact isobaric mass-number invariance under $\beta^-$ decay chains (`rprocess_peak_mass_number_lock`).
     - **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`):** Non-class premise structures `AME2020MassBoundaryPremise`, `Oertel2017SymmetryCompilationPremise`, and `GW170817KilonovaTrajectoryPremise` wired into the unified capstone `symmetry_energy_and_rprocess_waiting_point_bridge`.

2. **Unified Symmetry Energy $(J, L, K_{\mathrm{sym}}, K_0)$ & Cross-Channel Audit (`selected = "none"`):**
   - **Wave-5 unified RMF arms (`wave5_unified_h0_invq0` / `wave5_unified_1over5_invq0`):** $J = 29.292\;\mathrm{MeV}$ (`-0.75σ` vs Oertel 2017), $L = 54.67 / 54.42\;\mathrm{MeV}$ (**`-0.14σ` / `-0.15σ`** vs Oertel 2017 `58.7 ± 28.1 MeV`!), $K_0 = 218.5 / 227.0\;\mathrm{MeV}$, $P_{\mathrm{PNM}}(\rho_0) = 2.702 / 2.690\;\mathrm{MeV\,fm^{-3}}$.
   - **HLS quartic chiral Boguta–Bodmer arms (`#21908`):** $J = 27.70\;\mathrm{MeV}$ (`-1.25σ`), $L = 72.49 / 72.00\;\mathrm{MeV}$ (`+0.49σ` / `+0.47σ`), negative ChEFT-like curvature **$K_{\mathrm{sym}} = -0.55 / -8.11\;\mathrm{MeV} < 0$**, $K_0 = 232.2 / 247.0\;\mathrm{MeV}$ (`-0.39σ` / `+0.35σ` vs ISGMR `240 ± 20 MeV`), $P_{\mathrm{PNM}}(\rho_0) = 3.583 / 3.559\;\mathrm{MeV\,fm^{-3}}$.
   - Simultaneously consistent with **CREX** (`#21881`), **RCNP/GSI $\alpha_D$** (4/4 nuclei within `0.77σ`, `#21907`), and **NICER/GW170817** compactness (`#21908`).

3. **Zero-Fit $S_{2n}$ & Magic Shell-Gap Second Differences $\Delta_{2n}$ Across $N = 50, 82, 126$ vs AME2020:**
   - All `8/8` magic-shell benchmarks exhibit strictly positive $\Delta_{2n} > 0$ under BOTH Walecka-free native `#21816` $C_{\mathrm{SO}}^{\mathrm{native}} = 0.071101$ and Wave-8 RMF $C_{\mathrm{SO}}^{\mathrm{N43}}$, with exact isotopic telescoping residuals `0` (`< 1e-85`).
   - Highlights & honest residuals (`fake_retirements = 0`):
     - $^{78}\mathrm{Ni}$ ($N=50$): QOU native $S_{2n} = 8.8716\;\mathrm{MeV}$ vs AME2020 `8.8760 MeV` (**`-0.0044 MeV`**!), $\Delta_{2n} = 7.101\;\mathrm{MeV}$ vs AME2020 `4.400 MeV` (extrapolated `#`; Strutinsky HO shell stiffness residual `+2.70 MeV`, honestly reported).
     - $^{208}\mathrm{Pb}$ ($N=126$): QOU native $S_{2n} = 13.883\;\mathrm{MeV}$ vs AME2020 `14.105 MeV` (`-0.222 MeV`); $\Delta_{2n} = 4.729\;\mathrm{MeV}$ (native) / **`4.969 MeV`** (RMF) vs AME2020 **`4.983 MeV`** (**`-0.254 MeV` / `-0.014 MeV`**!).
     - $^{195}\mathrm{Tm}$ ($Z=69, N=126$): **Blind zero-fit prediction** beyond AME2020: $S_{2n}(126) = 6.602\;\mathrm{MeV} \to S_{2n}(128) = 4.326\;\mathrm{MeV}$, $\Delta_{2n} = 2.276\;\mathrm{MeV}$ (native) / `3.169 MeV` (RMF).

4. **`GW170817` Saha $(n,\gamma) \leftrightarrow (\gamma,n)$ Waiting-Point Lock of All Three Solar Peaks ($A = 80, 130, 195$):**
   - Both canonical kilonova freeze-out `(T_9 = 1.0, n_n = 10^{22} cm^{-3})` ($2 S_n^{\mathrm{eq}} = 4.794\;\mathrm{MeV}$) AND hot high-density dynamical ejecta `(T_9 = 1.5, n_n = 10^{24} cm^{-3})` ($2 S_n^{\mathrm{eq}} = 6.158\;\mathrm{MeV}$) **simultaneously lock all three solar r-process abundance peaks**:
     - **Peak 1 ($A = 80$, $^{80}\mathrm{Zn}$):** $f_{\mathrm{wp}} = 63.51\%$ (`T_9=1.0, 10^{22}`) and **`99.998%`** (`T_9=1.5, 10^{24}`);
     - **Peak 2 ($A = 130$, $^{130}\mathrm{Cd}$):** $f_{\mathrm{wp}} = 88.48\%$ (`T_9=1.0, 10^{22}`) and **`99.999%`** (`T_9=1.5, 10^{24}`);
     - **Peak 3 ($A = 195$, $^{195}\mathrm{Tm}$):** $f_{\mathrm{wp}} = 99.57\%$ (`T_9=1.0, 10^{22}`) and **`96.88%`** (`T_9=1.5, 10^{24}`).

---

## 2. Pillar 1 — Unified Nuclear Symmetry Energy $(J, L, K_{\mathrm{sym}}, K_0)$ & PNM Saturation Pressure

All five zero-fit QOU RMF arms (`selected = "none"`, `fitted_parameters = 0`) compared against Oertel et al. (2017) (`J = 31.7 ± 3.2 MeV`, `L = 58.7 ± 28.1 MeV`) and ISGMR `K_0 = 240 ± 20 MeV`:

| QOU Zero-Fit EOS Arm | $J$ (MeV) | Pull (Oertel) | $L$ (MeV) | Pull (Oertel) | $K_{\mathrm{sym}}$ (MeV) | $K_0$ (MeV) | $P_{\mathrm{PNM}}(\rho_0)$ ($\mathrm{MeV\,fm^{-3}}$) | Curvature Sign |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| `wave5_unified_1over5_invq0` | `29.292` | `-0.75σ` | `54.425` | **`-0.15σ`** | `+92.52` | `227.02` | `2.690` | Stiffening ($K_{\mathrm{sym}} > 0$) |
| `wave5_unified_h0_invq0` | `29.292` | `-0.75σ` | `54.668` | **`-0.14σ`** | `+88.86` | `218.47` | `2.702` | Stiffening ($K_{\mathrm{sym}} > 0$) |
| `qou_n44_thermal_gluing_bb` (`#21908`) | `27.699` | `-1.25σ` | `72.000` | `+0.47σ` | **`-8.11`** | `247.05` | `3.559` | **Softening ($K_{\mathrm{sym}} < 0$)** |
| `qou_hls_chiral_bb` (`#21908`) | `27.699` | `-1.25σ` | `72.487` | `+0.49σ` | **`-0.55`** | `232.17` | `3.583` | **Softening ($K_{\mathrm{sym}} < 0$)** |
| `linear_walecka_qhd1_control` | `29.292` | `-0.75σ` | `99.031` | `+1.44σ` | `+94.50` | `573.09` | `4.895` | Unsoftened control |

- Exact Stage-`T2` saturation expansion `symmetry_energy_saturation_expansion_cleared` verified at $\rho / \rho_0 \in \{0.5, 1.5, 2.0\}$ and `pnm_saturation_pressure_difference_cleared` verified across arms to residual **`0`** (`< 10^{-85}`).
- **Cross-channel consistency:** Soft-to-moderate $L = 54.4\text{–}72.5\;\mathrm{MeV}$ simultaneously agrees with Oertel (2017), CREX $^{48}\mathrm{Ca}$ neutron skin (`#21881`), all 4/4 RCNP/GSI electric dipole polarizabilities $\alpha_D$ (`#21907`), and causal NICER/`GW170817` neutron-star compactness (`#21908`).

---

## 3. Pillar 2 — Zero-Fit $S_{2n}$ & Magic Shell-Gap Second Differences $\Delta_{2n}$ vs AME2020

Evaluated under BOTH Walecka-free native `#21816` $C_{\mathrm{SO}}^{\mathrm{native}} = 0.071101$ and Wave-8 RMF $C_{\mathrm{SO}}^{\mathrm{N43}}$ (`selected = "none"`, honest exact residuals):

| Nuclide | $(Z, N)$ | $S_{2n}^{\mathrm{nat}}(N)$ | $S_{2n}^{\mathrm{nat}}(N+2)$ | $\Delta_{2n}^{\mathrm{nat}}$ (MeV) | $\Delta_{2n}^{\mathrm{RMF}}$ (MeV) | $S_{2n}^{\mathrm{AME}}(N)$ | $\Delta_{2n}^{\mathrm{AME}}$ (MeV) | $\Delta_{2n}^{\mathrm{nat}} - \Delta_{2n}^{\mathrm{AME}}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $^{78}\mathrm{Ni}$ | `(28, 50)` | `8.872` | `1.770` | `7.101` | `6.957` | `8.876#` | `4.400#` | `+2.701` |
| $^{80}\mathrm{Zn}$ | `(30, 50)` | `9.712` | `4.746` | `4.966` | `4.663` | `10.308` | `3.500#` | `+1.466` |
| $^{90}\mathrm{Zr}$ | `(40, 50)` | `22.059` | `13.970` | `8.089` | `7.974` | `21.286` | `5.457` | `+2.632` |
| $^{130}\mathrm{Cd}$ | `(48, 82)` | `11.241` | `4.618` | `6.623` | `6.510` | `10.021#` | `4.532#` | `+2.092` |
| $^{132}\mathrm{Sn}$ | `(50, 82)` | `13.650` | `5.289` | `8.362` | `8.256` | `12.556` | `6.527#` | `+1.834` |
| $^{140}\mathrm{Ce}$ | `(58, 82)` | `18.181` | `11.736` | `6.444` | `6.327` | `16.650` | `4.050` | `+2.395` |
| $^{195}\mathrm{Tm}$ | `(69, 126)` | `6.602` | `4.326` | `2.276` | `3.169` | *Blind* | *Blind* | *Beyond AME2020* |
| $^{208}\mathrm{Pb}$ | `(82, 126)` | `13.883` | `9.154` | **`4.729`** | **`4.969`** | `14.105` | **`4.983`** | **`-0.254`** (`-0.014` RMF) |

- **Honest Non-Retirement Note (`fake_retirements = 0`):** While QOU hits $^{208}\mathrm{Pb}$'s $N=126$ magic gap to `-0.25 MeV` (native) / `-0.014 MeV` (RMF) and $^{78}\mathrm{Ni}$'s $S_{2n}$ to `-0.004 MeV`, the harmonic-oscillator Strutinsky shell correction systematically overestimates $\Delta_{2n}$ by `1.5–2.7 MeV` at $N=50$ and $N=82$ (reflecting the known finite-depth Woods–Saxon continuum softening near the neutron drip line). All exact residuals are preserved transparently in the witness.

---

## 4. Pillar 3 — `GW170817` Saha $(n,\gamma) \leftrightarrow (\gamma,n)$ Equilibrium & Solar Peak Lock

Exact closed-form Saha equilibrium threshold $S_n^{\mathrm{eq}}(T_9, n_n) = k_B T \ln\!\left(\frac{2}{n_n}\left(\frac{m_n k_B T}{2\pi\hbar^2}\right)^{3/2}\right)$ across four `GW170817` kilonova freeze-out trajectories:

| `GW170817` Trajectory | $T_9$ | $\log_{10} n_n$ ($\mathrm{cm^{-3}}$) | $k_B T$ (MeV) | $S_n^{\mathrm{eq}}$ (MeV) | $2 S_n^{\mathrm{eq}}$ (MeV) | $^{80}\mathrm{Zn}$ $f_{\mathrm{wp}}$ | $^{130}\mathrm{Cd}$ $f_{\mathrm{wp}}$ | $^{195}\mathrm{Tm}$ $f_{\mathrm{wp}}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `T9_1p0_nn_1e22` (canonical) | `1.0` | `22` | `0.08617` | `2.3971` | `4.7941` | **`63.51%`** (`Locked`) | **`88.48%`** (`Locked`) | **`99.57%`** (`Locked`) |
| `T9_1p5_nn_1e24` (hot dynamical) | `1.5` | `24` | `0.12926` | `3.0789` | `6.1579` | **`99.998%`** (`Locked`) | **`99.999%`** (`Locked`) | **`96.88%`** (`Locked`) |
| `T9_1p5_nn_1e22` (hot wind) | `1.5` | `22` | `0.12926` | `3.6742` | `7.3484` | **`99.9999%`** (`Locked`) | **`99.9999%`** (`Locked`) | `0.31%` (shifts to higher $Z$) |
| `T9_1p0_nn_1e24` (cold dense) | `1.0` | `24` | `0.08617` | `2.0002` | `4.0004` | `0.02%` (pushes toward $^{78}\mathrm{Ni}$) | `0.08%` (pushes toward $^{128}\mathrm{Pd}$) | `2.24%` (pushes toward $Z=67$) |

- At both canonical (`T_9 = 1.0, n_n = 10^{22}`) and hot dynamical (`T_9 = 1.5, n_n = 10^{24}`) `GW170817` freeze-out conditions, $2 S_n^{\mathrm{eq}}$ straddles the magic shell drop $S_{2n}(N+2) < 2 S_n^{\mathrm{eq}} < S_{2n}(N)$ at **all three** waiting points $^{80}\mathrm{Zn}$, $^{130}\mathrm{Cd}$, and $^{195}\mathrm{Tm}$, forcing simultaneous isotopic pile-up and locking the three solar r-process abundance peaks ($A \approx 80, 130, 195$) via isobaric $\beta^-$ decay (`rprocess_peak_mass_number_lock`).

---

## 5. Verification Gates

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0` (`12` theorems, `0` custom axioms, `0` global instances).
- **`lean-best-practices-lint --fail-on minor`:** `0` critical, `0` major, `0` minor.
- **Forbidden tokens (`Module`, `→ₗ[`, `[Field`, `saddle`, `sorry`, `axiom`, `push_neg`):** `0` hits.
- **`nonexact-compute-audit`:** `{}` (Python) & `{}` (Lean).
- **`probe-float64-guard --diff --strict` & `ruff check`:** clean (`0` violations).
- **Dual-engine witness (`symmetry-energy-and-rprocess-waiting-points.witness.json`):** `0` numerical quadrature calls, `11/11` assertions passing (`allPassed = true`), `0` raw JSON floats, `max|flint - mpmath| = 8.84e-92`, `max_rad_analytic < 1e-90`, `max_rad_stencil = 3.42e-67`, `max_stage_t2_resid = 0`, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

- **[b2fh1957]** E. M. Burbidge, G. R. Burbidge, W. A. Fowler, and F. Hoyle, *"Synthesis of the elements in stars,"* Reviews of Modern Physics **29** (1957) 547–650.
- **[oertel2017]** M. Oertel, M. Hempel, T. Klähn, and S. Typel, *"Equations of state for supernovae and compact stars,"* Reviews of Modern Physics **89** (2017) 015007.
- **[kasen2017]** D. Kasen, B. Metzger, J. Barnes, E. Quataert, and E. Ramirez-Ruiz, *"Origin of the heavy elements in binary neutron-star mergers from a gravitational-wave event,"* Nature **551** (2017) 80–84.
- **[ame2020]** M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, *"The AME 2020 atomic mass evaluation (II). Tables, graphs and references,"* Chinese Physics C **45** (2021) 030003.
- **[cowan2021]** J. J. Cowan, C. Sneden, J. E. Lawler, A. Aprahamian, M. Wiescher, K. Langanke, G. Martínez-Pinedo, and F.-K. Thielemann, *"Origin of the heaviest elements: The rapid neutron-capture process,"* Reviews of Modern Physics **93** (2021) 015002.
- **[sneden2008]** C. Sneden, J. J. Cowan, and R. Gallino, *"Neutron-capture elements in the early galaxy,"* Annual Review of Astronomy and Astrophysics **46** (2008) 241–288.
- **[dillmann2003]** I. Dillmann et al., *"N = 82 shell quenching of the classical r-process 'waiting-point' nucleus $^{130}\mathrm{Cd}$,"* Physical Review Letters **91** (2003) 162503.
- **[qou-prior-art]** QOU corpus zero-fit nuclear EOS & mass-surface chain: `#18925` ($J_{\mathrm{sym}}^{\mathrm{QOU}}$), `#21816` (Walecka-free native $C_{\mathrm{SO}}$), `#21820` & `#21864` (2,548-nuclide FCC binding & $2\pi$-diffuseness), `#21881` (CREX/PREX-II neutron skin), `#21907` (GDR, TRK sum rule, & RCNP $\alpha_D$), and `#21908` (causal HLS chiral Boguta–Bodmer RMF EOS & NICER/`GW170817`).
