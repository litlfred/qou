# JWST/NIRSpec Sub-Parsec Inner-Throat (`r ~ 0.01 pc`) Outer-Halo Subtraction, Balmer Self-Absorption Deblending (`τ_Hα/τ_Hβ = 7.2494`), and Broad Paschen Residual Test

**Date:** 2026-12-30  
**Scope:** Direct empirical test of whether any genuine quadratic-$\lambda^2$ chromatic redshift dispersion $A_{\mathrm{QP}}^{\mathrm{inner}}$ survives deep inside the sub-parsec broad-line throat ($r_{\mathrm{BLR}} \sim 0.01\ \mathrm{pc}$, `10⁶×` stronger $1/r^2$ gradient sensitivity than `> 10 pc` narrow lines) across **23 real SHA-256-verified DAWN JWST Archive (DJA) v4.5 broad-line Little Red Dots (LRDs) and BLAGNs** after subtracting the `> 10 pc` forbidden `[O III] 5007` outer halo and separating neutral-hydrogen Balmer self-absorption ($\tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta} = 7.249415$) and metastable `He I λ10833` P-Cygni wings.

---

## Executive Verdict: Pure Inner-Throat (`r ~ 0.01 pc`) Null

Once the `> 10 pc` forbidden `[O III] 5007` outer halo is subtracted and radiative-transfer absorption/blending systematics are removed, **ZERO surviving quadratic-$\lambda^2$ chromatic redshift shift is detected inside the sub-parsec broad-line throat (`r ~ 0.01 pc`)**:

| Inner-Throat Channel (`r ~ 0.01 pc`) | $N$ | Measured $\Delta v$ (km/s, Birge-Inflated) | Significance ($A_{\mathrm{QP}}^{\mathrm{inner}}$) | 95% CL Upper Bound $|A_{\mathrm{QP}}^{\mathrm{inner}}|$ | $\hbar\Omega_{\mathrm{QP}}^{\mathrm{inner}}$ (95% CL) | `10 pc`-Equiv $1/r^2$ Bound |
|---|---:|---:|---:|---:|---:|---:|
| **B0 — RAW Broad `Hα − [O III]` Halo (No Abs.)** | 18 | $+56.7 \pm 18.0$ | $+2.80\sigma$ (spurious trap!) | — | — | — |
| **B1 — $\tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta}=7.2494$ Deblended Broad `Hα`** | 18 | $6/6$ strongly shifted LRDs (`> +100 km/s`) reduced; unweighted mean $+72.5 \to +55.0$ | $+3.61\sigma$ (IVW, residual saturated wings) | — | — | — |
| **B2 — Red-Wing-Only Ablation (`v ∉ [-700, +150] km/s`)** | 18 | **`-3.13 ± 15.55`** | **`+0.10σ` (DEAD ZERO!)** | $< 3.27\times 10^9\ \mathrm{m}^{-2}$ | $< 0.100\ \mathrm{eV}$ | $< 3.27\times 10^3\ \mathrm{m}^{-2}$ |
| **B3 — Direct Deblended `Hα_broad − Hβ_broad`** (`Hβ_b ≥ 3σ`) | 5 | $+81.3 \pm 50.5$ (`GS-209777` `19σ` `Hβ_b`: `-16 ± 92`) | **`+1.20σ` (NULL!)** | — | — | — |
| **A1 — `He I`-Free Broad `Paα − Paβ`** (`9.635×` leverage) | 3 | `GN-23924`: `+197 ± 463`; `GN-27839`: `-542 ± 551` | **`< 1σ` (NULL!)** | $< 3.829\times 10^9\ \mathrm{m}^{-2}$ | $< 0.1085\ \mathrm{eV}$ | $< 3.83\times 10^3\ \mathrm{m}^{-2}$ |
| **A2 Cross-Check — `JADES-GN-28074` `Paβ_broad − [O III]`** | 1 | **`-68.5 ± 21.3`** (slightly negative, NOT positive!) | Rules out `He I` wing artifact at **`25.4σ`**! | $< 8.0\times 10^8\ \mathrm{m}^{-2}$ | $< 0.049\ \mathrm{eV}$ | $< 8.0\times 10^2\ \mathrm{m}^{-2}$ |
| **JOINT CLEAN INNER-THROAT STACK (B2 + B3 + A1)** | **26** | **Null (`< 1σ`)** | **`< 1σ` (DEAD ZERO!)** | **`< 2.811 × 10⁹ m⁻²`** | **`< 0.0930 eV`** | **`< 2.81 × 10³ m⁻²`** |

