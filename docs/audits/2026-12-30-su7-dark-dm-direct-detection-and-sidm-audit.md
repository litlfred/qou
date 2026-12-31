# Audit: `SU(7)_dark` Asymmetric Dark-Matter Direct Detection (`LZ`, `XENONnT`, `PandaX-4T`, `DarkSide-50`, `CRESST-III` & Solar $^8\mathrm{B}$ Neutrino Fog) and Self-Interaction Cross-Section (`Bullet Cluster`) Bounds

- **Date:** 2026-12-30
- **Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/SU7DarkDMDirectDetectionAndSIDMBridge.lean` (`12` pure Stage-`T2` theorems over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` axioms, `0` `Field`/`Module`/`→ₗ[`/`saddle`/`push_neg`)
- **Dual-Engine Probe:** `computations/standard_model/su7_dark_dm_direct_detection_and_sidm_probe.py` (`128`-dps `python-flint` + `120`-dps `mpmath` + exact `SymPy`, `85`-dps output)
- **Witness:** `computations/standard_model/su7-dark-dm-direct-detection-and-sidm-audit.witness.json`
- **Governance:** `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` measurement-based pass/fail gates, `0` raw JSON floats.

---

## 1. Executive Summary & Honest Epistemic Ledger

This audit tests QOU's zero-fit `SU(7)_dark` dark-sector dark-matter spectrum—specifically the asymmetric dark baryons (`m_B ∈ [4.38, 5.63] GeV` from `#21810`/`#21833`) and pure-Yang–Mills dark glueballs (`M_{0++} ∈ [6.29, 8.09] GeV` from `#21890`)—directly against world direct-detection experiments (`LZ`, `XENONnT`, `PandaX-4T`, `DarkSide-50`, `CRESST-III`), the solar $^8\mathrm{B}$ coherent elastic neutrino-nucleus scattering (`CEνNS`) neutrino fog, and astrophysical self-interaction cross-section (`SIDM`) bounds from the Bullet Cluster and dwarf galaxies.

| Sector / Question | Epistemic Tier | Certified QOU Result (`fitted_parameters = 0`) | Status |
| :--- | :--- | :--- | :--- |
| `SU(7)_dark` DM mass spectrum (`#21810`/`#21833`/`#21890`) | Tier-1 (`m_B`) + Tier-2 AT21 (`M_{0++}`) | $m_B \in [4.379, 5.630]\;\mathrm{GeV}$, $M_{0^{++}} \in [6.292, 8.090]\;\mathrm{GeV}$ | **Zero-fit structural window** |
| QOU SVZ Higgs–nucleon coupling $f_N$ | Tier-1 SVZ + merged QOU $\sigma_{\pi N}, \sigma_s$ | $f_N^{\mathrm{QOU}} = 0.292065$ ($f_{TG} = 0.910202$) | **Zero-fit (`0.30 ± 0.03` lattice)** |
| Target recoil ordering & heavy-Xe threshold squeeze | Tier-1 `[CommRing R]` + ordered ring | $E_R^{\max}(\mathrm{O}) > E_R^{\max}(\mathrm{Ar}) > E_R^{\max}(\mathrm{Ge}) > E_R^{\max}(\mathrm{Xe})$; `D2` $E_R^{\max}(\mathrm{Xe}) = 1.96\;\mathrm{keV}_{\mathrm{nr}}$ (`0.96 keV` at $v_{\mathrm{esc}}$) | **Proved & certified** |
| Solar $^8\mathrm{B}$ neutrino-fog kinematic overlap | Tier-1 kinematic matching | $m_{\chi,\mathrm{fog}}^{\mathrm{Xe}} = 5.685\;\mathrm{GeV}$, $m_{\chi,\mathrm{fog}}^{\mathrm{Ar}} = 6.360\;\mathrm{GeV}$ | **Direct structural overlap** |
| Bullet Cluster SIDM survival ($\sigma/m < 1.0\;\mathrm{cm}^2/\mathrm{g}$) | Tier-1 scaling + large-$N_c$ $7^{-4}$ | Baryons: `(0.73–8.17) × 10⁻⁴ cm²/g` (`>1,223×` margin); Glueballs: `(2.1–4.5) × 10⁻⁸ cm²/g` (`>2.2×10⁷×` margin) | **Survives unconditionally** |
| Dwarf-galaxy core SIDM (`0.1–1.0 cm²/g`) | Honest audit | Bare `SU(7)_dark` is `10³–10⁷×` too collisionless | **NOT explained without light mediator** |
| Direct-detection portal couplings ($\lambda_{H\chi}, \Lambda_6, \epsilon_{\mathrm{kin}}$) | Honest audit (`fake_retirements = 0`) | `SU(7)_dark` has zero tree-level SM gauge charges; portals bounded from above (`|\lambda_{H\chi}| < 0.0012–0.0218`, `\Lambda_6 > 4.79–27.65 TeV`) | **OPEN (bounded from above)** |

