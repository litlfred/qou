# Zero-Fit `N43` Wave-4 Audit: Neutron-Star RMF Equation of State, Causality, Direct-URCA, Relativistic TOV Mass–Radius Curve & GW170817 Tidal Deformability

- **Date:** 2026-12-24
- **Track:** Nuclear Matter Extremes & Compact-Star Astrophysics (`N43` Wave-4, zero fitted parameters)
- **Lean Module:** [`folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarRMFEosAndCausality.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronStarRMFEosAndCausality.lean) (22 pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems; `0 ℝ/ℂ`, `0 [Field]`, `0 Classical`, `0 sorry`, `0` custom axioms)
- **Certified Probe & Witness:**
  - [`computations/nuclear/neutron_star_rmf_eos_tov_probe.py`](../../computations/nuclear/neutron_star_rmf_eos_tov_probe.py)
  - [`computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json`](../../computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json) (`105`-dps `python-flint` Arb saturation + `95`-dps `mpmath` cross-check + `35`-dps `flint.arb` EOS/TOV RK4, `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`, `12/12` assertions passing)

---

## 1. Executive Summary & Zero-Fit Protocol

Wave-4 pushes QOU's exact zero-fit relativistic mean-field (RMF) saturation inputs from merged PRs `#18925` and `#18928` (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`) into astrophysical neutron-star densities ($\rho = 0.5\text{--}8\,\rho_0$):
- **Derived QOU Saturation Inputs (0 nuclear fits):**
  - $\rho_0^{\mathrm{FCC}} = \sqrt{2} / (\frac{3}{2}\hbar c / m_\pi)^3 = \mathbf{0.148273\text{ fm}^{-3}}$ ($k_{F,0} = 256.451\text{ MeV}$),
  - $B_{\mathrm{sat}}^{\mathrm{QOU}} = \mathbf{16.62488\text{ MeV}}$ (`#18928` infinite $L1_0$ FCC saturation),
  - $M_N = \frac{1}{2}(m_p + m_n) = \mathbf{938.9101\text{ MeV}}$,
  - $J_{\mathrm{sym}}^{\mathrm{QOU}} = a_{\mathrm{sym,bond}}^{\infty} + a_{\mathrm{kin}}^{K1} = 17.6098 + 11.6823 = \mathbf{29.2921\text{ MeV}}$ (`#18925` canted-isovector bulk symmetry energy),
  - Touching nucleon bag radius $R_B = d_{\mathrm{FCC}}/2 \implies \alpha_{\mathrm{QMC}} = 0.908164$ (`#18928`).
- **Numerical Certification:**
  - Hugenholtz–Van Hove saturation residual across all 5 arms: **`< 1e-93`**,
  - Independent `105`-dps `flint.arb` vs `95`-dps `mpmath` (`with mp.workdps(95):`) Walecka QHD-I check: **`3.05e-92`**,
  - Four-species (`npeμ`) beta-equilibrium Euler thermodynamic residual $|(P + \varepsilon) - \rho_B \mu_n| / (\rho_B \mu_n)$: **`7.94e-19`**.

---

## 2. Zero-Fit Five-Arm Comparison: Saturation, Causality, Direct-URCA, TOV & GW170817

All five arms use the identical zero-fit QOU saturation point (`fitted_parameters = 0`, `selected = "none"`), transparently juxtaposing linear Walecka QHD-I (`M*/M_N = 0.534101`, which passed `7/7` nuclear magic numbers in `#18928`) against nonlinear scalar-response RMF arms (`Exp`, `Guichon QMC`, `ZM1`):

| Zero-Fit Arm | $M^*/M_N$ | $C_s^2$ | $C_v^2$ | $C_\rho^2$ | $K_\infty$ (MeV) | $J$ (MeV) | $L$ (MeV) | $c_s^2(8\rho_0)$ | dURCA ($\rho/\rho_0$) | $M_{\max}$ ($M_\odot$) | $R_{1.4}$ (km) | $k_{2,1.4}$ | $\Lambda_{1.4}$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| **`walecka_qhd1_zero_rho`** | `0.534101` | 363.59 | 277.83 | 0.00 | 573.09 | 19.46 | 69.54 | `0.877 < 1` | OFF | **3.010** (`+13.3σ`) | 13.47 (`+1.57σ`) | 0.0675 | **529.3** (IN) |
| **`walecka_qhd1_qou_rho`** | `0.534101` | 363.59 | 277.83 | 60.86 | 573.09 | **29.29** | 99.03 | `0.875 < 1` | **1.93** | **3.005** (`+13.2σ`) | 13.86 (`+2.16σ`) | 0.1688 | 1522.1 (stiff) |
| **`exp_nonlinear_qou_rho`** | `0.800652` | 208.60 | 99.05 | 95.90 | **273.78** | **29.29** | 79.16 | `0.613 < 1` | 2.33 | **2.036** (`-0.63σ`) | **12.61** (`+0.25σ`) | 0.0985 | **555.5** (IN) |
| **`qmc_bag_qou_rho`** | `0.804064` | 203.43 | 96.70 | 96.23 | 287.59 | **29.29** | 78.94 | `0.607 < 1` | 2.48 | **2.064** (`-0.24σ`) | **12.69** (`+0.37σ`) | 0.1063 | 617.8 |
| **`zm1_nonlinear_qou_rho`** | `0.848801` | 185.08 | 65.84 | 100.28 | **229.21** | **29.29** | 77.58 | `0.488 < 1` | 2.48 | **1.800** (`-4.01σ`) | **12.11** (`-0.53σ`) | 0.0846 | **388.8** (IN) |

**Astrophysical Comparison Benchmarks (Post-Prediction Only):**
- **PSR J0740+6620** (Fonseca et al. 2021): $M = 2.08 \pm 0.07\,M_\odot$.
- **NICER** (Miller et al. / Riley et al. 2021): $R_{1.4} = 12.45 \pm 0.65\text{ km}$.
- **GW170817** (Abbott et al. 2018): $\Lambda_{1.4} = 190^{+390}_{-120}$ (90% CI $[70, 580]$).

---

## 3. Dense-Matter Beta Equilibrium ($Y_p(\rho)$), Causality & Direct-URCA

| Arm | $Y_p(\rho_0)$ | $Y_p(2\rho_0)$ | $Y_p(4\rho_0)$ | $Y_p(8\rho_0)$ | $c_s^2(\rho_0)$ | $c_s^2(2\rho_0)$ | $c_s^2(4\rho_0)$ | $c_s^2(8\rho_0)$ |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `walecka_qhd1_zero_rho` | 0.0182 | 0.0786 | 0.1250 | 0.1384 | 0.1202 | 0.5451 | 0.7967 | 0.8770 |
| `walecka_qhd1_qou_rho` | 0.0456 | 0.1428 | 0.2075 | 0.2517 | 0.1217 | 0.5467 | 0.7970 | 0.8747 |
| `exp_nonlinear_qou_rho` | 0.0438 | 0.1163 | 0.2016 | 0.2762 | 0.0715 | 0.1957 | 0.4018 | 0.6132 |
| `qmc_bag_qou_rho` | 0.0438 | 0.1155 | 0.1989 | 0.2725 | 0.0727 | 0.2040 | 0.4104 | 0.6074 |
| `zm1_nonlinear_qou_rho` | 0.0435 | 0.1132 | 0.1965 | 0.2730 | 0.0652 | 0.1569 | 0.3073 | 0.4883 |

1. **Global Causality (`0 < c_s^2 < 1`):** Every zero-fit RMF arm remains strictly causal across the entire core density span $0.5\text{--}8\,\rho_0$, confirming the Lean theorem `qhd1_differential_sound_speed_subluminal`.
2. **Direct-URCA Cooling Threshold:** Without $\rho$-meson repulsion (`walecka_qhd1_zero_rho`), $Y_p$ plateaus at `0.1384` (below the muon-shifted direct-URCA threshold $\approx 0.140$, keeping fast direct-URCA cooling OFF). Adding QOU's derived isovector repulsion $J_{\mathrm{sym}}^{\mathrm{QOU}} = 29.29\text{ MeV}$ raises $\mu_e$ (`isovector_rho_raises_electron_mu`) and activates direct-URCA cooling at `1.93 ρ_0` (`walecka_qhd1_qou_rho`) or `2.33–2.48 ρ_0` (nonlinear arms).

---

## 4. Honest Multi-Scale Synthesis: The Finite-Nucleus vs. Neutron-Star Stiffness Diagnostic

Combining Wave-1 (`#18928`) and Wave-4 reveals a sharp, textbook-clean zero-fit structural diagnosis:
1. **Linear Walecka QHD-I** (`M*/M_N = 0.5341`, `W_SO = 796.48 MeV`) uniquely reproduces all `7/7` finite-nucleus magic numbers (`#18928`) and easily clears PSR J0740+6620 ($M_{\max} = 3.005\text{--}3.010\,M_\odot$), with bare $g_\rho = 0$ even falling inside GW170817 ($\Lambda_{1.4} = 529.3 \le 580$). However, once QOU's realistic symmetry energy $J = 29.29\text{ MeV}$ is turned on (`C_ρ^2 = 60.86`), its linear-scalar stiffness ($K_\infty = 573.1\text{ MeV}$, $L = 99.0\text{ MeV}$) inflates $R_{1.4}$ to `13.86 km` (`+2.16σ` NICER) and $\Lambda_{1.4}$ to `1522` ($2.6\times$ above GW170817's 90% upper bound `580`).
2. **Nonlinear Scalar Softening (`Exp` & `Guichon QMC`, 0 fitted parameters)** cuts $K_\infty$ to `273.8–287.6 MeV` and $L$ to `78.9–79.2 MeV`, bringing **`exp_nonlinear_qou_rho`** simultaneously within $1\sigma$ of **PSR J0740+6620** (`2.036 M_⊙`, `-0.63σ`), $1\sigma$ of **NICER** (`12.61 km`, `+0.25σ`), and the 90% CI of **GW170817** (`Λ_{1.4} = 555.5 ∈ [70, 580]`) — and `qmc_bag_qou_rho` to `2.064 M_⊙` (`-0.24σ`), `12.69 km` (`+0.37σ`), `Λ_{1.4} = 617.8`. Yet those same Yukawa-modified scalar arms gave $M^*/M_N \approx 0.80$ in `#18928` (too soft for `7/7` nuclear magic numbers).
3. **Zimanyi–Moszkowski `ZM1`** ($M_{\max} = 1.800\,M_\odot$, `-4.01σ` below PSR J0740+6620) is **doubly falsified** — by both finite-nucleus magic numbers (`#18928`) and heavy pulsars!
4. **Clear Path Forward (Boguta–Bodmer 1977 + Horowitz–Piekarewicz 2001):** Simultaneously achieving `7/7` finite-nucleus magic numbers ($M^*/M_N \approx 0.53\text{--}0.60$) AND GW170817/NICER/J0740 ($K_\infty \approx 240\text{--}280\text{ MeV}$, $L \approx 50\text{--}65\text{ MeV}$, $\Lambda_{1.4} \le 580$, $M_{\max} \ge 2.08\,M_\odot$) requires decoupling $K_\infty$ from $M^*$ via cubic/quartic scalar self-interactions $U(\sigma)$ (keeping linear Yukawa $M^* = M_N - g_s\sigma$) and decoupling $L$ from $J$ via $\omega$–$\rho$ cross-coupling $\Lambda_v$ (uniform-core EOS without an outer BPS crust shifts $R_{1.4}$ by $\sim 0.2\text{--}0.4\text{ km}$, leaving this structural hierarchy unchanged).