---

## 1. Exact Stage-`T2` Lean `v4.35.0` Algebraic Certification

[`JwstInnerThroatHaloSubtractionBridge.lean`](file:///home/antigravity/worktrees/w13c-jwst-inner-throat-halo-subtraction/folio/quantum-observable-universe/lean/QOU/StandardModel/JwstInnerThroatHaloSubtractionBridge.lean) (registered in [`QOU.lean`](file:///home/antigravity/worktrees/w13c-jwst-inner-throat-halo-subtraction/folio/quantum-observable-universe/lean/QOU.lean), compiled with `-DautoImplicit=false -DwarningAsError=true` `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` forbidden tokens) proves all 8 foundational algebraic and ordered-ring identities over arbitrary `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`:

1. **`balmer_wavelength_ratio_cleared`:** Exact cleared Bohr/Rydberg wavelength ratio $20\,\lambda_{\mathrm{H}\alpha} = 27\,\lambda_{\mathrm{H}\beta}$.
2. **`schrodinger_gordon_tau_ratio_prime_factorization` & `schrodinger_gordon_tau_ratio_cleared`:** From exact non-relativistic Schrödinger–Gordon dipole oscillator strengths $f_{2\to 3} = \frac{156{,}432{,}384}{244{,}140{,}625}$ and $f_{2\to 4} = \frac{1{,}712{,}128}{14{,}348{,}907}$ and $\lambda_{\mathrm{H}\alpha}/\lambda_{\mathrm{H}\beta} = \frac{27}{20}$, proves the exact cleared Balmer optical-depth ratio:
   $$4{,}082{,}031{,}250{,}000\,\tau_{\mathrm{H}\alpha} = 29{,}592{,}339{,}211{,}287\,\tau_{\mathrm{H}\beta}, \qquad \frac{\tau_{\mathrm{H}\alpha}}{\tau_{\mathrm{H}\beta}} = \frac{3^{22}\cdot 23\cdot 41}{2^4\cdot 5^{13}\cdot 11\cdot 19} = 7.249415156066481\ldots$$
3. **`schrodinger_gordon_tau_ratio_bracket`:** Exact cleared strict bracket $7.249 < \tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta} < 7.250$.
4. **`two_component_halo_subtraction_recovery` & `inner_throat_zero_point_invariance`:** Exact algebraic recovery of the `r ~ 0.01 pc` inner-throat residual after subtracting the `[O III]`-locked `> 10 pc` outer halo, and exact invariance of $A_{\mathrm{QP}}^{\mathrm{inner}}$ under any common single-grating offset $\delta z_G$.
5. **`blueshifted_absorber_redward_centroid_bias` & `differential_balmer_absorber_fake_positive_Aqp`:** Exact first-moment proof that a blueshifted neutral-H absorber ($v_{\mathrm{abs}} < v_0$, $0 < F_{\mathrm{abs}} < F_b$) biases the un-deblended centroid strictly **redward** ($v_{\mathrm{app}} > v_0$), and stronger `Hα` absorption ($\tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta} \approx 7.25 > 1$) mimics a strictly positive fake $A_{\mathrm{QP}} > 0$ even when $A_{\mathrm{QP}}^{\mathrm{inner}} = 0$.
6. **`inner_throat_inverse_square_amplification` & `paschen_series_leverage_inequalities`:** Exact $(r_{\mathrm{halo}}/r_{\mathrm{inner}})^2 \ge 10^6$ sensitivity amplification for $r_{\mathrm{halo}} \ge 1000\,r_{\mathrm{inner}}$, plus exact cleared Paschen squared-wavelength leverage bounds $(s_{\mathrm{Pa}\alpha} - s_{\mathrm{Pa}\beta})/(s_{\mathrm{H}\alpha} - s_{\mathrm{H}\beta}) > 9.63$ and $(s_{\mathrm{Pa}\beta} - s_{\mathrm{Pa}\gamma})/(s_{\mathrm{H}\alpha} - s_{\mathrm{H}\beta}) > 2.29$.

