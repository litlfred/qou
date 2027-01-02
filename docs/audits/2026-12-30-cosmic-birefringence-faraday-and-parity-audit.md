# Cosmic Birefringence ($C_\ell^{EB}$ Parity-Violating Rotation $\beta$), Exact $2\times 2$ Faraday ($\lambda^2$) vs. Achromatic ($\lambda^0$) Separation, & Decisive Falsification Audit of QOU's Axion-Free $\beta = 0$ Prediction

**Date:** 2026-12-30  
**Scope:** Connects QOU's real-$q$ axion-free Strong-CP closure (`#21866`, $\bar\theta_{\mathrm{tree}} = 0$ without a Peccei–Quinn axion) and chromatic $\lambda^2$ separation (`#21857`) to the live $3.6\sigma$ cosmic-birefringence anomaly (`Planck PR4 + WMAP`) and next-generation hardware-calibrated CMB polarization surveys (`Simons Observatory`, `CMB-S4`, `LiteBIRD`).  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` numerical quadrature calls, `0` black-box rootfinder calls, `0` raw JSON floats.

---

## 1. Executive Summary

| Quantity / Test | Certified Value / Prediction | Benchmark / Survey | Honest Verdict |
|---|---|---|---|
| QOU axion-free prediction (`#21866`) | **`β_QOU = 0.00°`** ($g_{a\gamma\gamma} = 0 \implies \beta = 0$, Lean Thm. 6) | Eskilt & Komatsu (2022) `0.342° (+0.094, -0.091)°` | **LIVE `3.6σ` TENSION** (dust-angle degenerate) |
| Minami & Komatsu (2020) `Planck HFI PR3` | `0.35° ± 0.14°` | Pull vs `β_QOU = 0`: `+2.50σ` (`2.4σ` published) | Tension; relies on `γ_dust = 0` |
| Diego-Palazuelos et al. (2022) `PR4 NPIPE` | `0.30° ± 0.11°` (`0.36° ± 0.11°` w/ dust model) | Pull vs `β_QOU = 0`: `+2.73σ` (`+3.27σ`) | Tension; sensitive to filament dust |
| `ACT` hardware-calibrated check | `0.20° ± 0.08° (stat) ± 0.10° (sys)` | Combined pull vs `β_QOU = 0`: `+1.56σ` | Consistent with `0` within `1.6σ` |
| Implied Chern–Simons excursion (`0.342°`) | `g_{aγγ} Δφ = 2β = 0.011938 rad` (`c_γ Δφ/f_a = 10.28`) | Requires nonzero pseudoscalar & excursion (Thm. 6) | Sharp falsifier if confirmed |
| $2\times 2$ Faraday lever (`90` vs `353 GHz`) | `λ_{90}^2 / λ_{353}^2 = 15.3838×` (`amp = 1.072`) | Mimicking `0.342°` at `143 GHz` needs `RM = 1358 rad/m²` | Galactic Faraday cleanly ruled out |
| Decisive next-gen falsification (`β = 0.30°`) | **`SO: 10.0σ`**, **`CMB-S4: 15.0σ`**, **`LiteBIRD: 30.0σ`** | At `0.342°`: `11.4σ / 17.1σ / 34.2σ` (Lean Thm. 8) | **DECISIVE FALSIFIER** (`> 5σ`) |
| Dual-engine parity (`128`-dps FLINT vs `120`-dps mpmath) | `max_rel_diff = 4.418 × 10⁻¹²⁰` across `86` quantities | Tolerance `< 1e-115` | **PASS (8/8 assertions)** |

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Lean file: `folio/quantum-observable-universe/lean/QOU/StandardModel/CosmicBirefringenceFaradaySeparationAndParityBridge.lean`  
Registered at EOF of `folio/quantum-observable-universe/lean/QOU.lean`.  
Algebraic carrier: pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero division, zero real-analysis postulates, `lean-best-practices-lint --fail-on minor` `0/0/0`).

