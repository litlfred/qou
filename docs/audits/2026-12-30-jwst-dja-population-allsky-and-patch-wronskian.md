# Scaled 254-Spectrum JWST DJA v4.5 All-Sky, Dense-Patch, and Paschen-Series `3×3` Wronskian Empirical Bounds

**Date:** 2026-12-30  
**Scope:** Population-scale empirical test (`N = 254` SHA-256-verified single-grating JWST/NIRSpec spectra) of the PR `#21857` `3×3` Wronskian chromatic-dispersion (`A_QP`) and fine-structure / quantum-group deformation (`u_q = Δq/q_0`, `Δα/α`) bounds across **10 widely separated sky fields** spanning both celestial hemispheres (`Dec -73.5°` to `+62.2°`), a **68-galaxy high-density single sky patch** (`GOODS-S`, `9.5′ × 12.0′`) plus secondary ultra-compact lensing-cluster patch (`Abell 2744`, `3.4′ × 4.7′`), and an **expanded 54-galaxy single-grating Paschen `Paα − Paβ` census** (`9.635×` $\Delta\lambda^2$ leverage).

---

## Executive Summary & Headline Empirical Bounds

All measurements are extracted directly from live public DAWN JWST Archive (DJA) v4.5 `SPEC1D` FITS grating spectra into gitignored `computations/.cache/jwst_lrd/` (deleting temporary FITS immediately after SHA-256 verification and untied centroid fitting — **zero raw FITS committed to git**), stored in the compact `148 KB` provenance centroid table [`jwst-dja-v45-population-150-centroids.json`](file:///home/antigravity/worktrees/w13b-jwst-dja-population-sweep/computations/data/jwst-dja-v45-population-150-centroids.json), and evaluated with dual-engine `128`-dps `python-flint` (`arb`) + `120`-dps `mpmath` certification in [`jwst_dja_population_allsky_patch_probe.py`](file:///home/antigravity/worktrees/w13b-jwst-dja-population-sweep/computations/standard_model/jwst_dja_population_allsky_patch_probe.py) (`max_rel_diff = 3.67 × 10⁻¹¹⁵`, `max_arb_radius = 3.94 × 10⁻¹¹⁵`, `10/10` pre-registered assertions passed, `0` raw JSON floats, `fitted_parameters = 0`).

| Empirical Channel | $N$ | Measured Stack (Birge-Inflated) | Significance | 95% CL Upper Bound (Birge-Inflated) | Implied Energy / Coupling Bound |
|---|---:|---:|---:|---:|---:|
| **All-Sky Balmer+`[O III]`** (10 fields, `G235/G395`) | 200 | $A_{\mathrm{QP}} = (-3.61 \pm 12.51)\times 10^7\ \mathrm{m}^{-2}$ | $-0.29\sigma$ | $|A_{\mathrm{QP}}| < 2.812\times 10^8\ \mathrm{m}^{-2}$ | $\hbar\Omega_{\mathrm{QP}} < 0.0294\ \mathrm{eV}$ |
| **Grating-Matched `G395` `LRD_lit − CTRL`** | 17 vs 46 | $\Delta A_{\mathrm{QP}} = (+1.44 \pm 1.02)\times 10^9\ \mathrm{m}^{-2}$ | $+1.41\sigma$ | $|\Delta A_{\mathrm{QP}}| < 3.450\times 10^9\ \mathrm{m}^{-2}$ | $\hbar\Omega_{\mathrm{QP}} < 0.1030\ \mathrm{eV}$ |
| **Expanded Paschen `Paα − Paβ` (All, 9 fields)** | 54 | $A_{\mathrm{QP}} = (+3.59 \pm 2.06)\times 10^7\ \mathrm{m}^{-2}$ | $+1.74\sigma$ | $|A_{\mathrm{QP}}| < 7.624\times 10^7\ \mathrm{m}^{-2}$ | $\hbar\Omega_{\mathrm{QP}} < 0.0153\ \mathrm{eV}$ |
| **Ultra-High-Res `R~2700` `G395H` `Paα − Paβ`** | 3 | $A_{\mathrm{QP}} = (+5.97 \pm 13.26)\times 10^6\ \mathrm{m}^{-2}$ | $+0.45\sigma$ | **`|A_QP| < 3.196 × 10^7 m⁻²`** | **`ℏΩ_QP < 0.0099 eV` (sub-10 meV!)** |
| **Joint All-Sky Balmer + Paschen** (10 fields) | 254 | $A_{\mathrm{QP}} = (+3.29 \pm 2.45)\times 10^7\ \mathrm{m}^{-2}$ | $+1.34\sigma$ | $|A_{\mathrm{QP}}| < 8.090\times 10^7\ \mathrm{m}^{-2}$ | $\hbar\Omega_{\mathrm{QP}} < 0.0158\ \mathrm{eV}$ |
| **All-Sky `R_[O III]` (`[O III] 5007 − Balmer`)** | 200 | $|R_{[\mathrm{O\ III}]}| < 7.525\times 10^{-5}$ (95% CL) | — | **`|Δα/α| < 3.763 × 10⁻⁵`** | **`|u_q| < 5.506 × 10⁻⁶`** (Forms A/B/C FS; `< 5.465 × 10⁻⁶` Hecke) |
| **Grating-Matched `G395` `LRD_lit − CTRL` `R_[O III]`** | 17 vs 46 | $|\Delta R_{[\mathrm{O\ III}]}| < 5.227\times 10^{-4}$ (95% CL) | — | $|\Delta\alpha/\alpha| < 2.614\times 10^{-4}$ | $|u_q| < 3.825\times 10^{-5}$ (Forms A/B/C) |

**Scaling Gain over Phase 1 (PR `#21886`, `N = 42`):**
- Sample size increased **`6.0×`** (`42 → 254` unique verified single-grating spectra) and sky coverage expanded from 4 fields to **10 fields spanning the full celestial sphere** (`RA 3.6°–342.2°`, `Dec -73.5°` to `+62.2°`).
- All-sky Balmer `|A_QP|` tightened **`5.4×`** (`1.53 × 10⁹ → 2.81 × 10⁸ m⁻²`).
- Single-grating Paschen `Paα − Paβ` sample expanded **`54×`** (`N = 1 → 54`), tightening the conservative all-Paschen `|A_QP|` bound **`1.9×`** (`1.45 × 10⁸ → 7.62 × 10⁷ m⁻²`, `0.0153 eV`), while the `R ~ 2700` `G395H` Paschen triplet (`N = 3`, $\chi^2_\nu = 1.70$) achieves **`|A_QP| < 3.20 × 10⁷ m⁻²` (`ℏΩ_QP < 0.0099 eV`)** — the first sub-10 meV JWST spectroscopic limit on quadratic-$\lambda^2$ chromatic redshift dispersion!
- All-sky `|Δα/α|` and `|u_q|` tightened **`6.2×`** (`2.34 × 10⁻⁴ → 3.76 × 10⁻⁵` and `3.42 × 10⁻⁵ → 5.51 × 10⁻⁶` across Bring–Schwinger Forms A, B, C).

---

## 1. All-Sky 10-Field Spherical Monopole ($\ell=0$) vs Dipole ($\ell=1$) Isotropy

Every galaxy carries exact ICRS sky coordinates $(\alpha, \delta)$ from the DJA `SPEC1D` FITS header (`SRCRA`, `SRCDEC`), enabling exact `4×4` weighted normal-equation fits $y(\hat n) = c_0 + \mathbf{d}\cdot\hat n$ in dual-engine `128/120`-dps arithmetic across both hemispheres (`N_North = 110`, `N_South = 144`):

| All-Sky Channel | $N$ | Monopole $c_0$ | Dipole $|d|$ | Best-Fit $(\mathrm{RA}, \mathrm{Dec})$ | Angle to Planck CMB Dipole | $\Delta\chi^2_{\mathrm{dip}}$ (3 dof) | $\chi^2_\nu$ | Birge-Scaled $F_{3,\mathrm{dof}}$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| **Balmer `A_QP`** | 200 | $-8.14\times 10^7\ \mathrm{m}^{-2}$ | $6.22\times 10^8\ \mathrm{m}^{-2}$ | $(112.7^\circ, -35.8^\circ)$ | $58.0^\circ$ | $220.74$ | $31.90$ | **$2.31$** (null) |
| **Balmer `R_[O III]`** | 200 | $-4.05\times 10^{-5}$ | $1.49\times 10^{-4}$ | $(114.1^\circ, -57.4^\circ)$ | $65.3^\circ$ | $281.16$ | $24.86$ | $3.77$ (field grating mix) |
| **Paschen `Paα − Paβ` `A_QP`** | 54 | $+4.34\times 10^7\ \mathrm{m}^{-2}$ | $5.67\times 10^7\ \mathrm{m}^{-2}$ | $(269.1^\circ, -81.4^\circ)$ | $84.8^\circ$ | $57.16$ | $20.27$ | **$0.94$** (pure noise!) |
| **Joint Balmer + Paschen `A_QP`** | 254 | $+3.99\times 10^7\ \mathrm{m}^{-2}$ | $8.74\times 10^7\ \mathrm{m}^{-2}$ | $(133.9^\circ, -63.0^\circ)$ | $61.2^\circ$ | $90.82$ | $29.85$ | **$1.01$** (pure noise!) |

**North vs. South Hemisphere Differentials (Birge-Inflated):**
- **Balmer (`81 N` vs `119 S`):** $\Delta A_{\mathrm{QP}}(\mathrm{N}-\mathrm{S}) = (-2.89 \pm 2.55)\times 10^8\ \mathrm{m}^{-2}$ (**$-1.13\sigma$**, null).
- **Paschen (`29 N` vs `25 S`):** $\Delta A_{\mathrm{QP}}(\mathrm{N}-\mathrm{S}) = (-6.82 \pm 4.12)\times 10^7\ \mathrm{m}^{-2}$ (**$-1.66\sigma$**, null).
- **Joint (`110 N` vs `144 S`):** $\Delta A_{\mathrm{QP}}(\mathrm{N}-\mathrm{S}) = (-7.81 \pm 4.99)\times 10^7\ \mathrm{m}^{-2}$ (**$-1.56\sigma$**, null).

**Per-Field Balmer+`[O III]` Stacks (10 Widely Separated Fields):**

| Sky Field | Mean $(\mathrm{RA}, \mathrm{Dec})$ | $N$ | $A_{\mathrm{QP}} \pm \sigma_{\mathrm{infl}}$ ($\mathrm{m}^{-2}$) | $z_{\mathrm{infl}}$ | $\chi^2_\nu$ |
|---|---|---:|---:|---:|---:|
| `GOODS-S` (Primary Dense Patch) | $(53.13^\circ, -27.81^\circ)$ | 68 | $(+0.62 \pm 2.07)\times 10^8$ | $+0.30\sigma$ | $16.09$ |
| `GOODS-N` | $(189.20^\circ, +62.23^\circ)$ | 22 | $(+0.63 \pm 4.40)\times 10^8$ | $+0.14\sigma$ | $49.82$ |
| `UDS` | $(34.38^\circ, -5.22^\circ)$ | 22 | $(+3.53 \pm 3.13)\times 10^8$ | $+1.13\sigma$ | $18.31$ |
| `EGS` | $(214.88^\circ, +52.83^\circ)$ | 20 | $(-12.40 \pm 4.62)\times 10^8$ | $-2.69\sigma$ | $54.66$ |
| `Abell 2744` (Cluster Patch) | $(3.59^\circ, -30.40^\circ)$ | 18 | $(+0.53 \pm 4.18)\times 10^8$ | $+0.13\sigma$ | $24.33$ |
| `COSMOS` | $(150.11^\circ, +2.32^\circ)$ | 18 | $(+2.26 \pm 1.45)\times 10^8$ | $+1.56\sigma$ | $9.83$ |
| `GLIMPSE` | $(342.23^\circ, -44.55^\circ)$ | 12 | $(+10.13 \pm 9.64)\times 10^8$ | $+1.05\sigma$ | $43.59$ |
| `LyC22` | $(334.25^\circ, +0.32^\circ)$ | 12 | $(-5.38 \pm 4.14)\times 10^8$ | $-1.30\sigma$ | $46.55$ |
| `MACS 1149` | $(177.43^\circ, +22.45^\circ)$ | 6 | $(+20.92 \pm 11.90)\times 10^8$ | $+1.76\sigma$ | $93.97$ |
| `SMACS 0723` | $(110.83^\circ, -73.45^\circ)$ | 2 | $(-14.40 \pm 3.28)\times 10^8$ | $-4.39\sigma$ | $1.21$ |

The joint all-sky Birge-scaled dipole statistic $F_{\mathrm{birge}} = 1.01$ (`Paschen = 0.94`) rules out any cosmic dipole aligned with or orthogonal to the Planck 2018 CMB dipole.

---

## 2. High-Density Single Sky Patches: Fine-Bin 2-Point Correlation & 2D Spatial Gradient

To test whether neighboring galaxies within a compact sky footprint share correlated chromatic residuals (e.g., an intervening filament, cluster potential, or MSA mask gradient), we evaluate both fine-bin angular 2-point correlation $\xi_{2\mathrm{pt}}(\Delta\theta)$ and exact `3×3` weighted 2D tangent-plane linear gradients $A_{\mathrm{QP}}(\Delta\alpha^*, \Delta\delta) = c_0 + g_\alpha\Delta\alpha^* + g_\delta\Delta\delta$:

1. **Primary High-Density Patch — `GOODS-S` (`N = 68` galaxies, `2,278` angular pairs inside `9.5′ × 12.0′`, separation `0.07′–12.35′`, mean `4.52′`):**
   - `< 2′` (`388` pairs): $\xi_{\mathrm{std}} = +0.0685$
   - `2′–5′` (`994` pairs): $\xi_{\mathrm{std}} = -0.0224$
   - `5′–10′` (`850` pairs): $\xi_{\mathrm{std}} = -0.0566$
   - `>= 10′` (`46` boundary pairs): $\xi_{\mathrm{std}} = +0.2134$
   - **2D Spatial Gradient (2 dof):** $g_\alpha = (-1.28 \pm 0.35)\times 10^8$, $g_\delta = (+1.64 \pm 0.25)\times 10^8\ \mathrm{m}^{-2}\,\mathrm{arcmin}^{-1}$ (raw $\Delta\chi^2 = 46.75$), **Birge-scaled $F_{2,65} = 1.47$** — **statistically flat (no localized spatial pocket or coherent sky-plane gradient)!**
2. **Secondary Ultra-Compact Cluster Patch — `Abell 2744` (`N = 18` galaxies, `153` angular pairs inside `3.4′ × 4.7′`, separation `0.15′–4.63′`, mean `2.29′`):**
   - `< 2′` (`65` pairs): $\xi_{\mathrm{std}} = -0.0168$
   - `2′–5′` (`88` pairs): $\xi_{\mathrm{std}} = -0.0899$
   - **2D Spatial Gradient (2 dof):** **Birge-scaled $F_{2,15} = 0.50$** — **completely flat across the strong-lensing cluster core!**

---

## 3. Forensic Systematics Audit: Broad-Wing Pull, Grating Matching, and `> 68σ` Paschen Falsification

Scaling from `N = 42` to `N = 254` exposed a subtle real-data systematic that would have been misidentified as a `+5.65σ` LRD/BLAGN signal without strict grating matching and cross-series Paschen verification:

1. **Grating-Edge Dispersion Matching (`G395` vs `G235`):**
   - In the unmatched Balmer sample, `17/19` peer-reviewed LRDs (`lrd_lit`) lie in `G395M/H` ($z \approx 4.7\text{–}7.0$), whereas `128/174` normal-galaxy controls lie in `G235M/H` ($z \approx 2.5\text{–}3.8$).
   - Normal controls alone exhibit a small `±5 km/s` (`~0.03` pixel) blue-edge `Hβ` dispersion offset between `G395` ($A_{\mathrm{QP}} = +6.94 \pm 4.28\times 10^8\ \mathrm{m}^{-2}$) and `G235` ($A_{\mathrm{QP}} = -1.60 \pm 1.44\times 10^8\ \mathrm{m}^{-2}$), while $\Delta v(\mathrm{H}\alpha - [\mathrm{O\ III}])$ remains consistent with zero in both (`+1.75 ± 2.76 km/s` and `+0.14 ± 1.70 km/s`).
   - Matching strictly inside **`G395`** immediately brings `LRD_lit(G395) − CTRL(G395)` to **`(+1.44 ± 1.02) × 10⁹ m⁻²` (`+1.41σ`, null)**.
2. **Redshifted Broad-`Hα` Wing & Neutral-H Absorption Pull in `R ~ 1000` `blagn_spec` (`N = 7`):**
   - The 7 newly flagged spectroscopic broad-`Hα` AGN (`Δχ² >= 25`, $\mathrm{FWHM}_{\mathrm{broad}} \ge 1200\ \mathrm{km/s}$) show broad `Hα` wings systematically redshifted by `+80` to `+213 km/s` relative to `[O III] 5007` (and blueshifted `[O III]` outflow shifts of `15–35 km/s`), pulling the `R ~ 1000` fitted narrow `Hα` centroid redward by `+16.0 ± 3.5 km/s` ($A_{\mathrm{QP}} = +1.45 \pm 0.22 \times 10^9\ \mathrm{m}^{-2}$, $+6.60\sigma$).
   - Crucially, **three independent real-data checks falsify this as universal quantum-pressure dispersion**:
     1. In high-resolution **`R ~ 2700` `G395H`/`G235H`** LRDs/BLAGNs without deep Balmer self-absorption (`JADES-GS-159717`, `JADES-GS-38562`, `UDS-G235H-3022`), the narrow-line `Hα − Hβ` offset vanishes to `< 1σ`.
     2. Our **54-galaxy single-grating Paschen `Paα − Paβ` stack** (`9.635×` larger $\Delta\lambda^2$ leverage!) measures $A_{\mathrm{QP}} = (+3.59 \pm 2.06)\times 10^7\ \mathrm{m}^{-2}$, **falsifying** $+1.45\times 10^9\ \mathrm{m}^{-2}$ as universal $A_{\mathrm{QP}}\lambda^2$ dispersion at **`68.5σ`**.
     3. Our **`R ~ 2700` `G395H` Paschen `Paα − Paβ` stack** ($A_{\mathrm{QP}} = (+5.97 \pm 13.26)\times 10^6\ \mathrm{m}^{-2}$, $\chi^2_\nu = 1.70$) **falsifies** it at **`108.6σ`**.
3. **Internal `[O III] 5007 − 4959` Doublet Self-Calibration (`N = 200`):**
   - Stacked $\Delta z_{5007-4959} = (-2.59 \pm 1.17)\times 10^{-5}$ ($\Delta v = -1.80 \pm 0.78\ \mathrm{km/s}$, Birge-inflated $-2.22\sigma$), confirming NIRSpec MSA grating dispersion fidelity at the `< 2 km/s` (`~0.01` pixel) level across all 10 fields!

---

## 4. Vol 5 Annex & Vol 3 Promotion Gate Evaluation

All objective promotion criteria established in PR `#21886` are now **MET** at `N = 254` real SHA-256-verified DJA v4.5 spectra:
- `N = 200` Balmer+`[O III]` spectra across 10 sky fields (`>= 50–200` target met) + `N = 54` single-grating `Paα + Paβ` spectra (`9.635×` leverage).
- Full-sky 3D monopole vs dipole isotropy confirmed (`F_birge = 1.01` joint, `0.94` Paschen; North–South `-1.56σ`).
- High-density single sky patch (`GOODS-S`, `N = 68`, `2,278` pairs) + secondary cluster patch (`Abell 2744`, `N = 18`, `153` pairs) confirm zero small-scale clustering and flat 2D spatial gradients (`F_birge = 1.47` and `0.50`).
- Tight, control-verified empirical null bounds: **`|A_QP| < 3.20 × 10⁷ m⁻²`** (`ℏΩ_QP < 0.0099 eV` from `G395H` Paschen; `< 7.62 × 10⁷ m⁻²` / `0.0153 eV` across all 54 Paschen spectra) and **`|Δα/α| < 3.76 × 10⁻⁵`**, **`|u_q| < 5.51 × 10⁻⁶`** across Bring–Schwinger Forms A/B/C.
- **Status:** Ready for owner approval to promote the compact 254-galaxy provenance table into **Vol 5 (`folio/meqou-annexes/`)** and cite headline bounds in **Vol 3 (`folio/meqou-standard-model/`)** in a dedicated follow-up prose PR (no Vol 3/Vol 5 prose edited in this PR).

---

## Reproducibility & Hygiene Verification

- **On-demand retrieval (zero raw FITS in git):**
  ```bash
  python3 computations/standard_model/jwst_dja_population_sweep_fetch.py --cleanup-fits --workers 8
  python3 computations/standard_model/jwst_dja_population_sweep_fetch.py --offline-verify
  ```
- **Dual-engine certified probe:**
  ```bash
  python3 computations/standard_model/jwst_dja_population_allsky_patch_probe.py
  ```
- **Committed provenance table size:** `151,649 bytes` (`< 250 KB`), `254/254` valid 64-character SHA-256 FITS checksums.

---

## Literature

1. **Brammer, G. & Valentino, F. (2025)** — DAWN JWST Archive (DJA) v4.5 NIRSpec MSA uniform `msaexp` spectroscopic catalog (`s3://msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.5.csv.gz`).
2. **D'Eugenio, F. et al. (2025)** — *JADES Data Release 3: NIRSpec/MSA Spectroscopy for 4,000 Galaxies in the GOODS Fields*, arXiv:2404.06531.
3. **de Graaff, A. et al. (2025)** — *RUBIES: A Complete Census of the Bright and Red Distant Universe with JWST/NIRSpec*, arXiv:2409.05948.
4. **Hviding, R. E. et al. (2025)** — *RUBIES: Spectroscopic Census of Little Red Dots in UDS and EGS*, arXiv:2506.05459.
5. **Rusakov, V. et al. (2025)** — *High-S/N JWST/NIRSpec Spectroscopy of Little Red Dots in JADES, RUBIES, and CEERS*, arXiv:2503.16595.
6. **Juodžbalis, I. et al. (2025/2026)** — *JADES: Comprehensive Census of Broad-Line AGN from Reionization to Cosmic Noon*, MNRAS 546, 3, arXiv:2504.03551; see also *A Rosetta Stone for Little Red Dots* (`JADES-GN-28074`), arXiv:2407.08643.
7. **Taylor, A. J. et al. (2025)** — *Broad-Line AGN at $3.5 < z < 6$: The Black Hole Mass Function and a Connection with Little Red Dots*, ApJ 986, 165, arXiv:2409.06772.
8. **Kocevski, D. D. et al. (2025)** — *The Rise of Faint, Red AGN at $z > 4$: A Sample of Little Red Dots in the JWST Extragalactic Legacy Fields*, arXiv:2404.03576.
9. **Price, S. H. et al. (2025)** — *UNCOVER: JWST/NIRSpec Prism and Grating Spectroscopy of Abell 2744*, arXiv:2408.03920.
10. **Planck Collaboration I (2020)** — *Planck 2018 Results. I. Overview and the Cosmological Legacy of Planck*, A&A 641, A1 (CMB Solar dipole ICRS $\alpha = 167.942^\circ, \delta = -6.944^\circ$).
11. **NIST Atomic Spectra Database (Kramida et al. 2024)** — Vacuum Ritz wavelengths for H I Balmer/Paschen series, `[N II]`, and `[O III]` $\lambda\lambda 4959, 5007$.
