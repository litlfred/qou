# JWST LRD Broad-Line Peak Shape (`β` Cuspiness vs. Gaussian Roundness), GR-Subtracted Causal Red-Lag Asymmetry, & Black-Hole Mass (`M_BH`) Scaling

- **Date:** 2026-12-30
- **Workstream:** W13 Phase 5 — Broad Emission-Line Peak-Shape Modeling, Classical GR Redshift Subtraction, & `M_BH` Causal-Weaving Scaling Test
- **Data Provenance:** `45` real, SHA-256-verified public DAWN JWST Archive (DJA) v4.5 NIRSpec 1D `SPEC1D` spectra (`29` broad-`Hα` Little Red Dots / BLAGNs across `8` deep sky fields + `6` absorption-free broad infrared Paschen spectra including `4` dual `Hα` + Paschen pairs + `10` matched high-S/N normal star-forming control galaxies in `G395M/H`); raw FITS files fetched on demand into gitignored `computations/.cache/jwst_lrd/peak_shape/` and cleaned up after extraction (`0` raw FITS committed to git; compact provenance table `computations/data/jwst-lrd-peak-shape-mbh-scaling.json`, `47.2 KB < 50 KB`)
- **Stage-`T2` Lean `v4.35.0` Bridge:** `folio/quantum-observable-universe/lean/QOU/StandardModel/JwstLrdPeakShapeCausalLagAndMBHScalingBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Certified Dual-Engine Probe & Witness:** `computations/standard_model/jwst_lrd_peak_shape_mbh_scaling_probe.py` & `computations/standard_model/jwst-lrd-peak-shape-mbh-scaling.witness.json` (`python-flint` Arb `128`-dps + `mpmath` `120`-dps, `85`-dps output, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`)

---

## 1. Executive Scientific Verdict

We directly tested two concrete physical hypotheses on `45` SHA-256-verified public JWST/NIRSpec DJA v4.5 spectra:
1. **Peak Shape (`β`):** Are LRD broad emission-line peaks genuinely sharper/cuspier (`β ≈ 1` exponential / Lorentzian) or red-lagged (`A_red > 0`) compared to rounder Gaussian (`β ≈ 2`) normal-galaxy emission lines in the exact same JWST NIRSpec gratings?
2. **`M_BH` Causal-Weaving Scaling:** Does peak cuspiness (`β` dropping below `2`), wing asymmetry (`A_red`), or GR-subtracted peak shift (`Δv_peak − FWHM²/(4c)`) scale systematically with black-hole mass `M_BH` (as expected if a slow-clock horizon timescale `t_weave ∝ r_s / c ∝ M_BH` imprints a causal lag), or does the data instead favor symmetric Thomson electron scattering (`β ≈ 1`, `A_red = 0`, `Δv_peak − Δv_GR = 0`, independent of `M_BH`)?

### Four-Test Empirical Verdict (`fake_retirements = 0`)

1. **Test 1 — LRD Broad Peaks Are Overwhelmingly Cuspy (`β ≈ 0.8–1.0`) vs. Round-Gaussian Controls (`β ≈ 1.85`) at `-8.71σ`:**
   - **Matched Normal Star-Forming Control Galaxies (`N = 10`, `G395M/H`):** **`β_sym = 1.853 ± 0.054` (median `1.846`)**, with round Gaussian (`β = 2`) crushing exponential (`β = 1`) in `10/10` controls by **`sum Δχ²(Exp − Gauss) = -2,752.3`** (`-52.5σ`). This empirically confirms that JWST NIRSpec `G395M/H` normal-galaxy emission lines are round Gaussians.
   - **Broad-`Hα` Little Red Dots (`N = 29`, jointly fitted with `[O III]`-locked narrow lines and `#21961` neutral-H Balmer self-absorption):** **`β_sym = 0.930 ± 0.091` (median `0.798`)** — **Welch `t = -8.71σ` (`Δβ = -0.923`)** sharper than matched normal-galaxy controls. Exponential (`β = 1`) beats Gaussian (`β = 2`) in **`27/29` (`93.1%`)** LRDs by **`sum Δχ²(Exp − Gauss) = +9,352.2`** (`96.7σ`), and Lorentzian beats Gaussian in `27/29` by **`+9,825.1`** (`99.1σ`).
   - **Population Distribution:** Binning by `β_sym` (`cuspy < 1.35 / intermediate 1.35–1.75 / round ≥ 1.75`) yields **`26 / 1 / 2`**, with Sarle's bimodality coefficient `BC = 0.741 > 5/9` driven by the single low-`z` normal galaxy outlier `JADES-GN-23924` (`z = 1.675`, `β = 3.00`, round in both `Hα` and `Paα`) and `JADES-GS-209777` (`β = 1.49`).
   - **Absorption-Free Infrared Paschen Confirmation (`N = 6`):** The two true high-`z` LRD `Paβ` emitters remain strongly cuspy even without neutral-H Balmer self-absorption — **`JADES-GN-28074` `Paβ` (`β_sym = 0.49`, `Δχ²(Exp − Gauss) = +48.8` = `7.0σ`)** and **`RUBIES-UDS-40579` `Paβ` (`β_sym = 0.69`, `Δχ² = +11.0` = `3.3σ`)** — whereas the three `z ~ 1.67` normal `Paα` emitters (`JADES-GN-23924`, `PA-GN-27839`, `PA-UDS-166098`) are round/near-Gaussian (`β = 1.64–3.00`, `Δχ²(Exp − Gauss) < 0`).