| # | Lean Theorem | Exact Statement Proved |
|---|---|---|
| 1 | `stokes_rotation_preserves_polarization_intensity` | For $c^2 + s^2 = 1$, $Q' = c Q - s U$, $U' = s Q + c U$: exact intensity conservation $Q'^2 + U'^2 = Q^2 + U^2$. |
| 2 | `eb_rotation_power_spectra_identities` | Exact power trace conservation $C_{EE}' + C_{BB}' = C_{EE} + C_{BB}$, rotational invariant $(C_{EE}' - C_{BB}')^2 + 4 C_{EB}'^2 = (C_{EE} - C_{BB})^2 + 4 C_{EB}^2$, and primordial-null generation $C_{EB}' = c s (C_{EE} - C_{BB})$. |
| 3 | `eb_cross_spectrum_vanishing_and_sign_theorem` | From $2 C_{EB}' = \sin(4\beta)(C_{EE} - C_{BB})$: $\sin(4\beta) = 0 \implies C_{EB}' = 0$; positive $\sin(4\beta)$ & $C_{BB} < C_{EE} \implies 0 < C_{EB}'$; nonzero $\sin(4\beta)$ & $C_{EE} \neq C_{BB} \implies C_{EB}' \neq 0$. |
| 4 | `faraday_vs_birefringence_cramer_inversion` | Exact cleared $2\times 2$ Cramer identities $(\lambda_2^2 - \lambda_1^2)\beta = \lambda_2^2 \Delta\psi_1 - \lambda_1^2 \Delta\psi_2$ and $(\lambda_2^2 - \lambda_1^2)\,\mathrm{RM} = \Delta\psi_2 - \Delta\psi_1$, plus pure-Faraday and pure-achromatic discriminators. |
| 5 | `faraday_separation_uniqueness_and_monotonicity` | For $\lambda_1^2 < \lambda_2^2$: strict uniqueness $(\beta', \mathrm{RM}') = (\beta, \mathrm{RM})$ and strict wavelength monotonicity $\mathrm{RM} > 0 \implies \Delta\psi_1 < \Delta\psi_2$. |
| 6 | `chern_simons_axion_free_null_lock` | From $2\beta = g_{a\gamma\gamma}\Delta\phi$: $g_{a\gamma\gamma} = 0 \implies \beta = 0$ (QOU axion-free lock) and $\beta \neq 0 \implies g_{a\gamma\gamma} \neq 0 \land \Delta\phi \neq 0$. |
| 7 | `instrumental_miscalibration_self_calibration_and_dust_bias` | Exact cancellation of instrumental angle $\alpha_{\mathrm{inst}}$ in $\psi_{\mathrm{obs}} - \psi_{\mathrm{dust}} = \beta - \gamma_{\mathrm{dust}}$, ideal Minami–Komatsu recovery at $\gamma_{\mathrm{dust}} = 0$, and exact dust-bias attribution $-\gamma_{\mathrm{dust}}$ when $\beta = 0$. |
| 8 | `five_sigma_falsification_threshold` | Exact $5\sigma$ falsification threshold $5\sigma_\beta < \beta_{\mathrm{obs}} \implies 0 < \beta_{\mathrm{obs}} \land 5\sigma_\beta < \beta_{\mathrm{obs}} - \beta_{\mathrm{QOU}}$ for $\beta_{\mathrm{QOU}} = 0$. |
| 9 | `cosmic_birefringence_tier2_quarantine_closure` | Joint closure over the 4 explicit zero-global-instance Tier-2 quarantine premises (`MinamiKomatsu2020Premise`, `EskiltKomatsu2022Premise`, `GalacticDustCalibrationSystematicPremise`, `LiteBIRDSOCMBS4ForecastPremise`). |
| 10 | `cosmic_birefringence_and_faraday_model_witness` | Non-vacuous concrete integer witness `(1, 16, 3, 2, 5, 35, 2, 10, 2, 8, 1, 30)` verified by `decide`. |

---

## 3. Dual-Engine `128/120`-dps Certified Results

Probe: `computations/standard_model/cosmic_birefringence_faraday_and_parity_probe.py`  
Witness: `computations/standard_model/cosmic-birefringence-faraday-and-parity.witness.json`

### 3.1 Exact $2\times 2$ Faraday ($\lambda^2$) vs. Achromatic Birefringence ($\lambda^0$) Separation

Using exact SI 2019 $c = 299{,}792{,}458\;\mathrm{m/s}$, typical high-latitude Galactic rotation measure $\mathrm{RM} = 20\;\mathrm{rad/m^2}$ produces only millidegree-scale rotations across `Planck HFI` and `ACT/SPT` bands, whereas mimicking $\beta = 0.342^\circ$ via pure Faraday rotation requires unphysically huge $\mathrm{RM} \sim 538\text{–}8276\;\mathrm{rad/m^2}$:

| Band | $\nu$ [GHz] | $\lambda$ [mm] | Faraday $\mathrm{RM}\cdot\lambda^2$ at `20 rad/m²` [deg] | Pure-Faraday `RM` to mimic `0.342°` [rad/m²] |
|---|---:|---:|---:|---:|
| `ACT / SPT 90 GHz` | `90` | `3.3310` | `0.012715°` | `537.96` |
| `Planck 100 GHz` | `100` | `2.9979` | `0.010299°` | `664.14` |
| `Planck 143 GHz` | `143` | `2.0965` | `0.005036°` | `1358.11` |
| `ACT / SPT 150 GHz` | `150` | `1.9986` | `0.004577°` | `1494.32` |
| `Planck 217 GHz` | `217` | `1.3815` | `0.002187°` | `3127.39` |
| `Planck 353 GHz` | `353` | `0.8493` | `0.000827°` | `8275.83` |

Exact $2\times 2$ Cramer inversion pairs ($\beta = w_{\mathrm{hi}}\Delta\psi_{\mathrm{hi}} + w_{\mathrm{lo}}\Delta\psi_{\mathrm{lo}}$, round-trip relative error $\le 2.94\times 10^{-120}$):

| Frequency Pair | Lever $\lambda_{\mathrm{lo}}^2 / \lambda_{\mathrm{hi}}^2$ | $w_{\mathrm{hi}}$ | $w_{\mathrm{lo}}$ | Quadrature Noise Amp $\sqrt{w_{\mathrm{hi}}^2 + w_{\mathrm{lo}}^2}$ |
|---|---:|---:|---:|---:|
| **`90` vs `353 GHz`** | **`15.3838×`** | `+1.06952` | `-0.06952` | `1.0718` |
| `100` vs `353 GHz` | `12.4609×` | `+1.08725` | `-0.08725` | `1.0907` |
| `143` vs `353 GHz` | `6.0936×` | `+1.19632` | `-0.19632` | `1.2123` |
| `100` vs `217 GHz` | `4.7089×` | `+1.26962` | `-0.26962` | `1.2979` |
| `90` vs `150 GHz` | `2.7778×` | `+1.56250` | `-0.56250` | `1.6607` |

### 3.2 Exact $(E, B)$ Mixing & Implied Chern–Simons Coupling

| Benchmark Angle | $\beta$ [deg] | $\frac{1}{2}\sin(4\beta)$ ($C_\ell^{EB}$ coeff.) | $\sin^2(2\beta)$ ($E\to B$ leakage) | Implied $g_{a\gamma\gamma}\Delta\phi = 2\beta$ [rad] | $c_\gamma (\Delta\phi / f_a)$ |
|---|---:|---:|---:|---:|---:|
| **QOU Axion-Free Null (`#21866`)** | **`0.000°`** | **`0`** | **`0`** | **`0`** | **`0`** |
| Diego-Palazuelos et al. (2022) `PR4` | `0.300°` | `0.0104712` | `1.0966 × 10⁻⁴` | `0.0104720` | `9.017` |
| **Eskilt & Komatsu (2022) `PR4+WMAP`** | **`0.342°`** | **`0.0119369`** | **`1.4251 × 10⁻⁴`** | **`0.0119381`** | **`10.279`** |
| Minami & Komatsu (2020) `PR3` | `0.350°` | `0.0122161` | `1.4926 × 10⁻⁴` | `0.0122173` | `10.519` |

### 3.3 Honest `3.6σ` Tension & Decisive Next-Generation Falsification