---

## 2. Stage-`T2` Lean 4 Algebraic Foundation (`12` Theorems)

All polynomial and order-theoretic foundations are proved without `Field`, `Module`, `→ₗ[`, `ℝ`, `ℂ`, `ℚ`, `Classical`, `sorry`, or custom axioms in `SU7DarkDMDirectDetectionAndSIDMBridge.lean`:

1. **`reduced_mass_cleared_and_A2_si_enhancement`**: Exact cleared coherent spin-independent enhancement $\sigma_A m_\chi^2 m_N^2 (m_\chi + m_A)^2 = A^2 \sigma_N m_\chi^2 m_A^2 (m_\chi + m_N)^2$.
2. **`recoil_energy_endpoint_cleared_identity`**: Exact cleared recoil ceiling $(m_\chi + m_A)^2 (m_A E_R^{\max}) = 2 m_\chi^2 m_A^2 v_{\max}^2$ and two-target difference factorization $(m_\chi + m_1)^2 (m_\chi + m_2)^2 (E_{R,1} - E_{R,2}) = 2 m_\chi^2 v_{\max}^2 (m_2 - m_1)(m_1 m_2 - m_\chi^2)$.
3. **`light_target_beats_heavy_target_recoil_for_light_dm`**: Proves unconditionally that $0 < m_\chi < m_1 < m_2$ and $v_{\max} > 0$ force $E_{R,2}^{\max} < E_{R,1}^{\max}$—establishing why light targets (`O`, `Ar`, `Ge`) strictly outperform heavy `Xe` in recoil energy across QOU's `4.4–8.1 GeV` window.
4. **`recoil_energy_max_at_kinematic_matching`**: Proves $2(m_\chi + m_A)^2 (E_{\mathrm{kin}} - E_R^{\max}) = m_\chi v_{\max}^2 (m_\chi - m_A)^2 \ge 0$ with strict deficit whenever $m_A \neq m_\chi$.
5. **`higgs_portal_si_cross_section_and_svz_trace_anomaly`**: Exact cleared SVZ trace anomaly $9 f_N = 2 + 7(f_{Tu} + f_{Td} + f_{Ts})$ and scalar Higgs-portal cross-section sensitivity $324\pi m_H^4 m_\chi^2 \sigma_H = \lambda_{H\chi}^2 (2 + 7 f_{\mathrm{light}})^2 m_N^2 \mu_N^2$.
6. **`dimension6_effective_portal_quartic_suppression`**: Proves strict quartic suppression in portal cutoff $\Lambda_p$ and exact factor-of-16 reduction upon doubling $\Lambda_p$.
7. **`geometric_sidm_cross_section_and_bullet_cluster_survival`**: Proves $\sigma/m < B_{\mathrm{BC}} \iff c_{\mathrm{geo}} < B_{\mathrm{BC}}\,m_{\mathrm{DM}}\,\Lambda_{\mathrm{dark}}^2$ and strict suppression with rising $(m_{\mathrm{DM}}, \Lambda_{\mathrm{dark}})$.
8. **`su7_dark_adm_mass_bracket_and_glueball_stability`**: Proves $m_p < m_B \le 6 m_p < M_{0^{++}}$ (forbidding dark-baryon decay to dark glueballs) and strict `1:1` ADM co-genesis bracketing $\eta_{\mathrm{low}} < 1 < \eta_{\mathrm{high}}$.
9. **`solar_8B_neutrino_fog_equivalent_wimp_mass_matching`**: Exact kinematic matching identity $m_\chi (m_A v_{\max} - E_\nu) = m_A E_\nu \implies (m_\chi + m_A)^2 m_A (E_{R,\mathrm{DM}}^{\max} - E_{R,\nu}^{\max}) = 0$.
10. **`neutrino_fog_crossing_portal_bound_hierarchy`**: Proves that $0 < \sigma_{\mathrm{fog}} < \sigma_{\mathrm{lim}}$ forces a strictly non-empty portal discovery window $\lambda_{\mathrm{fog}} < \lambda_{\mathrm{lim}}$ and $\Lambda_{\mathrm{lim}} < \Lambda_{\mathrm{fog}}$, and that $E_\nu < m_{\chi,\mathrm{fog}} v_{\max}$.
11. **`su7_dark_large_nc_sidm_suppression`**: Proves exact `SU(7)` vs `SU(3)` pure-YM glueball elastic cross-section color suppression $2401\,\sigma_{GG}(\mathrm{SU}(7)) = 81\,\sigma_{GG}(\mathrm{SU}(3))$ ($> 29\times$ additional suppression beyond $\Lambda_{\mathrm{dark}}^2$).
12. **`su7_dark_direct_detection_and_sidm_model_witness`**: Non-vacuous concrete integer witness verifying joint satisfiability.

