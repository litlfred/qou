# Chromatic Quantum-Pressure Gradient ($\nabla P_Q$, $\lambda^2$-Dispersion) vs Differential-$q$ Elasticity ($\kappa$) vs Achromatic GR Metric Lapse (`3 × 3` Vandermonde–Wronskian Discriminator + COBE/FIRAS, SNe Ia, Quasar, & JWST LRD Bounds)

- **Date:** 2026-12-30
- **Lean 4 Module (Pure Stage-T2 `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`):**
  `folio/quantum-observable-universe/lean/QOU/StandardModel/QuantumPressureChromaticRedshiftAndWronskianBridge.lean`
  (registered in `QOU.lean`; 17 theorems, `EXIT 0`, `0` errors, `0` warnings, `0` `sorry`, `lean-best-practices-lint 0/0/0`, `pre-transcription = stage 2`, `saddle-exactness = []`, `0` `Module`/`→ₗ[`/`[Field]`/`saddle` hits)
- **Dual-Engine Certified Probe & Witness (`128-dps python-flint` + `120-dps mpmath` + exact SymPy, `85-dps` output):**
  - `computations/standard_model/quantum_pressure_chromatic_redshift_and_wronskian_bridge_probe.py`
  - `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json`
- **Policy:** `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`, `fake_retirements = 0`, `0` raw JSON floats, `0` float literals, `nonexact-compute-audit = {}`, pure mathematical assertions only (`10/10` passed, `0` symbolic defects across 13 identity families, `91` dual-engine certified quantities, `max |flint - mpmath| = 7.34e-117`, `max arb rel radius = 1.57e-117`).

---

## 1. Executive Summary

Three distinct physical mechanisms can shift spectral lines observed from deep gravitational or quantum-fluid environments:
1. **Achromatic General-Relativistic / Conformal Metric Lapse ($z_{\mathrm{GR}}$):** Uniform frequency rescaling $\omega_{\mathrm{obs}} = L\,\omega_{\mathrm{em}}$ ($1 + z_{\mathrm{GR}} = L^{-1}$).
2. **Chromatic Madelung Quantum-Pressure Gradient ($\nabla P_Q \leftrightarrow \Delta\Omega_{\mathrm{QP}}^2$, $A_{\mathrm{QP}}$):** Wave dispersion $\omega^2 = c^2 k^2 + \Omega_{\mathrm{QP}}^2$ driven by the root-free Bohm/Madelung potential $Q_{\mathrm{Bohm}} \propto (\rho D^2\rho - (D\rho)^2)/(2\rho^2)$, inducing a strictly chromatic, monotonic $\lambda^2$-weighted shift $z_{\mathrm{QP}}(\lambda) = \lambda^2 A_{\mathrm{QP}}$ with $8\pi^2 c^2 A_{\mathrm{QP}} = \Delta(\Omega_{\mathrm{QP}}^2)$.
3. **Local Deformation-Modulus Gradient ($\nabla q(x)$, $u_q = \Delta q / q_0$):** QOU's Gabriel's-horn differential-$q$ elasticity (`QOU.Observations.GabrielsHornDifferentialRedshift`), where each transition class shifts proportionally to its own logarithmic $q$-elasticity $-\kappa_i u_q$ ($\kappa_{\mathrm{Ryd}} = 2\kappa_\alpha < 0$ for Balmer lines, $\kappa_{\mathrm{FS}} = 4\kappa_\alpha$ for fine-structure doublets, $\kappa_{\mathrm{twist}}(\ell) = 2\ell + 1$ for spin-orbit ribbon twists, and $\kappa_{\mathrm{Hecke}} = d_q/h_q > 19/2$ for 2-strand Hecke modes).

This bridge certifies all four algebraic and observational consequences in pure Stage-T2 Lean 4 (`17` theorems) and `128/120/85-dps` dual FLINT+mpmath+SymPy:

1. **Achromatic GR / Conformal Lapse Cancellation (`Theorems 1–2`):**
   - For any first-order conformal/metric lapse jet $(L_0, L')$ multiplying two co-spatial emission jets $(e_1, \kappa_1 e_1)$ and $(e_2, \kappa_2 e_2)$, the cleared logarithmic ratio Wronskian cancels $L'$ identically:
     $$W_{\ln}(L E_1, L E_2) = L_0^2 e_1 e_2 (\kappa_1 - \kappa_2).$$
   - Pure achromatic GR ($\kappa_1 = \kappa_2$) yields $W_{\ln} = 0$, identical redshifts $z_R = z_G = z_B$, exact Planck blackbody invariance ($T_{\mathrm{obs}} = L T_{\mathrm{em}}$ independent of $\omega_{\mathrm{em}}$), and achromatic $(1 + z)$ time dilation.
2. **Root-Free Madelung Quantum Stress & Chromatic $\lambda^2$-Dispersion (`Theorems 3–7`):**
   - Over arbitrary `[CommRing R]` (zero square roots or division by $\sqrt{\rho}$), $\rho\tilde{T} + \tilde{J}^2 = (D\rho)^2 - \rho(D^2\rho)$ (`unimodular-td-cometric-viscosity-reconciliation.md`), specializing to $2 a^2 (a_1^2 - a a_2)$ at $\rho = a^2$.
   - The wave dispersion $\omega^2 = c^2 k^2 + \Omega_{\mathrm{QP}}^2$ gives strictly sub-luminal group velocity ($v_g^2 < c^2$ for $0 < \Omega_{\mathrm{QP}}^2 < \omega^2$), separates static spatial wavenumber shifts ($c^2(k_{\mathrm{em}}^2 - k_{\mathrm{obs}}^2) = \Omega_{\mathrm{obs}}^2 - \Omega_{\mathrm{em}}^2$ at fixed $\omega$) from time-varying frequency shifts ($\omega_{\mathrm{obs}}^2 - \omega_{\mathrm{em}}^2 = \Omega_{\mathrm{obs}}^2 - \Omega_{\mathrm{em}}^2$ at fixed $k$), and breaks achromatic Planck blackbody invariance strictly whenever $A_{\mathrm{QP}} \neq 0$.
   - Three wavelengths $s_B < s_G < s_R$ ($s = \lambda^2$) obey the **amplitude-independent double-ratio invariant**
     $$(z_R - z_G)(s_G - s_B) = (z_G - z_B)(s_R - s_G), \qquad (z_R - z_G)(z_G - z_B) > 0,$$
     yielding exact double ratio **$+12.53584160\dots$** (vacuum) / **$+12.53686099\dots$** (air) on $(\mathrm{H}\alpha, [\mathrm{O\ III}]\ 5007, \mathrm{H}\beta)$ and exact rational **$16121/3975 = +4.05559748\dots$** on exact Bohr $(\mathrm{H}\alpha, \mathrm{H}\beta, \mathrm{H}\gamma)$.
3. **Exact Four-Way `(R, G, B)` Sign-Flip Discriminator & `3 × 3` Vandermonde–Wronskian Decoupling (`Theorems 8–12`):**
   - On any canonical $(\mathrm{H}\alpha, G, \mathrm{H}\beta)$ triad where $\mathrm{H}\alpha$ and $\mathrm{H}\beta$ share $\kappa_R = \kappa_B = \kappa_{\mathrm{Ryd}}$ while $G$ carries $\kappa_G \neq \kappa_{\mathrm{Ryd}}$, pure local $\nabla q(x)$ enforces $z_R = z_B$ and **flips the sign** of the three-line product:
     $$(z_R - z_G)(z_G - z_B) = -(\kappa_G - \kappa_{\mathrm{Ryd}})^2 u_q^2 < 0 \quad (\text{double ratio } -1)$$
     against **$+12.5358\dots > 0$** for pure Madelung quantum pressure and **$0$** for achromatic GR.
   - For the full simultaneous 3-channel model $z_i = z_{\mathrm{GR}} + s_i A_{\mathrm{QP}} - \kappa_i u_q$, the exact `3 × 3` Vandermonde–Wronskian determinant factors as
     $$\Delta_3 = (s_R - s_B)(\kappa_G - \kappa_{\mathrm{Ryd}}) \neq 0,$$
     uniquely and algebraically recovering $(z_{\mathrm{GR}}, A_{\mathrm{QP}}, u_q)$ via cleared Cramer inversion (`max recovery error = 0` within `128-dps` FLINT arb balls across all 9 arm × elasticity-class combinations!).
   - By contrast, a pure Balmer triad $(\mathrm{H}\alpha, \mathrm{H}\beta, \mathrm{H}\gamma)$ has $\Delta_3 = 0$ (cannot separate $z_{\mathrm{GR}}$ from $\kappa_{\mathrm{Ryd}} u_q$) yet cancels $u_q$ identically from all differences, preserving the exact $\lambda^2$ double-ratio lock $16121/3975$.
4. **Bulk Cosmological No-Go vs Localized High-Gradient Throat Detectability (`Theorems 13–17`):**
   - Any putative bulk cosmological redshift generated purely by quantum pressure satisfies $5(z_R - z_B) > 4 z_B$ whenever $5 s_R > 9 s_B$ (exact Bohr $s_{\mathrm{H}\alpha}/s_{\mathrm{H}\beta} = 729/400 = 1.8225 > 9/5 = 1.8$, forcing **$> 82.25\%$** $\mathrm{H}\alpha$–$\mathrm{H}\beta$ chromatic discrepancy!).
   - Because COBE/FIRAS samples wavelengths up to $5\;\mathrm{mm}$ ($\lambda^2$ leverage factor **$5.7486 \times 10^7$** relative to optical $\mathrm{H}\alpha$), CMB blackbody purity ($|\Delta T / T| < 5 \times 10^{-5}$) bounds any uniform bulk quantum-pressure contribution to optical $\mathrm{H}\alpha$ redshift at **`|z_QP(Hα)| < 8.70 × 10⁻¹³`** — **12+ orders of magnitude** below $z \sim 1$!
   - **Honest Scope Boundary (`fake_retirements = 0`):** Pure Madelung quantum pressure is decisively **ruled out** as the origin of bulk cosmological Hubble redshift by Theorem 13, COBE/FIRAS, SNe Ia time dilation, and quasar multi-line bounds. Only **localized high-gradient compact throats** (such as JWST Little Red Dots or compact-object boundaries, where $\Delta\Omega_{\mathrm{QP}}^2$ is spatially confined and does not accumulate along the intergalactic CMB sightline) remain testable via the `3 × 3` Vandermonde–Wronskian discriminator above the `5σ` NIRSpec threshold $A_{\mathrm{QP}}^{5\sigma} \approx 2.57 \times 10^9\;\mathrm{m}^{-2}$ ($\hbar\omega_{\mathrm{QP}} \approx 0.089\;\mathrm{eV}$).

---

## 2. Four-Way `(R, G, B)` Observational Discriminator Matrix on $(\mathrm{H}\alpha, [\mathrm{O\ III}]\ 5007 / \mathrm{FS} / \mathrm{Hecke}, \mathrm{H}\beta)$

| Channel / Hypothesis | $z_R - z_B$ ($\mathrm{H}\alpha - \mathrm{H}\beta$) | Product $(z_R - z_G)(z_G - z_B)$ | 3-Line Double Ratio $\frac{z_R - z_G}{z_G - z_B}$ | Blackbody / Time Dilation | `3 × 3` Inversion |
|---|:---:|:---:|:---:|:---:|:---|
| **Achromatic GR / Conformal Lapse** ($z_{\mathrm{GR}}$) | $0$ | **$0$** | $0/0$ (achromatic) | Preserved ($T_{\mathrm{obs}} = L T_{\mathrm{em}}$, $1+z_{\mathrm{TD}} = 1+z_{\mathrm{spec}}$) | $A_{\mathrm{QP}} = 0,\; u_q = 0$ |
| **Pure Madelung $\nabla P_Q$** ($A_{\mathrm{QP}} \neq 0$) | $(s_R - s_B) A_{\mathrm{QP}} \neq 0$ | **$> 0$ (strictly positive)** | **$+12.5358416\dots$** (vac) / **$+12.5368610\dots$** (air) | Broken ($\propto \lambda^2$) | $A_{\mathrm{QP}} = \frac{z_R - z_B}{s_R - s_B},\; u_q = 0$ |
| **Pure Local $\nabla q(x)$** ($u_q \neq 0$) | $0$ ($\kappa_R = \kappa_B = \kappa_{\mathrm{Ryd}}$) | **$< 0$ (strictly negative)** | **$-1$ (exact sign flip)** | Balmer-achromatic, line-class differential | $A_{\mathrm{QP}} = 0,\; u_q = \frac{z_R - z_G}{\kappa_G - \kappa_{\mathrm{Ryd}}}$ |
| **Full 3-Channel Mixture** $(z_{\mathrm{GR}}, A_{\mathrm{QP}}, u_q)$ | $(s_R - s_B) A_{\mathrm{QP}}$ | Mixed | Unique per $(\frac{A_{\mathrm{QP}}}{u_q})$ | Separable | Exact Cramer inversion ($\Delta_3 = (s_R - s_B)(\kappa_G - \kappa_{\mathrm{Ryd}}) \neq 0$) |

---

## 3. Proton-Pinned $q_0$ Differential Elasticities Across All Three Bring–Schwinger Arms (`selected = "none"`)

At $q_0 = 1.1099785827513808\dots$ (`q0Anchor = "proton"`), with $h_0 = q_0 - q_0^{-1} = 0.20906030\dots$, $d_0 = q_0 + q_0^{-1} = 2.01089686\dots$, Hecke skein elasticity $\kappa_{\mathrm{Hecke}} = d_0/h_0 = +9.618740996\dots > 19/2$ (`Theorem 9`, $17 q_0^2 = 20.94489\dots < 21$), and closed-form exact quadratic (Form A) / Viète cubic (Forms B, C) roots (max polynomial residual $< 1.2 \times 10^{-116}$):

| Arm (`selected = "none"`) | $\alpha_{\mathrm{EM}}^{-1}(q_0)$ | $\kappa_\alpha(q_0)$ | $\kappa_{\mathrm{Ryd}} = 2\kappa_\alpha$ | $\Delta\kappa_{\mathrm{Hecke}-\mathrm{Ryd}}$ | $R_{\mathrm{Hecke/Balmer}} = \frac{\kappa_{\mathrm{Hecke}}}{\kappa_{\mathrm{Ryd}}}$ | $\Delta_3$ (norm., FS) | $\Delta_3$ (norm., Hecke) |
|---|---:|---:|---:|---:|---:|---:|---:|
| **Form A** (1-loop quadratic) | `137.035999313169...` | `-6.83339029140...` | `-13.66678058280...` | `+23.28552157902...` | `-0.7038044503...` | `-11.2409270...` | `+19.1523415...` |
| **Form B** (4-top `EmFermionLoop` cubic) | `137.035999126951...` | `-6.83339029297...` | `-13.66678058595...` | `+23.28552158217...` | `-0.7038044501...` | `-11.2409270...` | `+19.1523415...` |
| **Form C** (Bloch-$B_3(\mathbb{C})$ cubic) | `137.035999173696...` | `-6.83339028873...` | `-13.66678057747...` | `+23.28552157369...` | `-0.7038044506...` | `-11.2409270...` | `+19.1523415...` |

*(Normalized $\Delta_3$ evaluated on exact rational triad $s_1 = 729/400$, $s_2 = 10607/10000$, $s_3 = 1$; exact `3 × 3` Cramer recovery error $= 0$ within `128-dps` arb balls across all 9 arm × elasticity-class combinations.)*

---

## 4. Exact SI-Derived Observational Bounds & Localized-Throat Thresholds (`Theorems 13–15`)

Using exact 2019 SI constants ($c = 299\,792\,458\;\mathrm{m\,s^{-1}}$, $h = 6.62607015 \times 10^{-34}\;\mathrm{J\,s}$, $e = 1.602176634 \times 10^{-19}\;\mathrm{C}$) via $\Delta\Omega_{\mathrm{QP}}^2 = 8\pi^2 c^2 A_{\mathrm{QP}}$:

| Observational Regime | Band / Baseline | Threshold $\Delta z$ | $|A_{\mathrm{QP}}|$ ($\mathrm{m}^{-2}$) | $|\Delta\Omega_{\mathrm{QP}}^2|$ ($\mathrm{rad}^2\mathrm{s}^{-2}$) | Cutoff $f_{\mathrm{QP}}$ (Hz) | Scale $\hbar\Omega_{\mathrm{QP}}$ (eV) | Implied Optical $|z_{\mathrm{QP}}(\mathrm{H}\alpha)|$ |
|---|---|---:|---:|---:|---:|---:|---:|
| **COBE/FIRAS CMB** *(bulk upper bound)* | $2\text{–}21\;\mathrm{cm}^{-1}$ ($0.476\text{–}5.00\;\mathrm{mm}$) | $5\times 10^{-5}$ | **$\le 2.018$** | $\le 1.432\times 10^{19}$ | $\le 6.023\times 10^8$ | $\le 2.491\times 10^{-6}$ | **$\le 8.698\times 10^{-13}$** |
| **Quasar Multi-Line** *(bulk/halo upper bound)* | $\mathrm{H}\beta$–$\mathrm{H}\alpha$ ($486.3\text{–}656.5\;\mathrm{nm}$) | $10^{-5}$ | $\le 5.142\times 10^7$ | $\le 3.649\times 10^{26}$ | $\le 3.040\times 10^{12}$ | $\le 1.257\times 10^{-2}$ | $\le 2.216\times 10^{-5}$ |
| **SNe Ia Optical** *(bulk upper bound)* | $B$–$I$ ($440\text{–}800\;\mathrm{nm}$) | $10^{-3}$ | $\le 2.240\times 10^9$ | $\le 1.590\times 10^{28}$ | $\le 2.007\times 10^{13}$ | $\le 8.299\times 10^{-2}$ | $\le 9.654\times 10^{-4}$ |
| **SNe Ia Time Dilation** *(bulk upper bound)* | $B$-band ($440\;\mathrm{nm}$) vs $(1+z_{\mathrm{TD}})$ | $10^{-2}$ | $\le 5.165\times 10^{10}$ | $\le 3.665\times 10^{29}$ | $\le 9.636\times 10^{13}$ | $\le 3.985\times 10^{-1}$ | $\le 2.226\times 10^{-2}$ |
| **JWST LRD Throat** *(localized $5\sigma$ detectability)* | $\mathrm{H}\beta$–$\mathrm{H}\alpha$ ($486.3\text{–}656.5\;\mathrm{nm}$) | $5\times 10^{-4}$ | **$\ge 2.571\times 10^9$** | $\ge 1.824\times 10^{28}$ | $\ge 2.150\times 10^{13}$ | $\ge 8.890\times 10^{-2}$ | $\ge 1.108\times 10^{-3}$ |

---

## Literature

- **Madelung, E. (1927).** *Quantentheorie in hydrodynamischer Form*, Z. Phys. **40**, 322–326. (Hydrodynamic reformulation of the Schrödinger equation introducing the Bohm/Madelung quantum-pressure potential $Q_{\mathrm{Bohm}} = -\frac{\hbar^2}{2m}\frac{\nabla^2\sqrt{\rho}}{\sqrt{\rho}}$.)
- **Fixsen, D. J., Cheng, E. S., Gales, J. M., Mather, J. C., Shafer, R. A., & Wright, E. L. (1996).** *The Cosmic Microwave Background Spectrum from the Full COBE FIRAS Data Set*, Astrophys. J. **473**, 576–587. (Establishes CMB blackbody purity to $< 50\;\mathrm{ppm}$ over $2.27\text{–}21.33\;\mathrm{cm}^{-1}$, $|\mu| < 9\times 10^{-5}$, $|y| < 1.5\times 10^{-5}$, ruling out bulk $\lambda^2$-chromatic cosmological redshift by $> 12$ orders of magnitude.)
- **Blondin, S., Davis, T. M., Krisciunas, K., Schmidt, B. P., Sollerman, J., Wood-Vasey, W. M., Becker, A. C., Challis, P., Clocchiatti, A., Damke, G., Filippenko, A. V., Foley, R. J., Garnavich, P. M., Jha, S. W., Kirshner, R. P., Leibundgut, B., Li, W., Matheson, T., Miknaitis, G., Narayan, G., Pignata, G., Rest, A., Riess, A. G., Silverman, J. M., Smith, R. C., Spyromilio, J., Stritzinger, M., Stubbs, C. W., Suntzeff, N. B., Tonry, J. L., Tucker, B. E., & Zenteno, A. (2008).** *Time Dilation in Type Ia Supernova Spectra at High Redshift*, Astrophys. J. **682**, 724–736; see also **Goldhaber, G., et al. (2001)**, Astrophys. J. **558**, 359–368. (Confirms achromatic $(1 + z)$ time dilation and multi-band spectral aging in Type Ia supernovae, contradicting static dispersive or tired-light redshift mechanisms.)
- **Murphy, M. T., Webb, J. K., & Flambaum, V. V. (2003).** *Further evidence for a variable fine-structure constant from Keck/HIRES QSO absorption spectra*, Mon. Not. R. Astron. Soc. **345**, 609–638; and **Bahcall, J. N., Steinhardt, C. L., & Schlegel, D. (2004).** *Does the Fine-Structure Constant Vary with Cosmological Epoch?*, Astrophys. J. **600**, 520–543. (Quasar $[\mathrm{O\ III}]\ \lambda\lambda 4959, 5007$ fine-structure doublet and multi-line differential redshift bounds $|\Delta\alpha/\alpha| \lesssim 10^{-5}$, $\sigma_{\Delta z} \sim 10^{-5}$.)
- **Matthee, J., Naidu, R. P., Brammer, G., Chisholm, J., Eilers, A.-C., Goulding, A., Greene, J., Kashino, D., Labbe, I., Lilly, S. J., Mackenzie, R., Oesch, P. A., Weibel, A., Wuyts, S., Xiao, M., Bordoloi, R., Bouwens, R., van Dokkum, P., Illingworth, G., Kramarenko, I., Maseda, M. V., Mason, C., Meyer, R. A., Nelson, E. J., Reddy, N. A., Shapley, A., Simcoe, R. A., & Yue, M. (2024).** *Little Red Dots: An Abundant Population of Faint Active Galactic Nuclei at $z \sim 5$ Revealed by the EIGER and FRESCO JWST Surveys*, Astrophys. J. **963**, 129; and **Greene, J. E., et al. (2024).** *UNCOVER Spectroscopy Confirms the Surprising Ubiquity of Active Galactic Nuclei in Red Sources at $z > 5$*, Astrophys. J. **964**, 39. (JWST NIRSpec broad-Balmer and narrow-$[\mathrm{O\ III}]$ observations motivating the localized compact-throat differential-$q$ vs quantum-pressure `3 × 3` Wronskian discriminator.)
