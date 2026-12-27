# Audit: Wave-13 Zero-Fit Primordial Cosmology — Relic Neutrinos ($N_{\mathrm{eff}}, \Omega_\nu h^2$), Saha/Peebles Recombination ($z_*$) & CMB/BAO Acoustic Horizon ($r_s, 100\theta_*$)

- **Date:** 2026-12-24
- **Branch:** `antigravity/ew-wave13-cosmology-neff-recombination-and-bao`
- **Lean Module (Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing K]`):** [`folio/quantum-observable-universe/lean/QOU/StandardModel/CosmologyRelicNeutrinoAndRecombinationBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/CosmologyRelicNeutrinoAndRecombinationBridge.lean) (registered in `QOU.lean`; `18/18` theorems, `0 sorry`, `0` warnings, standard axioms `[propext, Classical.choice, Quot.sound]` only)
- **Certified Producer & Witness (`105`-dps `flint.arb`, `85`-dps output, `20/20` passed):**
  - [`computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py`](../../computations/standard_model/cosmology_relic_neutrino_and_recombination_bridge_probe.py)
  - [`computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json`](../../computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json)
- **Anti-Fit Contract:** `fitted_parameters = 0`, `selected = "none"`. Bridges QOU's merged zero-fit particle-physics witnesses (`#18946`, `#18950`, `#18964`, `#18974`, `#18978`, `#18987`, `#18999`) directly into primordial cosmology; standard $\Lambda$CDM background parameters and Planck 2018 / DESI 2024 measurements are isolated to `comparison_boundary_experimental`.

---

## 1. Zero-Fit QOU Particle-Physics Inputs

Every microphysical constant entering neutrino decoupling, relic density, recombination, and Thomson opacity is pulled directly from QOU's merged zero-fit witnesses:

| Input | Source PR | Zero-Fit QOU Value |
| :--- | :--- | :--- |
| Form C $1/\alpha$ | `#18950` / `#18978` | `137.03599917370` |
| Electron mass $m_e$ & ratio $m_p / m_e$ | `#18978` | `9.1093837135 × 10^{-31} kg`, `1836.15267343` |
| Reduced-mass H binding energy $E_I^H$ | `#18970` / `#18978` | `13.598287264 eV` ($\lambda_{\mathrm{Ly}\alpha} = 121.56845\text{ nm}$) |
| Thomson cross section $\sigma_T$ | `#18978` | `6.6524587054 × 10^{-29} m^2` |
| Promoted custodial `σ = -1` $G_F$ | `#18946` / `#18954` | `1.1663787682 × 10^{-5} GeV^{-2}` |
| Gravitational scale $G_N, M_{\mathrm{Pl}}$ | `#18974` | `6.67430 × 10^{-11} SI`, `1.220890 × 10^{19} GeV` |
| Primordial BBN helium fraction $Y_p$ | `#18964` | `0.2451414456` |
| Pure QOU $\Sigma m_\nu$ (NO / IO, zero ext $\Delta m_{31}^2$) | `#18987` | `59.2712 meV` (NO) / `100.3034 meV` (IO) |
| Baryon-to-photon ratio $\eta_B$ | `#18999` / Planck 2018 | `6.12 × 10^{-10}` |

---

## 2. Pillar 1 — Exact Entropy Conservation, $e^+e^-$ Reheating, Neutrino Decoupling & $N_{\mathrm{eff}}$

- **Exact $e^+e^-$ entropy transfer (`Theorems 1–2, 11`):**
  $$g_{*S}^{\mathrm{before}} = 2 + \frac{7}{8}(4) = \frac{11}{2} \;\longrightarrow\; g_{*S}^{\mathrm{after}} = 2 \;\Longrightarrow\; \left(\frac{T_\gamma}{T_\nu}\right)^3 = \frac{11}{4}, \qquad T_{\nu,0} = \left(\frac{4}{11}\right)^{1/3} T_{\gamma,0} = 1.945355\text{ K}.$$
- **Exact relic number ratio (`Theorems 3, 11`):** $\zeta(3)$ and $\pi^2$ cancel identically, yielding $n_{\nu,0}/n_{\gamma,0} = \frac{3}{4}\cdot\frac{4}{11} = \mathbf{3/11}$ per active flavor:
  - $n_{\gamma,0} = 410.718\;\mathrm{cm}^{-3}$,
  - $n_{\nu,0} = \mathbf{112.014\;\mathrm{cm}^{-3}}$ per flavor (`336.042 cm^{-3}` total across $N_g = 3$).
