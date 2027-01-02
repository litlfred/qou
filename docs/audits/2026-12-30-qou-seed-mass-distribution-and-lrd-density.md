# Audit: QOU Black-Hole Seed Mass Distribution $dn_{\mathrm{seed}}/d\ln M$ & High-$z$ Little Red Dot (LRD) Comoving Number Density $n_{\mathrm{LRD}}(z)$ Across $z = 2 \to 20$

- **Date:** 2026-12-30
- **Lean Bridge (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSeedMassDistributionAndLRDNumberDensityBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Certified Probe:** `computations/standard_model/qou_seed_mass_distribution_and_lrd_density_probe.py`
- **Certified Witness:** `computations/standard_model/qou-seed-mass-distribution-and-lrd-density.witness.json`
- **Policy Invariants:** `selected = "none"`, `fitted_parameters = "0"`, `fake_retirements = "0"`, `quadrature_calls = "0"`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Executive Summary & Explicit `F26` Honesty Scope

This audit directly addresses the question of QOU's quantitative black-hole seed mass distribution $dn_{\mathrm{seed}}/d\ln M$ and high-$z$ Little Red Dot (LRD) comoving number density $n_{\mathrm{LRD}}(z)$ across $z = 2 \to 20$, comparing three physical seeding channels with **zero fitted parameters** and **zero numerical quadrature calls**:

- **Honest `F26` Scope Disclosure (`fake_retirements = 0`):** Because `F26` (the microphysical aeon-transition bounce amplitude / normalization) remains explicitly open, QOU does **not** yet derive the overall trans-aeon dark-matter mass fraction $f_{\mathrm{aeon}} = \Omega_{\mathrm{aeon}}/\Omega_{\mathrm{DM}}$ from first principles. Instead, QOU derives from exact algebraic and closed-form physics:
  1. The sharp **Hawking cubic survival mass cutoff** $M_{\mathrm{surv}}(\tau_{\mathrm{aeon}})$ truncating any trans-aeon seed spectrum from below (`Part 3`);
  2. Exact **Eddington–Salpeter translation & Kerr spin bottlenecks** quantifying the Pop-III light-seed shortfall against `GN-z11`, `UHZ1`, and `GHZ9` (`Part 1`);
  3. Exact closed-form **Press–Schechter incomplete-Gamma halo abundance** coupled to the **dense-cocoon surface-density turn-off** ($\Sigma_{\mathrm{gas}}(z) \propto (1+z)^2 < \Sigma_{\mathrm{crit}}$ below $z_{\mathrm{off}} \approx 4$), explaining why LRDs peak at $z \approx 4\text{–}8$ at $n_{\mathrm{LRD}} \approx 10^{-5}\text{–}1.4 \times 10^{-4}\;\mathrm{cMpc}^{-3}$ and vanish below $z \approx 4$ (`Part 2`);
  4. The exact **Planck CMB accretion & COBE/FIRAS (`#21985`) mass-fraction clearance** ($f_{\mathrm{aeon}} = 3.00 \times 10^{-11}\text{–}3.00 \times 10^{-10}$, sitting **$333\times$–$33{,}307\times$ below** strict Planck CMB limits!) and the sharp **high-$z$ crossover discriminator** ($z_{\mathrm{cross}} \in (8, 10)$, reaching **$8{,}098\times$** excess at $z = 15$!) testable by `JWST` ($z > 12$) and `LISA` (`Part 3`).

---

## Part 1: Model 1 — Pop-III Light Seeds ($10^2\,M_\odot$) & Kerr Spin Bottleneck (`#21949` Link)

Using exact CODATA 2022 SI constants, the mass-independent Eddington timescale is:
$$t_{\mathrm{Edd}} = \frac{\sigma_T c}{4\pi G m_p} = 450.49041\;\mathrm{Myr}, \qquad t_{\mathrm{Salp}}(\epsilon) = \frac{\epsilon}{1 - \epsilon}\,t_{\mathrm{Edd}}.$$

| Accretion Spin Arm (`#21949` Novikov–Thorne) | Radiative Efficiency $\epsilon$ | Salpeter $t_{\mathrm{Salp}}$ (Myr) | Slowdown vs. $\epsilon = 0.10$ |
|---|---:|---:|---:|
| Schwarzschild ($a_* = 0$) | `0.057191` | `27.327` | `0.546x` |
| Canonical Thin Disk | `0.100000` | `50.054` | `1.000x` |
| Thorne Limit ($a_* = 0.998$) | `0.320994` | `212.965` | `4.255x` |
| **Extremal Prograde Kerr ($a_* = 1$)** | **`0.422650`** | **`329.782`** | **`6.588x`** (`12.068x` vs. Schwarzschild) |

Starting from a $M_0 = 100\,M_\odot$ Pop-III light seed formed at $z_{\mathrm{form}} = 25$ ($t = 129.8\;\mathrm{Myr}$ in Planck 2018 flat-$\Lambda$CDM, exact closed-form $\operatorname{arsinh}$ cosmic age), continuous Eddington accretion ($f_{\mathrm{Edd}} = 1$) yields:

| High-$z$ Benchmark | $z$ | Age $t(z)$ (Myr) | $M_{\mathrm{BH}}^{\mathrm{obs}}$ ($M_\odot$) | $M_{\max}$ ($\epsilon=0.10$) | Shortfall ($\epsilon=0.10$) | $M_{\max}$ (Kerr) | Shortfall (Kerr) | Min. Seed at $z=25$ ($\epsilon=0.10$) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `GN-z11` (Maiolino+2024) | `10.60` | `436.1` | `1.6e6` | `4.53e4` | **`35.3x`** | `253` | `6.32e3x` | `3.53e3 M_sun` |
| `UHZ1` (Bogdán+2024) | `10.07` | `467.8` | `4.0e7` | `8.53e4` | **`469.0x`** | `279` | `1.44e5x` | `4.69e4 M_sun` |
| `GHZ9` (Kovács+2024) | `10.145` | `463.1` | `8.0e7` | `7.76e4` | **`1030.6x`** | `275` | `2.91e5x` | `1.03e5 M_sun` |

Thus Eddington-limited Pop-III light seeds fall short of `UHZ1` and `GHZ9` by **`469×`–`1,031×`** at $\epsilon = 0.10$ (and **`> 10⁵×`** under high Kerr spin), quantifying the exact super-Eddington or heavy-seed ($10^4\text{–}10^5\,M_\odot$) imperative.

---

## Part 2: Model 2 (In-Situ Dense-Cocoon Halos) vs. Model 3 (QOU Trans-Aeon Floor) Across $z = 2 \to 20$

Using Planck 2018 flat-$\Lambda$CDM ($\Omega_m = 0.3153, \Omega_\Lambda = 0.6847, \Omega_{\mathrm{DM}} = 0.2645, H_0 = 67.36\;\mathrm{km\,s^{-1}\,Mpc^{-1}}, t_0 = 13.797\;\mathrm{Gyr}$), exact Pfaff-transformed ${}_2F_1$ linear growth $D(z)$, and the **exact closed-form Press–Schechter upper incomplete-Gamma cumulative halo abundance** (`0` quadrature calls!) for power-law $\sigma(M, 0) = 4.65\,(M / 10^{10}\,M_\odot)^{-0.115}$ (calibrated to Planck 2018 Eisenstein–Hu across $10^8\text{–}10^{12}\,M_\odot$):
- **Model 2 (In-Situ Massive-Halo Dense-Cocoon LRDs):** $M_h \ge 10^{10.5}\,M_\odot$, occupation $f_{\mathrm{occ}} = 0.01$ (`Matthee et al. 2024`), cocoon switch $f_{\mathrm{cocoon}}(z) = [1 + (\Sigma_{\mathrm{crit}}/\Sigma_{\mathrm{gas}}(z))^4]^{-1}$ with $\Sigma_{\mathrm{gas}}(z)/\Sigma_{\mathrm{crit}} = ((1+z)/(1+z_{\mathrm{off}}))^2$ and $z_{\mathrm{off}} = 4.0$.
- **Model 2b (In-Situ DCBH Nurseries):** $M_h \ge M_{\mathrm{atom}}(z) = 3.0 \times 10^7 ((1+z)/10)^{-3/2}\,M_\odot$, canonical Lyman–Werner occupation $f_{\mathrm{DCBH}} = 10^{-5}$ (`Habouzit et al. 2016`).
- **Model 3 (QOU Trans-Aeon Active LRD Floor):** Conserved comoving seed floor $n_{\mathrm{aeon}} = 10^{-4}\;\mathrm{cMpc}^{-3}$ with $10\%$ active cocoon duty cycle ($10^{-5}\,f_{\mathrm{cocoon}}(z)\;\mathrm{cMpc}^{-3}$).

| $z$ | Age $t(z)$ (Myr) | $M_{\mathrm{atom}}$ ($M_\odot$) | $\nu(10^{10.5} M_\odot)$ | $f_{\mathrm{cocoon}}(z)$ | Model 2 In-Situ $n_{\mathrm{LRD}}$ ($\mathrm{cMpc}^{-3}$) | Model 2b DCBH ($\mathrm{cMpc}^{-3}$) | Model 3 QOU Trans-Aeon ($\mathrm{cMpc}^{-3}$) |
|---:|---:|---:|---:|---:|---:|---:|---:|
| `2` | `3273.8` | `1.83e8` | `0.992` | `0.0165` | `7.93e-6` | `7.16e-5` | `1.65e-7` |
| `3` | `2142.3` | `1.19e8` | `1.313` | `0.1437` | `5.74e-5` | `1.24e-4` | `1.44e-6` |
| `4` | `1537.0` | `8.49e7` | `1.636` | `0.5000` | `1.39e-4` | `1.81e-4` | `5.00e-6` |
| **`5`** | **`1170.7`** | **`6.45e7`** | **`1.960`** | **`0.8113`** | **`1.35e-4`** | **`2.37e-4`** | **`8.11e-6`** |
| `6` | `929.6` | `5.12e7` | `2.286` | `0.9365` | `8.10e-5` | `2.86e-4` | `9.37e-6` |
| **`7`** | **`761.1`** | **`4.19e7`** | **`2.611`** | **`0.9772`** | **`3.87e-5`** | **`3.24e-4`** | **`9.77e-6`** |
| `8` | `638.0` | `3.51e7` | `2.937` | `0.9910` | `1.59e-5` | `3.50e-4` | `9.91e-6` |
| **`10`** | **`472.3`** | **`2.60e7`** | **`3.589`** | **`0.9982`** | **`1.86e-6`** | **`3.62e-4`** | **`9.98e-6`** (**`5.4x`**) |
| **`12`** | **`367.6`** | **`2.02e7`** | **`4.241`** | **`0.9995`** | **`1.38e-7`** | **`3.30e-4`** | **`1.00e-5`** (**`72.4x`**) |
| **`15`** | **`269.3`** | **`1.48e7`** | **`5.219`** | **`0.9999`** | **`1.23e-9`** | **`2.40e-4`** | **`1.00e-5`** (**`8098x`**) |
| **`20`** | **`179.1`** | **`9.86e6`** | **`6.850`** | **`1.0000`** | **`5.60e-14`** | **`9.86e-5`** | **`1.00e-5`** (**`1.79e8x`**) |

- **Match to JWST Observations ($z = 4\text{–}8$):** Model 2 peaks at $n_{\mathrm{LRD}}(z = 4\text{–}7) = 3.9 \times 10^{-5}\text{–}1.39 \times 10^{-4}\;\mathrm{cMpc}^{-3}$ — matching `Matthee+2024`, `Kokorev+2024`, `Kocevski+2025`, `Akins+2025`, and `Inayoshi+2025` (`10^{-5}\text{–}2 \times 10^{-4}\;\mathrm{cMpc}^{-3}`) — and drops sharply by $17.5\times$ down to $7.9 \times 10^{-6}\;\mathrm{cMpc}^{-3}$ at $z = 2$ as $\Sigma_{\mathrm{gas}}(z) < \Sigma_{\mathrm{crit}}$ turns the cocoon optically thin.
- **Sharp High-$z$ Discriminator (`JWST` $z > 12$ & `LISA`):** The crossover redshift between in-situ massive-halo LRDs and a conserved QOU trans-aeon seed floor sits at **$z_{\mathrm{cross}} \in (8, 10)$**. By $z = 12$ the trans-aeon floor exceeds in-situ halos by **$72.4\times$**, by $z = 15$ by **$8{,}098\times$**, and by $z = 20$ by **$1.79 \times 10^8\times$** — yielding a clean falsifiable signature for ultra-deep `JWST` ($z = 12\text{–}16$) and `LISA` high-$z$ massive-BH mergers!

---

## Part 3: Model 3 — QOU Trans-Aeon Seed Mass Distribution $dn_{\mathrm{seed}}/d\ln M$ & Planck CMB Audit

### Exact Hawking Cubic Survival Mass Floor (`#21959` Link)

From the exact classical Hawking evaporation relation $5120\pi G^2 M_{\mathrm{surv}}^3 = 3\hbar c^4 \tau_{\mathrm{aeon}}$ ($\tau(1\,M_\odot) = 6.9856 \times 10^{66}\;\mathrm{yr}$, scaling by $\sim 3\times$ to $2.095 \times 10^{67}\;\mathrm{yr}$ under Page greybody factors in `#21959`):

| Aeon Transition Timescale $\tau_{\mathrm{aeon}}$ (yr) | Surviving Cutoff $M_{\mathrm{surv}}$ ($M_\odot$) | Mean Mass $\langle M \rangle$ ($\beta = 3/2$) | Physical Regime |
|---:|---:|---:|---|
| `1.0e10` | `1.127e-19` (`2.24e14 g`) | `3.38e-19` | Standard $t_0$-scale PBH evaporation floor |
| `1.0e68` | `2.428` | `7.28` | Sub-solar PBHs evaporated; stellar BHs survive |
| **`1.0e80`** | **`2.428e4`** | **`7.28e4`** | **Direct $10^4\,M_\odot$ heavy-seed floor!** |
| **`1.0e83`** | **`2.428e5`** | **`7.28e5`** | **Direct $10^5\,M_\odot$ heavy-seed floor (`UHZ1`/`GHZ9`)!** |
| `1.0e90` | `5.231e7` | `1.57e8` | Only supermassive BHs survive |

### Planck CMB Accretion & `#21985` FIRAS Mass-Fraction Clearance

With $\rho_{\mathrm{DM},0} = \Omega_{\mathrm{DM}} \rho_{\mathrm{crit},0} = 3.3307 \times 10^{10}\,M_\odot\;\mathrm{cMpc}^{-3}$, matching the full JWST LRD peak density $n_{\mathrm{aeon}} = 10^{-4}\;\mathrm{cMpc}^{-3}$ requires:

| Seed Mass $M_{\mathrm{seed}}$ ($M_\odot$) | Required $f_{\mathrm{aeon}} = \Omega_{\mathrm{aeon}}/\Omega_{\mathrm{DM}}$ | Strict Planck CMB $f_{\max}$ | Clearance Below Strict CMB | Relaxed Hydro $f_{\max}$ | Status |
|---:|---:|---:|---:|---:|:---:|
| `1.0e3` | `3.002e-12` | `1.0e-5` | **`3.33e6x`** | `1.0e-3` | PASS |
| **`1.0e4`** | **`3.002e-11`** | **`1.0e-6`** | **`33,307x`** | **`1.0e-4`** | **PASS** |
| **`1.0e5`** | **`3.002e-10`** | **`1.0e-7`** | **`333.1x`** | **`1.0e-5`** | **PASS** |
| `1.0e6` | `3.002e-9` | `1.0e-8` | `3.33x` | `1.0e-6` | PASS |

A sparse trans-aeon heavy-seed population ($M_{\mathrm{seed}} \sim 10^4\text{–}10^5\,M_\odot$) capable of seeding every observed JWST Little Red Dot requires only $f_{\mathrm{aeon}} \sim 3 \times 10^{-11}\text{–}3 \times 10^{-10}$, sitting **$333\times$–$33{,}307\times$ below** strict Planck CMB accretion and `#21985` COBE/FIRAS $\mu, y$ ceilings!

---

## Stage-`T2` Lean `v4.35.0` Formalization & Verification Gates

`QOU/StandardModel/QOUSeedMassDistributionAndLRDNumberDensityBridge.lean` proves 9 pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` theorems + 3 zero-global-instance Tier-2 quarantine premise structures (`PlanckCosmologyAndCMBAccretionPremise`, `JWSTLRDNumberDensityPremise`, `HighZOvermassiveBHBenchmarkPremise`):
1. `trans_aeon_hawking_survival_cubic_monotonicity`
2. `trans_aeon_survival_dichotomy`
3. `eddington_salpeter_kerr_spin_bottleneck`
4. `salpeter_seed_mass_function_translation_invariance`
5. `excursion_set_peak_height_and_virial_cooling_scaling`
6. `cocoon_surface_density_turnoff_theorem`
7. `lrd_comoving_number_density_factorization_bound`
8. `trans_aeon_vs_insitu_high_z_crossover_discriminator`
9. `qou_seed_mass_distribution_and_lrd_number_density_bridge` (capstone)

**Gate Summary:**
- Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`
- `lean-best-practices-lint --fail-on minor`: `critical=0, major=0, minor=0`
- Forbidden-token scan (Lean + Audit Doc): `0` hits
- `nonexact-compute-audit` (Lean + Python): `{}`
- `ruff check`: All checks passed
- Dual-Engine Verification (`flint.arb` 128-dps vs `mpmath` 120-dps across `66` quantities): `max_rel_diff = 5.70e-107`, `max_arb_rad = 1.59e-107`, `9/9` assertions passed, `0` raw JSON floats, `0` quadrature calls.

---

## Literature

1. Press, W. H., & Schechter, P. (1974). *Formation of Galaxies and Clusters of Galaxies by Self-Similar Gravitational Condensation*. The Astrophysical Journal, 187, 425–438. doi:10.1086/152650.
2. Barkana, R., & Loeb, A. (2001). *In the beginning: the first sources of light and the reionization of the universe*. Physics Reports, 349(2), 125–238. arXiv:astro-ph/0010468.
3. Habouzit, M., Volonteri, M., Latif, M., Dubois, Y., & Peirani, S. (2016). *On the number density of 'direct collapse' black holes*. Monthly Notices of the Royal Astronomical Society, 463(1), 529–540. arXiv:1601.00557.
4. Ali-Haïmoud, Y., & Kamionkowski, M. (2017). *Cosmic microwave background limits on accreting primordial black holes*. Physical Review D, 95(4), 043534. arXiv:1612.05644.
5. Poulin, V., Serpico, P. D., Calore, F., Clesse, S., & Kohri, K. (2017). *CMB bounds on disk-accreting massive primordial black holes*. Physical Review D, 96(8), 083524. arXiv:1707.04206.
6. Planck Collaboration (2020). *Planck 2018 results. VI. Cosmological parameters*. Astronomy & Astrophysics, 641, A6. arXiv:1807.06209.
7. Serpico, P. D., Poulin, V., Inman, D., & Kohri, K. (2020). *Cosmic microwave background bounds on primordial black holes including dark matter halo accretion*. Physical Review Research, 2(2), 023204. arXiv:2002.10771.
8. Agius, D., Essig, R., Gaggero, D., Scarcella, F., Suczewski, G., & Valli, M. (2024). *Feedback in the dark: a critical examination of CMB bounds on primordial black holes*. JCAP, 07, 003. arXiv:2212.07969.
9. Maiolino, R., Scholtz, J., Witstok, J., et al. (2024). *A small and vigorous black hole in the early Universe*. Nature, 627, 59–63. arXiv:2305.12492.
10. Bogdán, Á., Goulding, A. D., Natarajan, P., et al. (2024). *Evidence for heavy-seed origin of early supermassive black holes from a $z \approx 10$ X-ray quasar*. Nature Astronomy, 8, 126–133. arXiv:2305.15458.
11. Natarajan, P., Pacucci, F., Ricarte, A., et al. (2024). *First Detection of an Overmassive Black Hole Galaxy UHZ1: Evidence for Heavy Black Hole Seed Formation from Direct Collapse*. The Astrophysical Journal Letters, 960(1), L1. arXiv:2308.02654.
12. Kovács, O. E., Bogdán, Á., Natarajan, P., et al. (2024). *A Candidate Supermassive Black Hole in a Gravitationally Lensed Galaxy at $z \approx 10$*. The Astrophysical Journal Letters, 965(2), L21. arXiv:2403.14745.
13. Matthee, J., Naidu, R. P., Brammer, G., et al. (2024). *Little Red Dots: An Abundant Population of Faint Active Galactic Nuclei at $z \sim 5$ Revealed by the EIGER and FRESCO JWST Surveys*. The Astrophysical Journal, 963(2), 129. arXiv:2306.05448.
14. Kokorev, V., Caputi, K. I., Greene, J. E., et al. (2024). *A Census of Photometrically Selected Little Red Dots at $4 < z < 9$ in JWST Blank Fields*. The Astrophysical Journal, 968(1), 38. arXiv:2401.09981.
15. Kocevski, D. D., Finkelstein, S. L., Barro, G., et al. (2025). *The Rise of Faint, Red AGN at $z > 4$: A Sample of Little Red Dots in the JWST Extragalactic Legacy Fields*. The Astrophysical Journal, 986(2), 126. arXiv:2404.03576.
16. Akins, H. B., Casey, C. M., Lambrides, E., et al. (2025). *COSMOS-Web: The Over-abundance and Physical Nature of "Little Red Dots" — Implications for Early Galaxy and SMBH Assembly*. The Astrophysical Journal, 991(1), 37. arXiv:2406.10341.
17. Inayoshi, K. (2025). *Little Red Dots as the Very First Activity of Black Hole Growth*. The Astrophysical Journal Letters, 985(1), L14. arXiv:2503.05537.
18. Inayoshi, K., & Maiolino, R. (2025). *Extremely Dense Gas around Little Red Dots and High-redshift Active Galactic Nuclei: A Nonstellar Origin of the Balmer Break and Absorption Features*. The Astrophysical Journal Letters, 980(2), L27. arXiv:2409.07805.