---

## 3. Certified Dual-Engine Quantitative Audit (`128/120/85`-dps)

All upstream QOU anchors are loaded directly from merged witnesses on `main` (`#21810`, `#21833`, `#21830`, `nucleon-polarizabilities-sigma-piN-gp.witness.json`, `qou-proton-gluon-momentum-and-strange-sigma-bridge.witness.json`, `quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json`):
- $q_0 = 1.109978582751\ldots$, $m_p = 0.93827208816\;\mathrm{GeV}$, $\sqrt{\sigma_K} = 0.430276269\;\mathrm{GeV}$, $m_H^{\mathrm{custodial}} = 125.1930\;\mathrm{GeV}$, $v_{\mathrm{EW}} = 246.2196\;\mathrm{GeV}$, $\alpha_{\mathrm{em}}^{-1} = 137.03599917$.
- $\sigma_{\pi N}^{\mathrm{QOU}} = 47.4717\;\mathrm{MeV}$ and $\sigma_s^{\mathrm{QOU}} = 36.7834\;\mathrm{MeV} \implies f_{\mathrm{light}} = 0.089798$, $f_{TG} = 0.910202$, and **$f_N^{\mathrm{SVZ,QOU}} = \frac{2}{9} + \frac{7}{9} f_{\mathrm{light}} = 0.292065$**.

### 3.1 `SU(7)_dark` Mass Ladder & Dark Confinement Radii

| Branch (`#21810`/`#21833`/`#21890`) | Scale $k$ | $m_{B,\mathrm{dark}}$ (GeV) | $\sqrt{\sigma_{\mathrm{dark}}}$ (GeV) | $r_{\mathrm{dark}} = \hbar c / \sqrt{\sigma_{\mathrm{dark}}}$ (fm) | $M_{0^{++},\mathrm{dark}}$ (GeV) | $M_{2^{++},\mathrm{dark}}$ (GeV) |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| `D2_cover_14over3` | $14/3 = 4.6667$ | `4.37860` | `2.00796` | `0.09827` | `6.29220` | `9.65876` |
| `D3_q0_cover_2q7_over_q3` | $2[7]_{q_0}/[3]_{q_0} = 5.0106$ | `4.70127` | `2.15593` | `0.09152` | `6.75588` | `10.37054` |
| `D4_flux_dimadj_6` | $6.0000$ | `5.62963` | `2.58166` | `0.07643` | `8.08997` | `12.41841` |

### 3.2 Target Recoil-Energy Endpoints $E_R^{\max}$ (`v_max = 776 km/s` & `v_esc = 544 km/s`)

| Candidate | $m_\chi$ (GeV) | $E_{\mathrm{kin}}^{\max}$ (keV) | $^{16}\mathrm{O}$ (`CRESST-III`) | $^{40}\mathrm{Ar}$ (`DarkSide`) | $^{73}\mathrm{Ge}$ (`SuperCDMS`) | $^{131}\mathrm{Xe}$ (`LZ`/`XENONnT`) | $^{131}\mathrm{Xe}$ at $v_{\mathrm{esc}}$ | $A^2(\mu_{\mathrm{Xe}}/\mu_N)^2$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `D2_baryon` | `4.379` | `14.668` | **`10.299 keV`** | **`5.525 keV`** | `3.338 keV` | **`1.963 keV`** | `0.965 keV` | `5.135 × 10⁵` |
| `D3_baryon` | `4.701` | `15.749` | **`11.486 keV`** | **`6.272 keV`** | `3.814 keV` | **`2.252 keV`** | `1.107 keV` | `5.748 × 10⁵` |
| `D4_baryon` | `5.630` | `18.859` | **`15.014 keV`** | **`8.608 keV`** | `5.332 keV` | **`3.182 keV`** | `1.564 keV` | `7.683 × 10⁵` |
| `D2_glueball` | `6.292` | `21.079` | `17.601 keV` | `10.428 keV` | `6.542 keV` | **`3.934 keV`** | `1.934 keV` | `9.215 × 10⁵` |
| `D3_glueball` | `6.756` | `22.632` | `19.432 keV` | `11.770 keV` | `7.449 keV` | **`4.503 keV`** | `2.213 keV` | `1.036 × 10⁶` |
| `D4_glueball` | `8.090` | `27.101` | `24.724 keV` | `15.898 keV` | `10.309 keV` | **`6.325 keV`** | `3.108 keV` | `1.397 × 10⁶` |

