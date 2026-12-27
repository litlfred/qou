# Nuclear Wave-18 Audit: Zero-Fit Neutron-Star Quadrupole `f`-Mode Asteroseismology ($\omega_f, \tau_f, Q_f$), Chan–Sham–Leung `f-Love` Bridge & BNS Post-Merger `f_peak` / Prompt-Collapse Threshold (`GW170817` / Einstein Telescope / Cosmic Explorer)

**Date:** 2026-12-25  
**Branch:** `antigravity/n43-wave18-neutron-star-f-mode-asteroseismology-and-fpeak`  
**Lean 4.24.0 Module:** [`QOU.Nuclear.NeutronStarFModeAsteroseismologyAndFPeakBridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarFModeAsteroseismologyAndFPeakBridge.lean) (`19` pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)  
**Certified Probe:** [`neutron_star_f_mode_asteroseismology_and_fpeak_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/neutron_star_f_mode_asteroseismology_and_fpeak_probe.py) (`105`-dps `flint.arb` / `95`-dps `mpmath` / `85`-dps output, `0` float64, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)  
**Certified Witness:** [`neutron-star-f-mode-asteroseismology-and-fpeak-bridge.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/neutron-star-f-mode-asteroseismology-and-fpeak-bridge.witness.json)  
**Upstream Zero-Fit Links:** `#18925`, `#18928`, `#18965`, `#18975`, `#19020`, `#19078`, `#19090`.

---

## 1. Executive Summary & Zero-Fit Protocol

Using **zero fitted parameters** (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), we extend QOU's relativistic neutron-star structure sequence (`#18975`, `#19078`, `#19090`) into the **gravitational-wave asteroseismology and binary neutron-star (BNS) post-merger regime**. Across `15` integrated stellar configurations (`5` masses: `1.35 M_⊙`, `1.40 M_⊙`, `1.60 M_⊙`, `2.00 M_⊙`, and `M_max` across `3` RMF core arms stitched smoothly to the universal Baym–Pethick–Sutherland 1971 + Negele–Vautherin 1973 nuclear crust):

1. **Quadrupole `f`-Mode Frequency (`f_f`) & Fast GW Damping (`τ_f`) Separation:**
   - At $1.40 M_\odot$, QOU's unified arms (`h_0`, `1/5`) predict Chan–Sham–Leung `f-Love` frequencies **`f_f^CSL = 1606.4 Hz` (`h_0`) / `1594.4 Hz` (`1/5`)** (mean-density Andersson–Kokkotas **`1882.9 / 1875.8 Hz`**; Benhar–Ferrari–Gualtieri **`1801.8 / 1795.3 Hz`**), shifted **`+274.9 Hz`** above stiff linear Walecka QHD-I (`1331.5 Hz`), and climbing to **`2011.2 / 1960.6 Hz`** at $2.00 M_\odot$ (`+576.4 Hz` above linear Walecka's `1434.8 Hz`!).
   - Quadrupole GW radiation-reaction damping accelerates **`1.585×`** at $1.40 M_\odot$ (`τ_f = 0.1663 / 0.1690 s` vs linear `0.2636 s`) and **`2.13×`** at $2.00 M_\odot$ (`τ_f = 0.0545 / 0.0571 s` vs linear `0.1162 s`), with quality factor `Q_f = π f_f τ_f` strictly decreasing along the entire mass-compactness sequence (`918.8 → 839.5 → 616.4 → 345.0 → 306.7` for `h_0`), certifying our Lean §2 theorem `quality_factor_strict_antitone_in_compactness`.
2. **Exact Dynamical Separation Above Keplerian Mass-Shedding (`f_f > f_K`):**
   - Across all `15/15` integrated stars, both `f_f^CSL / f_K` (`1.59–1.89×`) and `f_f^AK98 / f_K` (`1.93–2.38×`, exceeding `2×` for all `1.35–1.60 M_⊙` stars) strictly satisfy `f_f > f_K`, certifying Lean §3.