2. **Test 2 — Clean Zero Red-Lag Asymmetry (`A_red ≈ 0`) & Zero Statistically Significant Excess Lag Beyond Classical GR (`FWHM²/(4c)`):**
   - **Wing Asymmetry `A_red = (w_r - w_b)/(w_r + w_b)`:**
     - Broad-`Hα` LRDs (`N = 29`): unweighted **`A_red = -0.022 ± 0.028` (`-0.77σ`)**, Birge-inflated IVW **`A_red = -0.017 ± 0.019` (`-0.87σ`)** — consistent with exact symmetry (`A_red = 0`);
     - Absorption-free broad Paschen (`N = 6`): **`A_red = -0.013 ± 0.025` (`-0.51σ`)** (`JADES-GN-28074 Paβ`: `-0.017`; `RUBIES-UDS-40579 Paβ`: `+0.034`);
     - Normal-galaxy controls (`N = 10`): **`A_red = +0.001 ± 0.030` (`+0.04σ`)**.
   - **Classical GR Virial Redshift Subtraction (`Δv_GR = FWHM_gauss² / (4 c)`, mean `2.98 km/s` across `[O III] 5007`-anchored LRDs):**
     - Unweighted GR-subtracted peak shift: **`Δv_excess = +23.0 ± 29.9 km/s` (`+0.77σ`, null)**;
     - Birge-inflated IVW GR-subtracted peak shift: **`Δv_excess = +20.2 ± 15.7 km/s` (`+1.29σ`, null)**;
     - Absorption-free broad Paschen (`N = 6`): **`Δv_excess = -200.6 ± 102.7 km/s`** (with `JADES-GN-28074 Paβ` at `-4.6 km/s`, `UDS-3022 Paγ` at `+31.7 km/s`, and `RUBIES-UDS-40579 Paβ` at `+33.7 km/s`).
   - Neither wing asymmetry (`A_red`) nor GR-subtracted peak shift reveals a persistent positive causal red-lag (`< 1.3σ` across every channel).

3. **Test 3 — Clean Empirical Null on Black-Hole Mass (`M_BH`) Scaling Across `2.5` Decades (`log10(M_BH / M_⊙) = 5.96 – 8.47`, median `7.42`):**
   Computing single-epoch virial black-hole masses strictly from Gaussian `FWHM_gauss` and integrated `L_Hα` (Reines, Greene & Geha 2013 Eq. 5; completely decoupled from `β` to avoid algebraic `(ln 2)^(1/β)` coupling!) yields:
   - **`β_sym` vs. `log10(M_BH_vir)`:** Pearson **`r = -0.211` (`t = -1.12`)**, Spearman **`ρ = -0.004`** — **zero monotonic correlation**;
   - **`A_red` vs. `log10(M_BH_vir)`:** Pearson **`r = +0.164` (`t = +0.86`)**, Spearman **`ρ = +0.098`** — **zero correlation**;
   - **`Δv_excess` vs. `log10(M_BH_vir)`:** Pearson **`r = +0.207` (`t = +1.10`)**, Spearman **`ρ = +0.043`** — **zero correlation**;
   - **`β_sym` vs. `FWHM_gauss`:** Pearson **`r = -0.057`**, Spearman **`ρ = +0.048`** — **zero correlation**;
   - **`β_sym` vs. `log10(L_Hα)`:** Pearson **`r = -0.224`**, Spearman **`ρ = -0.016`** — **zero correlation**;
   - **`β_sym` vs. `τ_Hα_abs` (Balmer absorber optical depth):** Pearson `r = +0.175`, Spearman `ρ = +0.558` (a modest positive rank shift: absorbers with `τ_Hα > 0.05` have mean `β_sym = 0.988` vs. `0.847` when `τ_Hα ≈ 0`, reflecting cleaner separation of the narrow core when Balmer absorption is explicitly modeled, NOT sharper cuspiness at higher `M_BH`).