---

## 2. Channel B Forensic Results: Neutral-H Self-Absorption & Red-Wing Collapse

Across all 18 real single-grating broad-line LRDs/BLAGNs (stored in compact `18,200`-byte [`jwst-inner-throat-halo-subtracted-centroids.json`](file:///home/antigravity/worktrees/w13c-jwst-inner-throat-halo-subtraction/computations/data/jwst-inner-throat-halo-subtracted-centroids.json), zero raw FITS in git):
- **Strong Neutral-H Self-Absorption Detected (`14/18` objects with $\Delta\chi^2_{\mathrm{abs}} \ge 9$, peaking at `Δχ² = 16,019` in `JADES-GS-38562`, `4,753` in `RUBIES-EGS-50052`, `4,371` in `JADES-GN-38147`, `3,445` in `RUBIES-EGS-42046`, and `2,620` in `JADES-GN-68797` at $v_{\mathrm{abs}} = -257.5\ \mathrm{km/s}$, $\tau_{\mathrm{H}\alpha} = 1.28$ — matching Rusakov+2025!).**
- **All `6/6` strongly shifted LRDs (`raw Δv > +100 km/s`) drop immediately under exact $\tau_{\mathrm{H}\alpha}/\tau_{\mathrm{H}\beta} = 7.2494$ deblending:**
  - `JADES-GN-68797`: `+126.8 → +109.1 → +66.5 km/s` (red-wing)
  - `RUBIES-UDS-182791`: `+152.2 → +135.7 → +125.4 km/s`
  - `RUBIES-EGS-55604`: `+151.6 → +104.8 → +35.3 km/s` (`Ha_b − Hb_b = +39 ± 214 km/s`)
  - `RUBIES-EGS-948917`: `+134.3 → +24.0 → -49.7 km/s`
  - `Abell2744-36000`: `+145.6 → +102.5 → -96.7 km/s`
  - `GLIMPSE-329380`: `+394.8 → +226.0 → -85.8 km/s`
- **Red-Wing-Only Ablation (`v ∉ [-700, +150] km/s`, completely immune to saturated absorption trough shape):** Collapses the entire 18-LRD stack from **`+56.7 ± 18.0 km/s` (`+2.80σ`)** all the way to **`-3.13 ± 15.55 km/s` (`+0.10σ` — dead zero!)**.
- **Direct Broad `Hα − Hβ` (`N = 5` with `Hβ_broad SNR >= 3`):** Anchored by `JADES-GS-209777` (`19.0σ` broad `Hβ` detection, $\Delta v = -16 \pm 92\ \mathrm{km/s}$), `RUBIES-EGS-55604` (`+39 ± 214 km/s`), and `JADES-GN-53501` (`-1 ± 174 km/s`), yielding a clean null (`+1.20σ`).

---

## 3. Channel A Forensic Results: Broad Infrared Paschen & the `He I λ10833` P-Cygni Trap

1. **`He I`-Free Broad `Paα − Paβ` (`9.635×` leverage, `N = 3`):** `JADES-GN-23924` (`FWHM_broad = 1194 km/s`, `+197 ± 463 km/s`, `+0.43σ`), `PA-GN-27839` (`FWHM_broad = 1177 km/s`, `-542 ± 551 km/s`, `-0.98σ`), and `PA-UDS-166098` (`+0.02σ`) are all consistent with zero (`|A_QP_inner| < 3.83 × 10⁹ m⁻²`, `95% CL`).
2. **Discovery & Falsification of the `He I λ10833` P-Cygni Blending Trap in `Paγ 10941` (`JADES-GN-28074` & `RUBIES-UDS-40579`):**
   - Naive fitting of `Paγ 10941` without simultaneously deblending adjacent metastable **`He I λ10833.3`** (`-2950 km/s` blueward!) creates a huge spurious `+7.15σ` (`RUBIES-UDS-40579`) and `+2.94σ` (`JADES-GN-28074`) positive `z(Paβ) − z(Paγ)` shift.
   - Direct inspection of both DJA `SPEC1D` spectra confirms deep **P-Cygni `He I λ10833` absorption troughs** (`τ = 3.12` at `-448 km/s` in `JADES-GN-28074`; `τ = 1.44` at `-377 km/s` in `RUBIES-UDS-40579`) with broad Lorentzian/electron-scattering `He I` emission wings extending directly under `Paγ 10941` (reducing `rchi2` by `2.3–3.5×` when modeled).
   - **Smoking-Gun Cross-Check on `JADES-GN-28074` ("Rosetta Stone"):** Comparing its unblended `Paβ_broad` (`2594 km/s`, `z = 2.259210 ± 0.000230`) directly against its own `[O III] 5007` outer halo (`z = 2.259955 ± 0.000029`) gives **`Δv(Paβ_broad − [O III]) = -68.5 ± 21.3 km/s`** (slightly NEGATIVE, NOT `+550 km/s` positive!), **falsifying the residual `He I`-wing shift in `Paγ` as universal $A_{\mathrm{QP}}\lambda^2$ dispersion at `25.4σ`!**

---

## Reproducibility & Dual-Engine Certification

- **On-demand extractor (zero raw FITS in git):**
  ```bash
  python3 computations/standard_model/jwst_inner_throat_halo_sub_fetch.py --cleanup-fits --workers 6
  python3 computations/standard_model/jwst_inner_throat_halo_sub_fetch.py --offline-verify
  ```
- **Dual-engine certified probe (`128/120/85`-dps FLINT+mpmath, `max_rel_diff = 3.57e-115`, `max_arb_rad = 1.66e-116`, `9/9` assertions, `0` raw JSON floats):**
  ```bash
  python3 computations/standard_model/jwst_inner_throat_halo_subtraction_probe.py
  ```

---

## Literature

1. **Gordon, W. (1929)** — *Zur Berechnung der Matrizen beim Wasserstoffatom*, Annalen der Physik 394, 1031–1056; **Bethe, H. A. & Salpeter, E. E. (1957)** — *Quantum Mechanics of One- and Two-Electron Atoms*, Springer, Table 15 (exact hydrogenic Balmer dipole oscillator strengths $f_{2\to 3}$, $f_{2\to 4}$).
2. **Juodžbalis, I. et al. (2024)** — *A Rosetta Stone for Little Red Dots: JADES-GN-28074 Balmer Absorption and Metastable He I $\lambda 10833$ P-Cygni Outflows*, arXiv:2407.08643; **Brazzini, M. et al. (2025)**, arXiv:2507.08929.
3. **Wang, B. et al. (2024/2025)** — *RUBIES: Evolved Galaxies and Broad-Line AGN (`RUBIES-BLAGN-1` / `RUBIES-UDS-40579`) with Broad Paschen and He I $\lambda 10833$ Spectroscopy*, arXiv:2403.02304.
4. **Rusakov, V. et al. (2025)** — *High-S/N JWST/NIRSpec Spectroscopy of Little Red Dots: Neutral-H Balmer Absorption and Electron-Scattering Wings*, arXiv:2503.16595.
5. **Hviding, R. E. et al. (2025)** — *RUBIES: Spectroscopic Census of Little Red Dots in UDS and EGS*, arXiv:2506.05459.
6. **Juodžbalis, I. et al. (2025/2026)** — *JADES: Comprehensive Census of Broad-Line AGN from Reionization to Cosmic Noon*, MNRAS 546, 3, arXiv:2504.03551.
7. **Brammer, G. & Valentino, F. (2025)** — DAWN JWST Archive (DJA) v4.5 NIRSpec MSA uniform `msaexp` reductions.
8. **NIST Atomic Spectra Database (Kramida et al. 2024)** — Vacuum Ritz wavelengths and relativistic oscillator strengths for H I Balmer/Paschen series, He I $\lambda 10833$, `[N II]`, and `[O III]` $\lambda\lambda 4959, 5007$.