3. **BNS Post-Merger `f_peak` Forecast for Einstein Telescope / Cosmic Explorer (`1.35 + 1.35 M_⊙`):**
   - Unified QOU RMF predicts a sharp zero-fit post-merger peak frequency **`f_peak = 2.968 kHz` (BSJ14) / `2.887 kHz` (BJ12) / `3.142 kHz` (RT16)** for `h_0` (`2.958 / 2.873 / 3.124 kHz` for `1/5`), separated by **`+217.0 Hz` (`4.34σ` at `50 Hz` ET/CE precision)** under BSJ14, **`+377.7 Hz` (`7.55σ`)** under BJ12, and **`+447.8 Hz` (`8.96σ`)** under RT16 from stiff linear Walecka (`2.751 / 2.510 / 2.694 kHz`).
4. **GW170817 Non-Prompt Black-Hole Collapse (`M_th > 2.74 M_⊙`):**
   - From Bauswein–Baumgarte–Janka (2013) $k_{\mathrm{th}} = 2.38 - 3.606\,C_{\max}$ and $M_{\mathrm{th}} = k_{\mathrm{th}}\,M_{\max}$, both unified QOU arms satisfy $k_{\mathrm{th}} = 1.4606 / 1.4573 > 1$ (certifying Lean §4 `prompt_collapse_kth_gt_one`) and predict **$M_{\mathrm{th}} = 2.971 M_\odot$ (`h_0`) / $2.991 M_\odot$ (`1/5`)**, sitting **`+0.231 / +0.251 M_⊙`** above GW170817's total mass $M_{\mathrm{tot}} = 2.74 M_\odot$ — confirming formation of a short-lived hypermassive neutron-star remnant capable of powering the bright kilonova `AT2017gfo` and short GRB `170817A`.

---

## 2. Certified Zero-Fit Benchmark Tables (`15` Stars Across `3` RMF Arms)

### 2.1 Quadrupole `f`-Mode Asteroseismology, GW Damping Time & Keplerian Ratio

| RMF Arm | Mass $[M_\odot]$ | $R\;[\mathrm{km}]$ | $C$ | $\Lambda$ | $f_f^{\mathrm{CSL}}\;[\mathrm{Hz}]$ | $f_f^{\mathrm{AK98}}\;[\mathrm{Hz}]$ | $f_f^{\mathrm{BFG04}}\;[\mathrm{Hz}]$ | $\tau_f\;[\mathrm{s}]$ | $Q_f^{\mathrm{CSL}}$ | $f_K^{\mathrm{HZBL}}\;[\mathrm{Hz}]$ | $f_f^{\mathrm{CSL}}/f_K$ | $f_f^{\mathrm{AK98}}/f_K$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `linear_walecka_qhd1` | `1.35` | `14.661` | `0.1360` | `1931.5` | `1318.7` | `1684.4` | `1619.8` | `0.2864` | `1186.7` | `706.9` | `1.866` | `2.383` |
| `linear_walecka_qhd1` | `1.40` | `14.725` | `0.1404` | `1586.6` | `1331.5` | `1695.0` | `1629.5` | `0.2636` | `1102.8` | `715.2` | `1.862` | `2.370` |
| `linear_walecka_qhd1` | `1.60` | `14.941` | `0.1581` | `805.1` | `1361.3` | `1737.0` | `1668.0` | `0.1940` | `829.8` | `748.0` | `1.820` | `2.322` |
| `linear_walecka_qhd1` | `2.00` | `15.251` | `0.1936` | `224.5` | `1434.8` | `1817.6` | `1741.9` | `0.1162` | `524.1` | `811.0` | `1.769` | `2.241` |
| `linear_walecka_qhd1` | `3.000` | `14.196` | `0.3121` | `4.60` | `1761.4` | `2195.0` | `2088.2` | `0.0350` | `193.8` | `1105.9` | `1.593` | `1.985` |
| `wave5_unified_h0_invq0` | `1.35` | `12.979` | `0.1536` | `824.8` | `1604.6` | `1865.7` | `1786.1` | `0.1822` | `918.8` | `848.6` | `1.891` | `2.199` |
| `wave5_unified_h0_invq0` | `1.40` | `13.001` | `0.1590` | `697.9` | **`1606.4`** | **`1882.9`** | `1801.8` | **`0.1663`** | `839.5` | `862.0` | `1.864` | `2.184` |
| `wave5_unified_h0_invq0` | `1.60` | `12.987` | `0.1819` | `302.9` | `1685.2` | `1961.0` | `1873.5` | `0.1164` | `616.4` | `923.0` | `1.826` | `2.125` |
| `wave5_unified_h0_invq0` | `2.00` | `12.285` | `0.2404` | `36.13` | **`2011.2`** | `2215.2` | `2106.7` | **`0.0545`** | `345.0` | `1121.7` | `1.793` | `1.975` |
| `wave5_unified_h0_invq0` | `2.034` | `11.782` | `0.2550` | `21.42` | `2144.6` | `2321.2` | `2204.0` | `0.0455` | `306.7` | `1204.6` | `1.780` | `1.927` |
| `wave5_unified_1over5_invq0` | `1.35` | `13.035` | `0.1529` | `886.1` | `1578.7` | `1858.9` | `1779.8` | `0.1851` | `918.1` | `843.2` | `1.872` | `2.205` |
| `wave5_unified_1over5_invq0` | `1.40` | `13.058` | `0.1583` | `721.8` | **`1594.4`** | **`1875.8`** | `1795.3` | **`0.1690`** | `846.5` | `856.4` | `1.862` | `2.190` |
| `wave5_unified_1over5_invq0` | `1.60` | `13.054` | `0.1810` | `302.5` | `1685.8` | `1951.9` | `1865.1` | `0.1186` | `628.1` | `915.9` | `1.840` | `2.131` |
| `wave5_unified_1over5_invq0` | `2.00` | `12.449` | `0.2372` | `42.18` | **`1960.6`** | `2186.9` | `2080.8` | **`0.0571`** | `351.8` | `1099.6` | `1.783` | `1.989` |
| `wave5_unified_1over5_invq0` | `2.052` | `11.842` | `0.2559` | `20.80` | `2135.3` | `2316.0` | `2199.2` | `0.0453` | `304.4` | `1200.5` | `1.779` | `1.929` |

