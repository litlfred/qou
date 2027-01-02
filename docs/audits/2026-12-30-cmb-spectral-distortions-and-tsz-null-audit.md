# CMB Spectral Distortions ($\mu$ & $y$), Exact `217.5 GHz` Thermal Sunyaev–Zel'dovich (`tSZ`) Null-Crossing, & `SU(7)_dark` / Acoustic Silk-Damping Energy-Injection Audit

**Date:** 2026-12-30  
**Scope:** Strictly disjoint from Wave-39 bulk `FIRAS` (`#21857`), inflation slow-roll (`#21891`), CMB sound horizon (`#21919`), 21-cm Cosmic Dawn (`#21937`), DESI BAO (`#21951`), and Etherington/SN Ia (`#21966`).  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` numerical quadrature calls, `0` black-box rootfinder calls, `0` raw JSON floats.

---

## 1. Executive Summary

| Quantity / Observable | Certified QOU / Exact Value | Benchmark / Bound | Status |
|---|---|---|---|
| Non-relativistic `tSZ` null $x_0$ (`(x-4)e^x + x + 4 = 0`) | `3.830016096309075...` (res `4.65e-120`) | Exact bracket `3 < x_0 < 4` (Lean Thm. 3) | **CERTIFIED** (`T1` + dual-engine) |
| Exact `tSZ` null frequency $\nu_0$ (`T_CMB = 2.72548 K`) | **`217.505805 GHz`** (`217.507401 GHz` at `2.7255 K`) | `Planck 217 GHz` (`g = -0.00775`) / `SPT 220 GHz` (`g = +0.03832`) | **CERTIFIED** |
| Exact Bose–Einstein $c_\mu = \frac{9\pi^4\zeta(3)}{2\pi^6 - 810\zeta(3)^2}$ | **`1.4006573255399404...`** (`> 1` proved) | Standard textbook `1.401` | **CERTIFIED** (zero quadrature) |
| Equal-energy ratio $\mu / y = 4 c_\mu$ | **`5.6026293021597616...`** (`> 5` proved) | Cleared `1000 mu = 5604 y` (Lean Thm. 4) | **CERTIFIED** |
| `COBE/FIRAS` $\mu$-era ceiling (`|\mu| < 9\times 10^{-5}`) | $\Delta\rho_\gamma/\rho_\gamma < 6.4256 \times 10^{-5}$ | Fixsen et al. (1996) 95% CL | **CLEARED** |
| `COBE/FIRAS` $y$-era ceiling (`|y| < 1.5\times 10^{-5}`) | $\Delta\rho_\gamma/\rho_\gamma < 6.0000 \times 10^{-5}$ | Fixsen et al. (1996) 95% CL | **CLEARED** |
| Acoustic Silk damping $\mu_{\mathrm{Silk}}$ (`QOU Starobinsky N=55`) | **`2.0172 × 10⁻⁸`** (sharp) / **`2.1343 × 10⁻⁸`** (Gaussian) | `4,462×` below `FIRAS`; `2.02σ` `PIXIE` / `10.09σ` `Super-PIXIE` | **FALSIFIABLE TARGET** |
| `SU(7)_dark` (`#21810`) late EM decay injection | $\Delta\rho_{\mathrm{decay}} = 0 \implies \mu_{\mathrm{decay}} = y_{\mathrm{decay}} = 0$ | Hypothetical unstable DM vetoed above $f_{\mathrm{EM}} > 1.324\times 10^{-3}$ at $z = 10^5$ | **CONSISTENT** (stable dark baryon) |
| Dual-engine parity (`128`-dps FLINT vs `120`-dps mpmath) | `max_rel_diff = 9.720 × 10⁻¹¹⁹` across `78` quantities | Tolerance `< 1e-115` | **PASS (9/9 assertions)** |

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Lean file: `folio/quantum-observable-universe/lean/QOU/StandardModel/CMBSpectralDistortionsAndTSZNullCrossingBridge.lean`  
Registered at EOF of `folio/quantum-observable-universe/lean/QOU.lean`.  
Algebraic carrier: pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero division, zero real-analysis postulates, `lean-best-practices-lint --fail-on minor` `0/0/0`).