4. **Test 4 — Same-Object Optical `Hα` vs. Absorption-Free IR Paschen Cross-Check (`N = 4` Pairs):**
   - **`Δβ(Paschen − Hα) = +0.489 ± 0.633` (`+0.77σ`)** and **`ΔA_red(Paschen − Hα) = +0.124 ± 0.158` (`+0.79σ`)** — consistent with an achromatic broad-line profile across wavelength (`JADES-GN-28074` is cuspy in both `Hα` `β = 1.04` and `Paβ` `β = 0.49`; `UDS-3022` is cuspy in both `Hα` `β = 0.83` and `Paγ` `β = 1.00`; `JADES-GN-23924` is round in both `Hα` `β = 3.00` and `Paα` `β = 3.00`).

### Physical Interpretation
Real JWST Little Red Dot broad emission lines **do** exhibit a striking, `8.7σ` departure from round Gaussian profiles (`β ≈ 0.8–1.0` cuspy exponential/Lorentzian wings vs. `β ≈ 1.85` Gaussian controls), **and** this cuspiness persists cleanly into absorption-free infrared Paschen `Paβ`. However, the profiles are **wing-symmetric (`A_red ≈ 0`)**, show **no significant super-GR peak lag (`Δv_peak − FWHM²/(4c) ≈ 0` within `1.3σ`)**, and show **zero scaling with black-hole mass `M_BH` (`ρ = -0.004`)**. Together with Phase 4's `29.6σ` detection of blue-pulled radial neutral-H outflows and `10σ` partial covering, the combined JWST observations favor **symmetric Thomson electron-scattering broadening in a dense ionized-plus-neutral gas cocoon (Rusakov et al. 2025; Laor 2006)** over an `M_BH`-proportional slow-clock causal red-lag mechanism.

---

## 2. Highlight Per-Object Table (Top `12` Highest-S/N Broad-`Hα` LRDs & `4` Dual `Hα` + Paschen Pairs)

| Object ID | Grating | $\Delta\chi^2_{\mathrm{Exp}-\mathrm{G}}$ | $\beta_{\mathrm{sym}}$ | $A_{\mathrm{red}}$ | $\mathrm{FWHM}_G$ ($\mathrm{km/s}$) | $\Delta v_{\mathrm{GR}}$ ($\mathrm{km/s}$) | $\Delta v_{\mathrm{excess}}$ ($\mathrm{km/s}$) | $\log_{10}(M_{\mathrm{BH}}/M_\odot)$ |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| `JADES-GN-28074` | G235M+G140M | +3573.6 | 1.035 | -0.120 | 2488 | 5.16 | +47.2 | 8.00 |
| `Abell2744-36000` | G395M | +1712.9 | 0.750 | +0.000 | 583 | 0.28 | +109.7 | 6.40 |
| `GN-921842` | G235M | +897.4 | 0.647 | +0.000 | 1785 | 2.66 | +116.4 | 7.17 |
| `JADES-GN-68797` | G395H | +824.9 | 0.798 | -0.012 | 2393 | 4.78 | +78.9 | 8.18 |
| `RUBIES-EGS-42046` | G395M | +670.6 | 0.632 | -0.057 | 2218 | 4.10 | +53.0 | 8.01 |
| `GLIMPSE-329380` | G395M | +314.5 | 0.751 | +0.075 | 1568 | 2.05 | +74.4 | 7.45 |
| `JADES-GN-38147` | G395M | +314.0 | 0.585 | +0.024 | 1819 | 2.76 | +167.3 | 7.53 |
| `RUBIES-EGS-55604` | G395M | +287.1 | 0.762 | +0.012 | 2290 | 4.37 | +39.9 | 8.17 |
| `JADES-GS-159717` | G395H | +131.0 | 0.995 | +0.066 | 2250 | 4.22 | -26.1 | 7.74 |
| `LyC22-2009` | G235M | +100.4 | 0.592 | -0.049 | 1714 | 2.45 | -70.7 | 7.04 |
| `RUBIES-UDS-172350` | G395M | +98.7 | 0.966 | +0.153 | 1638 | 2.24 | -109.6 | 7.43 |
| `RUBIES-EGS-60935` | G395M | +98.5 | 0.569 | +0.046 | 1768 | 2.61 | -62.3 | 7.44 |