---

## 5. Stage-T2 Lean Formalization (`QOU.Nuclear.NeutronStarRMFEosAndCausality`)

All **22 theorems** compile cleanly over pure `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 ℝ/ℂ`, `0 [Field]`, `0 Classical`, `0 sorry`, `0` custom axioms):
- **§1 (9 theorems):** `qhd1_symmetric_thermodynamic_identity`, `qhd1_hugenholtz_van_hove_saturation`, `qhd1_npeu_thermodynamic_identity`, `beta_equilibrium_single_mu_collapse`, `neutron_star_npeu_euler_identity`, `beta_equilibrium_electron_mu_balance`, `qhd1_energy_minus_pressure_vector_cancellation`, `symmetry_slope_rho_linear_identity`, `tidal_deformability_radius_fifth_power_cleared`.
- **§2 (13 theorems):** `tidal_deformability_radius_fifth_power_eq`, `direct_urca_npe_one_ninth_threshold` ($k_{Fn} \le 2 k_{Fp} \iff Y_p \ge 1/9$), `direct_urca_muon_raises_threshold_above_one_ninth`, `isovector_rho_raises_electron_mu`, `fermi_gas_pressure_lt_energy`, `qhd1_global_pressure_lt_energy`, `qhd1_barotropic_causal_window`, `qhd1_differential_sound_speed_subluminal`, `qhd1_vector_repulsion_stiffens_eos_toward_one`, `tov_pressure_gradient_neg`, `tov_strict_steepening_over_newtonian`, `tidal_deformability_strict_antitone_in_compactness`, `isovector_rho_increases_symmetry_slope`.