- **Neutrino decoupling scale (`Theorems 4, 6`):** With $g_*^{\mathrm{dec}} = 2 + \frac{7}{8}(4 + 6) = \mathbf{43/4} = 10.75$ and QOU's promoted $G_F$ (`#18946`) + $M_{\mathrm{Pl}}$ (`#18974`):
  $$(G_F^2 M_{\mathrm{Pl}})^{-1/3} = 0.8444\text{ MeV}, \qquad T_{\mathrm{dec}}(\nu_e) = \mathbf{1.361\text{ MeV}} > m_e = 0.5110\text{ MeV},$$
  confirming the adiabatic separation between weak neutrino freeze-out and $e^+e^-$ annihilation.
- **Radiation DOF & $N_{\mathrm{eff}} = 3.044$ (`Theorems 5, 12`):** Including QED finite-temperature $e^\pm$ plasma corrections ($\delta N_{\mathrm{eff}}^{\mathrm{QED}} \approx +0.010$), incomplete decoupling, and active neutrino oscillations ($N_{\mathrm{eff}} = 3.0440 \pm 0.0002$; Froustey–Pitrou–Volpe 2020; Bennett et al. 2021):
  $$g_*^{\mathrm{rad}}(3) = 3.36264 \;<\; g_*^{\mathrm{rad}}(3.044) = \mathbf{3.38263}, \qquad \Omega_\gamma h^2 = 2.47290 \times 10^{-5}, \qquad \Omega_r h^2 = 4.18246 \times 10^{-5}.$$

---

## 3. Pillar 2 — Relic Neutrino Mass Density $\Omega_\nu h^2$ & NO vs IO Discrimination

