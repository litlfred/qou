# Wave-33 Audit: Zero-Fit Cosmological Hydrogen Recombination (`Saha` + `Peebles` $2s\to 1s$ Bottleneck), Last-Scattering Redshift $z_*$, and CMB Silk Photon-Diffusion Damping Bridge

**Date:** 2026-12-24
**Branch:** `antigravity/ew-wave33-saha-recombination-peebles-and-silk-damping`
**Lean Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/SahaRecombinationPeeblesAndSilkDampingBridge.lean`
**Probe & Witness:**
- `computations/standard_model/saha_recombination_peebles_and_silk_damping_probe.py`
- `computations/standard_model/saha-recombination-peebles-and-silk-damping-bridge.witness.json`

## 1. Executive Summary

Wave-33 establishes a zero-fit (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) algebraic and 110/85-dps certified cosmological recombination and CMB photon-diffusion damping bridge fusing QOU's Form C hydrogen ionization energy $E_I^H = \frac{1}{2}\alpha^2 m_e c^2 \frac{m_p}{m_p + m_e} = 13.598287\;\mathrm{eV}$ and Thomson cross section $\sigma_T = 6.652459 \times 10^{-29}\;\mathrm{m}^2$ (`#18978`), COBE/FIRAS $T_0 = 2.72548\;\mathrm{K}$ (`#19056`), `#19004` radiation/acoustic background, and primordial helium $Y_p$ from BBN (`#18964` and Wave-31 `#19080`):

1. **Saha Equilibrium vs 3-Level Peebles $2s \to 1s$ Bottleneck Recombination:**
   - Exact Saha half-ionization ($X_e = 1/2 \iff S = 1/2$) occurs at $z_{\mathrm{Saha}} = 1368.93$ ($E_I^H / (k_B T_{\mathrm{Saha}}) = 42.26 \gg 1$ due to the $\eta_B \sim 6 \times 10^{-10}$ photon-to-baryon entropy excess).
   - Solving the 3-level Peebles (1968) ODE ($2s \to 1s$ two-photon decay $\Lambda_{2s} = 8.227\;\mathrm{s}^{-1}$ + Lyman-$\alpha$ redshifting escape $\Lambda_\alpha$ vs $n = 2$ photoionization $\beta_2$) via 110-dps Crank–Nicolson + Newton yields a strong Peebles inhibition factor $C_P(z_*) = 0.02143 < 1$ (`97.9%` bottleneck delay), shifting optical depth $\tau(z_*) = 1$ down from $z_{\mathrm{Saha}} = 1368.9$ to **$z_* = 1091.13$** (`+0.12%` vs Planck 2018 `1089.80 ± 0.21`; `230 vs 460` step convergence `0.027`) with visibility peak $z_{\mathrm{vis}} = 1080$.
2. **Exact Kaiser–Silk Photon-Diffusion Weight & Visibility-Averaged CMB Damping Tail:**
   - Proves the universal algebraic two-sided bound on the Kaiser (1983) / Hu–Sugiyama (1995) diffusion weight $W(R) = \frac{15 R^2 + 16(1 + R)}{90(1 + R)^2}$ (quadrupole + linear polarization):
     $$\frac{88}{675} \le W(R) \le \frac{8}{45} \qquad \forall R \ge 0,$$
     via the exact sum-of-squares identity $1350(1 + R)^2 W(R) - 176(1 + R)^2 = (7 R - 8)^2 \ge 0$ (minimum uniquely at $R = 8/7$, radiation limit $W(0) = 8/45$; at $z_*$, $R_* \approx 0.62$, $W(R_*) = 0.13412$).
   - Sharp last-scattering surface (`Y_p = 0.246641`, Wave-31 `#19080`): $k_D(z_*) = 0.14148\;\mathrm{Mpc}^{-1}$ (`r_D(z_*) = 22.205 Mpc`, $\ell_D(z_*) = 1965.8$), matching Planck 2018's $k_D \approx 0.141\;\mathrm{Mpc}^{-1}$ and $r_s(z_*) = 144.34\;\mathrm{Mpc}$ (Planck `144.43 ± 0.26 Mpc`, $\ell_A = 302.40$).
   - Exact Hu–Sugiyama / Weinberg visibility-averaged exponential damping envelope $\mathcal{D}(k) = \frac{\int g(z) e^{-k^2 / k_D^2(z)} dz}{\int g(z) dz} = e^{-1}$ yields $k_D^{\mathrm{vis}} = 0.11763\;\mathrm{Mpc}^{-1}$, $r_D^{\mathrm{vis}} = 26.706\;\mathrm{Mpc}$, and $\ell_D^{\mathrm{vis}} = 1634.45 = 5.405\,\ell_A$ (exact distance-free lock $r_D \ell_D = r_s \ell_A$ certified to `< 1e-105`).
3. **BBN `#19080` → CMB High-$\ell$ Silk Damping Bridge ($\partial r_D / \partial Y_p > 0$, $\partial \ell_D / \partial Y_p < 0$):**
   - Sweeping across all 4 QOU primordial helium arms ($Y_p \in \{0.24103, 0.24417, 0.24664, 0.25888\}$) certifies strict monotonicity: higher $Y_p$ reduces free electrons $n_H = (1 - Y_p) n_b$, lengthens the Thomson mean free path $\lambda_T$, enlarges $r_D$, and lowers $\ell_D$. Moving from Wave-31 $N_{\mathrm{eff}} = 3.044$ ($Y_p = 0.24664$) to sterile $N_\nu = 4$ ($Y_p = 0.25888$) shifts $\Delta r_D^{\mathrm{vis}} = +0.0882\;\mathrm{Mpc}$ and $\Delta \ell_D^{\mathrm{vis}} = -5.37$ ($\Delta \ell_D(z_*) = -7.01$).

