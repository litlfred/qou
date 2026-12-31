# Audit: Solar `pp`–`CNO` Luminosity Sum Rule, `SNO` Neutral-Current Active-Flavor Conservation, `Borexino 2020/2022` `CNO` Discovery, & Solar-Core Gamow `q_0`-Thermostat

- **Date:** 2026-12-30
- **Status:** Certified (`allPassed = true`, `8/8` assertions, `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4 Artifact:** `folio/quantum-observable-universe/lean/QOU/Nuclear/SolarLuminosityCNOAndSNONeutralCurrentBridge.lean` (`7` pure Stage-`T2` ordered-ring theorems + zero-global-instance Tier-2 quarantine `SolarLuminosityCNOAndSNOContinuumPremise` over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero incomplete proofs, zero extra axioms)
- **Dual-Engine Probe:** `computations/nuclear/solar_luminosity_cno_and_sno_nc_probe.py` (`115`-dps `flint.arb` + `110`-dps `mpmath` + exact SymPy, `85`-dps output, `0` numerical quadratures, `0` float literals, `nonexact-compute-audit {}`)
- **Witness:** `computations/nuclear/solar-luminosity-cno-and-sno-nc.witness.json` (strict 2-step `commitSha == scriptCommitSha`, `0` raw JSON floats, `0` float64 padding, `max_dual_diff = 2.81e-110`)

---

## 1. Executive Summary

This audit connects QOU's zero-fit upstream nuclear and neutrino predictions — `Pathway A1` neutron beta endpoint $Q_n = 782.369\;\mathrm{keV}$, Fujita–Miyazawa 3N $B({}^4\mathrm{He}) = 28.3164\;\mathrm{MeV}$ (`#21820`), `#21861` `pp` fusion, `#21867` MSW `^8B` survival probability $P_{ee}({}^8\mathrm{B}) = 0.32985\text{–}0.33099$, and `#21857` $\kappa_\alpha = -6.86193$ — directly to four pillars of solar neutrino physics: (i) the Bahcall luminosity-neutrino conservation sum rule, (ii) the model-independent `SNO` `CC / ES / NC` active-flavor triangle, (iii) `Borexino 2020/2022`'s `5σ` `CNO` discovery and the open Solar Abundance Problem, and (iv) the solar-core Gamow-peak `^8B` $T_c^{25}$ thermometer and `q_0`-thermostat — with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

### Headline Certified Findings

1. **Zero-Fit `Q_eff` & Bahcall Solar Luminosity Sum Rule (`L_ν / L_⊙ = 1.027 ± 0.093`):**
   - Exact ring identity (`solar_qeff_mass_binding_identity`): $Q_{\mathrm{eff}} = 4 m_p - m_{{}^4\mathrm{He}} + 2 m_e = B({}^4\mathrm{He}) - 2 Q_n$.
   - Zero-fit QOU (`FM-3N` + `Pathway A1`): **$Q_{\mathrm{eff}}^{\mathrm{QOU}} = 26.751670\;\mathrm{MeV}$** vs AME2020/PDG **`26.730996 MeV`** (**`+0.0773%`**, `+20.7 keV`!).
   - Exact IAU 2015 solar constant $K_\odot = L_\odot / (4\pi\,\mathrm{AU}^2) = 1361.167\;\mathrm{W\,m^{-2}} = 8.49573 \times 10^{11}\;\mathrm{MeV\,cm^{-2}\,s^{-1}}$.
   - Summing **Borexino (2018/2020/2022)** measured `pp`, `^7Be`, `pep`, `^8B`, and `CNO` fluxes yields **$L_\nu / L_\odot = 1.0268 \pm 0.0927$** (`+0.29σ` from unity), confirming solar thermal equilibrium across the `10^5 yr` photon diffusion timescale (`B16-GS98`: `L_ν / L_⊙ = 1.000`).
2. **Model-Independent `SNO` `CC / ES / NC` Triangle vs QOU `#21867` MSW (`0.71σ` Agreement):**
   - Exact ordered-ring theorem (`sno_cc_es_nc_active_flavor_conversion_triangle`): for $0 < r_{\mathrm{ES}} < 1$, $\Phi_{\mathrm{CC}} < \Phi_{\mathrm{ES}} < \Phi_{\mathrm{NC}} \iff \Phi_{\mu\tau} > 0$, directly proving active-flavor conversion without solar-model inputs.
   - **SNO 2002 PRL:** $\Phi_{\mathrm{CC}} = 1.76 < \Phi_{\mathrm{ES}} = 2.39 < \Phi_{\mathrm{NC}} = 5.09 \times 10^6\;\mathrm{cm}^{-2}\mathrm{s}^{-1}$ (triangle-predicted $\Phi_{\mathrm{ES}} = 2.277$, `-0.43σ`).
   - **SNO 2013 PRC combined:** $\Phi_{\mathrm{NC}} = 5.25 \pm 0.16 \times 10^6$, $P_{ee}({}^8\mathrm{B}) = 0.317 \pm 0.018 \implies \Phi_{\mu\tau}/\Phi_{\mathrm{NC}} = \mathbf{68.30\%}$ (**`19.30σ`** active flavor conversion).
   - **QOU `#21867` zero-fit MSW prediction:** $P_{ee}({}^8\mathrm{B}) = \mathbf{0.32985}$ (`Hodge_Cup_A`, active conversion **`67.02%`**, **`+0.71σ`** vs SNO 2013) and $0.33099$ (`Hodge_Cup_G`, **`66.90%`**, `+0.78σ`).
3. **`Borexino 2020/2022` `CNO` Discovery & Open Solar Abundance Problem (`fake_retirements = 0`):**
   - Borexino's combined CNO flux $\Phi_{\mathrm{CNO}} = 6.7^{+2.0}_{-0.8} \times 10^8\;\mathrm{cm}^{-2}\mathrm{s}^{-1}$ contributes **`0.992%`** of $L_\odot$ (`B16-GS98` HZ: `0.722%`, `B16-AGSS09` LZ: `0.520%`), pulling `+1.89σ` above `B16-GS98` (HZ) vs **`+3.64σ`** above `B16-AGSS09` (LZ) — favoring High Metallicity (`GS98`) alongside helioseismology while preserving the open 3D-spectroscopy Solar Abundance Problem honestly (`fake_retirements = 0`).
4. **Solar-Core Gamow-Peak `T_c^{25}` Thermometer (`0.12%`) & `q_0`-Thermostat (`|Δq / q_0| ≤ 3.3–7.4 × 10^{-4}`):**
   - At solar core $T_c = 1.57 \times 10^7\;\mathrm{K}$ ($k_B T_c = 1.3529\;\mathrm{keV}$):
     - `p + p`: $\tau_{pp} = 13.500$, $n_{pp} = 3.833$ ($\approx 4$),
     - `p + ^7Be`: $\tau_{17} = 40.994$, $n_{17} = 13.00$ (cumulative `^8B` $\propto T_c^{25}$, `d ln Φ_8B / d ln Φ_pp = 25/4 = 6.25`),
     - `p + ^{14}N` (CNO): $\tau_{1,14} = 60.825$, $n_{\mathrm{CNO}} = 19.61$.
   - SNO 2013's `3.05%` `1σ` `^8B` precision pins $T_c$ to **`0.122%`** (`19 kK` out of `15.7 MK`!).
   - Because Gamow Coulomb-barrier elasticity $c_\alpha = -\frac{2}{3}\tau < 0$ pairs with QOU's $\kappa_\alpha = -6.8619 < 0$ to yield positive $S_q = c_\alpha \kappa_\alpha > 0$ (`gamow_alpha_q0_thermostat_scaling`), solar neutrino fluxes act as a **`10^{-4}`-level stellar-core `q_0` thermostat**: **`|Δq / q_0|_{2\sigma} ≤ 3.25 × 10^{-4}` (`0.0325%`, pure Gamow `p + ^7Be`)** to **`7.40 × 10^{-4}` (`0.0740%`, fixed-$L_\odot$ SSM hydrostatic)** and **`8.58 × 10^{-4}` (`0.0858%`, Borexino `CNO`)**!

---

## 2. Explicit Tier-1 vs Tier-2 Quarantine Ledger (`fake_retirements = 0`)

| Layer | Status | Scope & Certified Contents | Fitted Parameters |
| :--- | :--- | :--- | :---: |
| **Tier-1A: Stage-`T2` Lean 4 Algebra** | Pure ordered-ring proofs | `7` theorems in `SolarLuminosityCNOAndSNONeutralCurrentBridge.lean`: `Q_eff = B(^4He) - 2 Q_n`, Bahcall `pp + CNO` closure, model-independent SNO `CC < ES < NC ↔ 0 < Φ_μτ` triangle & `P_ee + P_μτ = 1`, Gamow `3n = τ - 2` & `25/4` `^8B`/`pp` thermometer, and positive solar thermostat `S_q = c_α κ_α > 0`. | `0` |
| **Tier-1B: Upstream QOU Inputs** | Zero-fit merged witnesses | $Q_{\mathrm{eff}}^{\mathrm{FM}} = 26.7517\;\mathrm{MeV}$ (`+0.077%`), `#21867` MSW $P_{ee}({}^8\mathrm{B}) = 0.32985\text{–}0.33099$ (`67.0%` active conversion), `#21857` $\kappa_\alpha = -6.86193$, and `115/110`-dps Gamow $\tau$ factors (`max_dual_diff = 2.81e-110`). | `0` |
| **Tier-2: Zero-Global-Instance Quarantined Premises** | Explicitly conditional (`0` global instances) | `SolarLuminosityCNOAndSNOContinuumPremise` quarantines Borexino `2018/2020/2022` fluxes, SNO `2002/2013` combined fluxes, and the open `B16-GS98` (HZ) vs `B16-AGSS09` (LZ) Solar Abundance Problem (`Vinyoles et al. 2017`). | `0` |

---

## 3. Certified Numerical Tables

### 3.1 Solar `Q_eff`, Bahcall Luminosity Balance & `CNO` Metallicity Comparison

| Quantity / Model | Certified Value | Comparison / Pull |
| :--- | :---: | :--- |
| $Q_{\mathrm{eff}}$ (AME2020 + PDG 2024) | $26.730996\;\mathrm{MeV}$ | Exact reference |
| **$Q_{\mathrm{eff}}$ (QOU `FM-3N` + `Pathway A1`, 0 fits)** | **$26.751670\;\mathrm{MeV}$** | **`+0.0773%`** (`+20.7 keV`) |
| $Q_{\mathrm{eff}}$ (QOU bare `K_4` + `Pathway A1`, 0 fits) | $26.871042\;\mathrm{MeV}$ | `+0.524%` |
| Borexino `2018–2022` $L_\nu / L_\odot$ | **$1.0268 \pm 0.0927$** | **`+0.29σ`** from `1.000` |
| Borexino `CNO` fraction of $L_\odot$ (`6.7^{+2.0}_{-0.8} × 10^8`) | **$0.992\%$** | `5σ` discovery (`Borexino 2020/2022`) |
| `B16-GS98` (HZ) `CNO` (`4.88 ± 0.54 × 10^8`) | $0.722\%$ of $L_\odot$ | Borexino pull `+1.89σ` (favored) |
| `B16-AGSS09` (LZ) `CNO` (`3.51 ± 0.36 × 10^8`) | $0.520\%$ of $L_\odot$ | Borexino pull **`+3.64σ`** (disfavored; open problem) |

### 3.2 `SNO` Active-Flavor Triangle vs QOU `#21867` MSW

| Dataset / QOU Arm | $\Phi_{\mathrm{CC}}$ ($10^6$) | $\Phi_{\mathrm{ES}}$ ($10^6$) | $\Phi_{\mathrm{NC}}$ ($10^6$) | $P_{ee}({}^8\mathrm{B})$ | Active Conversion $\Phi_{\mu\tau}/\Phi_{\mathrm{NC}}$ | Pull / Significance |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| SNO 2002 PRL | $1.76 \pm 0.11$ | $2.39 \pm 0.26$ (pred $2.28$) | $5.09 \pm 0.64$ | $0.346$ | $65.42\%$ | $5.13\sigma$ ($\Phi_{\mu\tau} > 0$) |
| **SNO 2013 PRC combined** | $1.664$ (inferred) | $2.221$ (inferred) | **$5.25 \pm 0.16$** | **$0.317 \pm 0.018$** | **$68.30\%$** | **`19.30σ`** ($\Phi_{\mu\tau} > 0$) |
| **QOU `#21867` `Hodge_Cup_A` (0 fits)** | — | — | — | **$0.32985$** | **$67.02\%$** | **`+0.71σ`** vs SNO 2013 |
| **QOU `#21867` `Hodge_Cup_G` (0 fits)** | — | — | — | **$0.33099$** | **$66.90\%$** | **`+0.78σ`** vs SNO 2013 |

### 3.3 Solar-Core Gamow-Peak Thermostat (`T_c = 15.7 MK`, `selected = "none"`)

| Thermostat Arm | $c_\alpha$ | $S_q = \partial\ln\Phi / \partial\ln q$ | Obs `2σ` Rel. Tol. | Solar `2σ` $|\Delta q / q_0|$ |
| :--- | :---: | :---: | :---: | :---: |
| **`thermo1_pure_gamow_pBe7_8B`** | $-27.329$ | **$+187.53$** | $6.095\%$ (SNO `^8B`) | **`0.0325%`** (`3.25e-4`) |
| **`thermo2_ssm_fixed_Lsun_hydrostatic_8B`** | $-12.000$ | **$+82.34$** | $6.095\%$ (SNO `^8B`) | **`0.0740%`** (`7.40e-4`) |
| `thermo3_cno_gamow_pN14_Borexino` | $-40.550$ | $+278.25$ | $23.88\%$ (Borexino CNO) | **`0.0858%`** (`8.58e-4`) |

---

## 4. Verification Checklist

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint.py --fail-on minor` (`0` critical, `0` major, `0` minor), zero forbidden tokens.
- **Dual-Engine Agreement:** `115`-dps `flint.arb` vs `110`-dps `mpmath` max diff **`2.81e-110`** (`< 1e-95`); `6/6` SymPy symbolic defects `0`.
- **Precision Hygiene:** `nonexact-compute-audit {}`, `mpf_float_source_audit []`, `0` raw JSON floats, `0` float64 padding, `ruff check` clean, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **J. N. Bahcall**, *Neutrino Astrophysics* (Cambridge University Press, 1989); **J. N. Bahcall**, "Luminosity Constraint on Solar Neutrino Fluxes," *Physical Review C* **65**, 025801 (2002).
2. **J. N. Bahcall and A. Ulmer**, "The Temperature Dependence of Solar Neutrino Fluxes," *Physical Review D* **53**, 4202–4210 (1996).
3. **Q. R. Ahmad et al. (SNO Collaboration)**, "Direct Evidence for Neutrino Flavor Transformation from Neutral-Current Interactions in the Sudbury Neutrino Observatory," *Physical Review Letters* **89**, 011301 (2002).
4. **B. Aharmim et al. (SNO Collaboration)**, "Combined Analysis of All Three Phases of Solar Neutrino Data from the Sudbury Neutrino Observatory," *Physical Review C* **88**, 025501 (2013).
5. **M. Agostini et al. (Borexino Collaboration)**, "Comprehensive Measurement of $pp$-Chain Solar Neutrinos," *Nature* **562**, 505–510 (2018); "Experimental Evidence of Neutrinos Produced in the CNO Fusion Cycle in the Sun," *Nature* **587**, 577–582 (2020); **S. Appel et al. (Borexino Collaboration)**, "Improved Measurement of Solar Neutrinos from the Carbon-Nitrogen-Oxygen Cycle by Borexino and Its Implications for the Standard Solar Model," *Physical Review Letters* **129**, 252701 (2022).
6. **N. Vinyoles, A. M. Serenelli, F. L. Villante, S. Basu, J. Bergström, M. C. Gonzalez-Garcia, M. Maltoni, C. Peña-Garay, and N. Song**, "A New Generation of Standard Solar Models," *The Astrophysical Journal* **835**, 202 (2017).
7. **E. G. Adelberger et al.**, "Solar Fusion Cross Sections. II. The $pp$ Chain and CNO Cycles," *Reviews of Modern Physics* **83**, 195–245 (2011).
8. **A. Coc, N. J. Nunes, K. A. Olive, J.-P. Uzan, and E. Vangioni**, "Coupled Variations of Fundamental Couplings and Primordial Nucleosynthesis," *Physical Review D* **76**, 023511 (2007); **S. Ekström et al.**, *Astronomy & Astrophysics* **514**, A62 (2010).
