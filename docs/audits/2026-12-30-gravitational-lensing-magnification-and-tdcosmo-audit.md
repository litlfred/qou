# Gravitational Lensing Magnification Sum Rules, `TDCOSMO` / `H0LiCOW` Mass-Sheet Degeneracy, and Chromatic $\nabla P_Q$ Lensed-Delay Null Bound Audit

**Date:** 2026-12-30
**Status:** Stage-`T2` Lean `v4.35.0` formalization + 115/85-dps dual-engine (`python-flint` Carlson $R_F$ + `mpmath` `ellipf` + `SymPy`) certified witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
**Honest `F26` Verdict:** **`F26` (`G_N / M_Pl`) remains OPEN** — gravitational lensing Einstein rings, `TDCOSMO` time-delay cosmography, and radio-vs-optical achromaticity confirm PPN $\gamma = 1$ (`#21897`) and place ultra-tight null bounds on differential Madelung quantum-pressure gradients (`#21857`), but do not derive the dimensionless UV hierarchy $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (per `#21859` and `#21872`).

---

## 1. Executive Summary & Architectural Separation

Building directly on `#21897` (PPN $\gamma = \beta = 1$) and `#21857` (chromatic $\lambda^2$-weighted quantum-pressure dispersion $A_{\mathrm{QP}}$), this audit formalizes and dual-engine certifies four exact gravitational-lensing pillars under a strict zero-fit contract (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

| Pillar | Stage-`T2` Algebraic Core (`[CommRing R]` / `[LinearOrder R]`) | Dual-Engine Zero-Fit Result (`115/85`-dps) | Descriptive Empirical Comparison (`comparison_boundary_experimental`) |
| --- | --- | --- | --- |
| **1. Point-Mass & SIS Sum Rules** | Point-mass: `θ_+ + θ_- = β`, `θ_+ θ_- = -θ_E²`, **`μ_+ + μ_- = 1`**, `θ_-² μ_+ + θ_+² μ_- = 0`, `μ_+ - μ_- > 1`, `Δt_{+-} > 0`; SIS: `θ_+ - θ_- = 2θ_E`, `μ_+ + μ_- = 2`, `β(μ_+ - μ_-) = 2θ_E`, `2 c Δt_SIS = 4 D_{Δt} θ_E β` | Across $u \in \{0.1, 0.3, 0.5, 1.0\}$: point-mass sum & flux-ratio defects $\le 1.87 \times 10^{-113}$; $\mu_{\mathrm{tot}}(0.1) = 10.0375$, $\mu_{\mathrm{tot}}(1.0) = 1.3416$ | Classic microlensing & Einstein rings (`B1938+666`, `JWST Abell 2744` $M_E \approx 1.01\times 10^{14} M_\odot$) |
| **2. `TDCOSMO` & `MST` Degeneracy** | Under $\kappa_\lambda = \lambda\kappa + (1-\lambda)$: exact image invariance `θ - α_λ = β_λ`, flux-ratio invariance `μ_{λ,1} μ_2 = μ_{λ,2} μ_1`, and `H_{0,λ} = λ H_0`, `λ D_{Δt,λ} = D_{Δt}` | Exact analytic elliptic flat-$\Lambda$CDM ($\Omega_m = 0.30$): $\lambda_{\mathrm{MST}}^{\mathrm{eff}} = 67.4 / 73.3 = 0.919509$ (`-8.05%` sheet reconciles power-law & Planck `H_0`) | `H0LiCOW` (`73.3 +1.7/-1.8`, Wong 2020) vs `TDCOSMO+SLACS` MST-freed (`67.4 +4.1/-3.2`, Birrer 2020) & Planck (`67.4 ± 0.5`) |
| **3. Chromatic $\nabla P_Q$ Null Bound** | Exact achromatic GR iff: `Δt(s_rad) = Δt(s_opt) ↔ ΔA_QP = 0`; cleared bound transfer `-(c δt_max) ≤ (s_rad - s_opt) L_eff ΔA_QP ≤ c δt_max` | VLA `8.46 GHz` ($\lambda = 3.544\,\mathrm{cm}$) vs optical `650 nm` leverage $= 2.972 \times 10^9$: `1 day` delay agreement bounds $|\Delta A_{\mathrm{QP}}| < 6.685 \times 10^{-5}\,\mathrm{m}^{-2}$ (`10 kpc`) down to $6.685 \times 10^{-10}\,\mathrm{m}^{-2}$ (`1 Gpc`) | `B1608+656` (Fassnacht 2002) & `Q0957+561` radio-vs-optical achromaticity (`~1 d` scale) tighten optical `#21857` bounds by `> 13–18` dex |

All mathematical assertions test only pure symbolic identities, dual-engine `FLINT 384-bit` (Carlson duplication $R_F$) vs `mpmath 115-dps` (`mp.ellipf`) parity (`max_rel_diff = 1.477 × 10⁻¹¹³`), point-mass magnification sum-rule defects (`1.868 × 10⁻¹¹³`), and exact algebraic orderings.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Module: `folio/quantum-observable-universe/lean/QOU/Gravity/GravitationalLensingAndTDCOSMOBridge.lean`, registered in `folio/quantum-observable-universe/lean/QOU.lean`.

All theorems are proved field-free over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]`, with zero global instances, compiled locally with `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`) and `lean-best-practices-lint --fail-on minor` (`0/0/0`).

### 2.1 Point-Mass (Schwarzschild) Lens (`Section 1`)
- **`point_mass_viete_from_roots`:** Distinct roots of `θ² - β θ - θ_E² = 0` satisfy `θ_+ + θ_- = β` and `θ_+ θ_- = -θ_E²`.
- **`point_mass_magnification_factor_reduction` & `point_mass_magnification_sum_and_flux_ratio`:** From cleared `(θ_±⁴ - θ_E⁴) μ_± = θ_±⁴` and `θ_E⁴ = θ_+² θ_-²`, proves the exact universal **signed magnification sum rule** `μ_+ + μ_- = 1` (independent of `β` and `θ_E`) and exact **flux-ratio identity** `θ_-² μ_+ + θ_+² μ_- = 0` (`|μ_+ / μ_-| = (θ_+ / θ_-)²`).
- **`point_mass_total_magnification_gt_one`:** Strict total amplification `1 < μ_+ - μ_-` for all `β > 0, θ_E > 0`.
- **`point_mass_fermat_arrival_time_pos`:** Strict arrival-time ordering `Δt_{+-} > 0` (outer positive-parity image strictly leads inner negative-parity image).

### 2.2 Singular Isothermal Sphere (`Section 2`)
- **`sis_separation_and_magnification_identities`:** Constant separation `θ_+ - θ_- = 2 θ_E`, signed magnification sum `μ_+ + μ_- = 2`, and total unsigned magnification `β (μ_+ - μ_-) = 2 θ_E`.
- **`sis_time_delay_identity`:** Exact cleared Fermat delay `2 c Δt_SIS = D_{Δt} (θ_+² - θ_-²) = 4 D_{Δt} θ_E β > 0`.

### 2.3 Mass-Sheet Transformation (`MST`, `Section 3`)
- **`mst_image_position_invariance`:** Exact invariance `θ - α_λ = β_λ` under `α_λ = λ α + (1 - λ) θ`, `β_λ = λ β`.
- **`mst_flux_ratio_invariance`:** From `λ² μ_{λ,i} = μ_i` (`λ ≠ 0`), `μ_{λ,1} μ_2 = μ_{λ,2} μ_1`.
- **`mst_h0_degeneracy`:** From `λ D_{Δt,λ} = D_{Δt}`, exact Hubble-constant degeneracy `H_{0,λ} = λ H_0`.

### 2.4 Achromatic GR vs Chromatic `∇P_Q` Bound (`Section 4`)
- **`lensing_achromatic_gr_iff`:** For `s_opt < s_rad`, `L_eff > 0`, `c > 0`, `Δt(s_rad) = Δt(s_opt) ↔ ΔA_QP = 0`.
- **`lensing_chromatic_delay_bound_cleared`:** Exact cleared transfer of any two-sided radio-vs-optical delay bound `|Δt_rad - Δt_opt| ≤ δt_max` to `|(s_rad - s_opt) L_eff ΔA_QP| ≤ c δt_max`.

---

## 3. Dual-Engine `115/85`-dps Quantitative Census (`selected = "none"`)

Certified witness: `computations/standard_model/gravitational-lensing-and-tdcosmo.witness.json` produced by `computations/standard_model/gravitational_lensing_and_tdcosmo_probe.py`.

- **Cross-Engine Parity (14 observables, FLINT 384-bit Carlson $R_F$ vs mpmath 115-dps `mp.ellipf`):** $\max |\Delta_{\mathrm{rel}}| = 1.477 \times 10^{-113}$.
- **Classic Gravitational Lens & `TDCOSMO` Census (exact analytic flat-$\Lambda$CDM, $\Omega_m = 0.30$):**

| Lens System | $(z_d, z_s)$ | $\theta_E$ (`″`) | $D_{\Delta t}(67.4)$ (Mpc) | $D_{\Delta t}(73.3)$ (Mpc) | Observed $D_{\Delta t}$ (Mpc) | $M_E(67.4)$ ($M_\odot$) | Fiducial SIS $\Delta t_{u=0.25}$ (d) |
| --- | --- | --- | --- | --- | --- | --- | --- |
| **`RXJ1131-1231`** | `(0.295, 0.654)` | `1.64` | `2424.09` | `2228.98` | `2096 (+98/-83)` | $6.182 \times 10^{11}$ | `91.28` |
| **`B1608+656`** | `(0.6304, 1.394)` | `0.81` | `5334.44` | `4905.07` | `5156 (+296/-236)` | $2.636 \times 10^{11}$ | `49.00` |
| **`HE0435-1223`** | `(0.4546, 1.693)` | `1.22` | `2863.25` | `2632.79` | `2707 (+183/-168)` | $3.598 \times 10^{11}$ | `59.66` |
| **`B1938+666`** | `(0.881, 2.059)` | `0.45` | `7267.42` | `6682.45` | Einstein ring | $9.607 \times 10^{10}$ | `20.60` |
| **`JWST Abell 2744`** | `(0.308, 1.688)` | `25.0` | `1719.03` | `1580.66` | Cluster lens | $1.009 \times 10^{14}$ | `15041.7` (`41.2 yr`) |

- **`TDCOSMO` / `H0LiCOW` `MST` Reconciliation:**
  - Effective mass-sheet factor mapping `H0LiCOW` (`73.3 +1.7/-1.8`) to `TDCOSMO+SLACS` (`67.4 +4.1/-3.2`, Birrer et al. 2020): $\lambda_{\mathrm{MST}}^{\mathrm{eff}} = 67.4 / 73.3 = 0.919509$ (`+8.754%` shift in $D_{\Delta t}$).
  - Per-lens effective $\lambda_{\mathrm{MST}}$ mapping observed $D_{\Delta t}$ to Planck $H_0 = 67.4$: `RXJ1131-1231` (`0.8647`), `B1608+656` (`0.9665`), `HE0435-1223` (`0.9454`).
- **Radio-vs-Optical Chromatic $\nabla P_Q$ Null Bound (`8.46 GHz` VLA $\lambda_{\mathrm{rad}} = 3.5436\,\mathrm{cm}$ vs optical `650 nm`, leverage $\lambda_{\mathrm{rad}}^2 / \lambda_{\mathrm{opt}}^2 = 2.9722 \times 10^9$, conservative `1.0 day` delay agreement):**
  - Galaxy-halo differential path $L_{\mathrm{eff}} = 10\,\mathrm{kpc}$: $|\Delta A_{\mathrm{QP}}| < 6.6847 \times 10^{-5}\,\mathrm{m}^{-2} = 6.6847 \times 10^{-17}\,\mu\mathrm{m}^{-2}$,
  - Group/cluster path $L_{\mathrm{eff}} = 1\,\mathrm{Mpc}$: $|\Delta A_{\mathrm{QP}}| < 6.6847 \times 10^{-7}\,\mathrm{m}^{-2} = 6.6847 \times 10^{-19}\,\mu\mathrm{m}^{-2}$,
  - Cosmological path $L_{\mathrm{eff}} = 1\,\mathrm{Gpc}$: $|\Delta A_{\mathrm{QP}}| < 6.6847 \times 10^{-10}\,\mathrm{m}^{-2} = 6.6847 \times 10^{-22}\,\mu\mathrm{m}^{-2}$.

---

## 4. Honest Open-Boundary Accounting

- **`fake_retirements = 0`:** `F26` (`G_N / M_Pl`) remains honestly OPEN. Strong gravitational lensing and `TDCOSMO` cosmography confirm PPN $\gamma = 1$, quantify the exact `MST` degeneracy underlying the `H_0` tension between power-law and MST-freed lensing analyses, and place stringent null bounds on differential Madelung quantum-pressure dispersion along lensed sightlines.
- **Continuum-bridge caveat:** The Stage-`T2` Lean theorems certify exact cleared polynomial and order identities over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Mapping the discrete Reeb-clock / $A_4^*$ continuum limit to thin-lens gravitational deflection relies on `#21825` and `#21897`.

