---
name: jwst-lrd-spectroscopy-data
description: On-demand retrieval, SHA-256 verification, sky-geometry cohort scaling (50-200+ objects across all-sky & high-density patches), systematics guardrails, and exact 3x3 Wronskian Cramer inversion for public JWST Little Red Dot (LRD) & matched normal-galaxy control spectroscopy.
roles:
  - reader
  - collaborator
  - owner
input: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
output: https://litlfred.github.io/bootstrap/v0/schemas/skills/shared/message.schema.json
---

# JWST Little Red Dot (LRD) Multi-Line Spectroscopy Data & `3×3` Wronskian Harness

## Purpose

Provide a reproducible, zero-bloat pipeline for fetching public JWST/NIRSpec grating
spectroscopy of **Little Red Dots (LRDs)** and **matched non-LRD normal star-forming
galaxy controls**, extracting untied emission-line centroids ($\mathrm{H}\alpha$,
$\mathrm{H}\beta$, $[\mathrm{O\ III}]\ \lambda\lambda 4959,5007$, $\mathrm{H}\gamma$,
and Paschen $\mathrm{Pa}\alpha/\mathrm{Pa}\beta/\mathrm{Pa}\gamma$), and running the
exact **`3×3` Vandermonde–Wronskian Cramer inversion** to constrain or detect localized
quantum-pressure chromaticity $A_{\mathrm{QP}}$ and differential-$q$ elasticity
$u_q = \Delta q / q_0$.

---

## 1. Strict Git Hygiene & Cache Policy (NEVER Commit Raw FITS!)

- **NEVER** commit raw JWST FITS spectra (`*.spec.fits`), 2D cutouts, or bulk archive
  tables (`dja_msaexp_emission_lines_v4.*.csv.gz`, ~150 MB) to git.
- All raw downloads live **exclusively** inside gitignored
  `computations/.cache/jwst_lrd/` (covered by `.gitignore` rule `computations/.cache/`).
- Only the strictly compact, Vol 5 Annex-ready curated centroid manifest
  [`computations/data/jwst-lrd-multiline-centroids.json`](../../computations/data/jwst-lrd-multiline-centroids.json)
  (enforced `< 50 KB` by `--offline-verify`) and the certified witness
  [`computations/standard_model/jwst-lrd-empirical-wronskian.witness.json`](../../computations/standard_model/jwst-lrd-empirical-wronskian.witness.json)
  are tracked in git.

---

## 2. Public JWST LRD Spectroscopy Archives & Peer-Reviewed Catalogs

| Archive / Survey | Access Endpoint / Reference | Contents & Role |
|---|---|---|
| **DAWN JWST Archive (DJA) v4.5** | `https://s3.amazonaws.com/msaexp-nirspec/extractions/dja_msaexp_emission_lines_v4.5.csv.gz` & `.../<root>/<file>` | Uniformly reduced `msaexp` NIRSpec MSA 1D FITS (`SPEC1D`) grating spectra (`G140M/H`, `G235M/H`, `G395M/H`) across GOODS-N, GOODS-S, EGS, UDS, COSMOS, Abell 2744 (Brammer & Valentino 2025). |
| **RUBIES (GO-4233)** | Hviding et al. (2025, `arXiv:2506.05459`); Wang et al. (2024/2025, `arXiv:2403.02304`, RUBIES-BLAGN-1); de Graaff et al. (2025, `arXiv:2503.16600`, The Cliff) | Complete UDS + EGS NIRSpec `G395M/F290LP` census of LRDs + matched normal galaxies sharing the exact same MSA masks. |
| **JADES (GTO-1180/1181/1210/1286/1287)** | Juodžbalis et al. (2024, `arXiv:2407.08643`, Rosetta Stone GN-28074); Maiolino et al. (2024, `arXiv:2308.01230`); Juodžbalis et al. (2025, `arXiv:2504.03551`); Brazzini et al. (2025, `arXiv:2507.08929`) | Deep GOODS-N & GOODS-S `G140M`, `G235M`, `G395M`, and high-resolution `G395H` ($R \approx 2700$) spectra, including low-$z$ Paschen-line LRDs (`GN-23924` `Paα+Paβ`, `GN-28074` `Paβ+Paγ`). |
| **High-S/N DJA LRD Compilations** | Rusakov et al. (2025, `arXiv:2503.16595`); de Graaff et al. (2026, `arXiv:2511.21820`, 146 LRDs in DJA v4.5) | Curated cross-survey high-S/N LRD lists in JADES, RUBIES, CEERS, UNCOVER, CAPERS, CANUCS. |
| **VizieR TAP / CDS** | `https://tapvizier.cds.unistra.fr/TAPVizieR/tap/sync` | Machine-readable journal tables (e.g., UNCOVER Greene+2024 `J/ApJ/964/39`, EIGER Matthee+2024). |
| **MAST STScI API** | `https://mast.stsci.edu/api/v0/invoke` | Official JWST CAOM observation metadata & Level-3 calibration provenance queries. |