| # | Lean Theorem | Exact Statement Proved |
|---|---|---|
| 1 | `compton_y_energy_injection_law` | For $\rho > 0$ and $\Delta\rho = 4 y \rho$: $y = 0 \iff \Delta\rho = 0$, $0 < y \iff 0 < \Delta\rho$, and $y < B_y \implies \Delta\rho < 4 B_y \rho$. |
| 2 | `kompaneets_tsz_cleared_sign_flip_bracket` | From cleared Kompaneets $(e_x - 1) g = (x - 4) e_x + (x + 4)$: $e_2 > 3 \implies g_2 < 0$ (`113.6 GHz` decrement), $e_4 > 1 \implies 0 < g_4$ (`227.2 GHz` increment), and $g_0 = 0 \implies (4 - x_0) e_0 = x_0 + 4$. |
| 3 | `tsz_null_crossing_strictly_below_four` | Any root of $(4 - x_0) e_0 = x_0 + 4$ with $e_0 > 20$ satisfies strictly **$3 < x_0 < 4$**. |
| 4 | `bose_einstein_mu_over_y_ratio_gt_five` | Cleared $1000 \mu \rho = 1401 \Delta\rho$ and $\Delta\rho = 4 y \rho$ force $1000 \mu = 5604 y$ and strictly $5 y < \mu$. |
| 5 | `exact_zeta_bose_einstein_cmu_cleared` | Cleared thermodynamic identity $(2 \pi_2^3 - 810 z_3^2) c_\mu = 9 \pi_2^2 z_3$ forces $1 < c_\mu$. |
| 6 | `su7_dark_stability_zero_decay_distortion` | Exact linear superposition $\mu_{\mathrm{tot}} = \mu_{\mathrm{Silk}} + \mu_{\mathrm{decay}}$; stable confined `SU(7)_dark` ($\Delta\rho_{\mathrm{decay}} = 0$) forces $\mu_{\mathrm{decay}} = y_{\mathrm{decay}} = 0$ and $\mu_{\mathrm{tot}} = \mu_{\mathrm{Silk}}$. |
| 7 | `firas_bound_vetoes_excess_decay_injection` | Cleared FIRAS ceiling $1401 \Delta\rho < 1000 B_{\mathrm{FIRAS}} \rho$ and `PIXIE` detectability window $B_{\mathrm{PIXIE}} < \mu_{\mathrm{Silk}} < B_{\mathrm{FIRAS}}$. |
| 8 | `tsz_intensity_sign_matches_g` | Cleared intensity distortion $\Delta I (e_x - 1)^2 = x^4 e_x g y I_0$ preserves exact zero and sign of $g(x)$ for $x > 0, e_x > 1, y > 0, I_0 > 0$. |
| 9 | `cmb_spectral_distortions_tier2_quarantine_closure` | Joint closure over the 4 explicit zero-global-instance Tier-2 quarantine premises (`COBEFIRASDistortionPremise`, `ClusterTSZComptonYPremise`, `ChlubaSilkDampingWindowPremise`, `PIXIEForecastSensitivityPremise`). |
| 10 | `cmb_spectral_distortions_and_tsz_null_model_witness` | Non-vacuous concrete integer witness `(e_2, g_2, e_4, g_4, mu, y) = (5, -1, 9, 1, 5604, 1000)` verified by `decide`. |

---

## 3. Dual-Engine `128/120`-dps Certified Results

Probe: `computations/standard_model/cmb_spectral_distortions_and_tsz_null_probe.py`  
Witness: `computations/standard_model/cmb-spectral-distortions-and-tsz-null.witness.json`

### 3.1 Exact `217.5 GHz` Thermal Sunyaev–Zel'dovich (`tSZ`) Null & Band Table

Using exact SI 2019 constants ($k_B = 1.380649\times 10^{-23}\;\mathrm{J/K}$, $h = 6.62607015\times 10^{-34}\;\mathrm{J\cdot s}$) and Fixsen (2009) $T_{\mathrm{CMB}} = 2.72548\;\mathrm{K}$ ($\nu_{\mathrm{scale}} = k_B T_{\mathrm{CMB}} / h = 56.789788688\;\mathrm{GHz}$), 12 deterministic Newton–Raphson steps from $x = 4$ solve $(x - 4) e^x + (x + 4) = 0$ to residual $4.65\times 10^{-120}$ (`mpmath`) / $1.15\times 10^{-128}$ (`python-flint`):
$$x_0 = 3.8300160963090749627060\dots, \qquad \nu_0 = 217.505804782\;\mathrm{GHz}$$
(and $\nu_0 = 217.507400874\;\mathrm{GHz}$ at the rounded PDG/Planck value $T_{\mathrm{CMB}} = 2.7255\;\mathrm{K}$).