### 2.2 BNS Post-Merger `f_peak` (`1.35 + 1.35 M_⊙`) & Prompt Black-Hole Collapse Threshold (`M_th`)

| RMF Arm | $R_{1.6}\;[\mathrm{km}]$ | $C_{1.6}$ | $f_{\mathrm{peak}}^{\mathrm{BSJ14}}\;[\mathrm{kHz}]$ | $f_{\mathrm{peak}}^{\mathrm{BJ12}}\;[\mathrm{kHz}]$ | $f_{\mathrm{peak}}^{\mathrm{RT16}}\;[\mathrm{kHz}]$ | $C_{\max}$ | $M_{\max}\;[M_\odot]$ | $k_{\mathrm{th}}$ | $M_{\mathrm{th}}\;[M_\odot]$ | $M_{\mathrm{th}} - 2.74\;[M_\odot]$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `linear_walecka_qhd1` | `14.941` | `0.1581` | `2.751` | `2.510` | `2.694` | `0.3121` | `3.000` | `1.255` | `3.764` | `+1.024` |
| `wave5_unified_h0_invq0` | `12.987` | `0.1819` | **`2.968`** | **`2.887`** | **`3.142`** | `0.2550` | `2.034` | **`1.461`** | **`2.971`** | **`+0.231` (HMNS)** |
| `wave5_unified_1over5_invq0` | `13.054` | `0.1810` | **`2.958`** | **`2.873`** | **`3.124`** | `0.2559` | `2.052` | **`1.457`** | **`2.991`** | **`+0.251` (HMNS)** |

---

## 3. Formal Stage-T2 Lean 4.24.0 Certification (`19` Theorems)

Module [`QOU.Nuclear.NeutronStarFModeAsteroseismologyAndFPeakBridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarFModeAsteroseismologyAndFPeakBridge.lean) is 100% pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`, `0/0/0` lint):