---

## 3. Single-Grating Golden Redshift Windows (Zero Cross-Grating Offset!)

Because cross-grating combinations (`G235M` vs `G395M`) can introduce $\sim 0.5\text{–}1$ pixel
($\sim 50\text{–}150\,\mathrm{km/s}$) inter-grating zero-point offsets, always prioritize
**single-grating** spectra where all triad lines land on the same disperser/filter (Theorem 1
of `JwstLrdEmpiricalWronskianBoundsBridge.lean` proves any common grating zero-point offset
$\delta z_g$ drops identically out of $A_{\mathrm{QP}}$ and $u_q$ and is absorbed 100% into
$z_{\mathrm{GR}}$):

| Grating / Filter | Nominal Band ($\mu\mathrm{m}$) | Simultaneous `Hβ + [O III] 4959/5007 + Hα` Window | Simultaneous Paschen Window |
|---|---|---|---|
| **`G395M/H + F290LP`** | `2.87 – 5.27` (blue edge `~2.77`) | **`z ∈ [4.70, 7.00]`** (primary high-$z$ golden window; `G395H` gives $R\approx 2700$) | `Paα + Paβ` at **`z ∈ [1.25, 1.80]`** (`9.635×` $\Delta\lambda^2$ leverage!); `Paβ + Paγ` at `z ∈ [1.55, 3.11]` |
| **`G235M/H + F170LP`** | `1.66 – 3.17` | **`z ∈ [2.42, 3.83]`** (cosmic-noon golden window) | `Hα + Paβ` at `z ∈ [1.55, 1.75]` (`6.236×` leverage) |
| **`G140M/H + F070LP`** | `0.70 – 1.89` (extended to `~2.2`) | **`z ∈ [0.45, 2.30]`** (low-$z$ LRD anchors: `GN-23924`, `GN-28074`) | — |

*(Note: $z \in [3.4, 4.9]$ places $\mathrm{H}\alpha$ in `G395M` while $\mathrm{H}\beta/[\mathrm{O\ III}]$
cross the `G235M`/`G395M` boundary at $2.87\,\mu\mathrm{m}$; inside `G235M` the single-grating
window reaches $z \approx 3.83$, and inside `G395M/H` the single-grating window opens cleanly
at $z \approx 4.70$.)*

---

## 4. On-Demand Retriever & Certified Probe Commands

### A. Offline Verification (Zero Network Calls, CI-Safe)

```bash
python3 computations/standard_model/fetch_jwst_lrd_catalog.py --offline-verify
python3 computations/standard_model/jwst_lrd_empirical_wronskian_probe.py --dry-run
```

### B. Benchmark Reproduction (42 Real DJA v4.5 Spectra: 26 LRD + 16 Matched Controls)

```bash
python3 computations/standard_model/fetch_jwst_lrd_catalog.py \
    --source dja_v4.5 --cohort all --sky-mode allsky \
    --extract-centroids \
    --write-curated computations/data/jwst-lrd-multiline-centroids.json

python3 computations/standard_model/jwst_lrd_empirical_wronskian_probe.py
```

### C. Scaled `50–200+` Object Population Sweep (All-Sky & Compact Patch Modes)

```bash
# Mode A — All-Sky / Multi-Field Spherical Distribution (monopole l=0 vs dipole l=1 test):
python3 computations/standard_model/fetch_jwst_lrd_catalog.py \
    --source dja_v4.5 --batch-scan --cohort all --sky-mode allsky \
    --single-grating-only --min-snr 12 --limit 200 --extract-centroids

# Mode B — High-Density Small Sky Patch (angular Delta-theta & 2-point correlation test):
python3 computations/standard_model/fetch_jwst_lrd_catalog.py \
    --source dja_v4.5 --batch-scan --cohort all --sky-mode patch --patch-field EGS \
    --single-grating-only --min-snr 10 --limit 100 --extract-centroids

# Run certified dual-engine 128/120-dps probe on any cached batch manifest:
python3 computations/standard_model/jwst_lrd_empirical_wronskian_probe.py \
    --data computations/.cache/jwst_lrd/manifest.json --dry-run
```

---

## 5. Mandatory Systematics Guardrails