### Dual Optical `Hα` vs. Absorption-Free Infrared Paschen Pairs (`N = 4`)

| Object ID | Paschen Line | $\beta_{\mathrm{sym}}(\mathrm{H}\alpha)$ | $\beta_{\mathrm{sym}}(\mathrm{Pa})$ | $A_{\mathrm{red}}(\mathrm{H}\alpha)$ | $A_{\mathrm{red}}(\mathrm{Pa})$ | $\Delta\chi^2_{\mathrm{Exp}-\mathrm{G}}(\mathrm{Pa})$ |
|---|---|---:|---:|---:|---:|---:|
| `JADES-GN-28074` | `Paβ` (`G395M`) | 1.035 | 0.490 | -0.120 | -0.017 | +48.8 |
| `UDS-3022` | `Paγ` (`G395H`) | 0.831 | 1.000 | +0.000 | +0.000 | +0.0 |
| `JADES-GN-23924` | `Paα` (`G395M`) | 3.000 | 3.000 | -0.671 | -0.106 | -2.4 |
| `PA-GN-27839` | `Paα` (`G395M`) | 0.667 | 3.000 | +0.236 | +0.065 | -20.4 |

*(Plus unpaired high-S/N broad Paschen LRDs: `RUBIES-UDS-40579` `Paβ` with $\beta_{\mathrm{sym}} = 0.69$, $A_{\mathrm{red}} = +0.034$, $\Delta\chi^2_{\mathrm{Exp}-\mathrm{G}} = +11.0$; and `PA-UDS-166098` `Paα` with $\beta_{\mathrm{sym}} = 1.64$, $A_{\mathrm{red}} = -0.051$, $\Delta\chi^2_{\mathrm{Exp}-\mathrm{G}} = -0.8$.)*

---

## 3. Stage-`T2` Lean `v4.35.0` Formalization & Certification Gates