## 2. Stage-T2 Lean Formalization (`SahaRecombinationPeeblesAndSilkDampingBridge.lean`)

All 6 theorems are formalized over an arbitrary `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` with `0 sorry`, `0` custom axioms, `0 Field`, `0 Matrix`, `0 Classical`, `0 ℝ`/`ℂ`/`ℚ`, and `0 deriv`:

| Theorem | Algebraic Content Proved |
| :--- | :--- |
| `saha_equilibrium_positive_root_uniqueness_half_lock_and_monotonicity` | `0 < X_e < 1`, positive-root uniqueness, exact half-ionization lock `2 X_e = 1 ↔ 2 S = 1`, and strict `S`-monotonicity |
| `peebles_c_factor_contraction_and_recombination_delay` | `0 < C_P < 1`, strict rate contraction `C_P R_B < R_B`, and strict `Λ_2s`-monotonicity |
| `saha_photon_to_baryon_entropy_shift_theorem` | From `η_B e_x = K_0 > η_B e_40` and `x kT = E_I` (`40 < x`), proves `40 kT < E_I` |
| `helium_fraction_free_electron_reduction_and_silk_damping_monotonicity` | `Y₁ < Y₂ → n_H2 < n_H1 ∧ λ_T1 < λ_T2 ∧ r_D1 < r_D2` (`∂r_D/∂Y_p > 0`) |
| `kaiser_silk_diffusion_weight_and_radiation_limit` | `W(0) = 8/45`, exact SOS lower bound `1350(1+R)²W - 176(1+R)² = (7R - 8)² ≥ 0` (`88/675 ≤ W ≤ 8/45`) |
| `silk_damping_multipole_angular_diameter_lock` | Exact distance-free lock `r_D * l_D = r_s * l_A` and `r_D < r_s → l_A < l_D` |

## 3. Certified 110/85-dps Numerical Results Across 4 QOU Helium Arms (`selected = "none"`)

| QOU Primordial Helium Arm | $Y_p$ | $z_{\mathrm{Saha}}$ | $z_*(\tau=1)$ | $C_P(z_*)$ | $k_D(z_*)$ ($\mathrm{Mpc}^{-1}$) | $\ell_D(z_*)$ | $r_D^{\mathrm{vis}}$ (Mpc) | $\ell_D^{\mathrm{vis}}$ | $r_s(z_*)$ (Mpc) | $\ell_A$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `QOU_18964_ReebCoester_N3` | `0.241026` | `1369.18` | `1090.91` | `0.02144` | `0.14171` | `1968.98` | `26.666` | `1636.88` | `144.363` | `302.36` |
| `QOU_18964_AME2020_N3` | `0.244174` | `1369.04` | `1091.03` | `0.02143` | `0.14158` | `1967.20` | `26.688` | `1635.52` | `144.352` | `302.38` |
| `QOU_Wave31_19080_ReebCoester_Neff3p044` | `0.246641` | `1368.93` | `1091.13` | `0.02143` | `0.14148` | `1965.79` | `26.706` | `1634.45` | `144.343` | `302.40` |
| `QOU_Wave31_19080_Nnu4_Sterile` | `0.258880` | `1368.38` | `1091.64` | `0.02140` | `0.14098` | `1958.79` | `26.794` | `1629.08` | `144.299` | `302.50` |

**Independent Verification Metrics:**
- `flint.arb` (115 dps) vs `mpmath` (110 dps) across all 20 cross-certified observables: `max_rel_diff = 4.48 × 10⁻¹¹⁰`, `max_flint_rel_radius = 7.31 × 10⁻¹¹⁰`.
- Peebles Crank–Nicolson convergence (`230 vs 460` steps): $\Delta z_* = 0.0266$.
- SymPy Stage-T2 polynomial defects: `0 / 8`.
- `6 / 6` assertions PASS.

## 4. References

1. **Peebles, P. J. E.** (1968), *Recombination of the Primeval Plasma*, ApJ **153**, 1.
2. **Zel'dovich, Ya. B., Kurt, V. G., & Sunyaev, R. A.** (1969), *Recombination of Hydrogen in the Hot Model of the Universe*, Sov. Phys. JETP **28**, 146.
3. **Silk, J.** (1968), *Cosmic Black-Body Radiation and Galaxy Formation*, ApJ **151**, 459.
4. **Kaiser, N.** (1983), *Small-angle anisotropy of the microwave background radiation in the adiabatic theory*, MNRAS **202**, 1169 (`16/15` quadrupole + polarization factor).
5. **Hu, W. & Sugiyama, N.** (1995), *Anisotropies in the Cosmic Microwave Background: An Analytic Approach*, ApJ **444**, 489.
6. **Pequignot, D., Petitjean, P., & Boisson, C.** (1991), *Total and effective radiative recombination coefficients*, A&A **251**, 680.
7. **Weinberg, S.** (2008), *Cosmology*, Oxford University Press, Ch. 2.3 & Ch. 7.1.
8. **Planck Collaboration** (2020), *Planck 2018 results. VI. Cosmological parameters*, A&A **641**, A6 (`z_* = 1089.80 ± 0.21`, `r_s = 144.43 ± 0.26 Mpc`).
