# JWST Little Red Dot Neutral-Hydrogen Cocoon 3D Geometry & Pulled-Asymmetry Reconstruction

- **Date:** 2026-12-30
- **Workstream:** W13 Phase 4 — Neutral-Hydrogen Cocoon 3D Shape Reconstruction & QOU Chromatic Trough-Center Discriminant
- **Data Provenance:** `27` real, SHA-256-verified public DAWN JWST Archive (DJA) v4.5 NIRSpec 1D spectra (`26` single-grating `G395M/H` & `G235M/H` broad-line LRDs/BLAGNs spanning `8` deep sky fields + `JADES-GN-28074` "Rosetta Stone" deep Balmer absorber); raw FITS files fetched on demand into gitignored `computations/.cache/jwst_lrd/cocoon_shape/` and cleaned up after extraction (`0` raw FITS committed to git; compact provenance table `computations/data/jwst-lrd-cocoon-shape-reconstruction.json`, `33.8 KB < 50 KB`)
- **Stage-`T2` Lean `v4.35.0` Bridge:** `folio/quantum-observable-universe/lean/QOU/StandardModel/JwstNeutralHydrogenCocoonShapeBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Dual-Engine Probe & Witness:** `computations/standard_model/jwst_lrd_cocoon_shape_probe.py` & `computations/standard_model/jwst-lrd-cocoon-shape-reconstruction.witness.json` (`python-flint` Arb `128`-dps + `mpmath` `120`-dps, `85`-dps output, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`)

---

## 1. Executive Scientific Verdict

Following PR `#21925`'s discovery of widespread Balmer self-absorption in JWST Little Red Dots (LRDs) and collapse of the raw `+4.20σ` broad-`Hα` chromatic shift to `+0.10σ` under red-wing ablation, we directly reconstructed the **3D geometry, velocity-profile asymmetry, covering-fraction structure, and chromaticity** of the neutral-hydrogen ($n = 2$) absorbing cocoon across **`27`** SHA-256-verified DJA v4.5 broad-line LRDs/BLAGNs across **`8`** sky fields (`Abell 2744`, `EGS`, `GLIMPSE`, `GOODS-N`, `GOODS-S`, `LyC22`, `MACS1149`, `UDS`).

**Headline Answer — What Is the Shape of the LRD Neutral-Hydrogen Cocoon, and Does It Show a QOU Chromatic Pull?**

1. **Global Wide-Angle Quasi-Spherical Coverage — NOT a Narrow Collimated Pencil Jet:**
   - Across `26` single-grating broad-line LRDs, **`24/26` (`92.3%`, exact Wilson 95% CI `[75.9%, 97.9%]`)** exhibit significant neutral-H Balmer self-absorption ($\Delta\chi^2_{\mathrm{abs}} \ge 25$, and `25/27` including `JADES-GN-28074`).
   - By the solid-angle viewing-angle incidence theorem (`viewing_angle_solid_angle_incidence`), an incidence fraction $f_{\mathrm{abs}} = \Omega/(4\pi) \approx 0.92$ rules out a narrow collimated torus/jet and requires a **high-solid-angle global envelope** surrounding the broad-line core. Consistent with a quasi-isotropic global cocoon, neither absorption equivalent width ($r(\mathrm{EW}_{\mathrm{abs}}, \mathrm{FWHM}_{\mathrm{broad}}) = +0.162$), nor outflow speed ($r(|v_{\mathrm{abs}}|, \mathrm{FWHM}) = -0.214$), nor covering fraction ($r(C_f, \mathrm{FWHM}) = -0.121$) correlates significantly with broad-line `FWHM` (inclination proxy).