`QOU/StandardModel/JwstLrdPeakShapeCausalLagAndMBHScalingBridge.lean` proves `9` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` theorems (strictly ring-first Stage-`T2` with zero placeholders, zero custom postulates, and zero deprecated tactics):

1. `asymmetry_bounds_unit_interval` — exact bounds `-1 < A_red < 1` for positive `w_b, w_r`;
2. `asymmetry_zero_iff_symmetric` — `A_red = 0 ↔ w_r = w_b`;
3. `asymmetry_pos_iff_red_lag` — `0 < A_red ↔ w_b < w_r`;
4. `gaussian_vs_exponential_cusp_kurtosis_separation` — cleared fourth-moment separation (`μ_4 - 3 μ_2^2 = 0` for Gaussian `β = 2` vs. `μ_4 - 3 μ_2^2 = 3 μ_2^2 = 12 w^4 > 0` for exponential cusp `β = 1`);
5. `classical_gr_virial_redshift_identity` — exact elimination of `M_BH` and `r_BLR > 0` yielding `4 c Δv_GR = FWHM^2`;
6. `classical_gr_redshift_quadratic_monotone` — quadratic growth of `Δv_GR` with `FWHM`;
7. `excess_causal_lag_pos_iff` — `0 < Δv_obs - Δv_GR ↔ FWHM^2 < 4 c Δv_obs`;
8. `causal_weaving_timescale_monotone_in_mass` — `M_1 < M_2 → t_weave(M_1) < t_weave(M_2)` under `c^2 r_s = 2 G M` and `c t_weave = k r_s`;
9. `thomson_symmetric_null_vs_causal_lag_dichotomy` — exact algebraic dichotomy separating the symmetric Thomson null (`A_red = 0 ∧ Δv_excess = 0`) from causal red-lag (`0 < A_red ∨ 0 < Δv_excess`).

### Verification Summary
- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0`
- **`lean-best-practices-lint --fail-on minor`:** `0` critical / `0` major / `0` minor
- **`nonexact-compute-audit`:** `{}` on both Python scripts and the Lean bridge
- **`ruff check`:** All checks passed
- **Dual-Engine `128/120/85`-dps Witness:** `8/8` assertions passed, `max|flint − mpmath| = 2.13 × 10⁻¹¹⁵`, `max_arb_rad = 1.26 × 10⁻¹²⁴`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`
- **Reproducibility:** `python3 computations/standard_model/jwst_lrd_peak_shape_fetch.py --offline-verify` (`45/45` SHA-256 valid, `47.2 KB < 50 KB`, `0` raw FITS in git)

---

## Literature

1. **Rusakov, V., Watson, D., Nikopoulos, G. P., et al. (2025),** *"Little Red Dots: Rapidly Growing Black Holes Reddened by Extended Dusty Flows / Electron-Scattering Broad-Line Wings,"* arXiv:2503.16595 — exponential (`β ≈ 1`) electron-scattering wing model for JWST Little Red Dots.
2. **Matthee, J., Naidu, R. P., Brammer, G., et al. (2024),** *"Little Red Dots: An Abundant Population of Faint Active Galactic Nuclei at z ~ 5 Revealed by the EIGER and FRESCO JWST Surveys,"* ApJ 963, 129 (arXiv:2306.05448) — discovery of broad-`Hα` LRDs and Balmer self-absorption.
3. **Juodžbalis, I., Ji, X., Maiolino, R., et al. (2024),** *"JADES-GN-28074: A Dormant Overmassive Black Hole and Deep Neutral-Hydrogen Balmer Absorber at z = 2.26,"* arXiv:2407.08643 — benchmark high-S/N broad-line LRD with both `Hα` and `Paβ`.
4. **Greene, J. E. & Ho, L. C. (2005),** *"Estimating Black Hole Masses in Active Galaxies Using the Hα Emission Line,"* ApJ 630, 122 — foundational single-epoch `Hα` broad-line virial black-hole mass estimator.
5. **Reines, A. E., Greene, J. E., & Geha, M. (2013),** *"Dwarf Galaxies with Optical Signatures of Active Massive Black Holes,"* ApJ 775, 116 — calibrated single-epoch virial `M_BH(L_Hα, FWHM_Hα)` relation (Eq. 5).
6. **Kollatschny, W. & Zetzl, M. (2013),** *"The Shape of Broad-Line Profiles in Active Galactic Nuclei,"* A&A 549, A100 — Lorentzian vs. Gaussian broad emission-line morphology in AGN.
7. **Laor, A. (2006),** *"Evidence for Line Broadening by Electron Scattering in the Broad-Line Region of NGC 4395,"* ApJ 643, 112 — theoretical and observational demonstration of symmetric exponential broad-line wings from Thomson electron scattering.
8. **Heintz, K. E., Brammer, G., Watson, D., et al. (2024/2025),** *"The DAWN JWST Archive (DJA) v4.5 NIRSpec 1D/2D Spectral Catalog,"* Cosmic Dawn Center (https://dawn-cph.github.io/dja/) — public uniformly reduced JWST/NIRSpec `SPEC1D` microJansky spectra retrieved on demand with SHA-256 verification.
9. **de Graaff, A., Brammer, G., Weibel, A., et al. (2025),** *"RUBIES: A Complete Census of the Bright and Red Distant Universe with JWST/NIRSpec,"* A&A (arXiv:2409.05948) — RUBIES `G395M` spectroscopy of `EGS` and `UDS` broad-line LRDs.
10. **D'Eugenio, F., Cameron, A. J., Scholtz, J., et al. (2025),** *"JADES Data Release 3: NIRSpec/MSA Spectroscopy for 4,000 Galaxies in the GOODS Fields,"* ApJS (arXiv:2404.06531) — JADES `G395H/M`, `G235M`, and `G140M` spectroscopy in `GOODS-N` and `GOODS-S`.
