# Audit: Neutron-Star Direct-URCA Cooling Threshold (`x_p ≥ 1/9` & Muon `0.147689`), `Cassiopeia A` Minimal Cooling / Superfluidity, & `SN 1987A` Neutrino Burst Dispersion

- **Date:** 2026-12-30
- **Status:** Certified (`allPassed = true`, `8/8` assertions, `fitted_parameters = 0`, `fake_retirements = 0`, `selected = "none"`, `q0Anchor = "proton"`)
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/DirectUrcaNeutronStarCoolingAndSN1987ABridge.lean` (`8` pure Stage-`T2` theorems + zero-global-instance Tier-2 quarantine `DirectUrcaCoolingAndSN1987AContinuumPremise` over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` `axiom`, `0` `Field`, `0` `Module`, `0` forbidden tokens)
- **Dual-Engine Probe:** `computations/nuclear/direct_urca_ns_cooling_and_sn1987a_probe.py` (`115`-dps `flint.arb` + `110`-dps `mpmath` + exact SymPy, `85`-dps output, `0` numerical quadratures, `0` float literals, `nonexact-compute-audit {}`)
- **Witness:** `computations/nuclear/direct-urca-ns-cooling-and-sn1987a.witness.json` (strict 2-step `commitSha == scriptCommitSha`, `0` raw JSON floats, `0` float64 padding, `max_dual_diff = 1.46e-111`)

---

## 1. Executive Summary

This audit connects QOU's zero-fit `#21820` / `#21908` neutron-star EOS proton fractions $Y_p(\rho)$ and `#21770` neutrino mass triad ($m_2 = 9.65\;\mathrm{meV}$, $m_3 = 55.81\;\mathrm{meV}$, $m_\beta = 9.88\;\mathrm{meV}$, $\sum m_\nu = 65.46\;\mathrm{meV}$) directly to three cornerstone multi-messenger probes of dense-matter and neutrino astrophysics: (i) the Lattimer–Pethick–Prakash–Haensel (LPPH 1991) Direct-URCA cooling threshold, (ii) `Cassiopeia A` minimal cooling & superfluid pair-breaking/formation (PBF), and (iii) the `SN 1987A` neutrino burst gravitational binding energy, relativistic time-of-flight dispersion, and Shapiro equivalence-principle test — with **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`).

### Headline Certified Findings

1. **Exact LPPH Direct-URCA Thresholds (Lean `v4.35.0` Certified, `0` `Field`, `1.46e-111` Dual-Engine):**
   - Pure `npe` matter (`n_p = n_e`): exact cleared Fermi-cube identity $(2p_{Fp})^3 - p_{Fn}^3 = c_k(9x_p - 1)$ proving $x_p \ge 1/9 = 0.111111\dots$ (`direct_urca_pure_npe_one_ninth_threshold`).
   - Ultra-relativistic `npeμ` matter ($n_e = n_\mu = n_p/2$, $2t^3 = 1$, $t = 2^{-1/3}$): exact integer-cube Lean proof certifying **`1476/10000 < x_p < 1477/10000`** ($x_p = 0.1476890398\dots$, rounded `0.1477`) and strictly $x_p > 1/9$ (`direct_urca_muon_ultrarelativistic_cube_bound`).
2. **QOU `#21820` / `#21908` Neutron-Star Cooling Bifurcation (`1.2 M_⊙` vs `1.4 M_⊙` `Cas A` vs `2.0 M_⊙` `PSR J0740`):**
   - Across both multi-messenger-consistent zero-fit `#21820` EOS arms (`arm1_n44_qmc_bag_npeu` and `arm2_n44_exp_rmf_npeu`), the exact finite-$m_\mu$ Direct-URCA threshold stellar mass sits right at the lower edge of the canonical neutron-star band:
     $$M_{\mathrm{dURCA}}(\text{QMC-Bag}) = 1.371\,M_\odot \; (\rho = 2.540\,\rho_0, Y_p = 0.1351), \qquad M_{\mathrm{dURCA}}(\text{Exp-RMF}) = 1.316\,M_\odot \; (\rho = 2.511\,\rho_0, Y_p = 0.1350).$$
   - **`M = 1.2 M_⊙`:** $Y_p(\rho_c) = 0.1198\text{–}0.1240$ — **Direct-URCA strictly BLOCKED** (pure minimal cooling).
   - **`M = 1.4 M_⊙` (Canonical / `Cas A` regime):** $Y_p(\rho_c) = 0.1378\text{–}0.1433$ — **strictly below the ultra-relativistic muon ceiling `0.147689`** and grazing the finite-$m_\mu$ kernel by only $+0.029\text{–}0.084\,M_\odot$, making a `Cas A`-mass star ($M \approx 1.2\text{–}1.6\,M_\odot$) a razor-sharp discriminator: either $M_{\mathrm{Cas\,A}} < 1.32\text{–}1.37\,M_\odot$ (Direct-URCA completely absent) OR proton $^1S_0$ / neutron $^3P_2$ superfluidity quenches the tiny central Direct-URCA kernel while PBF drives the observed `Cas A` cooling drop (Page et al. 2011; Shternin et al. 2011; alongside Posselt & Pavlov 2022 systematic calibration caveat).
   - **`M = 2.0 M_⊙` (`PSR J0740` heavy-star regime):** $\rho_c = 5.19\text{–}5.87\,\rho_0$, **$Y_p(\rho_c) = 0.2181\text{–}0.2351 \gg 0.147689$** — **wide-open fast Direct-URCA cooling** (`T^6`, $> 10^7\times$ faster than Modified-URCA `T^8` at $T_9 = 0.2$)!
