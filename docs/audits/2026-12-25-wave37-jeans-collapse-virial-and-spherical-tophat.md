# Wave-37 Audit: Zero-Fit Cosmological Structure Formation — Pre-/Post-Recombination Jeans-Mass Collapse, Exact Virial Contraction & Spherical Top-Hat Constants Bridge

- **Date:** 2026-12-25
- **Branch:** `antigravity/ew-wave37-jeans-collapse-virial-and-spherical-tophat`
- **Lean Module:** [`QOU/StandardModel/JeansCollapseVirialAndSphericalTophatBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/JeansCollapseVirialAndSphericalTophatBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean))
- **Probe:** [`computations/standard_model/jeans_collapse_virial_and_spherical_tophat_probe.py`](../../computations/standard_model/jeans_collapse_virial_and_spherical_tophat_probe.py)
- **Witness:** [`computations/standard_model/jeans-collapse-virial-and-spherical-tophat-bridge.witness.json`](../../computations/standard_model/jeans-collapse-virial-and-spherical-tophat-bridge.witness.json)
- **Free Parameters:** `0` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)

## 1. Scientific Motivation & Cross-Wave Linkage

Cosmological structure formation bridges early-universe recombination physics to the nonlinear collapse of dark-matter halos, Pop-III minihalos, and globular clusters via three exact analytical mechanisms:

1. **Virial Contraction ($R_{\mathrm{vir}} = R_{\mathrm{ta}}/2$, $\rho_{\mathrm{vir}} = 8\rho_{\mathrm{ta}}$):** A spherically symmetric overdense shell that turns around at radius $R_{\mathrm{ta}}$ with zero kinetic energy ($K_{\mathrm{ta}} = 0$, $E = U_{\mathrm{ta}}$) and virializes with $2K_{\mathrm{vir}} + U_{\mathrm{vir}} = 0$ necessarily contracts by an exact factor of $2$ in radius and $8$ in density (Peebles 1980; Padmanabhan 1993).
2. **Exact Einstein–de Sitter (EdS) Spherical Top-Hat Constants ($\Delta_{\mathrm{ta}}, \Delta_{\mathrm{vir}}, \delta_c$) & Flat-$\Lambda\mathrm{CDM}$ Bryan–Norman Curve:** Combining turnaround density contrast $\Delta_{\mathrm{ta}} = (3\pi/4)^2 = 9\pi^2/16$, background expansion $a(t_{\mathrm{coll}})^3 = 4\,a(t_{\mathrm{ta}})^3$ between $t_{\mathrm{ta}}$ and $t_{\mathrm{coll}} = 2\,t_{\mathrm{ta}}$, and the $8\times$ virial density boost gives the universal constant $\Delta_{\mathrm{vir}} = 32\,\Delta_{\mathrm{ta}} = 18\pi^2 \approx 177.653$ and linear critical collapse threshold $\delta_c = \frac{3}{5}(3\pi/2)^{2/3} \approx 1.68647$ (Gunn & Gott 1972; Press & Schechter 1974; Bryan & Norman 1998).
3. **Baryonic Jeans-Mass Collapse Across Recombination:** Immediately prior to hydrogen recombination at Wave-33's zero-fit last-scattering redshift $z_* = 1091.139$ (`#19085`), Thomson-coupled baryons and photons propagate acoustically at $c_s^{\mathrm{pre}} = c/\sqrt{3(1 + R_b)} = 0.45344\,c$; immediately after decoupling, neutral H+He gas (mean molecular weight $\mu = \frac{4}{4 - 3Y_p} = 1.226965$ from Wave-31's $Y_p = 0.246641$, `#19080`) drops to thermal sound speed $c_s^{\mathrm{post}} = \sqrt{5 k_B T_*/(3\mu m_p)} = 5.777\;\mathrm{km/s}$, triggering a cubic Jeans-mass collapse of $(c_s^{\mathrm{pre}}/c_s^{\mathrm{post}})^3 = 1.3028 \times 10^{13}\times$ directly down to the $10^4\text{–}10^6\,M_\odot$ Pop-III / globular-cluster mass floor!

Upstream zero-fit anchors consumed directly from existing certified QOU witnesses:
- Proton-anchored $q_0$ (`heavy-quark-unification-rg.witness.json`), verified to `1.25e-85` relative difference;
- Last-scattering redshift $z_* = 1091.139146$, primordial helium fraction $Y_p = 0.246641$, and baryon-to-photon momentum loading $R_b(z_*) = 0.621215$ (`saha-recombination-peebles-and-silk-damping-bridge.witness.json`, `#19085`);
- CMB temperature $T_0 = 2.72548\;\mathrm{K}$ (`blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json`, `#19056`);
- CODATA-22 / QOU SI constants $G_N$, $m_p$, $k_B$, $c$, $M_\odot$ (`#18974`, `#18978`).

## 2. Formal Verification in Lean 4.24.0 (Pure Stage-T2 `[CommRing R]`)

[`JeansCollapseVirialAndSphericalTophatBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/JeansCollapseVirialAndSphericalTophatBridge.lean) is proved over arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with **`0 sorry`**, **`0` custom axioms**, **`0 [Field]`**, **`0 Matrix`**, **`0 Classical`**, **`0 ℝ/ℂ/ℚ`**, **`0 deriv`**, **`0 s^2 = q`**, and **`0 nlinarith`**:

| Theorem | Algebraic Identity / Inequality Proved |
|---|---|
| `virial_contraction_half_radius_and_density_octet_theorem` | From $U_{\mathrm{ta}} = K_{\mathrm{vir}} + U_{\mathrm{vir}}$, $2K_{\mathrm{vir}} + U_{\mathrm{vir}} = 0$, $R_{\mathrm{ta}} U_{\mathrm{ta}} = -C$, $R_{\mathrm{vir}} U_{\mathrm{vir}} = -C$: proves $U_{\mathrm{vir}} = 2U_{\mathrm{ta}}$, $2R_{\mathrm{vir}} = R_{\mathrm{ta}}$, $R_{\mathrm{ta}}^3 = 8R_{\mathrm{vir}}^3$, and $\rho_{\mathrm{vir}} = 8\rho_{\mathrm{ta}}$. |
| `spherical_tophat_turnaround_and_virial_overdensity_18pi2_theorem` | From $16\,\Delta_{\mathrm{ta}} = 9\pi^2$, $a_{\mathrm{coll}}^3 = 4a_{\mathrm{ta}}^3$, and $\Delta_{\mathrm{vir}} = 32\,\Delta_{\mathrm{ta}}$: proves $\Delta_{\mathrm{vir}} = 18\pi^2$, $0 < \Delta_{\mathrm{ta}} < \Delta_{\mathrm{vir}}$, and Archimedes bracket $162 < \Delta_{\mathrm{vir}} < 200$ for $3 < \pi < 10/3$. |
| `spherical_tophat_linear_critical_overdensity_cube_bracket_theorem` | From $500\,\delta_c^3 = 243\pi^2$ and $\Delta_{\mathrm{vir}} = 18\pi^2$: proves exact **$\pi$-free top-hat lock $1000\,\delta_c^3 = 27\,\Delta_{\mathrm{vir}}$** and algebraic bracket $8/5 < \delta_c < 7/4$ (`8 < 5 * delta_c ∧ 4 * delta_c < 7`) from $3 < \pi < 33/10$. |
| `jeans_length_and_cubic_sound_speed_mass_collapse_theorem` | From $\lambda_J^2 G \rho = \pi c_s^2$ and $M_J = \kappa \rho \lambda_J^3$: proves $\lambda_{\mathrm{pre}}^2 c_{\mathrm{post}}^2 = \lambda_{\mathrm{post}}^2 c_{\mathrm{pre}}^2$, exact cubic collapse law $M_{\mathrm{pre}} c_{\mathrm{post}}^3 = M_{\mathrm{post}} c_{\mathrm{pre}}^3$, and strict ordering $M_{\mathrm{post}} < M_{\mathrm{pre}}$ whenever $0 < c_{\mathrm{post}} < c_{\mathrm{pre}}$. |
| `baryon_photon_pre_recombination_sound_speed_bound` | From $3(1 + R_b)\,c_s^2 = c^2$ with $R_b > 0$: proves $3 c_s^2 < c^2$, $c_s < c$, and strict baryon-loading monotonicity $R_1 < R_2 \implies c_s(R_2) < c_s(R_1)$. |
| `bryan_norman_lcdm_virial_overdensity_identity` | From $x = \Omega_m - 1 < 0$ ($0 < \Omega_m < 1$), $\Delta_c = 18\pi^2 + 82x - 39x^2$, and $\Omega_m \Delta_m = \Delta_c$: proves $\Delta_c < 18\pi^2$ strictly and positivity $\Delta_c > 0$ via exact completion-of-squares for $\pi > 3$. |

## 3. Certified 110/85-dps Numerical Results (`flint.arb` + `mpmath` + `SymPy`)

All 25 physical observables are cross-certified between independent `mpmath` (110 dps) and `flint.arb` (115 dps) engines:
- **Maximum relative difference (`flint.arb` vs `mpmath`):** `2.7344088e-110` (tolerance `1e-102`)
- **Maximum certified `flint.arb` ball radius:** `1.5938502e-114`
- **SymPy exact Stage-T2 polynomial defects:** `0/8` nonzero (`0` across all 8 identities)
- **Assertions:** `6/6` passed

### 3.1 Exact Einstein–de Sitter Spherical Top-Hat Constants

| Quantity | Exact Formula | QOU Certified Value (first 16 digits) | Literature Benchmark |
|---|---|---|---|
| Turnaround contrast $\Delta_{\mathrm{ta}}$ | $9\pi^2/16$ | `5.551652475612764` | `5.552` (Peebles 1980) |
| Virial overdensity $\Delta_{\mathrm{vir}}$ | $32\,\Delta_{\mathrm{ta}} = 18\pi^2$ | `177.6528792196085` | `177.65` ($\approx 178$, Gunn–Gott 1972) |
| Linear collapse threshold $\delta_c$ | $\frac{3}{5}(3\pi/2)^{2/3}$ | `1.686470199841145` | `1.68647` (Press–Schechter 1974) |
| Linear turnaround threshold $\delta_{\mathrm{ta}}$ | $\frac{3}{5}(3\pi/4)^{2/3}$ | `1.062409652400136` | `1.06241` (Padmanabhan 1993) |
| $\pi$-free lock $1000\,\delta_c^3 - 27\,\Delta_{\mathrm{vir}}$ | Exact `0` | Relative residual `1.41e-111` | Exact identity |

### 3.2 Bryan–Norman (1998) Flat-$\Lambda\mathrm{CDM}$ Virial Overdensity

| Epoch / Cosmology | $\Omega_m(z)$ | $\Delta_c$ (vs $\rho_{\mathrm{crit}}$) | $\Delta_m = \Delta_c/\Omega_m$ (vs $\bar\rho_m$) |
|---|---|---|---|
| Planck 2018 ($z = 0$) | `0.313772` | `103.0168` | `328.3171` |
| Canonical $\Omega_m = 0.315$ ($z = 0$) | `0.315000` | `103.1831` | `327.5654` |
| Canonical $\Omega_m = 0.300$ ($z = 0$) | `0.300000` | `101.1429` | `337.1429` |
| Planck 2018 ($z = 1$) | `0.785313` | `158.2510` | `201.5134` |
| Planck 2018 ($z = 2$) | `0.925069` | `171.2895` | `185.1641` |
| Planck 2018 ($z = 10$, EdS limit) | `0.998360` | `177.5183` | `177.8099` ($\to 18\pi^2$) |

### 3.3 Pre-/Post-Recombination Jeans-Mass Collapse at Wave-33 $z_* = 1091.139$ ($T_* = 2976.60\;\mathrm{K}$)

| Observable | Pre-Recombination ($z_*^+$) | Post-Recombination ($z_*^-$) | Ratio / Scale |
|---|---|---|---|
| Sound speed $c_s$ | `1.35938e8 m/s` (`0.45344 c`) | `5777.12 m/s` (`1.9270e-5 c`) | `23530.34×` drop |
| Jeans wavelength $\lambda_J$ | `559.28 Mpc` (comoving) | `21.763 pc` (physical) | `23530.34×` drop |
| Total-matter Jeans mass $M_J^{\mathrm{tot}} = \frac{\pi}{6}\rho_m \lambda_J^3$ | `3.619e18 M_sun` | **`2.778e5 M_sun`** | **`1.3028e13×` collapse** |
| Baryon-in-DM Jeans mass $\frac{\pi}{6}\rho_b \lambda_J^3$ | `5.687e17 M_sun` | **`4.365e4 M_sun`** | **`1.3028e13×` collapse** |
| Pure baryonic Jeans mass (diam / sphere) | — | **`7.008e5` / `5.607e6 M_sun`** | Pop-III / globular-cluster floor |

## 4. Literature References

1. J. E. Gunn & J. R. Gott III, *On the Infall of Matter into Clusters of Galaxies and Some Effects on Their Evolution*, Astrophys. J. **176** (1972) 1.
2. W. H. Press & P. Schechter, *Formation of Galaxies and Clusters of Galaxies by Self-Similar Gravitational Condensation*, Astrophys. J. **187** (1974) 425.
3. P. J. E. Peebles, *The Large-Scale Structure of the Universe*, Princeton University Press (1980).
4. G. L. Bryan & M. L. Norman, *Statistical Properties of X-Ray Clusters: Analytic and Numerical Comparisons*, Astrophys. J. **495** (1998) 80.
5. R. Barkana & A. Loeb, *In the Beginning: The First Sources of Light and the Reionization of the Universe*, Phys. Rep. **349** (2001) 125.
6. S. Weinberg, *Cosmology*, Oxford University Press (2008), Chapters 6 & 8.