2. **NOT a Static Uniform Spherical Shell — Radially Pulled, Accelerating, Mildly Clumpy Outflow:**
   - **Test 1 (Partial Covering $C_f$ & Apparent Optical-Depth Ratio Collapse):** Fitting the exact partial-covering radiative-transfer law $I_{\mathrm{obs}}(v) = I_{\mathrm{em}}(v)[1 - C_f + C_f e^{-\tau(v)}]$ simultaneously to `Hα` and `Hβ` with the exact Schrödinger–Gordon atomic ratio $\tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta} = \frac{29{,}592{,}339{,}211{,}287}{4{,}082{,}031{,}250{,}000} = 7.249415\ldots$ locked by quantum mechanics improves the fit over a uniform spherical screen ($C_f \equiv 1$) by **`sum Δχ²_partial = +100.30`** (`~10.0σ` combined across `25` absorbers). While most lower-S/N cocoons remain consistent with $C_f \approx 1$ (population mean `C_f = 0.9830`, median `1.0000`), the deepest high-S/N cocoons decisively exhibit partial/clumpy covering and collapse the apparent ratio $R_\tau^{\mathrm{app}} = \tau_{\mathrm{H}\alpha}^{\mathrm{app}} / \tau_{\mathrm{H}\beta}^{\mathrm{app}}$ far below atomic `7.2494`:
     - `RUBIES-EGS-42046` (`G395M`): **$C_f = 0.837 \pm 0.032$**, $R_\tau^{\mathrm{app}} = 1.55$, **$\Delta\chi^2_{\mathrm{partial}} = +66.5$ (`8.2σ`)**;
     - `RUBIES-EGS-55604` (`G395M`): **$C_f = 0.896 \pm 0.030$**, $R_\tau^{\mathrm{app}} = 1.73$, **$\Delta\chi^2_{\mathrm{partial}} = +20.1$ (`4.5σ`)**;
     - `JADES-GS-10013704` (`G395M`): **$C_f = 0.867 \pm 0.088$**, $R_\tau^{\mathrm{app}} = 1.02$, $\Delta\chi^2_{\mathrm{partial}} = +3.5$.
     Across all `25` absorbers, the population mean apparent ratio collapses to **`R_tau^app = 6.5456 < 7.2494`** (strictly below the atomic bound, matching Lean theorem `partial_covering_balmer_seven_collapse`).
   - **Test 2 (Massive Blue-Pulled Velocity Asymmetry & 3-Way Profile Competition):** Comparing a symmetric Gaussian shell, an asymmetric pulled split-Gaussian ($\sigma_{\mathrm{blue}} \neq \sigma_{\mathrm{red}}$, dimensionless pull $\eta = (\sigma_{\mathrm{blue}} - \sigma_{\mathrm{red}})/(\sigma_{\mathrm{blue}} + \sigma_{\mathrm{red}})$), and a `#21862` Gross–Pitaevskii $\operatorname{sech}^2$ soliton wall ($\kappa_4 = 6/5 = +1.20$) on `Hα`:
     - The **blue-pulled asymmetric wind profile crushes the symmetric Gaussian shell by `sum Δχ²_skew = +878.72` (`29.6σ` combined!)**, with `17/25` absorbers showing $\eta > 0$ (`7/25` individually $\Delta\chi^2_{\mathrm{skew}} \ge 4$, population mean $\bar\eta = +0.1327$, empirical third-moment skewness $\bar\gamma_1 = -0.1255$, i.e. extended blue tail):
       - `JADES-GN-28074` ("Rosetta Stone"): **$\eta = +0.695$ ($\sigma_b/\sigma_r = 5.56\times$), $\Delta\chi^2_{\mathrm{skew}} = +466.0$ (`21.6σ`)**;
       - `RUBIES-EGS-42046`: **$\eta = +0.762$ ($\sigma_b/\sigma_r = 7.40\times$), $\Delta\chi^2_{\mathrm{skew}} = +210.8$ (`14.5σ`)**;
       - `JADES-GN-68797` (`G395H`): **$\eta = +0.609$ ($\sigma_b/\sigma_r = 4.12\times$), $\Delta\chi^2_{\mathrm{skew}} = +115.2$ (`10.7σ`)**;
       - `MACS1149-60003` (`G235M`): **$\eta = +0.363$, $\Delta\chi^2_{\mathrm{skew}} = +44.4$ (`6.7σ`)**;
       - `RUBIES-EGS-55604` (`G395M`): **$\eta = +0.459$, $\Delta\chi^2_{\mathrm{skew}} = +18.6$ (`4.3σ`)**;
       - `RUBIES-EGS-948917` (`G395M`): **$\eta = +0.535$, $\Delta\chi^2_{\mathrm{skew}} = +4.9$ (`2.2σ`)**.
     - Meanwhile, the heavy-tailed GP $\operatorname{sech}^2$ wall **loses** to a smooth Gaussian core across the population (**`sum Δχ²(sech² − Gauss) = -164.79`**, only `6/25` positive; empirical mean excess kurtosis $\bar\kappa_4 = -0.132 \ll +1.20$).
   - **Outflow Dominance:** **`21/25` (`84.0%`)** of absorbers are blueshifted outflows ($v_{\mathrm{abs}} < 0$; mean `-132.0 km/s`, median `-136.0 km/s`, mean rest-frame $\mathrm{EW}_{\mathrm{abs}}(\mathrm{H}\alpha) = 7.78\,\text{\AA}$). Only `4/25` show positive (inflow/redshifted) centroids (`LyC22-2009`, `RUBIES-EGS-926125`, `RUBIES-EGS-60935`, `RUBIES-UDS-172350`), consistent with rare infalling filaments or mild systemic-velocity offset.

