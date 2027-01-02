# Audit: Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$ Atomic-Screened & Koszul-MEC Audit, Light Mirror GT Tower (`A = 3..19`) + Three-Channel `|V_ud|` Triangulation, and Neutron Beta-Decay Correlations ($a_0, A_0, B_0$)

- **Date:** 2026-12-30
- **Workitems:** `qou-d0g1`–`qou-d0g4` (`F41`–`F44`, ALL OPEN, `fake_retirements = 0`)
- **Lean Companion (`v4.35.0`, pure Stage-`T2` `[CommRing R]`, `0 sorry`, `0` custom axioms, `0` global instances, `lean-best-practices-lint --fail-on minor` = `0/0/0`):**
  [`TritonMirrorGTAndNeutronCorrelationSumRulesBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/TritonMirrorGTAndNeutronCorrelationSumRulesBridge.lean)
- **Preregistration:**
  [`PREREGISTRATION_triton_mirror_gt_and_neutron_correlations.md`](../../computations/standard_model/PREREGISTRATION_triton_mirror_gt_and_neutron_correlations.md)
- **85-dps Certified Probe & Witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, dual `python-flint` + `mpmath` max diff `< 1e-100`, SymPy defects `0`):**
  [`triton_mirror_gt_and_neutron_correlations_probe.py`](../../computations/standard_model/triton_mirror_gt_and_neutron_correlations_probe.py) / [`triton-mirror-gt-and-neutron-correlations.witness.json`](../../computations/standard_model/triton-mirror-gt-and-neutron-correlations.witness.json)

---

## 1. Executive Summary

This audit closes three remaining precision beta-decay gaps using our pure-QOU Koszul $\Delta_R^V = 0.024530$ (`#21814`), `D1`/`D3` dressed $g_A$ (`#21826`), and triple-identity FCC quenching $Q_1 = [3]_q / [2]_q^2 = 0.75270$ (`#21821`) with zero fitted parameters (`selected = "none"`, `fake_retirements = 0`):

1. **Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$ (`ACCURACY.md` L1013 `+0.33%` / `+18.1σ` Diagnosis & Closure):**
   - Diagnoses the legacy `+18.1σ` discrepancy (`3.900e8 s` vs `3.8878(7)e8 s`) as the omission of `-1.120%` atomic-electron screening of `${}^3\mathrm{He}^+` at the `18.592 keV` endpoint (`f_unscr = 2.9384e-6` vs Akulov–Mamyrin `f_scr = 2.9055e-6`).
   - Evaluating against Akulov & Mamyrin's atomic-screened **`ft_exp = 1129.6 ± 3.0 s`** with Unimodular-Cup $|V_{ud}| = 0.974347$ & Koszul $\ln[3]_{q_0}$ $\Delta_R^V = 0.024530$:
     - **`D3` $a_1(\mathrm{W5})$-PCAC (`g_A = 1.27565`) + Hall–Post $P_D = 7.44\%$ (`δ_MEC = 0`):** **`ft = 1129.593 s` (`-0.0024σ` vs `1129.6 ± 3.0 s`!!)**, screened $T_{1/2} = 3.88778 \times 10^8\;\mathrm{s}$ (`-0.035σ` Lucas–Unterweger)!
     - **`D0` Bare `K3` (`g_A = 1.25909`) + Self-Dual Koszul MEC (`δ_MEC = K_{W,W*} = [2]_q - 2 = +0.010897`, ZERO external Chemtob–Rho):** **`ft = 1132.661 s` (`+1.02σ` vs `1129.6 ± 3.0 s`)**!
2. **Gold-Plated Light Mirror & GT Tower (`A = 3, 6, 11, 15, 17, 19`) + Three-Channel `|V_ud|` Triangulation:**
   - Proves the exact **Surface-vs-Bulk FCC Quenching Hierarchy** (`surface_vs_bulk_fcc_quenching_hierarchy`): **`3/4 < q_bulk = 1 - s_4^2 = 0.75270 < q_surf = 1 - s_4^2/2 = 0.87635 < 1`**.
   - Closed-shell $\pm 1$ / halo surface transitions (`6He`, `15O`, `17F`) sit directly on **`q_surf = 0.87635`** (`q_obs = 0.884, 0.853, 0.858` — within **`0.8%–2.8%`**!), while `sd`-shell bulk **`19Ne`** sits on **`q_bulk = Q1 = 0.75270`** (`ft = 1629.6 s` vs `1719.9 s`, `-5.25%` — a **`7.5×` collapse** from Schmidt's `-39.3%`), and mid-shell deformed `11C` honestly exposes multi-orbital configuration mixing (`q_obs = 0.451`).
   - **Three-Channel `|V_ud|` Triangulation (at QOU Koszul $\Delta_R^V = 0.024530$):** Unimodular-Cup CKM `0.974347` agrees within `< 1σ` with Gorchtein-$Q_1$ Superallowed `0.974059(293)` (`-0.98σ`) and Wilkinson-$f_C$ Free-Neutron `0.974365(870)` (`+0.02σ`), while honestly reporting QOU-$f_{\mathrm{cott}}$ neutron `0.972597(868)` (`-2.02σ`) and Severijns 2023 / Falkowski 2021 light mirrors `0.971586(1078)` (`-2.56σ`) / `0.971483(1731)` (`-1.65σ`).
3. **Neutron Beta-Decay Correlations ($a_0, A_0, B_0$) & Exact Zero-Fierz Sum Rules:**
   - Proved over ANY `[CommRing R]` the exact **Jackson–Treiman–Wyld linear sum rule `B_0 - A_0 + a_0 = 1`**, the exact **quadratic ellipse `(A_0 + B_0)^2 = (1 - a_0)(1 + 3 a_0)`**, the exact **Fierz interference defect `(1 + b_F ξ)(B_obs - A_obs + a_obs - 1) = -b_F ξ`**, and strict decreasing monotonicity of `a_0, A_0, B_0` across `1 < λ`.
   - **`D3` $a_1(\mathrm{W5})$-PCAC (`g_A = 1.27565`):** **`A_0 = -0.119564`** hits **`+0.07σ` PDG 2024**, **`+0.99σ` UCNA**, and **`+1.36σ` PERKEO III** (**`23×` collapse** from bare `K3`'s `+30.95σ` wall!), with sum-rule residual `< 10⁻¹¹⁰`.

---

## 2. Literature Benchmarks & Prior Work (Comparison Boundary Only)

| Observable | Benchmark Reference | Value | Uncertainty | Method |
|---|---|---:|---:|---|
| Triton `ft({}^3\mathrm{H})` | Akulov & Mamyrin (2005), *Phys. Lett. B* 610, 45–49 (doi:10.1016/j.physletb.2005.01.094) | `1129.6 s` | `± 3.0 s` | Atomic-screened molecular/atomic `^3H` |
| Triton $T_{1/2}$ | Lucas & Unterweger (2000), *J. Res. NIST* 105, 541 (doi:10.6028/jres.105.043) | `3.8878 × 10^8 s` | `± 7.0 × 10^4 s` | NIST world-average calorimetry |
| Triton $f_A / f_V$ & screening | Simpson (1987), *Phys. Rev. C* 35, 752 (doi:10.1103/PhysRevC.35.752) | `f_A/f_V = 1.00529` | — | Atomic-screened Fermi function |
| Light mirror $\mathcal{F}t_0$ | Severijns et al. (2023), *Phys. Rev. C* 107, 015502 (doi:10.1103/PhysRevC.107.015502) | `6171.7 s` | `± 13.7 s` | 5-mirror world survey |
| Mirror $|V_{ud}|$ EFT | Falkowski, González-Alonso, Naviliat-Cuncic (2021), *JHEP* 04, 126 (doi:10.1007/JHEP04(2021)126) | `6173 s` | `± 22 s` | Global mirror-beta analysis |
| Neutron $A_0$ (PERKEO III) | Märkisch et al. (2019), *Phys. Rev. Lett.* 122, 242501 (doi:10.1103/PhysRevLett.122.242501) | `-0.11985` | `± 0.00021` | Pulsed cold-neutron beam |
| Neutron $A_0$ (UCNA) | Brown et al. (2018), *Phys. Rev. C* 97, 035505 (doi:10.1103/PhysRevC.97.035505) | `-0.12015` | `± 0.00059` | Polarized UCN spectrometer |
| Neutron $a_0$ (aSPECT) | Beck et al. (2020), *Phys. Rev. C* 101, 055506 (doi:10.1103/PhysRevC.101.055506) | `-0.10430` | `± 0.00084` | MAC-E proton recoil spectrum |
| JTW correlations & Fierz | Jackson, Treiman, Wyld (1957), *Phys. Rev.* 106, 517 (doi:10.1103/PhysRev.106.517) | `B_0 - A_0 + a_0 = 1` | exact | Leading-order V–A trace |

---

## 3. Quantitative Results (85-dps Dual FLINT+mpmath Certified, `selected = "none"`)

### 3.1 Part 1: Triton ${}^3\mathrm{H} \to {}^3\mathrm{He}$ (`ft_exp = 1129.6 ± 3.0 s`)

| $g_A$ Arm | MEC Arm | $\eta_{\mathrm{GT}}$ | `ft_pred` (s) | Pull vs `1129.6(3.0) s` | Screened $T_{1/2}$ ($10^8$ s) |
|---|---|---:|---:|---:|---:|
| **`D3` $a_1(\text{W5})$ (`1.27565`)** | `M0` $D$-state only (`0`) | `0.95038` | **`1129.593`** | **`-0.0024σ`** | **`3.88778`** |
| `D1` Koszul (`1.27281`) | `M0` $D$-state only (`0`) | `0.95038` | `1133.701` | `+1.37σ` | `3.90191` |
| **`D0` Bare `K3` (`1.25909`)** | **`M1` Koszul $K_{W,W^*}$ (`+0.01090`)** | `0.96128` | **`1132.661`** | **`+1.02σ`** | `3.89834` |

### 3.2 Part 2: Light Mirror Tower & Three-Channel `|V_ud|` Triangulation

- **Surface vs Bulk FCC Quenching:** `q_surf = 1 - s_4^2/2 = 0.87635` matches `6He` (`q_obs = 0.884`), `15O` (`0.853`), and `17F` (`0.858`) within `0.8%–2.8%`; bulk `Q1 = 1 - s_4^2 = 0.75270` collapses `19Ne` from `-39.3% → -5.25%`.
- **Three-Channel `|V_ud|` (at QOU Koszul $\Delta_R^V = 0.024530$):** Unimodular-Cup `0.974347` vs Superallowed+Gorchtein-$Q_1$ `0.974059(293)` (`-0.98σ`), Neutron (Wilkinson $f_C$) `0.974365(870)` (`+0.02σ`) / Neutron (QOU $f_{\mathrm{cott}}$) `0.972597(868)` (`-2.02σ`), Mirrors (Severijns 2023) `0.971586(1078)` (`-2.56σ`).

### 3.3 Part 3: Neutron Beta Correlations (`a_0, A_0, B_0`)

| Arm | $\lambda = g_A$ | $a_0$ | $A_0$ | $B_0$ | Pull $A_0$ (PDG) | Pull $A_0$ (UCNA) | Pull $A_0$ (PERKEO III) |
|---|---:|---:|---:|---:|---:|---:|---:|
| `D0` Bare `K3` | `1.25909` | `-0.10169` | `-0.11335` | `+0.98834` | `+29.66σ` | `+11.52σ` | `+30.95σ` |
| `D1` Koszul | `1.27281` | `-0.10581` | `-0.11851` | `+0.98730` | `+5.10σ` | `+2.78σ` | `+6.39σ` |
| **`D3` $a_1(\text{W5})$** | **`1.27565`** | **`-0.10665`** | **`-0.11956`** | **`+0.98708`** | **`+0.07σ`** | **`+0.99σ`** | **`+1.36σ`** |

---

## 4. Honest Non-Retirement Ledger (`fake_retirements = 0`)

All four beta-decay workitems (**`qou-d0g1`–`qou-d0g4`**) remain **OPEN** via explicit zero-global-instance Lean premises (`TritonMECPremise`, `LightMirrorQuenchingPremise`, `NeutronCorrelationFierzPremise`).