---

## Literature

1. **A. Einstein**, *"Lens-Like Action of a Star by the Deviation of Light in the Gravitational Field"*, *Science* **84**, 506–507 (1936) — point-mass Einstein ring and two-image magnification.
2. **S. Refsdal**, *"On the possibility of determining Hubble's parameter and the masses of galaxies from the gravitational lens effect"*, *MNRAS* **128**, 307–310 (1964) — gravitational-lens time-delay cosmography.
3. **E. E. Falco, M. V. Gorenstein, and I. I. Shapiro**, *"On model-dependent bounds on $H_0$ from gravitational images: application to Q0957+561A,B"*, *ApJL* **289**, L1–L4 (1985) — exact Mass-Sheet Transformation (`MST`) degeneracy.
4. **P. Schneider, J. Ehlers, and E. E. Falco**, *Gravitational Lenses*, Springer (1992) — point-mass magnification sum rule $\mu_+ + \mu_- = 1$, SIS lensing, and Fermat's principle.
5. **L. J. King et al.**, *"A complete infrared Einstein ring in the gravitational lens system B1938+666"*, *MNRAS* **295**, L41–L44 (1998) — classic Einstein ring ($\theta_E = 0.45''$).
6. **C. D. Fassnacht et al.**, *"A Determination of $H_0$ with the CLASS Gravitational Lens B1608+656. III. A Significant Improvement in the Precision of the Time Delay Measurements"*, *ApJ* **581**, 823–835 (2002) — VLA `8.46 GHz` radio time delays.
7. **S. H. Suyu et al.**, *"Dissecting the Gravitational Lens B1608+656. II. Precision Measurements of the Hubble Constant, Spatial Curvature, and the Dark Energy Equation of State"*, *ApJ* **711**, 201–221 (2010) — $D_{\Delta t} = 5156^{+296}_{-236}\,\mathrm{Mpc}$.
8. **K. C. Wong et al. (`H0LiCOW` XIII)**, *"A 2.4 per cent measurement of $H_0$ from lensed quasars: $5.3\sigma$ tension between early- and late-Universe probes"*, *MNRAS* **498**, 1420–1439 (2020), arXiv:1907.04869 — $H_0 = 73.3^{+1.7}_{-1.8}\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$, `RXJ1131-1231`, `HE0435-1223`.
9. **S. Birrer et al. (`TDCOSMO` IV)**, *"Hierarchical time-delay cosmography – joint inference of the Hubble constant and galaxy density profiles"*, *A&A* **643**, A165 (2020), arXiv:2007.02941 — MST-freed `TDCOSMO+SLACS` $H_0 = 67.4^{+4.1}_{-3.2}\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$.
10. **Planck Collaboration (2018)**, *"Planck 2018 results. VI. Cosmological parameters"*, *A&A* **641**, A6 (2020) — CMB $H_0 = 67.4 \pm 0.5\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$.
11. **L. J. Furtak et al. (`UNCOVER` / `JWST`)**, *"JWST UNCOVER: Extremely Red and Compact Object at $z_{\mathrm{phot}} \simeq 7.6$ Triply Imaged by A2744"*, *ApJL* **952**, L14 (2023) — `JWST` `Abell 2744` cluster strong lensing.
12. **QOU Upstream Bridges & Audits:** `#21825` (Einstein–Hilbert continuum pullback), `#21857` (`QuantumPressureChromaticRedshiftAndWronskianBridge`), `#21859` (`F26` dimensional transmutation), `#21872` (4D $A_4^*$ Regge action), `#21897` (PPN $\gamma = \beta = 1$).