3. **`SN 1987A` Binding Energy, Neutrino Time-of-Flight Dispersion (`#21770` QOU Masses), & Shapiro Equivalence Principle:**
   - **Gravitational Binding Energy Release (`#21908` `R_1.4 = 12.525–12.597 km`):**
     $$E_{\mathrm{bind}}^{\mathrm{GR}}(1.4\,M_\odot) = 2.684\text{–}2.701 \times 10^{53}\;\mathrm{erg} \quad (E_{\mathrm{bind}}^{\mathrm{Newt}} = 2.464\text{–}2.478 \times 10^{53}\;\mathrm{erg}),$$
     directly inside the `SN 1987A` Kamiokande-II + IMB inferred total neutrino energy $(2\text{–}4) \times 10^{53}\;\mathrm{erg}$ (`~3 × 10^{53} erg`) with zero fitted parameters!
   - **Relativistic Time-of-Flight Dispersion ($L = 51.4\;\mathrm{kpc}$, Kamiokande-II `7.5–35.4 MeV`):**
     - QOU `#21770` $m_\beta = 9.88\;\mathrm{meV}$: $\Delta t = \mathbf{4.38\;\mu\mathrm{s}}$ (`344,863×` smaller than the `5.8 eV` limit `1.511 s`; `> 2.2 × 10^6×` smaller than the `10 s` observed burst; `587×` mass margin!),
     - QOU `#21770` $m_3 = 55.81\;\mathrm{meV}$: $\Delta t = \mathbf{0.140\;\mathrm{ms}}$ (`10,801×` smaller than `1.511 s`; `> 71,000×` smaller than `10 s`; `104×` mass margin!).
   - **Shapiro Equivalence-Principle PPN Bound (`Longo 1988`; `Krauss & Tremaine 1988`):**
     With Galactic Shapiro delay $\Delta t_{\mathrm{GR}} = 1.2 \times 10^7\;\mathrm{s}$ and neutrino-optical offset $|\Delta t_{\mathrm{obs}}| \le 3\;\mathrm{hr}$ (`10,800 s`), $|\gamma_\nu - \gamma_\gamma| \le \mathbf{1.80 \times 10^{-3}} < 4 \times 10^{-3}$ (and `3.60 × 10^{-3} < 4 × 10^{-3}` even at `6 hr`).

---

## 2. Explicit Tier-1 vs Tier-2 Quarantine Ledger (`fake_retirements = 0`)

| Layer | Status | Scope & Certified Contents | Fitted Parameters |
| :--- | :--- | :--- | :---: |
| **Tier-1A: Stage-`T2` Lean 4 Algebra** | Exact `[CommRing R]` / `[LinearOrder R]` | `8` theorems in `DirectUrcaNeutronStarCoolingAndSN1987ABridge.lean`: pure `1/9` threshold, integer-cube muon threshold `1476/10000 < x_p < 1477/10000` & `x_p > 1/9`, `T^6` vs `T^8` dominance below `T_cross`, cooling-exponent hierarchy `s_DU = -1/4 < s_PBF = -1/5 < s_MU = -1/6 < 0`, `SN 1987A` binding-energy scaling, quadratic `k^2` TOF dispersion suppression, and Shapiro PPN bound. | `0` |
| **Tier-1B: QOU `#21820` Saturation & `#21770` Neutrino Masses** | Zero-fit QOU derivation | $\rho_0^{\mathrm{FCC}} = 0.148273\;\mathrm{fm}^{-3}$, $a_{\mathrm{vol}}^{N44} = 15.818\;\mathrm{MeV}$, $J_{\mathrm{sym}}^{N44} = 28.026\;\mathrm{MeV}$, and F3+F6 Option-A seesaw masses ($m_2 = 9.65\;\mathrm{meV}$, $m_3 = 55.81\;\mathrm{meV}$, $m_\beta = 9.88\;\mathrm{meV}$, $\sum m_\nu = 65.46\;\mathrm{meV}$). | `0` |
| **Tier-2: Zero-Global-Instance Quarantined Premises** | Explicitly conditional (`0` global instances) | `DirectUrcaCoolingAndSN1987AContinuumPremise` quarantines Yakovlev–Pethick (2004) neutrino emissivities, `Cas A` Chandra X-ray cooling slope (`Heinke & Ho 2010`; `Page et al. 2011`; `Posselt & Pavlov 2022`), `SN 1987A` Kamiokande-II / IMB / Baksan burst observations (`L = 51.4 kpc`), and supra-nuclear RMF EOS arms (`selected = "none"`). | `0` |

