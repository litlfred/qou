# Empirical JWST Little Red Dot (LRD) Multi-Line `3×3` Wronskian Bounds & On-Demand Data Harness

- **Date:** 2026-12-30
- **Branch:** `antigravity/w13-jwst-lrd-wronskian-harness-2026-12-30`
- **Lean Module:** [`JwstLrdEmpiricalWronskianBoundsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/JwstLrdEmpiricalWronskianBoundsBridge.lean) (`QOU.StandardModel.JwstLrdEmpiricalWronskianBoundsBridge`, registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Retriever CLI:** [`fetch_jwst_lrd_catalog.py`](../../computations/standard_model/fetch_jwst_lrd_catalog.py)
- **Curated Data Table (`40.5 KB`, Annex-ready):** [`jwst-lrd-multiline-centroids.json`](../../computations/data/jwst-lrd-multiline-centroids.json)
- **Certified Dual-Engine Probe:** [`jwst_lrd_empirical_wronskian_probe.py`](../../computations/standard_model/jwst_lrd_empirical_wronskian_probe.py)
- **Certified Witness (`85`-dps, `0` raw floats):** [`jwst-lrd-empirical-wronskian.witness.json`](../../computations/standard_model/jwst-lrd-empirical-wronskian.witness.json)
- **Repo Skill:** [`jwst-lrd-spectroscopy-data.md`](../../skills/local/jwst-lrd-spectroscopy-data.md)
- **Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `0` raw FITS committed to git (all bulk downloads strictly in gitignored `computations/.cache/jwst_lrd/`).

---

## Literature

Before building the empirical retrieval harness and running the `3×3` Wronskian Cramer inversion, we searched the repo corpus (including PR `#21857` `QuantumPressureChromaticRedshiftAndWronskianBridge`) and peer-reviewed JWST spectroscopic LRD literature (via arXiv HTML full text and the live DAWN JWST Archive v4.5):

1. **DAWN JWST Archive (DJA) v4.5 (`msaexp`):** Brammer & Valentino (2025), public NIRSpec MSA uniform reductions (`dja_msaexp_emission_lines_v4.5.csv.gz`, SHA-256 `16e07513b1fd56d865af2ddbaf38683ecf7ba472103441dc51373b47395a174f`, plus individual `SPEC1D` FITS spectra).
2. **RUBIES Spectroscopic LRD Census & Benchmark Objects:** Hviding et al. (2025, `arXiv:2506.05459`, Table 3 UDS + EGS LRD sample); Wang et al. (2024/2025, `arXiv:2403.02304`, RUBIES-BLAGN-1 at $z = 3.1034$); de Graaff et al. (2025, `arXiv:2503.16600`, The Cliff RUBIES-UDS-154183 at $z = 3.55$, $r_{e,\mathrm{maj}} = 38.6^{+7.4}_{-6.9}\,\mathrm{pc}$); de Graaff et al. (2026, `arXiv:2511.21820`, unified DJA v4.5 LRD catalog).
3. **JADES Broad-Line AGN / LRD Censuses & Multi-Line Paschen Studies:** Juodžbalis et al. (2024, `arXiv:2407.08643`, JADES GN-28074 "Rosetta Stone" at $z = 2.26$ with Balmer + $\mathrm{Pa}\beta$ + blueshifted neutral-H Balmer absorption $\Delta v = -351\,\mathrm{km/s}$); Brazzini et al. (2025, `arXiv:2507.08929`, $\mathrm{H}\beta/\mathrm{H}\alpha/\mathrm{Pa}\beta$ profile analysis of GN-28074); Maiolino et al. (2024, `arXiv:2308.01230`); Juodžbalis et al. (2025, `arXiv:2504.03551`, GOODS-N + GOODS-S BLAGN/LRD catalog including `GN-23924` at $z = 1.6755$ with simultaneous single-grating `G395M` $\mathrm{Pa}\alpha + \mathrm{Pa}\beta$); D'Eugenio et al. (2025, `arXiv:2506.14870`, `GS-159717` high-resolution `G395H` Balmer absorption).
4. **High-S/N LRD Grating Sample:** Rusakov et al. (2025, `arXiv:2503.16595`, Table 1 high-S/N JADES/RUBIES/CEERS LRDs).
5. **Prior Chromatic / Fine-Structure Bounds & CMB Dipole:** Fixsen et al. (1996, ApJ 473, 576 — COBE/FIRAS); Bahcall, Steinhardt & Schlegel (2004, ApJ 600, 520 — quasar $[\mathrm{O\ III}]$ fine-structure bounds); Planck Collaboration I (2020, A&A 641, A1 — CMB dipole ICRS $(\alpha, \delta) = (167.942^\circ, -6.944^\circ)$).
6. **Key Observational Finding from the Literature:** Published LRD papers almost universally tie narrow emission lines to a single systemic redshift $z_{\mathrm{sys}}$ during multi-Gaussian profile fitting (noting only cross-grating calibration offsets such as $\sim 1\ \mathrm{px}$ for $\mathrm{Pa}\beta$ in `GN-28074`). Extracting **untied per-line centroids** directly from the public DJA v4.5 `SPEC1D` grating spectra of peer-reviewed LRDs — paired with grating/field/redshift-matched non-LRD normal-galaxy controls — provides the first direct, reproducible empirical evaluation of the PR `#21857` `3×3` Wronskian discriminator on real JWST LRD data.

---

## 1. Executive Summary & Headline Empirical Bounds

Using 42 real public DAWN JWST Archive (DJA v4.5) NIRSpec single-grating 1D FITS spectra (`26` peer-reviewed LRD spectra across Balmer+$[\mathrm{O\ III}]$ and Paschen channels + `16` grating/field/redshift-matched non-LRD normal star-forming galaxy controls spanning `GOODS-N`, `EGS`, `UDS`, and `GOODS-S`), dual-engine `128`-dps `flint.arb` + `120`-dps `mpmath` certification (`max_rel_diff = 4.15 × 10⁻¹¹⁵`, `max_arb_rad = 9.58 × 10⁻¹¹⁹`, `7/7` assertions passed) establishes **tight, consistent empirical null bounds** on localized LRD chromatic quantum pressure $(A_{\mathrm{QP}}, \hbar\Omega_{\mathrm{QP}})$ and differential-$q$ elasticity $(u_q, \Delta\alpha/\alpha)$:

| Observable / Channel | Empirical Stack (Birge-Inflated) | $z_{\mathrm{Birge}}$ | `95% CL` Upper Bound | `3σ` Upper Bound | `5σ` Upper Bound |
|---|---:|---:|---:|---:|---:|
| **Control-Subtracted Balmer LRD** $\Delta A_{\mathrm{QP}}$ ($N_{\mathrm{LRD}}=21$ vs $N_{\mathrm{ctrl}}=16$) | $(+0.33 \pm 7.62) \times 10^{8}\,\mathrm{m}^{-2}$ | $+0.043\sigma$ | $< 1.53 \times 10^{9}\,\mathrm{m}^{-2}$ ($\hbar\Omega_{\mathrm{QP}} < 0.0685\,\mathrm{eV}$) | $< 2.32 \times 10^{9}\,\mathrm{m}^{-2}$ ($0.0844\,\mathrm{eV}$) | $< 3.84 \times 10^{9}\,\mathrm{m}^{-2}$ ($0.1087\,\mathrm{eV}$) |
| **Single-Grating `Paα − Paβ` (`JADES-GN-23924`, `G395M`, `9.635×` leverage)** | $(-2.22 \pm 6.26) \times 10^{7}\,\mathrm{m}^{-2}$ | $-0.355\sigma$ | **$< 1.45 \times 10^{8}\,\mathrm{m}^{-2}$ ($\hbar\Omega_{\mathrm{QP}} < 0.0211\,\mathrm{eV}$)** | $< 2.10 \times 10^{8}\,\mathrm{m}^{-2}$ ($0.0254\,\mathrm{eV}$) | $< 3.35 \times 10^{8}\,\mathrm{m}^{-2}$ ($0.0321\,\mathrm{eV}$) |
| **Paschen-Series LRD Stack** ($N = 4$ pairs: `Paα-Paβ` & `Paβ-Paγ`) | $(-2.91 \pm 8.11) \times 10^{7}\,\mathrm{m}^{-2}$ | $-0.358\sigma$ | $< 1.88 \times 10^{8}\,\mathrm{m}^{-2}$ ($\hbar\Omega_{\mathrm{QP}} < 0.0241\,\mathrm{eV}$) | $< 2.72 \times 10^{8}\,\mathrm{m}^{-2}$ ($0.0289\,\mathrm{eV}$) | $< 4.35 \times 10^{8}\,\mathrm{m}^{-2}$ ($0.0366\,\mathrm{eV}$) |
| **Control-Subtracted Wronskian** $\Delta R_{[\mathrm{O\ III}]}$ | $(-2.08 \pm 1.32) \times 10^{-4}$ | $-1.57\sigma$ | — | — | — |
| **Implied** $|\Delta\alpha/\alpha|$ (Optical FS channel, Forms A/B/C) | $(+1.04 \pm 0.66) \times 10^{-4}$ | $+1.57\sigma$ | **$< 2.34 \times 10^{-4}$** | $< 3.03 \times 10^{-4}$ | $< 4.35 \times 10^{-4}$ |
| **Implied** $|u_q| = |\Delta q/q_0|$ (Bring–Schwinger Forms A, B, C; `selected="none"`) | $(-1.52 \pm 0.97) \times 10^{-5}$ | $-1.57\sigma$ | **$< 3.42 \times 10^{-5}$** (Hecke lever: $< 2.01 \times 10^{-5}$) | $< 4.43 \times 10^{-5}$ | $< 6.37 \times 10^{-5}$ |
| **$[\mathrm{O\ III}]\ 5007 - 4959$ Doublet Control** ($\mathrm{LRD} - \mathrm{CTRL}$) | $-5.08 \pm 3.95\,\mathrm{km/s}$ | $-1.29\sigma$ | — (validates local dispersion scale) | — | — |

---

## 2. Empirical Systematics Audit: Broad-Line Radiative-Transfer Trap & Control Cancellation

This benchmark uncovered **two crucial empirical systematics** that would have caused false-positive anomalies without our matched-control and Paschen-series architecture:

1. **The Broad-$\mathrm{H}\alpha$ Blueshifted-Absorption Trap ($+4.20\sigma$ Spurious Redshift):**
   - Measuring $\mathrm{H}\alpha_{\mathrm{broad}} - \mathrm{H}\beta_{\mathrm{narrow}}$ across all 21 QC-passing LRDs yields an apparent chromatic slope $A_{\mathrm{QP}}^{\mathrm{broad}} = (+5.92 \pm 1.41) \times 10^{9}\,\mathrm{m}^{-2}$ ($+4.20\sigma$, $\chi^2/\mathrm{dof} = 0.96$).
   - **Astrophysical origin & falsification:** LRD broad-line cocoons exhibit pervasive blueshifted neutral-H Balmer absorption ($\Delta v_{\mathrm{abs}} \sim -100$ to $-400\,\mathrm{km/s}$; Juodžbalis+2024; D'Eugenio+2025) whose optical depth is $7.25\times$ larger in $\mathrm{H}\alpha$ than in $\mathrm{H}\beta$, eating the blue wing of broad $\mathrm{H}\alpha$ and biasing broad centroids redward. Two independent tests falsify a quantum-pressure origin for this broad-line offset:
     - In the **narrow-line core** after matched normal-galaxy control subtraction, $\Delta A_{\mathrm{QP}} = (+0.33 \pm 7.62) \times 10^{8}\,\mathrm{m}^{-2}$ ($+0.043\sigma$).
     - In the **single-grating `Paα − Paβ` spectrum of `JADES-GN-23924` (`G395M`)**, which carries $9.635\times$ wider $\Delta\lambda^2$ leverage, $A_{\mathrm{QP}} = +5.92 \times 10^{9}\,\mathrm{m}^{-2}$ would produce a $+1240\,\mathrm{km/s}$ shift; the real spectrum measures $-4.7 \pm 13.2\,\mathrm{km/s}$ ($A_{\mathrm{QP}} = (-2.22 \pm 6.26) \times 10^{7}\,\mathrm{m}^{-2}$, $-0.355\sigma$), excluding the broad-line artifact at $>90\sigma$.
2. **Residual NIRSpec Grating Dispersion Slope Canceled by Matched Controls:**
   - Raw narrow-line stacks show a slight common positive offset in **both** LRDs ($+9.87 \pm 6.40 \times 10^{8}\,\mathrm{m}^{-2}$, $\chi^2/\mathrm{dof} = 4.69$) and matched normal star-forming controls ($+9.54 \pm 4.14 \times 10^{8}\,\mathrm{m}^{-2}$, $\chi^2/\mathrm{dof} = 7.61$), reflecting sub-pixel NIRSpec MSA intra-shutter dispersion systematics. Subtracting the matched control cohort cancels this instrumental drift down to $+0.043\sigma$.
3. **True Single-Grating Golden Windows:**
   - Empirically verified directly from DJA v4.5 `SPEC1D` wavelength arrays: `G395M/H + F290LP` (`2.87–5.27 μm`) places `Hβ + [O III] 4959/5007 + Hα` simultaneously inside ONE grating at **$z \in [4.70, 7.00]$** (`N_LRD = 17`, `N_ctrl = 15`), while `G235M/H + F170LP` (`1.66–3.17 μm`) covers the exact same triad inside ONE grating at **$z \in [2.42, 3.83]$**, and `G395M/F290LP` captures simultaneous `Paα + Paβ` at **$z \in [1.25, 1.80]$** (`JADES-GN-23924`).
   - Two `RUBIES-EGS` LRDs (`RUBIES-EGS-952625` and `RUBIES-EGS-49140`) failed the pre-registered narrow-core quality cut ($\sigma_z > 0.005$) due to faint/absorbed narrow $\mathrm{H}\beta$ cores and are transparently logged in `qc_excluded_records`.

---

## 3. All-Sky Spherical Isotropy (Mode A) & High-Density Sky-Patch Diagnostics (Mode B)

### Mode A — All-Sky Multi-Field Spherical Distribution (`GOODS-N`, `EGS`, `UDS`, `GOODS-S`)

- **Hemisphere split (North vs. South):**
  - Northern Hemisphere (`GOODS-N + EGS`, $N = 11$): $A_{\mathrm{QP}} = (+9.47 \pm 7.56) \times 10^{8}\,\mathrm{m}^{-2}$ ($+1.25\sigma$).
  - Southern Hemisphere (`UDS + GOODS-S`, $N = 10$; `UDS` is $\sim 180^\circ$ antipodal in RA to `EGS`/`GOODS-N`): $A_{\mathrm{QP}} = (+1.07 \pm 1.23) \times 10^{9}\,\mathrm{m}^{-2}$ ($+0.88\sigma$).
  - North–South consistency: $\Delta = (-1.26 \pm 14.4) \times 10^{8}\,\mathrm{m}^{-2}$ ($-0.09\sigma$, isotropic).
- **Exact `4×4` Weighted Monopole ($\ell=0$) + Dipole ($\ell=1$) Fit on $A_{\mathrm{QP}}(\hat n)$:**
  - $\Delta\chi^2_{\mathrm{dipole}}(3\ \mathrm{dof}) = 6.53$ uninflated ($\approx 1.39$ Birge-normalized; consistent with statistical isotropy), with best-fit dipole direction $143.5^\circ$ from the Planck CMB dipole (uncorrelated).
  - Redshift split: $z \ge 5$ ($N=15$, $+1.88 \pm 1.10 \times 10^{9}\,\mathrm{m}^{-2}$, $+1.71\sigma$) vs $z < 5$ ($N=6$, $+0.43 \pm 0.62 \times 10^{9}\,\mathrm{m}^{-2}$, $+0.70\sigma$); difference $+1.15\sigma$.

### Mode B — High-Density Small Sky Patches (`EGS`, `GOODS-S`, `GOODS-N`, `UDS`)

| Compact Sky Patch | $N_{\mathrm{LRD}}$ | Pairs | Min / Mean / Max $\Delta\theta$ (`arcmin`) | Close Pairs ($< 5'$) | $\xi_{2\mathrm{pt}}(\Delta\theta < 5')$ | $\xi_{2\mathrm{pt}}(\Delta\theta \ge 5')$ |
|---|---:|---:|---:|---:|---:|---:|
| **`EGS`** | 6 | 15 | `2.69 / 8.07 / 17.22` | 4 | `+0.004` | `-0.274` |
| **`GOODS-S`** | 6 | 15 | `0.65 / 4.06 / 8.29` | 9 | `-0.099` | `-0.351` |
| **`GOODS-N`** | 5 | 10 | `1.17 / 6.10 / 9.48` | 4 | `+0.266` | `-0.594` |
| **`UDS`** | 4 | 6 | `3.84 / 10.97 / 16.54` | 1 | `-0.086` | `-0.383` |

No positive short-range spatial correlation is detected across any compact patch, consistent with uncorrelated per-object scatter and zero coherent filamentary chromatic drift.

---

## 4. Stage-`T2` Lean `v4.35.0` Formalization Ledger

[`JwstLrdEmpiricalWronskianBoundsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/JwstLrdEmpiricalWronskianBoundsBridge.lean) compiles cleanly with `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), passes `lean-best-practices-lint --fail-on minor` (`0/0/0`), and contains zero `Field`, `Module`, `→ₗ[`, `saddle`, `sorry`, `axiom`, or global instances:

1. `single_grating_zero_point_cancellation` & `single_grating_shifted_cramer_recovery` — exact invariance of `num3QP` and `num3Q` under common grating zero-point offset $\delta z_g$, with $100\%$ absorption into $z_{\mathrm{GR}}$.
2. `paschen_alpha_and_beta_lambda_sq_leverage_bounds` — exact integer-milli-Ångström NIST ASD & Bohr proofs: $s_{\mathrm{Pa}\alpha} > 8 s_{\mathrm{H}\alpha}$, $s_{\mathrm{Pa}\alpha} - s_{\mathrm{Pa}\beta} > 9(s_{\mathrm{H}\alpha} - s_{\mathrm{H}\beta})$, $s_{\mathrm{Pa}\alpha} - s_{\mathrm{H}\beta} > 16(s_{\mathrm{H}\alpha} - s_{\mathrm{H}\beta})$, and $s_{\mathrm{Pa}\beta} - s_{\mathrm{H}\alpha} > 6(s_{\mathrm{H}\alpha} - s_{\mathrm{H}\beta})$.
3. `oiii_doublet_internal_calibration_control` — exact $z_{\mathrm{GR}}$ and $u_q$ cancellation on $[\mathrm{O\ III}]\ 4959/5007$ plus $40\,(s_{5007} - s_{4959}) < s_{\mathrm{H}\alpha} - s_{\mathrm{H}\beta}$.
4. `ivw_two_point_cleared_estimator_and_variance_reduction`, `ivw_finset_chi2_orthogonal_decomposition`, & `population_scaling_strict_variance_reduction` — general `Finset` cleared IVW unbiasedness, exact Pythagorean $\chi^2$ orthogonal decomposition, and strict variance reduction as cohort size $N \to N + 1$.
5. `matched_control_differential_systematic_cancellation` — exact cancellation of common instrumental drift $(\delta A_{\mathrm{inst}}, \delta u_{\mathrm{inst}})$ in $\mathrm{LRD} - \mathrm{CTRL}$.
6. `antipodal_monopole_dipole_parity_separation` — exact even/odd parity separation $f(+\mathbf{n}) + f(-\mathbf{n}) = 2m$ and $f(+\mathbf{n}) - f(-\mathbf{n}) = 2(\mathbf{d}\cdot\mathbf{n})$.
7. `jwst_lrd_empirical_bounds_premise_nonvacuous` & `jwst_lrd_empirical_wronskian_master_capstone`.

---

## 5. Vol 5 Annex (`folio/meqou-annexes/`) & Vol 3 (`folio/meqou-standard-model/`) Promotion Gate

Per owner roadmap, **Vol 3 and Vol 5 prose are intentionally untouched in this PR**. The schema of [`jwst-lrd-multiline-centroids.json`](../../computations/data/jwst-lrd-multiline-centroids.json) and the per-object witness table are already **Vol 5 Annex-ready** (exact DJA IDs, ICRS coordinates, field/hemisphere tags, gratings, narrow/broad centroids, $1\sigma$ errors, $r_e$, per-object $(A_{\mathrm{QP}}, R_{[\mathrm{O\ III}]})$, and SHA-256/arXiv provenance — strictly compact tabular JSON, zero raw FITS). Promotion to Vol 5 Annex + Vol 3 headline citation proceeds once a scaled `50–200` LRD + matched-control batch run passes:

1. **Scaled Cohort & Dual-Hemisphere Coverage:** $\ge 50$ QC-passing single-grating LRDs + $\ge 50$ grating/field/redshift-matched normal-galaxy controls spanning $\ge 4$ widely separated fields across both celestial hemispheres plus $\ge 1$ high-density compact sky patch ($\ge 15$ LRDs in $< 60\,\mathrm{arcmin}^2$).
2. **Systematics Closure:** Control-subtracted $[\mathrm{O\ III}]\ 5007 - 4959$ doublet differential within $|z_{\mathrm{Birge}}| < 2$, and `G395H` ($R\approx 2700$) consistency with `G395M`.
3. **Objective Publication Decision:**
   - If control-subtracted $\Delta A_{\mathrm{QP}}$ and $\Delta u_q$ remain consistent with zero ($|z_{\mathrm{Birge}}| < 2$), publish the `50–200` object dataset as a Vol 5 Annex empirical null-bound catalog and cite the tightened `95% CL / 3σ` bounds in Vol 3.
   - Any $>5\sigma$ anomaly claim must survive Birge-inflated control subtraction, narrow-line & `G395H` isolation, Paschen-series $\lambda^2$ leverage confirmation, monopole/dipole isotropy auditing, and forward-modeled Balmer-absorption checks before any detection claim is written into Vol 3.