1. **Narrow vs. Broad Balmer Separation (Blueshifted Absorption Trap):**
   - **NEVER** mix broad $\mathrm{H}\alpha$ with narrow $\mathrm{H}\beta/[\mathrm{O\ III}]$
     to claim a chromatic shift! Dense neutral-H clouds in LRD cocoons produce blueshifted
     Balmer absorption ($\Delta v_{\mathrm{abs}} \sim -100$ to $-400\,\mathrm{km/s}$) with
     $7.25\times$ higher optical depth in $\mathrm{H}\alpha$ than $\mathrm{H}\beta$, which
     biases broad-$\mathrm{H}\alpha$ centroids redward by $+50\text{–}100\,\mathrm{km/s}$
     (empirically measured as a spurious $+4.20\sigma$ broad-channel shift in our benchmark
     that vanishes completely to $+0.043\sigma$ in narrow-line control subtraction and
     $-0.355\sigma$ in single-grating `Paα - Paβ`!).
   - Explicitly deblend $[\mathrm{N\ II}]\ \lambda\lambda 6549.86, 6585.27$ (1:2.96 doublet)
     around $\mathrm{H}\alpha$.
2. **Matched Normal-Galaxy Control-Group Subtraction:**
   - Always pair the LRD sample with non-LRD narrow-line star-forming galaxies observed in
     the **same grating, same redshift window, and same MSA masks/fields** (strictly excluding
     all published BLAGN/LRDs from the control list).
   - Report BOTH raw LRD stacks AND control-subtracted differentials
     $\Delta A_{\mathrm{QP}} = A_{\mathrm{QP}}(\mathrm{LRD}) - A_{\mathrm{QP}}(\mathrm{ctrl})$
     and $\Delta u_q = u_q(\mathrm{LRD}) - u_q(\mathrm{ctrl})$ (Theorem 8 proves exact
     cancellation of common instrumental wavelength-calibration drift).
3. **`[O III] λ4960.295 / λ5008.240` Internal Doublet Self-Calibration:**
   - Fit `4959` and `5007` independently with non-overlapping windows ($\Delta\lambda_{\mathrm{hw}}
     = 0.0022\,(1+z)\,\mu\mathrm{m}$). Theorem 4 proves `4959/5007` is $> 40\times$ less
     sensitive to $A_{\mathrm{QP}}$ than $\mathrm{H}\alpha - \mathrm{H}\beta$, directly
     calibrating the NIRSpec local dispersion floor ($\sim 3\text{–}5\,\mathrm{km/s}$).
4. **Birge / Scatter-Inflated Error Bars:**
   - NIRSpec MSA intra-shutter positioning creates $\chi^2/\mathrm{dof} \approx 4\text{–}8$
     per-object wavelength scatter ($\sim 15\text{–}25\,\mathrm{km/s}$ in `G395M`). Always
     report conservative Birge-inflated uncertainties
     $\sigma_{\mathrm{infl}} = \sigma_{\mathrm{stat}}\sqrt{\max(1, \chi^2/\mathrm{dof})}$
     alongside raw statistical errors.

---

## 6. Vol 5 Annex (`folio/meqou-annexes/`) & Vol 3 (`folio/meqou-standard-model/`) Promotion Gate

Per owner publication roadmap, **do not** add empirical LRD prose to Vol 3 or Vol 5 until a
scaled `50–200` LRD + matched-control sweep passes ALL of the following objective gates:

1. **Cohort Scale & Dual-Hemisphere Coverage:** $\ge 50$ QC-passing single-grating LRDs +
   $\ge 50$ grating/field/redshift-matched non-LRD controls across $\ge 4$ widely separated
   JWST deep fields (both Northern and Southern celestial hemispheres) plus $\ge 1$ high-density
   compact sky patch ($\ge 15$ LRDs inside $< 60\,\mathrm{arcmin}^2$).
2. **Internal Systematics Closure:** Control-subtracted $[\mathrm{O\ III}]\ 5007 - 4959$
   doublet differential consistent with zero within $|z_{\mathrm{Birge}}| < 2$, and
   high-resolution `G395H` ($R \approx 2700$) subset consistent with `G395M`.
3. **Clear Empirical Outcome (Either Tight Null Bound OR Validated $>5\sigma$ Signal):**
   - *Null-Bound Promotion:* Control-subtracted $\Delta A_{\mathrm{QP}}$ and $\Delta u_q$
     consistent with zero ($|z_{\mathrm{Birge}}| < 2$), establishing published Vol 5 Annex
     per-object tables (`< 50 KB` summary JSON + LaTeX annex table, zero FITS in git) and
     headline Vol 3 empirical upper bounds on $(A_{\mathrm{QP}}, \hbar\Omega_{\mathrm{QP}},
     u_q, \Delta\alpha/\alpha)$.
   - *Anomaly Promotion (Strict Falsification Bar):* Any claimed detection must survive
     $|z_{\mathrm{Birge}}| > 5$ **after** matched normal-galaxy control subtraction, persist
     in the narrow-line core AND in `G395H`, be confirmed (not contradicted!) by Paschen-series
     `Paα`/`Paβ` leverage (`> 8×` $\lambda^2$), and pass monopole/dipole isotropy and
     Balmer-absorption forward-modeling checks.