- **§1. Kelvin / Andersson–Kokkotas Mean-Density Quadrupole `f`-Mode Scaling (`5` theorems):** `fmode_dimensionless_compactness_cleared`, `fmode_dimensionless_compactness_law` (`(M ω_f)² = κ_f² C³`), `fmode_freq_strict_antitone_in_radius`, `fmode_freq_strict_mono_in_mass`, `fmode_dimless_strict_mono_in_compactness`.
- **§2. Detweiler / Andersson–Kokkotas GW Radiation Damping & Quality Factor (`6` theorems):** `damping_dimless_rate_cleared`, `quality_factor_scaling_cleared`, `damping_dimless_rate_law` (`τ C⁴ (c₁ - c₂ C) = τ₀ M`), `damping_buchdahl_guaranteed_pos` (`9 C < 4 → 133 C < 86`), `damping_time_strict_mono_in_radius`, `quality_factor_scaling_law` (`4 Q_f² C⁵ γ² = κ_f² τ₀²`), `quality_factor_strict_antitone_in_compactness`.
- **§3. Keplerian-vs-`f`-Mode Dynamical Ratio (`4` theorems):** `fmode_over_kepler_ratio_cleared`, `fmode_over_kepler_ratio_law` (`C_K² f_f² = κ_f² f_K²`), `fmode_strictly_exceeds_kepler_spin` (`f_K < f_f`), `fmode_more_than_twice_kepler` (`2 f_K < f_f`).
- **§4. BNS Post-Merger `f_peak` & Prompt-Collapse Threshold (`5` theorems):** `fpeak_strict_mono_in_compactness`, `fpeak_strict_antitone_in_radius`, `prompt_collapse_kth_strict_antitone_in_cmax`, `prompt_collapse_kth_gt_one` (`3606 C_max < 1380 → 1 < k_th`), `gw170817_no_prompt_collapse_mmax_bound`.

---

## 4. Precision & Verification Audit

- **105-dps `flint.arb` vs 95-dps `mpmath` cross-check:** `max |arb - mpmath| = 1.92e-93` (`< 1e-85`).
- **Cleared Stage-T2 residuals across all 15 integrated stars:** `max |τ_geom C⁴ γ - M_geom| = 0`, `max |4 Q_f² C⁵ γ² - κ_f²| = 0` (`< 1e-28`).
- **All `10/10` probe assertions PASS** under `QOU_WITNESS_STRICT_FLOAT64=1`.

---

## 5. Literature References

1. S. L. Detweiler, *"A Variational Calculation of the Fundamental Frequencies of Quadrupole Pulsation of Fluid Spheres in General Relativity"*, Astrophys. J. **197**, 203 (1975).
2. N. Andersson and K. D. Kokkotas, *"Towards Gravitational Wave Asteroseismology"*, Mon. Not. R. Astron. Soc. **299**, 1059 (1998).
3. O. Benhar, V. Ferrari, and L. Gualtieri, *"Gravitational Wave Asteroseismology Revisited"*, Phys. Rev. D **70**, 124015 (2004).
4. P. Haensel, J. L. Zdunik, M. Bejger, and J. M. Lattimer, *"Keplerian Frequency of Uniformly Rotating Neutron Stars and Strange Stars"*, Astron. Astrophys. **502**, 605 (2009).
5. A. Bauswein and H.-T. Janka, *"Measuring Neutron-Star Properties via Gravitational Waves from Neutron-Star Mergers"*, Phys. Rev. Lett. **108**, 011101 (2012).
6. A. Bauswein, T. W. Baumgarte, and H.-T. Janka, *"Prompt Merger Collapse and the Maximum Mass of Neutron Stars"*, Phys. Rev. Lett. **111**, 131101 (2013).
7. T. K. Chan, Y.-H. Sham, P. T. Leung, and L.-M. Lin, *"Multipolar Universal Relations Between f-Mode Frequency and Tidal Deformability of Compact Stars"*, Phys. Rev. D **90**, 124023 (2014).
8. A. Bauswein, N. Stergioulas, and H.-T. Janka, *"Revealing the High-Density Equation of State Through Binary Neutron Star Mergers"*, Phys. Rev. D **90**, 023002 (2014).
9. L. Rezzolla and K. Takami, *"Gravitational-Wave Signal from Binary Neutron Stars: A Systematic Analysis of the Spectral Properties"*, Phys. Rev. D **93**, 124051 (2016).
10. B. P. Abbott et al. (LIGO Scientific & Virgo Collaborations), *"GW170817: Observation of Gravitational Waves from a Binary Neutron Star Inspiral"*, Phys. Rev. Lett. **119**, 161101 (2017); Phys. Rev. X **9**, 011001 (2019).
11. S. Vretinaris, N. Stergioulas, and A. Bauswein, *"Empirical Relations for Gravitational-Wave Asteroseismology of Binary Neutron Star Mergers"*, Phys. Rev. D **101**, 084039 (2020).