3. **Smoking-Gun QOU Chromatic Pull vs. Standard Achromatic Outflow Discriminant — CLEAN ACHROMATIC NULL:**
   - **Test 4a (Untied Trough-Center Mismatch $\Delta v_{\mathrm{abs}} = v_{\mathrm{abs}}(\mathrm{H}\alpha) - v_{\mathrm{abs}}(\mathrm{H}\beta)$ inside the Same Single Grating):** For any standard astrophysical outflow (regardless of clumpy, pulled, or biconical geometry), `Hα` and `Hβ` absorption arise from the exact same $n = 2$ neutral-H atoms, forcing $\Delta v_{\mathrm{abs}} = 0$ identically (`achromatic_doppler_zero_trough_mismatch`). A QOU quantum-pressure gradient inside the sub-parsec cocoon shifts `Hα` relative to `Hβ` by $\Delta v_{\mathrm{abs}} = c A_{\mathrm{QP}}^{\mathrm{cocoon}} (\lambda_{\mathrm{H}\alpha}^2 - \lambda_{\mathrm{H}\beta}^2)/(1+z)$ (`chromatic_qou_cocoon_trough_mismatch`). Across **`N = 14`** constrained single-grating dual-trough LRDs (`err < 350 km/s`):
     - **Stacked mismatch:** **$\Delta v_{\mathrm{abs}}(\mathrm{H}\alpha - \mathrm{H}\beta) = -13.11 \pm 20.36\ \mathrm{km\,s}^{-1}$ (`-0.644σ`, null!)**;
     - **Independent sub-parsec absorption-zone QOU bound (Birge-inflated `95% CL`):**
       $$|A_{\mathrm{QP}}^{\mathrm{cocoon}}| < 6.651 \times 10^{9}\ \mathrm{m}^{-2} \qquad\Longrightarrow\qquad \hbar\Omega_{\mathrm{QP}}^{\mathrm{cocoon}} < 0.1430\ \mathrm{eV}.$$
     Every single one of the `14` constrained dual-trough objects agrees with $\Delta v_{\mathrm{abs}} = 0$ within `< 0.6σ` (led by `GLIMPSE-329380` at `-13.0 ± 23.4 km/s`, `RUBIES-EGS-55604` at `+17.7 ± 73.6 km/s`, `JADES-GS-159717` at `+33.3 ± 100.4 km/s`, `JADES-GS-209777` at `-28.7 ± 109.0 km/s`, and `RUBIES-EGS-42046` at `+30.9 ± 167.0 km/s`).
   - **Test 4b (All-Sky 3D Dipole & Antipodal Hemisphere Alignment):** **BOTH** antipodal celestial hemispheres point radially outward toward Earth:
     - Northern hemisphere (`Dec >= 0`, `13` absorbers): `10/13` outflowing (`v_abs < 0`), unweighted mean `-155.5 km/s`, IVW mean `-205.3 km/s`;
     - Southern hemisphere (`Dec < 0`, `12` absorbers): `11/12` outflowing (`v_abs < 0`), unweighted mean `-106.6 km/s`, IVW mean `-97.9 km/s`;
     - **All `5/5` multi-object deep fields** (`GOODS-N`, `EGS`, `UDS`, `GOODS-S`, `GLIMPSE`, `N = 22` absorbers spanning `+62°` to `-30°`) show negative mean `v_abs`, and their equal-weight (intrinsic-scatter) 3D dipole test yields **`F(3, 18) = 0.3206` (`p = 0.81`)** — completely consistent with a **local radial outflow monopole (`c_0 = -150.8 km/s`)** and zero cosmic-scale external pull! (We also transparently report the full-sample equal-weight `F(3, 21) = 3.433` driven by two `n = 1` singleton fields `MACS1149` at `-516.3 km/s` and `LyC22` at `+173.6 km/s`, and the naive `1/σ²` IVW `F_birge = 12.78` where `3` high-S/N galaxies carry `63.8%` of total weight because intrinsic outflow velocity scatter `~150 km/s` exceeds formal centroid error `~7 km/s` by `20×`.)