---

## 3. Certified Numerical Tables

### 3.1 QOU `#21820` / `#21908` Neutron-Star Core Cooling Bifurcation (`selected = "none"`)

| EOS Arm (`#21820` `Sh_n44`) | $M_{\mathrm{dURCA}}$ ($M_\odot$) | $\rho_{\mathrm{dURCA}}/\rho_0$ | $1.2\,M_\odot$: $\rho_c/\rho_0$, $Y_p$, dU? | $1.4\,M_\odot$: $R$ (km), $\rho_c/\rho_0$, $Y_p$, $>0.1477$? | $1.4\,M_\odot$ $E_{\mathrm{bind}}^{\mathrm{GR}}$ ($10^{53}$ erg) | $2.0\,M_\odot$: $\rho_c/\rho_0$, $Y_p$, dU? |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **`arm1_n44_qmc_bag_npeu`** | **$1.371$** | $2.540$ | $2.235$, $0.1198$, **No** | $12.597$, $2.599$, **$0.1378$**, **No** | **$2.684$** | $5.188$, **$0.2181$**, **Yes (Wide Open)** |
| **`arm2_n44_exp_rmf_npeu`** | **$1.316$** | $2.511$ | $2.296$, $0.1240$, **No** | $12.525$, $2.688$, **$0.1433$**, **No** | **$2.701$** | $5.869$, **$0.2351$**, **Yes (Wide Open)** |
| `arm3_n44_zm1_rmf_npeu` | $1.156$ | $2.606$ | $2.726$, $0.1406$, Yes | $11.996$, $3.386$, $0.1665$, Yes | $2.831$ | Unsupported ($M_{\max} = 1.78 M_\odot$) |
| `arm5_n44_walecka_qhd1_npeu` | $2.125$ | $1.969$ | $1.456$, $0.0891$, No | $13.805$, $1.555$, $0.0989$, No | $2.430$ | $1.886$, $0.1271$, No |

### 3.2 `T^6` vs `T^8` Emissivity Crossover & Cooling Exponents

| Channel | Emissivity Scaling | Asymptotic Slope $s = d\ln T / d\ln t$ | $\varepsilon_{\mathrm{DU}} / \varepsilon_{\mathrm{MU}}$ at $T_9 = 1.0$ | $\varepsilon_{\mathrm{DU}} / \varepsilon_{\mathrm{MU}}$ at $T_9 = 0.2$ | Crossover $T_{\mathrm{cross}}$ |
| :--- | :---: | :---: | :---: | :---: | :---: |
| Direct-URCA (`n = 6`) | $4.0 \times 10^{27}\,(Y_e \rho/\rho_0)^{1/3} T_9^6$ | **$-1/4 = -0.250$** | **$4.94 \times 10^{5}$** | **$1.23 \times 10^{7}$** | $702.7 \times 10^9\;\mathrm{K}$ (`60.6 MeV`) |
| Cooper PBF (`n = 7` effective) | Superfluid $^3P_2$ onset (`Cas A`) | **$-1/5 = -0.200$** | — | — | Transient around $T_c \sim 5 \times 10^8\;\mathrm{K}$ |
| Modified-URCA (`n = 8`) | $8.1 \times 10^{21}\,(Y_e \rho/\rho_0)^{1/3} T_9^8$ | **$-1/6 = -0.167$** | $1$ | $1$ | Subdominant for all $T < T_{\mathrm{cross}}$ |

### 3.3 `SN 1987A` Neutrino Time-of-Flight Dispersion ($L = 51.4\;\mathrm{kpc}$) & Shapiro EP Test