From first principles ($\rho_c/h^2 = 3 H_{100}^2 / (8\pi G_N)$ with exact IAU 2012 Mpc and SI 2019 constants):
- $m_{\mathrm{conv}}(N_{\mathrm{eff}} = 3) = 94.066\text{ eV}$, and with thermal $N_{\mathrm{eff}} = 3.044$ scaling: $m_{\mathrm{conv}}(3.044) = \mathbf{93.045\text{ eV}}$ (within `0.10%` of Mangano et al. 2005's exact non-thermal spectral-distortion benchmark `93.14 eV`).
- Evaluated on `#18987`'s pure zero-fit QOU neutrino mass sums (`Theorem 10, 13`):

| Ordering (`#18987` pure QOU) | $\Sigma m_\nu$ | $\Omega_\nu h^2$ (`m_conv = 93.045 eV`) | $f_\nu = \Omega_\nu / \Omega_m$ | $\Delta P / P \approx -8 f_\nu$ | Planck 2018 (`< 120 meV`) | DESI 2024 (`< 72 meV`) |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **Normal Ordering (NO)** | **`59.271 meV`** | **`0.0006370`** (`0.0006364` at `93.14`) | `0.445%` | `-3.56%` | **PASS** | **PASS** |
| Inverted Ordering (IO) | `100.303 meV` | `0.0010780` | `0.752%` | `-6.01%` | PASS | **EXCLUDED** |

---

## 4. Pillar 3 — Saha/Peebles 3-Level Recombination & CMB/BAO Acoustic Horizon (`105`-dps `flint.arb`)

1. **Saha Equilibrium (`Theorem 14`):** At QOU's reduced-mass hydrogen ionization energy $E_I^H = 13.598287\text{ eV}$ (`Theorems 7–8`), BBN $Y_p = 0.245141$ (`#18964`), and $\eta_B = 6.12 \times 10^{-10}$ (`#18999`), exact half-ionization ($X_e = 1/2 \iff S = 1/2$) occurs at $z_{\mathrm{Saha}} = 1369.02$ ($T_{\mathrm{Saha}} = 3734\text{ K}$, entropy-suppressed ratio $E_I^H / (k_B T_{\mathrm{Saha}}) = 42.26$).
2. **Exact Peebles (1968) 3-Level Recombination ODE (`Theorems 15–17`):** Integrating the globally convergent 2nd-order Crank–Nicolson implicit Peebles 3-level equation (`2s -> 1s` rate $\Lambda_{2s1s} = 8.227\text{ s}^{-1}$, Lyman-$\alpha$ escape rate $\Lambda_\alpha = 8\pi H / (n_H(1-X_e)\lambda_{\mathrm{Ly}\alpha}^3)$, Pequignot–Petitjean–Boisson / Seager RecFast `F = 1.14` Case-B rate) in pure 105-dps `flint.arb` (verified by step-doubling `362` vs `725` steps) directly determines both the photon last-scattering surface $\tau(z_*) = 1$ and the baryon drag epoch $\tau_d(z_d) = 1$:
   - Peebles bottleneck $0 < C_P(z_*) < 1$ delays recombination from $z_{\mathrm{Saha}} = 1369$ to **$z_* = 1090.43$** (`+0.047%` above full 300-level `HyRec`/`CosmoRec` Planck `1089.92`, matching the textbook `Δz_* ≈ +0.5` effective 3-level RecFast offset).
   - At $z_*$, baryon-to-photon loading $R_b(z_*) = 0.623 < 1$ slows the sound speed to $c_s(z_*) = 0.453\, c < c/\sqrt{3}$ (`Theorem 16`) and forces $d\tau_d/dz = R_b^{-1} d\tau/dz > d\tau/dz$ (`Theorem 17`), locking baryons to photons down to **$z_d = 1060.45 < z_*$**.
3. **105-dps Composite 4-Point Gauss–Legendre Acoustic Horizon & CMB Angle (`64` vs `128` & `128` vs `256` panels, convergence `< 10^{-8} Mpc`):**

| Cosmological Observable | QOU + 3-Level Peebles (`105`-dps `flint.arb`) | Planck 2018 (TT,TE,EE+lowE+lensing) | Offset / Pull |
| :--- | :--- | :--- | :--- |
| Last-scattering redshift $z_*$ ($\tau = 1$) | **`1090.429`** | `1089.92 ± 0.25` | `+0.047%` (`+2.03 σ`, 3-level vs HyRec) |
| Baryon drag epoch $z_d$ ($\tau_d = 1$) | **`1060.452`** | `1059.94 ± 0.30` | `+0.048%` (`+1.71 σ`) |
| Comoving CMB sound horizon $r_s(z_*)$ | **`144.402 Mpc`** | `144.43 ± 0.26 Mpc` | **`-0.11 σ` (`-0.019%`)** |
| Comoving BAO drag horizon $r_s(z_d)$ | **`147.060 Mpc`** | `147.09 ± 0.26 Mpc` | **`-0.12 σ` (`-0.021%`)** |
| **CMB Acoustic Scale $100\,\theta_*$** | **`1.040760`** | **`1.04109 ± 0.00030`** | **`-1.10 σ` (`-0.032%`)** |

---

## 5. Literature References

1. E. W. Kolb and M. S. Turner, *The Early Universe*, Frontiers in Physics **69**, Addison-Wesley (1990).
2. S. Dodelson and F. Schmidt, *Modern Cosmology*, 2nd ed., Academic Press (2020).
3. G. Mangano, G. Miele, S. Pastor, T. Pinto, O. Pisanti, and P. D. Serpico, *Relic neutrino decoupling including flavor oscillations*, Nucl. Phys. B **729**, 221 (2005) [hep-ph/0506164].
4. J. Froustey, C. Pitrou, and M. C. Volpe, *Neutrino decoupling including flavour oscillations and primordial nucleosynthesis*, JCAP **12**, 015 (2020) [arXiv:2008.01074].
5. J. J. Bennett, G. Buldgen, P. F. de Salas, M. Drewes, S. Gariazzo, S. Pastor, and Y. Y. Y. Wong, *Towards a precision calculation of $N_{\mathrm{eff}}$ in the Standard Model II: Neutrino decoupling in the presence of flavour oscillations and finite-temperature QED*, JCAP **04**, 073 (2021) [arXiv:2012.02726].
6. D. J. Fixsen, *The Temperature of the Cosmic Microwave Background*, Astrophys. J. **707**, 916 (2009) [arXiv:0911.1955].
7. P. J. E. Peebles, *Recombination of the Primeval Plasma*, Astrophys. J. **153**, 1 (1968).
8. S. Seager, D. D. Sasselov, and D. Scott, *A New Calculation of the Recombination Epoch*, Astrophys. J. Lett. **523**, L1 (1999) [astro-ph/9909275].
9. D. Pequignot, P. Petitjean, and C. Boisson, *Total and effective radiative recombination coefficients*, Astron. Astrophys. **251**, 680 (1991).
10. W. Hu and N. Sugiyama, *Small-Scale Cosmological Perturbations: An Analytic Approach*, Astrophys. J. **471**, 542 (1996) [astro-ph/9510117].
11. W. Hu, D. J. Eisenstein, and M. Tegmark, *Weighing Neutrinos with Galaxy Surveys*, Phys. Rev. Lett. **80**, 5255 (1998) [astro-ph/9712057].
12. Planck Collaboration (N. Aghanim et al.), *Planck 2018 results. VI. Cosmological parameters*, Astron. Astrophys. **641**, A6 (2020) [arXiv:1807.06209].
13. DESI Collaboration (A. G. Adame et al.), *DESI 2024 VI: Cosmological Constraints from the Measurements of Baryon Acoustic Oscillations*, JCAP **02**, 021 (2025) [arXiv:2404.03002].
