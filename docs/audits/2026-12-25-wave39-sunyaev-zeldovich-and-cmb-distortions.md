# Wave-39 Audit: Zero-Fit CMB Spectral Distortions & Thermal Sunyaev–Zel'dovich (`tSZ`) Cluster Effect Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/ew-wave39-sunyaev-zeldovich-null-and-cmb-spectral-distortions`
- **Lean Module:** [`QOU/StandardModel/SunyaevZeldovichAndCMBDistortionsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SunyaevZeldovichAndCMBDistortionsBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Probe:** [`computations/standard_model/sunyaev_zeldovich_and_cmb_distortions_probe.py`](../../computations/standard_model/sunyaev_zeldovich_and_cmb_distortions_probe.py)
- **Witness:** [`computations/standard_model/sunyaev-zeldovich-and-cmb-distortions-bridge.witness.json`](../../computations/standard_model/sunyaev-zeldovich-and-cmb-distortions-bridge.witness.json)
- **Free Parameters:** `0` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)

## 1. Scientific Motivation & Cross-Wave Linkage

Inverse-Compton upscattering of Cosmic Microwave Background (CMB) photons by hot electrons in virialized galaxy clusters (`#19099`) and early-universe energy-injection epochs leaves two exact, zero-parameter spectral signatures governed by the Kompaneets equation (Sunyaev & Zel'dovich 1970, 1972, 1980; Hu & Silk 1993; Chluba & Sunyaev 2012):

1. **Universal Thermal Sunyaev–Zel'dovich (`tSZ`) Spectral Shape & `217.5 GHz` Null:**
   In dimensionless frequency $x = h\nu / (k_B T_{\mathrm{CMB}})$, Comptonization with parameter $y = \int \frac{k_B T_e}{m_e c^2}\sigma_T n_e\,d\ell$ shifts the CMB temperature by $\Delta T_{\mathrm{tSZ}}/T_{\mathrm{CMB}} = y\,g(x)$ with $g(x) = x\coth(x/2) - 4$ and intensity by $\Delta I_\nu / I_0 = y\,f_{\mathrm{SZ}}(x)$ where $f_{\mathrm{SZ}}(x) = \frac{x^4 e^x}{(e^x - 1)^2} g(x)$ and $I_0 = \frac{2(k_B T_0)^3}{(hc)^2} = 270.057\;\mathrm{MJy/sr}$.
   - Below $x_0 = 3.8300160963\dots$ ($\nu_0 = 217.506\;\mathrm{GHz}$, $\lambda_0 = 1.3783\;\mathrm{mm}$ at `#19056` $T_0 = 2.72548\;\mathrm{K}$), $g(x) < 0$ produces a temperature decrement approaching $-2y$ in the Rayleigh–Jeans limit.
   - Above $\nu_0$, $g(x) > 0$ produces a high-frequency increment, while at $\nu_0 = 217.506\;\mathrm{GHz}$ the thermal signal vanishes identically, isolating the peculiar-velocity kinetic SZ (`kSZ`) signal.
   - Because both $\nu_{\mathrm{em}} = \nu_{\mathrm{obs}}(1+z)$ and $T_{\mathrm{CMB}}(z) = T_0(1+z)$ scale identically, $x(z) = x(0)$ and the observed surface brightness $\Delta I_{\nu,\mathrm{obs}}$ is **100% redshift-independent**.
2. **Kompaneets Photon-Number Conservation, `Δu / u = 4 y` Lock & Bose–Einstein `μ`-Distortion:**
   Compton scattering strictly conserves photon number ($\Delta n_\gamma = 0$) while injecting fractional energy $\Delta u_\gamma / u_\gamma = 4y$ (late-time $y$-era, $z \lesssim 5 \times 10^4$) or establishing a Bose–Einstein chemical potential $\mu = c_\mu\,\Delta u_\gamma / u_\gamma$ (early $\mu$-era, $5 \times 10^4 \lesssim z \lesssim 2 \times 10^6$) with exact transcendental conversion constant
   $$c_\mu = \frac{9\pi^4\zeta(3)}{2\pi^6 - 810\zeta(3)^2} = 1.4006573255\dots$$
   linking `#19056`'s $\zeta(3)$ directly to COBE/FIRAS global distortion ceilings (Fixsen et al. 1996).

Upstream zero-fit anchors consumed directly from certified QOU witnesses:
- Proton-anchored $q_0$ (`heavy-quark-unification-rg.witness.json`);
- CMB temperature $T_0 = 2.72548\;\mathrm{K}$, $\zeta(3)$, and $u_{\gamma,0}$ (`blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json`, `#19056`), cross-verified to `1e-84`;
- Form C electron mass $m_e c^2 = 510.99895067\;\mathrm{keV}$ and Thomson cross section $\sigma_T$ (`quantum-metrology-and-alpha-recoil-bridge.witness.json`, `#18978`).

## 2. Formal Verification in Lean 4.24.0 (Pure Stage-T2 `[CommRing R]`)

[`SunyaevZeldovichAndCMBDistortionsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/SunyaevZeldovichAndCMBDistortionsBridge.lean) is proved over arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with **`0 sorry`**, **`0` custom axioms**, **`0 [Field]`**, **`0 Matrix`**, **`0 Classical`**, **`0 ℝ/ℂ/ℚ`**, **`0 deriv`**, **`0 s^2 = q`**, and **`0 nlinarith`**:

| Theorem | Algebraic Identity / Inequality Proved |
|---|---|
| `tsz_spectral_function_null_bracket_and_sign_flip_theorem` | From $(E - 1) g = x(E + 1) - 4(E - 1)$ with $x > 0, E > 1$: proves $g > 0$ for $x \ge 4$, $g < 0$ for $0 < x \le 7/2$ given $6E \ge 6 + 6x + 3x^2 + x^3$ (via exact polynomial certificate $8(12 + 6x + x^2 - x^3) = 19 + (7 - 2x)(11 + 10x + 4x^2) > 0$, trapping $7/2 < x_0 < 4$), Rayleigh–Jeans floor $g > -2$, and exact null $g = 0 \iff x(E + 1) = 4(E - 1)$. |
| `kompaneets_energy_injection_4y_and_photon_conservation_theorem` | For $u_0, y, n_0 > 0$, $\Delta u = 4y u_0$, $\Delta n = 0$: proves $\Delta u > 0$, $u_0 + \Delta u > u_0$, exact photon conservation $n_0 + \Delta n = n_0$, and strict increase in mean photon energy. |
| `mu_distortion_energy_conversion_positivity_and_bracket_theorem` | From $c_\mu(2\pi^6 - 810\zeta_3^2) = 9\pi^4\zeta_3$ with $\pi > 3$ and $0 < \zeta_3 < 5/4$: proves $2\pi^6 > 810\zeta_3^2$ ($11664 > 10125$), $c_\mu > 0$, $\Delta u/u > 0 \implies \mu > 0$, and exact equal-energy lock $\mu(2\pi^6 - 810\zeta_3^2) = 36\pi^4\zeta_3 y$. |
| `tsz_redshift_invariance_cancellation_theorem` | Proves exact $(1+z)$ cancellation $x(z) = x(0)$ and exact $(1+z)^3$ cancellation $I_{\mathrm{obs}} = I_0 S$ (100% redshift-independence of tSZ surface brightness). |
| `ksz_over_tsz_optical_depth_cancellation_and_null_isolation_theorem` | Proves optical-depth- and $T_0$-free cross-relation $m_e c v_{\mathrm{pec}}\,\Delta T_{\mathrm{tSZ}} + k_B T_e g\,\Delta T_{\mathrm{kSZ}} = 0$, and proves $g = 0 \implies \Delta T_{\mathrm{tSZ}} = 0$ while $\Delta T_{\mathrm{kSZ}} \neq 0$ (exact `217.5 GHz` null isolation). |
| `compton_y_isothermal_scaling_and_rj_decrement_theorem` | Proves $y > 0$, $\Delta T_{\mathrm{RJ}} = -2y T_0 < 0$, and strict electron-temperature monotonicity $T_{e1} < T_{e2} \implies y_1 < y_2 \land \Delta T_{\mathrm{RJ},2} < \Delta T_{\mathrm{RJ},1}$. |

## 3. Certified 110/85-dps Numerical Results (`flint.arb` + `mpmath` + `SymPy`)

All 34 physical observables are cross-certified between independent `mpmath` (110 dps) and `flint.arb` (115 dps) engines:
- **Maximum relative difference (`flint.arb` vs `mpmath`):** `4.4467095e-110` (tolerance `1e-102`)
- **Maximum certified `flint.arb` ball radius:** `8.2336177e-113`
- **SymPy exact Stage-T2 & Kompaneets antiderivative defects:** `0/9` nonzero
- **Assertions:** `6/6` passed (`allPassed = true`, `compute_dps = 110`, `output_dps = 85`)

### 3.1 Universal tSZ Null, Intensity Extrema & CMB Telescope Bands ($T_0 = 2.72548\;\mathrm{K}$, $k_B T_0 / h = 56.78979\;\mathrm{GHz}$)

| Feature / Band | $\nu$ (GHz) | $x = h\nu/(k_B T_0)$ | $g(x) = \Delta T / (y T_0)$ | $f_{\mathrm{SZ}}(x) = \Delta I_\nu / (y I_0)$ |
|---|---|---|---|---|
| Planck LFI `30 GHz` | `30.000` | `0.528264` | `-1.953704` | `-0.532702` |
| ACT/SPT `90 GHz` | `90.000` | `1.584792` | `-1.597942` | `-3.269181` |
| **tSZ Peak Decrement** | **`128.653`** | **`2.265425`** | **`-1.209881`** | **`-4.117714`** |
| ACT/SPT `150 GHz` | `150.000` | `2.641320` | `-0.953312` | `-3.833777` |
| **Universal tSZ Null** | **`217.506`** | **`3.830016`** | **`0` (`< 1e-109`)** | **`0` (`< 1e-109`)** |
| SPT/ACT `220 GHz` | `220.000` | `3.873936` | `+0.038324` | `+0.187022` |
| Planck HFI `353 GHz` | `353.000` | `6.215906` | `+2.240787` | `+6.708437` |
| **tSZ Peak Increment** | **`369.774`** | **`6.511270`** | **`+2.530658`** | **`+6.782344`** |

### 3.2 Kompaneets Moments, Bose–Einstein $\mu$-Distortion & COBE/FIRAS Ceilings

| Observable | Certified Value | Verification / Comparison |
|---|---|---|
| Exact antiderivative $F_n(x) = -\frac{x^4 e^x}{(e^x-1)^2}$ | SymPy defect `0`, bdry `< 1e-109` | Exact photon-number conservation ($\Delta n_\gamma = 0$) |
| Exact $J_4 / I_3 = 4\,\Gamma(4)\,\zeta(4) / (\pi^4/15)$ | `4.000000000000000` (err `< 1e-110`) | Exact Kompaneets `4 y` lock (0 numerical quadrature) |
| Bose–Einstein $c_\mu = \frac{9\pi^4\zeta(3)}{2\pi^6 - 810\zeta(3)^2}$ | **`1.400657325539940`** | Literature `1.401` (Sunyaev–Zel'dovich 1970) |
| Equal-energy ratio $\mu / y = 4 c_\mu$ | **`5.602629302159762`** | Exact $\pi,\zeta(3)$ relation |
| COBE/FIRAS 95% CL $\|y\| < 1.5 \times 10^{-5}$ | $\Delta u/u < 6.000 \times 10^{-5}$ | Fixsen et al. (1996) |
| COBE/FIRAS 95% CL $\|\mu\| < 9.0 \times 10^{-5}$ | $\Delta u/u < 6.42555 \times 10^{-5}$ | Fixsen et al. (1996) |

### 3.3 Coma Cluster Isothermal Benchmark ($k_B T_e = 8.2\;\mathrm{keV}$, $\tau_e = 6.2 \times 10^{-3}$, $v_{\mathrm{pec}} = 500\;\mathrm{km/s}$)

- Central Compton parameter: $y_{\mathrm{Coma}} = \mathbf{9.94914 \times 10^{-5}}$ (Planck 2013 Coma $y_0 \approx 1.0\text{–}1.2 \times 10^{-4}$)
- Rayleigh–Jeans decrement: $\Delta T_{\mathrm{RJ}} = \mathbf{-542.324\;\mu\mathrm{K}}$
- ACT/SPT `150 GHz` decrement: $\Delta T_{\mathrm{tSZ}}(150\;\mathrm{GHz}) = \mathbf{-258.502\;\mu\mathrm{K}}$
- Planck `353 GHz` increment: $\Delta T_{\mathrm{tSZ}}(353\;\mathrm{GHz}) = \mathbf{+607.616\;\mu\mathrm{K}}$
- Pure `kSZ` peculiar-velocity shift (isolated at `217.506 GHz`): $\Delta T_{\mathrm{kSZ}} = \mathbf{-28.183\;\mu\mathrm{K}}$ (optical-depth-free cross-relation residual `0.0`).

## 4. Literature References

1. R. A. Sunyaev & Ya. B. Zel'dovich, *Small-Scale Fluctuations of Relic Radiation*, Astrophys. Space Sci. **7** (1970) 3; *The Observations of Relic Radiation as a Test of the Nature of X-Ray Radiation from the Clusters of Galaxies*, Comm. Astrophys. Space Phys. **4** (1972) 173.
2. R. A. Sunyaev & Ya. B. Zel'dovich, *Microwave Background Radiation as a Probe of the Contemporary Structure and History of the Universe*, Annu. Rev. Astron. Astrophys. **18** (1980) 537.
3. W. Hu & J. Silk, *Thermalization and Spectral Distortions of the Cosmic Background Radiation*, Phys. Rev. D **48** (1993) 485.
4. D. J. Fixsen et al., *The Cosmic Microwave Background Spectrum from the Full COBE FIRAS Data Set*, Astrophys. J. **473** (1996) 576.
5. J. Chluba & R. A. Sunyaev, *The Evolution of CMB Spectral Distortions in the Early Universe*, Mon. Not. R. Astron. Soc. **419** (2012) 1294.
6. Planck Collaboration, *Planck Intermediate Results X: Physics of the Hot Gas in the Coma Cluster*, Astron. Astrophys. **554** (2013) A140.