| Mass Benchmark | $m_\nu$ (eV) | Margin vs `5.8 eV` | K-II (`7.5–35.4 MeV`) $\Delta t$ | IMB (`19–39 MeV`) $\Delta t$ | Suppression vs `5.8 eV` |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **QOU `#21770` $m_\beta$ (F3+F6)** | $0.009877$ | **$587.3\times$** | **$4.381\;\mu\mathrm{s}$** | $0.545\;\mu\mathrm{s}$ | **$344,863\times$** |
| QOU `#21770` $m_2$ | $0.009651$ | $601.0\times$ | $4.184\;\mu\mathrm{s}$ | — | $361,144\times$ |
| **QOU `#21770` $m_3$ (heaviest NO)** | $0.055809$ | **$103.9\times$** | **$0.140\;\mathrm{ms}$** | $17.41\;\mu\mathrm{s}$ | **$10,801\times$** |
| NuFIT 6.0 $m_\beta$ / $m_3$ | $0.00882$ / $0.05014$ | $658\times$ / $116\times$ | $3.494\;\mu\mathrm{s}$ / $0.113\;\mathrm{ms}$ | — | $432,433\times$ / $13,381\times$ |
| `SN 1987A` upper limit (Pagliaroli 2010) | $5.800$ | $1\times$ | $1.511\;\mathrm{s}$ | $0.188\;\mathrm{s}$ | $1\times$ |

- **Shapiro Equivalence Principle (`Longo 1988`):** $|\gamma_\nu - \gamma_\gamma| \le 1.80 \times 10^{-3}$ (`3 hr` offset) and $\le 3.60 \times 10^{-3}$ (`6 hr` offset), cleanly satisfying $|\gamma_\nu - \gamma_\gamma| < 4 \times 10^{-3}$.

---

## 4. Verification Checklist

- **Lean `v4.35.0`:** `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint.py --fail-on minor` (`0/0/0`), `0` forbidden tokens (`Module`, `→ₗ[`, `[Field]`, `sorry`, `axiom`, `push_neg`).
- **Dual-Engine Agreement:** `115`-dps `flint.arb` vs `110`-dps `mpmath` max diff **`1.46e-111`** (`< 1e-95`); `6/6` SymPy symbolic defects `0`.
- **Precision Hygiene:** `nonexact-compute-audit {}`, `mpf_float_source_audit []`, `0` raw JSON floats, `0` float64 padding, `ruff check` clean, strict 2-step `commitSha == scriptCommitSha`.

---

## Literature

1. **J. M. Lattimer, C. J. Pethick, M. Prakash, and P. Haensel**, "Direct URCA Process in Neutron Stars," *Physical Review Letters* **66**, 2701–2704 (1991).
2. **D. G. Yakovlev and C. J. Pethick**, "Neutron Star Cooling," *Annual Review of Astronomy and Astrophysics* **42**, 169–210 (2004).
3. **D. Page, J. M. Lattimer, M. Prakash, and A. W. Steiner**, "Minimal Cooling of Neutron Stars: A New Paradigm," *The Astrophysical Journal Supplement Series* **155**, 623–650 (2004).
4. **C. O. Heinke and W. C. G. Ho**, "Direct Observation of the Cooling of the Cassiopeia A Neutron Star," *The Astrophysical Journal Letters* **719**, L167–L171 (2010).
5. **D. Page, M. Prakash, J. M. Lattimer, and A. W. Steiner**, "Rapid Cooling of the Neutron Star in Cassiopeia A Triggered by Neutron Superfluidity in Dense Matter," *Physical Review Letters* **106**, 081101 (2011); **P. S. Shternin et al.**, *MNRAS* **412**, L108–L112 (2011).
6. **B. Posselt and G. G. Pavlov**, "The Cooling of the Central Compact Object in Cas A from 2006 to 2020," *The Astrophysical Journal* **932**, 83 (2022).
7. **K. Hirata et al. (Kamiokande-II Collaboration)**, "Observation of a Neutrino Burst from the Supernova SN 1987a," *Physical Review Letters* **58**, 1490–1493 (1987).
8. **R. M. Bionta et al. (IMB Collaboration)**, "Observation of a Neutrino Burst in Coincidence with Supernova 1987A in the Large Magellanic Cloud," *Physical Review Letters* **58**, 1494–1496 (1987); **E. N. Alekseev et al. (Baksan)**, *JETP Lett.* **45**, 589–592 (1987).
9. **M. J. Longo**, "New Precision Tests of the Einstein Equivalence Principle from SN1987A," *Physical Review Letters* **60**, 173–175 (1988); **L. M. Krauss and S. Tremaine**, *Physical Review Letters* **60**, 176–177 (1988).
10. **G. Pagliaroli, F. Rossi-Torres, and F. Vissani**, "Neutrino Mass Bound in the Standard Scenario for Supernova Electronic Antineutrino Emission," *Astroparticle Physics* **33**, 287–291 (2010).
11. **J. M. Lattimer and M. Prakash**, "Neutron Star Structure and the Equation of State," *The Astrophysical Journal* **550**, 426–442 (2001).