**Physical Diagnostic:** For the `4.38–4.70 GeV` dark baryons, the `^{131}Xe` recoil ceiling (`1.96–2.25 keV_nr`, dropping to `0.96–1.11 keV_nr` at $v_{\mathrm{esc}} = 544\;\mathrm{km/s}$) sits right at the edge of dual-phase xenon `S1+S2` thresholds (`~1–3 keV_nr`), explaining why `DarkSide-50` (`^{40}Ar`, `5.53–6.27 keV_nr` endpoint) leads world sensitivity below `~5.5 GeV`, while `6.29–8.09 GeV` dark glueballs sit cleanly inside the `LZ`/`XENONnT`/`PandaX-4T` high-sensitivity band (`3.93–6.33 keV_nr`).

### 3.3 Solar $^8\mathrm{B}$ Neutrino-Fog Matching & Zero-Fit Portal Ceilings

With solar $^8\mathrm{B}$ endpoint $E_\nu = 14.06\;\mathrm{MeV}$ and $v_{\max} = 776\;\mathrm{km/s}$ (naive $E_\nu / v_{\max} = 5.432\;\mathrm{GeV}$):
- **`^{131}Xe` (`LZ`/`XENONnT`/`PandaX-4T`):** $E_{R,\nu}^{\max} = 3.242\;\mathrm{keV}_{\mathrm{nr}} \implies m_{\chi,\mathrm{fog}}^{\mathrm{Xe}} = \mathbf{5.685\;\mathrm{GeV}}$ — sitting just **`0.055 GeV`** above the `5.630 GeV` top of QOU's `SU(7)_dark` dark-baryon window!
- **`^{73}Ge` (`SuperCDMS`):** $E_{R,\nu}^{\max} = 5.820\;\mathrm{keV}_{\mathrm{nr}} \implies m_{\chi,\mathrm{fog}}^{\mathrm{Ge}} = \mathbf{5.904\;\mathrm{GeV}}$.
- **`^{40}Ar` (`DarkSide-50/20k`):** $E_{R,\nu}^{\max} = 10.621\;\mathrm{keV}_{\mathrm{nr}} \implies m_{\chi,\mathrm{fog}}^{\mathrm{Ar}} = \mathbf{6.360\;\mathrm{GeV}}$ — sitting just **`0.068 GeV`** above the `6.292 GeV` floor of QOU's `SU(7)_dark` dark-glueball window!
- **`^{16}O` (`CRESST-III`):** $E_{R,\nu}^{\max} = 26.536\;\mathrm{keV}_{\mathrm{nr}} \implies m_{\chi,\mathrm{fog}}^{\mathrm{O}} = \mathbf{8.548\;\mathrm{GeV}}$.