| Instrument / Marker | $\nu$ [GHz] | $x = h\nu / (k_B T_{\mathrm{CMB}})$ | $g(x) = x\coth(x/2) - 4$ | $f_I(x) = \frac{x^4 e^x}{(e^x-1)^2} g(x)$ | Regime |
|---|---:|---:|---:|---:|---|
| `ACT / SPT 90 GHz` | `90.000` | `1.584792` | `-1.597942` | `-3.269181` | Decrement |
| `Planck 100 GHz` | `100.000` | `1.760880` | `-1.508094` | `-3.634415` | Decrement |
| Lean bracket $x = 2$ | `113.580` | `2.000000` | `-1.373929` | `-3.979238` | Decrement (Thm. 2) |
| `Planck 143 GHz` | `143.000` | `2.518058` | `-1.040351` | `-3.989057` | Peak intensity decrement |
| `ACT / SPT 150 GHz` | `150.000` | `2.641320` | `-0.953312` | `-3.833777` | Decrement |
| `Planck 217 GHz` | `217.000` | `3.821109` | `-0.007751` | `-0.037831` | Just below null |
| **Exact `tSZ` Null** | **`217.506`** | **`3.830016`** | **`0`** (`res 1.03e-121`) | **`0`** | **Exact Null (Thm. 3, 8)** |
| `SPT 220 GHz` | `220.000` | `3.873936` | `+0.038324` | `+0.187022` | Just above null |
| Lean bracket $x = 4$ | `227.159` | `4.000000` | `+0.149259` | `+0.726204` | Increment (Thm. 2) |
| `Planck 353 GHz` | `353.000` | `6.215906` | `+2.240787` | `+6.708437` | Strong increment |

*Honest physical boundary:* `217.506 GHz` is the exact non-relativistic Kompaneets null. For hot intracluster plasma ($k_B T_e \sim 5\text{–}15\;\mathrm{keV}$), relativistic Comptonization shifts the crossing slightly upward to $\sim 219\text{–}222\;\mathrm{GHz}$.

### 3.2 Exact Bose–Einstein $c_\mu$ & `COBE/FIRAS` Ceilings

From photon number and energy conservation in a Bose–Einstein spectrum at small chemical potential $\mu \ll 1$, the exact thermodynamic conversion constant evaluates in closed form without quadrature:
$$c_\mu = \frac{9\pi^4\zeta(3)}{2\pi^6 - 810\,\zeta(3)^2} = 1.4006573255399404\dots, \qquad 4 c_\mu = 5.6026293021597616\dots > 5.$$
Applying Fixsen et al. (1996) 95% CL bounds yields:
- $\mu$-era ($5\times 10^4 \lesssim z \lesssim 2\times 10^6$, $|\mu| < 9\times 10^{-5}$): $\Delta\rho_\gamma / \rho_\gamma < 6.425555 \times 10^{-5}$.
- $y$-era ($z \lesssim 5\times 10^4$, $|y| < 1.5\times 10^{-5}$): $\Delta\rho_\gamma / \rho_\gamma < 6.000000 \times 10^{-5}$.

### 3.3 Closed-Form Acoustic Silk-Damping $\mu_{\mathrm{Silk}}$ & `SU(7)_dark` Stability Audit

Loading QOU's upstream `#21833` $N_{\mathrm{eff}} = 3.044$ gives $R_\nu = 0.40874397$, adiabatic acoustic-energy transfer $A_{\mathrm{ac}} = \frac{9}{4}(1 + \frac{4}{15} R_\nu)^{-2} = 1.82945059$, and $c_\mu A_{\mathrm{ac}} = 2.56243337$. Evaluating the primordial scalar spectrum $\mathcal{P}_\zeta(k) = A_s (k/k_0)^{n_s - 1}$ ($A_s = 2.100\times 10^{-9}$, $k_0 = 0.05\;\mathrm{Mpc}^{-1}$) in exact closed form across both the sharp $\mu$-era window $[50, 10^4]\;\mathrm{Mpc}^{-1}$ and the smooth Gaussian Silk window via $\Gamma((n_s - 1)/2)$ ($k_{D,y} = 46\;\mathrm{Mpc}^{-1}$, $k_{D,\mu} = 11{,}000\;\mathrm{Mpc}^{-1}$, Chluba, Khatri & Sunyaev 2012):

| Primordial Model (Upstream Witness) | $n_s$ | $\mu_{\mathrm{Silk}}$ (sharp) | $\mu_{\mathrm{Silk}}$ (Gaussian $\Gamma$) | `FIRAS` Headroom | `PIXIE` SNR ($10^{-8}$) | `Super-PIXIE` SNR ($2\times 10^{-9}$) |
|---|---:|---:|---:|---:|---:|---:|
| QOU Starobinsky/Higgs $N = 50$ | `0.960000` | `1.9490 × 10⁻⁸` | `2.0670 × 10⁻⁸` | `4,618×` | `1.95σ` | `9.74σ` |
| **QOU Starobinsky/Higgs $N = 55$** | **`0.963636`** | **`2.0172 × 10⁻⁸`** | **`2.1343 × 10⁻⁸`** | **`4,462×`** | **`2.02σ`** | **`10.09σ`** |
| QOU Starobinsky/Higgs $N = 60$ | `0.966667` | `2.0760 × 10⁻⁸` | `2.1922 × 10⁻⁸` | `4,335×` | `2.08σ` | `10.38σ` |
| Planck 2018 `TT,TE,EE` benchmark | `0.964900` | `2.0415 × 10⁻⁸` | `2.1583 × 10⁻⁸` | `4,408×` | `2.04σ` | `10.21σ` |