---

## 2. Exact Per-Object Reconstruction Table (`25` Detected Absorbers, $\Delta\chi^2_{\mathrm{abs}} \ge 25$)

| Object ID | Field | Grating | $\Delta\chi^2_{\mathrm{abs}}$ | $\Delta\chi^2_{\mathrm{part}}$ | $C_f$ | $R_\tau^{\mathrm{app}}$ | $v_{\mathrm{abs}}$ ($\mathrm{km/s}$) | $\eta_{\mathrm{skew}}$ | $\Delta\chi^2_{\mathrm{skew}}$ | $\Delta\chi^2_{\mathrm{sech}^2 - G}$ | $\Delta v_{\mathrm{H}\alpha-\mathrm{H}\beta}$ ($\mathrm{km/s}$) |
|---|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `JADES-GN-28074` | GOODS-N | G235M+G140M | 14906.5 | 0.0 | 1.000 | 7.25 | -438.8 | +0.695 | +466.0 | +19.4 | multi-grating |
| `RUBIES-EGS-42046` | EGS | G395M | 2461.0 | 66.5 | 0.837 | 1.55 | -344.0 | +0.762 | +210.8 | -14.6 | $+30.9 \pm 167.0$ |
| `JADES-GN-68797` | GOODS-N | G395H | 2458.9 | 0.9 | 1.000 | 7.25 | -173.5 | +0.609 | +115.2 | +18.0 | $+59.2 \pm 515.4$ |
| `Abell2744-36000` | Abell2744 | G395M | 2429.0 | 0.9 | 1.000 | 7.25 | -135.3 | +0.012 | +1.4 | -55.4 | $-79.5 \pm 267.8$ |
| `GN-921842` | GOODS-N | G235M | 1752.3 | 0.0 | 1.000 | 7.25 | -184.7 | +0.004 | +0.0 | -10.6 | unconstrained |
| `RUBIES-EGS-55604` | EGS | G395M | 1129.9 | 20.1 | 0.896 | 1.73 | -188.6 | +0.459 | +18.6 | -2.4 | $+17.7 \pm 73.6$ |
| `GLIMPSE-329380` | GLIMPSE | G395M | 834.0 | 0.0 | 1.000 | 7.25 | -234.7 | +0.004 | +0.1 | -20.6 | $-13.0 \pm 23.4$ |
| `LyC22-2009` | LyC22 | G235M | 733.0 | 0.0 | 1.000 | 7.25 | +173.6 | 0.000 | +0.0 | +0.9 | unconstrained |
| `JADES-GN-38147` | GOODS-N | G395M | 586.6 | 0.0 | 1.000 | 7.25 | -192.8 | +0.006 | +0.0 | -5.6 | $-38.7 \pm 215.4$ |
| `JADES-GS-159717` | GOODS-S | G395H | 331.4 | 0.5 | 1.000 | 7.25 | -23.2 | -0.344 | +13.9 | -0.5 | $+33.3 \pm 100.4$ |
| `RUBIES-UDS-182791` | UDS | G395M | 277.4 | 0.0 | 1.000 | 7.25 | -54.7 | +0.022 | +0.7 | -19.7 | $-114.7 \pm 240.4$ |
| `MACS1149-60003` | MACS1149 | G235M | 220.0 | 3.4 | 1.000 | 7.25 | -516.3 | +0.363 | +44.4 | -53.6 | $+172.0 \pm 703.4$ |
| `JADES-GS-204851` | GOODS-S | G395M | 143.4 | 0.1 | 1.000 | 7.25 | -144.4 | +0.214 | +0.6 | -0.1 | unconstrained |
| `RUBIES-EGS-50052` | EGS | G395M | 123.1 | 0.0 | 1.000 | 7.25 | -14.2 | +0.019 | +0.1 | -9.2 | $-187.6 \pm 522.5$ |
| `JADES-GS-10013704` | GOODS-S | G395M | 112.4 | 3.5 | 0.867 | 1.02 | -272.0 | +0.074 | +0.3 | -2.7 | $-9.4 \pm 203.4$ |
| `JADES-GS-209777` | GOODS-S | G235M | 101.3 | 0.0 | 1.000 | 7.25 | -33.7 | +0.062 | +1.5 | -10.7 | $-28.7 \pm 109.0$ |
| `RUBIES-EGS-948917` | EGS | G395M | 93.1 | 0.0 | 1.000 | 7.25 | -186.5 | +0.535 | +4.9 | +0.8 | $-156.2 \pm 266.4$ |
| `RUBIES-UDS-172350` | UDS | G395M | 80.1 | 0.3 | 1.000 | 7.25 | +36.6 | 0.000 | +0.0 | -0.7 | unconstrained |
| `GLIMPSE-46938` | GLIMPSE | G395M | 73.7 | 0.0 | 1.000 | 7.25 | -131.5 | +0.029 | +0.1 | -0.9 | $-86.8 \pm 233.5$ |
| `RUBIES-EGS-60935` | EGS | G395M | 64.9 | 1.7 | 1.000 | 7.25 | +57.5 | 0.000 | +0.0 | -1.1 | $-102.3 \pm 214.0$ |
| `RUBIES-UDS-807469` | UDS | G395M | 63.0 | 0.0 | 1.000 | 7.25 | -81.6 | +0.008 | +0.0 | -0.9 | $-39.6 \pm 193.1$ |
| `JADES-GS-38562` | GOODS-S | G395H | 52.2 | 0.1 | 1.000 | 7.25 | -68.4 | 0.000 | +0.0 | +5.7 | $-72.1 \pm 193.7$ |
| `UDS-3022` | UDS | G235H | 47.8 | 2.3 | 1.000 | 7.25 | -136.3 | 0.000 | +0.0 | -0.4 | unconstrained |
| `JADES-GN-53501` | GOODS-N | G235M | 47.2 | 0.0 | 0.976 | 7.11 | -136.0 | -0.190 | +0.0 | +0.1 | unconstrained |
| `RUBIES-EGS-926125` | EGS | G395M | 25.1 | 0.0 | 1.000 | 7.25 | +122.7 | -0.028 | +0.0 | 0.0 | unconstrained |

