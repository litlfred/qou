# Audit: Precision Big Bang Nucleosynthesis (`^4He Y_p`, `D/H`, `^3He/H`, & Honest Cosmological `^7Li` Problem) + QOU `q_0`-Elasticity Window at `z ≈ 4 × 10⁸`

- **Date:** 2026-12-30
- **Status:** Certified (`allPassed = true`, `8/8` assertions, `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4 Artifact:** `folio/quantum-observable-universe/lean/QOU/Nuclear/PrecisionBBNLightElementsLithiumAndQSensitivityBridge.lean` (`8` pure Stage-`T2` ordered-ring theorems + zero-global-instance Tier-2 quarantine `PrecisionBBNAndLithiumContinuumPremise` over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero incomplete proofs, zero extra axioms)
- **Dual-Engine Probe:** `computations/nuclear/precision_bbn_light_elements_lithium_and_q_sensitivity_probe.py` (`115`-dps `flint.arb` + `110`-dps `mpmath` + exact SymPy, `85`-dps output, `0` numerical quadratures, `0` float literals, `nonexact-compute-audit {}`)
- **Witness:** `computations/nuclear/precision-bbn-light-elements-lithium-and-q-sensitivity.witness.json` (strict 2-step `commitSha == scriptCommitSha`, `0` raw JSON floats, `0` float64 padding, `max_dual_diff = 3.65e-85`)

---

## 1. Executive Summary

This audit evaluates the full precision Big Bang Nucleosynthesis (`BBN`) primordial light-element ladder (`^4He Y_p`, `D/H`, `^3He/H`, and `^7Li/H`) at the Planck 2018 / PDG 2024 baryon-to-photon ratio $\eta_{10} = 6.104 \pm 0.055$ and $N_{\mathrm{eff}} = 3.044$ (`SU(7)_dark ΔN_eff = 0`) using QOU's upstream zero-fit nuclear inputs — `Pathway A1` neutron–proton mass splitting $\Delta m_{np} = 1.293368\;\mathrm{MeV}$ (`+27.5 ppm`), free-neutron lifetime $\tau_n = 878.261\;\mathrm{s}$ (`-0.28σ` vs bottle average), and Fujita–Miyazawa 3N deuteron binding $B_d^{\mathrm{FM}} = 2.1830\;\mathrm{MeV}$ (`-1.87%`) — and computes the exact `z ≈ 4 × 10^8` (`t ≈ 3 min`) BBN substrate stability bound $|\Delta q / q_0|$, with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

### Headline Certified Findings

1. **Zero-Fit QOU Primordial Light-Element Concordance (`Y_p`, `D/H`, `^3He/H`):**
   - **`^4He` mass fraction `Y_p`:** QOU predicts **`0.24531`** (`+0.11σ`, FOYY 2020 baseline) and **`0.24551`** (`+0.17σ`, Pitrou 2021 baseline) — dead-center on **Aver et al. 2021 / PDG 2024** (`0.245 ± 0.003`)!
   - **Primordial deuterium `(D/H) × 10^5`:** QOU predicts **`2.6405`** (`+1.95σ`, FOYY) and **`2.5909`** (`+1.37σ`, Pitrou) vs **Cooke et al. 2018** (`2.527 ± 0.030 × 10^{-5}`).
   - **Primordial `(^3He/H) × 10^5`:** QOU predicts **`1.0815`** (`-0.09σ`) vs **Bania et al. 2002** (`1.1 ± 0.2 × 10^{-5}`).
   - **Bare-Bond Diagnostic Control (`arm3`, `b_pn = 2.6530 MeV` without FM-3N):** Yields `Y_p = 0.2636` (`+6.2σ`) and `D/H = 1.461 × 10^{-5}` (`-18.3σ`), demonstrating cleanly why short-range NN / Fujita–Miyazawa 3N repulsion is indispensable for precision BBN.
2. **Honest Cosmological `^7Li` Overproduction Discrepancy (`fake_retirements = 0`):**
   - Standard-Model BBN overproduces primordial lithium by $R_{\mathrm{Li}} = 2.93\times$ (FOYY 2020: `4.68 × 10^{-10}`) to $3.39\times$ (Pitrou 2021: `5.42 × 10^{-10}`) relative to the metal-poor halo Spite plateau (**Sbordone et al. 2010 / PDG 2024:** `1.6 ± 0.3 × 10^{-10}`).
   - QOU's `-1.87%` `B_d^FM` shift trims `^7Li/H` modestly by `~16%` to **`3.939 × 10^{-10}`** ($R_{\mathrm{Li}} = 2.46\times$, `+3.19σ` quadrature / `+7.80σ` obs-only, FOYY) and **`4.562 × 10^{-10}`** ($R_{\mathrm{Li}} = 2.85\times$, `+7.71σ`, Pitrou). We explicitly quarantine the lithium problem as open Tier-2 stellar-depletion / nuclear-reaction / BSM physics (`fake_retirements = 0`).
3. **Constructive QOU Sign-Lock in `Δm_{np}` & `Y_p` + Cosmic `|Δq / q_0|(z = 4 × 10^8)` Ceiling:**
   - Under BMW / Gasser–Leutwyler splitting shares ($f_{\mathrm{QCD}} = +1.588$, $f_{\mathrm{EM}} = -0.588$) and QOU locked elasticities ($\kappa_{X_q} = +20.7871$, $\kappa_\alpha = -6.8619$), QCD (`+33.01`) and EM (`+4.03`) reinforce constructively with zero cancellation to give **$\kappa_{\Delta m_{np}} = +37.0447$** (`dmnp_qou_constructive_sign_lock`).
   - In `Y_p`, BOTH EM and strong channels carry the same negative sign (`helium4_qou_constructive_reinforcement_and_bbn_ceiling`), sealing the `2σ` BBN (`z ≈ 4 × 10^8`, `t ≈ 3 min`) ceiling across all `5` arms strictly below `0.1%`:
     - **`Y_p` (`Aver+2021` `2σ`):** **`|\Delta q / q_0| ≤ 2.49 × 10^{-4}` (`0.0249%`, Berengut–Flambaum–Dmitriev 2010 chiral EFT)** to **`5.51 × 10^{-4}` (`0.0551%`, QOU internal `b_pn`)**,
     - **`D/H` (`Cooke+2018` `2σ`):** **`|\Delta q / q_0| ≤ 7.31 × 10^{-5}` (`0.00731% = 73 ppm`, BFD2010 chiral EFT)** to **`8.55 × 10^{-4}` (`0.0855%`, QOU internal `b_pn`)**!
   - This extends the cosmic `|Δq / q_0|(z)` stability ladder from `z = 0` (optical/`^{229}Th` clocks) and `z = 1090` (CMB recombination) all the way back to **`z = 4 × 10^8` (`3` minutes after the Big Bang)** — tightening the `#21926` Hoyle-state anthropic window (`0.091%–0.173%`) by `3×–20×`!

---

## 2. Explicit Tier-1 vs Tier-2 Quarantine Ledger (`fake_retirements = 0`)

| Layer | Status | Scope & Certified Contents | Fitted Parameters |
| :--- | :--- | :--- | :---: |
| **Tier-1A: Stage-`T2` Lean 4 Algebra** | Pure ordered-ring proofs | `8` theorems in `PrecisionBBNLightElementsLithiumAndQSensitivityBridge.lean`: `Y_p = 2r/(1+r)` boundedness & monotonicity, exact log-sensitivity `∂ ln Y_p / ∂ ln r = 1 - Y_p/2` & deuterium-bottleneck shift, BBN `q_0`-elasticity chain rule, `Δm_{np}` & `Y_p` constructive sign-locks, and honest `^7Li` overproduction & `>3σ` pull identities. | `0` |
| **Tier-1B: Upstream QOU Inputs & Elasticities** | Zero-fit merged witnesses | Pathway A1 $\Delta m_{np} = 1.293368\;\mathrm{MeV}$ (`+27.5 ppm`), $\tau_n = 878.261\;\mathrm{s}$ (`-0.28σ`), FM-3N $B_d = 2.1830\;\mathrm{MeV}$ (`-1.87%`), $B({}^4\mathrm{He}) = 28.3164\;\mathrm{MeV}$ (`+21 keV`), and `115/110`-dps elasticities ($\kappa_\alpha, \kappa_\mu, \kappa_{X_q}, \kappa_{b_{pn}/m_p}, \kappa_{\Delta m_{np}}$). | `0` |
| **Tier-2: Zero-Global-Instance Quarantined Premises** | Explicitly conditional (`0` global instances) | `PrecisionBBNAndLithiumContinuumPremise` quarantines FOYY (2020) / Pitrou (2018/2021) BBN reaction networks, Dent–Stern–Wetterich (2007) / Berengut–Flambaum–Dmitriev (2010) response Jacobians, `Aver+2021` `Y_p`, `Cooke+2018` `D/H`, `Bania+2002` `^3He/H`, `Sbordone+2010` Spite plateau `^7Li/H`, and PDG 2024 $\eta_{10} = 6.104 \pm 0.055$. | `0` |

---

## 3. Certified Numerical Tables

### 3.1 Precision BBN Light-Element Ladder (`η_10 = 6.104`, `N_eff = 3.044`, `ΔN_eff = 0`, `selected = "none"`)

| Arm | $Y_p$ (`^4He`) | Pull vs Aver+2021 | $(\mathrm{D/H}) \times 10^5$ | Pull vs Cooke+2018 | $({}^3\mathrm{He/H}) \times 10^5$ | $({}^7\mathrm{Li/H}) \times 10^{10}$ | $R_{\mathrm{Li}}$ (Spite) | Pull vs Spite (quad) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **`arm1_foyy2020_qou_pathwayA1_fm3n`** | **$0.24531$** | **$+0.11\sigma$** | **$2.6405$** | $+1.95\sigma$ | **$1.0815$** | $3.939$ | **$2.462\times$** | $+3.19\sigma$ |
| **`arm2_pitrou2021_qou_pathwayA1_fm3n`** | **$0.24551$** | **$+0.17\sigma$** | **$2.5909$** | **$+1.37\sigma$** | **$1.0815$** | $4.562$ | **$2.851\times$** | $+7.71\sigma$ |
| `arm3_foyy2020_qou_bare_bpn_control` | $0.26359$ | $+6.20\sigma$ | $1.4613$ | $-18.27\sigma$ | $0.6940$ | $27.52$ | $17.20\times$ | $+35.30\sigma$ |
| `arm4_sm_foyy2020_reference` | $0.24690$ | $+0.63\sigma$ | $2.5060$ | $-0.36\sigma$ | $1.0400$ | $4.680$ | $2.925\times$ | $+4.20\sigma$ |
| `arm5_sm_pitrou2021_reference` | $0.24710$ | $+0.70\sigma$ | $2.4590$ | $-1.45\sigma$ | $1.0400$ | $5.420$ | $3.387\times$ | $+9.94\sigma$ |
| **Observational Benchmark (PDG 2024)** | **$0.245 \pm 0.003$** | — | **$2.527 \pm 0.030$** | — | **$1.10 \pm 0.20$** | **$1.60 \pm 0.30$** | $1.0\times$ | — |

### 3.2 Exact `z ≈ 4 × 10^8` (`t ≈ 3 min`) BBN `|Δq / q_0|` Stability Ceilings (`selected = "none"`)

| Sensitivity Arm | Observable | $S_{\mathrm{EM}}$ | $S_{\mathrm{strong}}$ | $S_{\mathrm{total}} = \partial\ln X / \partial\ln q$ | Constructive? | `2σ` $|\Delta q / q_0|$ | `1σ` $|\Delta q / q_0|$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `bbn_sens1_Yp_analytic_dmnp_channel` | $Y_p$ | $-5.245$ | $-42.913$ | $-48.158$ | **Yes** | **`0.0509%`** (`5.09e-4`) | `0.0254%` |
| **`bbn_sens2_Yp_BFD2010_chiral_EFT`** | $Y_p$ | $-13.038$ | $-85.227$ | **$-98.265$** | **Yes** | **`0.0249%`** (`2.49e-4`) | `0.0125%` |
| `bbn_sens3_Yp_QOU_internal_bpn_Bd` | $Y_p$ | $-5.245$ | $-39.212$ | $-44.457$ | **Yes** | **`0.0551%`** (`5.51e-4`) | `0.0275%` |
| **`bbn_sens4_DH_BFD2010_chiral_EFT`** | $\mathrm{D/H}$ | $-24.703$ | $+349.223$ | **$+324.520$** | Strong-dom (`14×`) | **`0.00731%`** (`7.31e-5`, **73 ppm**) | `0.00366%` |
| `bbn_sens5_DH_QOU_internal_bpn_Bd` | $\mathrm{D/H}$ | $-24.703$ | $-3.079$ | $-27.781$ | **Yes** | **`0.0855%`** (`8.55e-4`) | `0.0427%` |

### 3.3 Unified Cosmic `|Δq / q_0|(z)` Stability Ladder (`z = 0 → 4 × 10^8`)

| Cosmic Epoch | Redshift $z$ | Physical Probe | Certified QOU Constraint |
| :--- | :---: | :--- | :--- |
| Laboratory Present | $z = 0$ | Optical clocks / `^{229}Th` (`#21857`) | $|\dot q / q| \lesssim 10^{-19}\text{–}10^{-25}\;\mathrm{yr}^{-1}$ |
| Stellar Helium Burning | $z \sim 0\text{–}10$ | Hoyle `3α → ^{12}C` (`#21926`) | $|\Delta q / q_0| \lesssim 9.1 \times 10^{-4}\text{–}1.73 \times 10^{-3}$ (`0.091%–0.173%`) |
| CMB Recombination | $z \approx 1090$ | Planck `r_s` / recombination (`#21937`) | $|\Delta q / q_0| \sim \mathcal{O}(10^{-4}\text{–}10^{-3})$ |
| **Big Bang Nucleosynthesis (`3 min`)** | **$z \approx 4 \times 10^8$** | **Primordial `Y_p` & `D/H` (This Audit)** | **$|\Delta q / q_0| \lesssim 7.3 \times 10^{-5}\text{–}5.5 \times 10^{-4}$ (`0.0073%–0.055%`)** |

---

## 4. Verification Checklist

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint.py --fail-on minor` (`0` critical, `0` major, `0` minor), zero forbidden tokens.
- **Dual-Engine Agreement:** `115`-dps `flint.arb` vs `110`-dps `mpmath` max diff **`3.65e-85`** (`< 1e-80`); `6/6` SymPy symbolic defects `0`.
- **Precision Hygiene:** `nonexact-compute-audit {}`, `mpf_float_source_audit []`, `0` raw JSON floats, `0` float64 padding, `ruff check` clean, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **B. D. Fields, K. A. Olive, T.-H. Yeh, and C. Young**, "Big-Bang Nucleosynthesis After Planck," *Journal of Cosmology and Astroparticle Physics* **03**, 010 (2020); erratum *JCAP* **11**, E02 (2020).
2. **C. Pitrou, A. Coc, J.-P. Uzan, and E. Vangioni**, "Precision Big Bang Nucleosynthesis with Improved Helium-4 Predictions," *Physics Reports* **754**, 1–66 (2018); *Monthly Notices of the Royal Astronomical Society* **502**, 2474–2481 (2021).
3. **R. J. Cooke, M. Pettini, and C. C. Steidel**, "One Percent Determination of the Primordial Deuterium Abundance," *The Astrophysical Journal* **855**, 102 (2018).
4. **E. Aver, D. A. Berg, K. A. Olive, R. W. Pogge, J. J. Salzer, and E. D. Skillman**, "Improving Helium Abundance Determinations with Leo P as a Case Study," *Journal of Cosmology and Astroparticle Physics* **03**, 027 (2021).
5. **T. M. Bania, R. T. Rood, and D. S. Balser**, "The Cosmological Density of Baryons from Observations of $^3\mathrm{He}^+$ in the Milky Way," *Nature* **415**, 54–57 (2002).
6. **L. Sbordone et al.**, "The Metal-Poor End of the Spite Plateau. I. Stellar Parameters, Metallicities, and Lithium Abundances," *Astronomy & Astrophysics* **522**, A26 (2010).
7. **T. Dent, S. Stern, and C. Wetterich**, "Primordial Nucleosynthesis as a Probe of Fundamental Physics Parameters," *Physical Review D* **76**, 063513 (2007).
8. **J. C. Berengut, V. V. Flambaum, and V. F. Dmitriev**, "Effect of Quark-Mass Variation on Big Bang Nucleosynthesis," *Physics Letters B* **683**, 114–118 (2010).
9. **S. Navas et al. (Particle Data Group)**, "Review of Particle Physics — Big-Bang Nucleosynthesis Review," *Physical Review D* **110**, 030001 (2024).