**`SU(7)_dark` Late-Decay Consistency:** Under QOU's merged `#21810` `Wdark_SU7_d4_c56` branch, confined dark baryons ($m_B \in [4.379, 5.630]\;\mathrm{GeV}$) carry conserved dark baryon number, yielding identically $\Delta\rho_{\mathrm{decay}} = 0 \implies \mu_{\mathrm{decay}} = y_{\mathrm{decay}} = 0$ (Lean Theorem 6). By contrast, any hypothetical unstable dark-matter species injecting electromagnetic energy at $z = 10^5$ (where $\rho_{\mathrm{DM}} / \rho_\gamma = 4.853\times 10^{-2}$) is strictly vetoed by `COBE/FIRAS` whenever its electromagnetic decay fraction exceeds $f_{\mathrm{EM}} > 1.324\times 10^{-3}$ ($0.132\%$). Thus QOU predicts a clean, zero-decay acoustic Silk-damping floor $\mu_{\mathrm{tot}} = \mu_{\mathrm{Silk}} \approx 2.02\times 10^{-8}$ — squarely within reach of `PIXIE` / `Super-PIXIE` at $\sim 10\sigma$ without any tunable parameters.

---

## 4. Honest Quarantine Ledger (`fake_retirements = 0`)

- **Proved at Stage-`T2` (Tier 1):** All 10 algebraic identities and sign/bracket theorems (`Delta_rho = 4 y rho`, Kompaneets `tSZ` sign-flip & `3 < x_0 < 4`, intensity sign equivalence, `1000 mu = 5604 y`, `1 < c_mu`, `SU(7)_dark` stability superposition, and concrete integer witness) hold over any strictly ordered commutative ring without division or extra postulates.
- **Explicitly Quarantined at Tier 2:** Full radiative-transfer kinetic Boltzmann evolution of the Kompaneets equation, relativistic cluster `tSZ` corrections, full hydrodynamical Silk-damping visibility kernel $W_\mu(k)$, and instrumental foreground subtraction for `FIRAS`/`PIXIE` remain explicit zero-global-instance premises in §4 of the Lean bridge and isolated external references in `comparison_boundary_observational`.

---

## Literature

1. Ya. B. Zel'dovich & R. A. Sunyaev, *"The Interaction of Matter and Radiation in a Hot-Model Universe,"* Astrophys. Space Sci. **4**, 301–316 (1969).
2. R. A. Sunyaev & Ya. B. Zel'dovich, *"The Interaction of Matter and Radiation in the Hot Model of the Universe, II,"* Astrophys. Space Sci. **7**, 20–30 (1970).
3. R. A. Sunyaev & Ya. B. Zel'dovich, *"The Observations of Relic Radiation as a Test of the Nature of X-Ray Radiation from the Clusters of Galaxies,"* Comments Astrophys. Space Phys. **4**, 173–178 (1972).
4. D. J. Fixsen, E. S. Cheng, J. M. Gales, J. C. Mather, R. A. Shafer, & E. L. Wright, *"The Cosmic Microwave Background Spectrum from the Full COBE FIRAS Data Set,"* Astrophys. J. **473**, 576–587 (1996), arXiv:astro-ph/9605054.
5. D. J. Fixsen, *"The Temperature of the Cosmic Microwave Background,"* Astrophys. J. **707**, 916–920 (2009), arXiv:0911.1955.
6. A. Kogut et al., *"The Primordial Inflation Explorer (PIXIE): A Nulling Polarimeter for Cosmic Microwave Background Observations,"* JCAP **07**, 025 (2011), arXiv:1105.2044; and A. Kogut et al., *"The Primordial Inflation Explorer (PIXIE),"* JCAP **04**, 014 (2024), arXiv:2405.20403.
7. J. Chluba, R. Khatri, & R. A. Sunyaev, *"CMB at 2×2 Order: The Dissipation of Primordial Acoustic Waves and the Observable Part of the Associated Energy Release,"* MNRAS **425**, 1129–1169 (2012), arXiv:1202.0057.
8. J. Chluba et al., *"Spectral Distortions of the CMB as a Probe of Inflation, Recombination, Structure Formation and Particle Physics: Astro2020 Science White Paper,"* Bull. AAS **51**, 184 (2019), arXiv:1903.04218; and *"New Horizons in Cosmology with Spectral Distortions of the Cosmic Microwave Background,"* Exp. Astron. **51**, 1515–1554 (2021), arXiv:1909.01593.