| Candidate | Leading 90% CL Limit ($\mathrm{cm}^2$) | Xe $^8\mathrm{B}$ Fog ($\mathrm{cm}^2$) | $|\lambda_{H\chi}|_{\max}$ (Lim / Fog) | $\Lambda_{\mathrm{portal}}^{(6),\min}$ (Lim / Fog) | $|\epsilon_{\mathrm{kin}}|_{\max}$ at $m_{A'}=1\;\mathrm{GeV}$ (Lim / Fog) |
| :--- | :---: | :---: | :---: | :---: | :---: |
| `D2_baryon` (`4.38 GeV`) | `1.4 × 10⁻⁴³` (`DarkSide-50`) | `2.0 × 10⁻⁴⁵` | `0.0218` / `0.00260` | `4.79 TeV` / `13.87 TeV` | `1.05 × 10⁻⁶` / `1.26 × 10⁻⁷` |
| `D3_baryon` (`4.70 GeV`) | `1.0 × 10⁻⁴³` (`DarkSide-50`) | `2.5 × 10⁻⁴⁵` | `0.0195` / `0.00309` | `5.25 TeV` / `13.20 TeV` | `8.80 × 10⁻⁷` / `1.39 × 10⁻⁷` |
| `D4_baryon` (`5.63 GeV`) | `1.0 × 10⁻⁴⁴` (`XENONnT`/`PandaX`) | `4.0 × 10⁻⁴⁵` | `0.00719` / `0.00455` | `9.46 TeV` / `11.90 TeV` | `2.95 × 10⁻⁷` / `1.86 × 10⁻⁷` |
| `D2_glueball` (`6.29 GeV`) | `3.0 × 10⁻⁴⁵` (`XENONnT`/`LZ`) | `3.0 × 10⁻⁴⁵` | `0.00434` / `0.00434` | `12.88 TeV` / `12.88 TeV` | `1.59 × 10⁻⁷` / `1.59 × 10⁻⁷` |
| `D3_glueball` (`6.76 GeV`) | `8.0 × 10⁻⁴⁶` (`LZ`/`XENONnT`) | `5.0 × 10⁻⁴⁶` | `0.00238` / `0.00188` | `18.01 TeV` / `20.25 TeV` | `8.09 × 10⁻⁸` / `6.40 × 10⁻⁸` |
| `D4_glueball` (`8.09 GeV`) | `1.5 × 10⁻⁴⁶` (`LZ`/`XENONnT`) | `3.0 × 10⁻⁴⁷` | `0.00121` / `0.000542` | `27.65 TeV` / `41.34 TeV` | `3.38 × 10⁻⁸` / `1.51 × 10⁻⁸` |

Notably, at `D2_glueball` (`6.29 GeV`), current `XENONnT`/`LZ` sensitivity has **already reached the Xe solar $^8\mathrm{B}$ neutrino fog**, whereas `D2/D3` dark baryons (`4.38–4.70 GeV`) retain a `40–70×` discovery window above the fog (target of `DarkSide-20k`, `SuperCDMS`, and `XLZD`), and `D4` glueballs (`8.09 GeV`) retain a `5×` discovery window above the fog.

### 3.4 Self-Interaction Cross-Section (`SIDM`) vs Bullet Cluster (`< 1.0 cm²/g`)

| Candidate | $\sigma_{\mathrm{geo}}$ (mb) | Geometric $\sigma_{\mathrm{geo}}/m$ ($\mathrm{cm}^2/\mathrm{g}$) | Bullet-Cluster Margin | Additional Benchmark ($\mathrm{cm}^2/\mathrm{g}$) |
| :--- | :---: | :---: | :---: | :--- |
| `D2_baryon` (`4.38 GeV`) | `1.214` | `1.555 × 10⁻⁴` | `6,432×` | Cons. ($m_B/5$): `8.17 × 10⁻⁴` (`1,223×`); QCD-scaled: `2.35 × 10⁻⁴` |
| `D3_baryon` (`4.70 GeV`) | `1.053` | `1.256 × 10⁻⁴` | `7,961×` | Cons. ($m_B/5$): `6.60 × 10⁻⁴` (`1,514×`); QCD-scaled: `1.90 × 10⁻⁴` |
| `D4_baryon` (`5.63 GeV`) | `0.734` | `7.315 × 10⁻⁵` | `13,670×` | Cons. ($m_B/5$): `3.85 × 10⁻⁴` (`2,600×`); QCD-scaled: `1.11 × 10⁻⁴` |
| `D2_glueball` (`6.29 GeV`) | `1.214` | `1.082 × 10⁻⁴` | `9,243×` | Large-$N_c$ ($7^{-4}$): **`4.506 × 10⁻⁸`** (**`2.22 × 10⁷×`** margin) |
| `D3_glueball` (`6.76 GeV`) | `1.053` | `8.741 × 10⁻⁵` | `11,440×` | Large-$N_c$ ($7^{-4}$): **`3.641 × 10⁻⁸`** (**`2.75 × 10⁷×`** margin) |
| `D4_glueball` (`8.09 GeV`) | `0.734` | `5.091 × 10⁻⁵` | `19,644×` | Large-$N_c$ ($7^{-4}$): **`2.120 × 10⁻⁸`** (**`4.72 × 10⁷×`** margin) |

**Honest SIDM Verdict:** Both `SU(7)_dark` baryons and dark glueballs clear the Bullet Cluster bound (`< 1.0 cm²/g`) by **`3–7` orders of magnitude**. Conversely, bare `SU(7)_dark` states are too collisionless (`10⁻⁴–10⁻⁸ cm²/g`) to generate `0.1–1.0 cm²/g` dwarf-galaxy core profiles without introducing an additional light dark mediator ($m_\phi \lesssim 30\;\mathrm{MeV}$).

---

## 4. Dual-Engine Precision & Gate Verification

- **Lean `v4.35.0`** (`-DautoImplicit=false -DwarningAsError=true`): **EXIT 0**
- **`scripts/lean-best-practices-lint.py --fail-on minor`**: **0 critical / 0 major / 0 minor**
- **`scripts/pre-transcription-audit.py`**: **stage 2 (`t4_hits = 0, t3_hits = 0`)**
- **`scripts/saddle-exactness-audit.py` & `scripts/nonexact-compute-audit.py`**: **`[]` / `{}`** across both Lean and Python
- **SymPy exact verification**: **`0 / 10` symbolic defects**
- **Dual-engine cross-certification (`128`-dps FLINT vs `120`-dps mpmath)**: **`104` quantities**, `max_rel_discrepancy = 4.375 × 10⁻¹²⁰`, `max_flint_arb_rel_radius = 1.362 × 10⁻¹²⁷`, `0` raw JSON floats.

---

## Literature

1. **LZ Collaboration** (J. Aalbers *et al.*), *First Dark Matter Search Results from the LUX-ZEPLIN (LZ) Experiment*, Phys. Rev. Lett. **131** (2023) 041002 [arXiv:2207.03764]; and *Dark Matter Search Results from 4.2 Tonne-Years of Exposure of the LUX-ZEPLIN (LZ) Experiment*, arXiv:2410.17036 (2024).
2. **XENON Collaboration** (E. Aprile *et al.*), *First Dark Matter Search with Nuclear Recoils from the XENONnT Experiment*, Phys. Rev. Lett. **131** (2023) 041003 [arXiv:2303.14729]; and *First Indication of Solar $^8\mathrm{B}$ Neutrinos via Coherent Elastic Neutrino-Nucleus Scattering with XENONnT*, Phys. Rev. Lett. **133** (2024) 191002 [arXiv:2408.02877].
3. **PandaX Collaboration** (Y. Meng *et al.* / Z. Bo *et al.*), *Dark Matter Search Results from the PandaX-4T Commissioning Run*, Phys. Rev. Lett. **127** (2021) 261802; *Search for Light Dark Matter from the Atmosphere / S2-Only in PandaX-4T*, Phys. Rev. Lett. **130** (2023) 261001; and *First Indication of Solar $^8\mathrm{B}$ Neutrinos through Coherent Elastic Neutrino-Nucleus Scattering in PandaX-4T*, Phys. Rev. Lett. **133** (2024) 191001.
4. **DarkSide-50 Collaboration** (P. Agnes *et al.*), *Search for Low-Mass Dark Matter WIMPs with 12 Ton-Day Exposure of DarkSide-50*, Phys. Rev. D **107** (2023) 063001 [arXiv:2207.11966].
5. **CRESST Collaboration** (A. H. Abdelhameed *et al.*), *First Results from the CRESST-III Low-Mass Dark Matter Program*, Phys. Rev. D **100** (2019) 102002 [arXiv:1904.00498].
6. **S. W. Randall, M. Markevitch, D. Clowe, A. H. Gonzalez, and M. Bradač**, *Constraints on the Self-Interaction Cross-Section of Dark Matter from Numerical Simulations of the Merging Galaxy Cluster 1E 0657-56*, Astrophys. J. **679** (2008) 1173 [arXiv:0704.0261].
7. **C. A. J. O'Hare**, *New Definition of the Neutrino Floor for Direct Dark Matter Searches*, Phys. Rev. Lett. **127** (2021) 251802 [arXiv:2109.03116].
8. **D. Baxter *et al.***, *Recommended Conventions for Reporting Results from Direct Dark Matter Searches*, Eur. Phys. J. C **81** (2021) 907 [arXiv:2105.00599].
9. **M. A. Shifman, A. I. Vainshtein, and V. I. Zakharov**, *Remarks on Higgs-Boson Interactions with Nucleons*, Phys. Lett. B **78** (1978) 443.
10. **A. Athenodorou and M. Teper**, *The Glueball Spectrum of $SU(3)$ Gauge Theory in $3+1$ Dimensions*, JHEP **11** (2020) 172 [arXiv:2007.06422]; and *$SU(N)$ Gauge Theories in $3+1$ Dimensions: Glueball Spectrum, String Tensions and Topology*, JHEP **12** (2021) 082 [arXiv:2106.00364].