- **Current Observational Tension (Honestly Flagged):** QOU's `#21866` real-$q$ Strong-CP closure eliminates the Peccei–Quinn axion and locks $\beta_{\mathrm{QOU}} = 0$ identically (Theorem 6). Self-calibrated `Planck PR4 + WMAP` measurements (Eskilt & Komatsu 2022) sit at $+3.64\sigma$ to $+3.76\sigma$ (`3.6σ` published likelihood) away from $\beta_{\mathrm{QOU}} = 0$. However, Theorem 7 proves this self-calibrated estimator is algebraically degenerate with any unmodeled intrinsic Galactic dust $EB$ angle $\gamma_{\mathrm{dust}}$ ($\psi_{\mathrm{obs}} - \psi_{\mathrm{dust}} = -\gamma_{\mathrm{dust}}$ when $\beta = 0$), and hardware-calibrated `ACT` checks remain within `1.56σ` of zero.
- **Decisive Falsifier (`LiteBIRD` / `Simons Observatory` / `CMB-S4`):** Independent hardware polarization-angle calibration ($\alpha_{\mathrm{inst}}$ controlled to $< 0.05^\circ$) breaks the $\gamma_{\mathrm{dust}}$ degeneracy cleanly:
  - `Simons Observatory` ($\sigma(\beta) = 0.03^\circ$): **`10.0σ`** at `0.30°` (`11.4σ` at `0.342°`),
  - `CMB-S4` ($\sigma(\beta) = 0.02^\circ$): **`15.0σ`** at `0.30°` (`17.1σ` at `0.342°`),
  - `LiteBIRD` ($\sigma(\beta) = 0.01^\circ$): **`30.0σ`** at `0.30°` (`34.2σ` at `0.342°`).
  A confirmed $> 5\sigma$ hardware-calibrated detection of $\beta \approx 0.30^\circ$ would **decisively falsify** QOU's strict axion-free $\beta_{\mathrm{QOU}} = 0$ closure and force a parity-violating ultralight pseudoscalar sector with $g_{a\gamma\gamma}\Delta\phi \approx 0.010\text{–}0.012\;\mathrm{rad}$.

---

## 4. Honest Quarantine Ledger (`fake_retirements = 0`)

- **Proved at Stage-`T2` (Tier 1):** All 10 algebraic identities and order theorems (Stokes intensity conservation, $(E, B)$ trace conservation and rotational invariant, $C_{EB}'$ null/sign law, $2\times 2$ Cramer Faraday separation and uniqueness, Chern–Simons axion-free null lock, self-calibration $\alpha_{\mathrm{inst}}$ cancellation and dust bias, $5\sigma$ falsification threshold, and concrete integer witness) hold over any commutative / strictly ordered ring without division or extra postulates.
- **Explicitly Quarantined at Tier 2:** Full-sky harmonic-space mode-coupling matrices, Galactic dust filament $EB$ magnetohydrodynamic modeling ($\gamma_{\mathrm{dust}}$), instrumental beam/bandpass polarization-angle calibration ($\alpha_{\mathrm{inst}}$), and survey covariance matrices remain explicit zero-global-instance premises in §4 of the Lean bridge and isolated external references in `comparison_boundary_observational`.

---

## Literature

1. S. M. Carroll, G. B. Field, & R. Jackiw, *"Limits on a Lorentz- and Parity-Violating Modification of Electrodynamics,"* Phys. Rev. D **41**, 1231–1240 (1990).
2. A. Lue, L. Wang, & M. Kamionkowski, *"Cosmological Signature of New Parity-Violating Interactions,"* Phys. Rev. Lett. **83**, 1506–1509 (1999), arXiv:astro-ph/9812088.
3. Y. Minami & E. Komatsu, *"New Extraction of the Cosmic Birefringence from the Planck 2018 Polarization Data,"* Phys. Rev. Lett. **125**, 221301 (2020), arXiv:2011.11254.
4. P. Diego-Palazuelos et al., *"Cosmic Birefringence from the Planck Data Release 4,"* Phys. Rev. Lett. **128**, 091302 (2022), arXiv:2201.07682.
5. J. R. Eskilt & E. Komatsu, *"Improved Constraints on Cosmic Birefringence from the WMAP and Planck Cosmic Microwave Background Polarization Data,"* Phys. Rev. D **106**, 063503 (2022), arXiv:2205.13962.
6. E. Komatsu, *"New Physics from the Polarized Light of the Cosmic Microwave Background,"* Nature Rev. Phys. **4**, 452–469 (2022), arXiv:2202.13919.
7. LiteBIRD Collaboration (E. Allys et al.), *"Probing Cosmic Inflation with the LiteBIRD Cosmic Microwave Background Polarization Survey,"* Prog. Theor. Exp. Phys. **2023**, 042F01 (2023), arXiv:2202.02773.
8. Simons Observatory Collaboration (P. Ade et al.), *"The Simons Observatory: Science Goals and Forecasts,"* JCAP **02**, 056 (2019), arXiv:1808.07445.