*(Two additional single-grating broad-line LRDs in the `26`-object sample fell below the $\Delta\chi^2_{\mathrm{abs}} = 25$ threshold: `JADES-GS-30148179` with $\Delta\chi^2_{\mathrm{abs}} = 24.2$ and `RUBIES-UDS-149298` with $\Delta\chi^2_{\mathrm{abs}} = 8.6$.)*

---

## 3. Stage-`T2` Lean `v4.35.0` Formalization & Certification Gates

`QOU/StandardModel/JwstNeutralHydrogenCocoonShapeBridge.lean` formalizes all algebraic and ordered-ring laws over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (strictly ring-first Stage-`T2` with zero placeholders, zero custom postulates, and zero deprecated tactics):

1. `partial_covering_residual_flux_floor` — exact lower bound $I_{\mathrm{obs}} = I_{\mathrm{em}}[(1 - C_f) + C_f E] \ge (1 - C_f) I_{\mathrm{em}}$ and strict positivity of the unattenuated continuum floor for $0 < C_f < 1$;
2. `partial_covering_convexity_step` & `partial_covering_apparent_ratio_collapse_pow` — inductive proof that $[(1 - C_f) + C_f E]^k < (1 - C_f) + C_f E^k$ for all $k \ge 2$ when $0 < C_f < 1$ and $0 < E < 1$, proving strict collapse of the apparent optical-depth ratio below the true atomic ratio $k$;
3. `partial_covering_balmer_seven_collapse` — specialization to $k = 7 < 7.249415$ for Balmer `Hα`/`Hβ`;
4. `achromatic_doppler_zero_trough_mismatch` — exact proof that any pure Doppler absorber (regardless of non-spherical/clumpy/pulled geometry) yields identically zero trough-center mismatch $v_{\mathrm{abs}}(\mathrm{H}\alpha) - v_{\mathrm{abs}}(\mathrm{H}\beta) = 0$;
5. `chromatic_qou_cocoon_trough_mismatch` — exact cleared chromatic trough separation under a QOU $\lambda^2$ quantum-pressure gradient ($A_{\mathrm{QP}} > 0 \implies \Delta z_{\mathrm{H}\alpha - \mathrm{H}\beta} > 0$);
6. `viewing_angle_solid_angle_incidence` — cleared geometric incidence inequality connecting $\Omega < 4\pi$ to strict partial covering incidence;
7. `split_gaussian_skew_asymmetry_sign` — exact sign law $\sigma_{\mathrm{blue}} > \sigma_{\mathrm{red}} \iff \eta > 0$ (blue-pulled outflow tail);
8. `sech_sq_excess_kurtosis_gt_one` — exact cleared proof that the Gross–Pitaevskii $\operatorname{sech}^2$ profile excess kurtosis satisfies $\kappa_4 = 6/5 > 1$ (strictly heavy-tailed compared to Gaussian $\kappa_4 = 0$).