---

## 6. Literature References

1. R. C. Tolman, *Static solutions of Einstein's field equations for spheres of fluid*, Phys. Rev. **55** (1939) 364–373.
2. J. R. Oppenheimer and G. M. Volkoff, *On massive neutron cores*, Phys. Rev. **55** (1939) 374–381.
3. J. D. Walecka, *A theory of highly condensed matter*, Ann. Phys. (N.Y.) **83** (1974) 491–529.
4. J. Boguta and A. R. Bodmer, *Relativistic calculation of nuclear matter and the nuclear surface*, Nucl. Phys. A **292** (1977) 413–428.
5. B. D. Serot and J. D. Walecka, *The relativistic nuclear many-body problem*, Adv. Nucl. Phys. **16** (1986) 1–327.
6. J. Zimanyi and S. A. Moszkowski, *Nuclear equation of state with derivative scalar coupling*, Phys. Rev. C **42** (1990) 1416–1421.
7. J. M. Lattimer, C. J. Pethick, M. Prakash, and P. Haensel, *Direct URCA process in neutron stars*, Phys. Rev. Lett. **66** (1991) 2701–2704.
8. C. J. Horowitz and J. Piekarewicz, *Neutron star structure and the neutron radius of $^{208}\text{Pb}$*, Phys. Rev. Lett. **86** (2001) 5647–5650.
9. T. Hinderer, *Tidal Love numbers of neutron stars*, Astrophys. J. **677** (2008) 1216–1220.
10. B. P. Abbott et al. (LIGO Scientific & Virgo Collaborations), *GW170817: Measurements of neutron star radii and equation of state*, Phys. Rev. Lett. **121** (2018) 161101.
11. E. Fonseca et al., *Refined mass and geometric measurements of the high-mass PSR J0740+6620*, Astrophys. J. Lett. **915** (2021) L12.
12. M. C. Miller et al., *The radius of PSR J0740+6620 from NICER and XMM-Newton data*, Astrophys. J. Lett. **918** (2021) L28; T. E. Riley et al., Astrophys. J. Lett. **918** (2021) L27.