### Verification Summary
- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0`
- **`lean-best-practices-lint --fail-on minor`:** `0` critical / `0` major / `0` minor
- **`nonexact-compute-audit`:** `{}` on both Python scripts and the Lean module
- **`ruff check`:** All checks passed
- **Dual-Engine `128/120/85`-dps Witness:** `8/8` assertions passed, `max|flint − mpmath| = 2.31 × 10⁻¹¹⁵`, `max_arb_rad = 2.38 × 10⁻¹¹⁸`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`
- **Reproducibility:** `python3 computations/standard_model/jwst_lrd_cocoon_shape_fetch.py --offline-verify` (`27/27` SHA-256 valid, `33.8 KB < 50 KB`, `0` raw FITS in git)

---

## Literature

1. **Juodžbalis, I., Ji, X., Maiolino, R., et al. (2024),** *"A dormant overmassive black hole in the early Universe / JADES-GN-28074 Balmer absorption,"* Nature / MNRAS (arXiv:2407.08643) — discovery and analysis of deep blueshifted neutral-H Balmer self-absorption and partial covering in JADES-GN-28074.
2. **Matthee, J., Naidu, R. P., Brammer, G., et al. (2024),** *"Little Red Dots: An Abundant Population of Faint Active Galactic Nuclei at z ~ 5 Revealed by the EIGER and FRESCO JWST Surveys,"* ApJ 963, 129 (arXiv:2306.05448) — detection of blueshifted Balmer absorption in broad-line LRDs.
3. **de Graaff, A., Brammer, G., Weibel, A., et al. (2025),** *"RUBIES: A Complete Census of the Bright and Red Distant Universe with JWST/NIRSpec,"* A&A (arXiv:2409.05948) — RUBIES NIRSpec `G395M` spectroscopy of high-S/N LRDs (`RUBIES-EGS-42046`, `RUBIES-EGS-55604`, `RUBIES-UDS` cohorts).
4. **D'Eugenio, F., Cameron, A. J., Scholtz, J., et al. (2025),** *"JADES Data Release 3: NIRSpec/MSA Spectroscopy for 4,000 Galaxies in the GOODS Fields,"* ApJS (arXiv:2404.06531) — JADES `G395H/M` and `G235M` NIRSpec spectroscopy in `GOODS-N` and `GOODS-S`.
5. **Heintz, K. E., Brammer, G., Watson, D., et al. (2024/2025),** *"The DAWN JWST Archive (DJA) v4.5 NIRSpec 1D/2D Spectral Catalog,"* Cosmic Dawn Center (https://dawn-cph.github.io/dja/) — public uniformly reduced NIRSpec MSA spectra used via on-demand SHA-256-verified retrieval.
6. **Inayoshi, K. & Maiolino, R. (2025),** *"Extremely Dense Gas around Little Red Dots and High-Redshift Active Galactic Nuclei: A Non-Stellar Origin of the Balmer Break and Absorption Features,"* ApJL (arXiv:2409.07805) — dense neutral-H ($n_{\mathrm{H}} \sim 10^{9}\text{–}10^{11}\ \mathrm{cm}^{-3}$) cocoon radiative-transfer interpretation of LRD Balmer absorption.
7. **Ji, X., Maiolino, R., Übler, H., et al. (2025),** *"JADES + BlackTHUNDER: Dense Neutral Gas Cocoons and Partial Covering in High-Redshift Broad-Line AGN,"* arXiv:2501.13082 — partial-covering radiative transfer ($C_f < 1$) and optical-depth saturation in LRD Balmer absorbers.
8. **Rusakov, V., Watson, D., Nikopoulos, G. P., et al. (2025),** *"Little Red Dots: Rapidly Growing Black Holes Reddened by Extended Dusty Flows / Electron-Scattering Cocoons,"* arXiv:2503.16595 — dense gas cocoon geometry around LRD broad-line regions.
9. **Barlow, T. A. & Sargent, W. L. W. (1997),** *"The Origin of Narrow C IV Absorption Lines in QSOs: Partial Coverage of the Emission Source,"* AJ 113, 136 — foundational partial-covering radiative-transfer formalism $I_{\mathrm{obs}} = I_{\mathrm{em}}[1 - C_f + C_f e^{-\tau}]$.
10. **Gordon, W. (1929),** *"Zur Berechnung der Matrizen beim Wasserstoffatom,"* Annalen der Physik 394, 1031–1056 — exact non-relativistic Schrödinger–Gordon radial dipole matrix elements yielding $\tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta} = \frac{29{,}592{,}339{,}211{,}287}{4{,}082{,}031{,}250{,}000}$.
11. **Planck Collaboration (2020),** *"Planck 2018 results. I. Overview and the cosmological legacy of Planck,"* A&A 641, A1 — solar-system CMB dipole apex $(\ell, b) = (264.021^\circ, +48.253^\circ)$ used as the Test 4b cosmic-alignment reference.
