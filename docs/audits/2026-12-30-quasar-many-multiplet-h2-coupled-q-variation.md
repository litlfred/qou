# Audit: High-Resolution Quasar Many-Multiplet (VLT/ESPRESSO) & Molecular $\mathrm{H}_2 / \mathrm{CH}_3\mathrm{OH} / \mathrm{NH}_3$ Coupled QOU $\kappa_\mu / \kappa_\alpha$ Cross-Check ($z = 0.685\text{–}7.085$)

- **Date:** 2026-12-30
- **Lean Bridge (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/QuasarManyMultipletH2CoupledQVariationBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Certified Probe:** `computations/standard_model/quasar_many_multiplet_h2_coupled_q_variation_probe.py`
- **Certified Witness:** `computations/standard_model/quasar-many-multiplet-h2-coupled-q-variation.witness.json`
- **Policy Invariants:** `selected = "none"`, `fitted_parameters = "0"`, `fake_retirements = "0"`, `quadrature_calls = "0"`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Executive Summary

This work tightens the Quantum Observable Universe (QOU) cosmic $|\Delta q / q_0|(z)$ stability ladder across intermediate redshifts ($z = 0.685\text{–}4.22$) by **$9.5\times$ to $1{,}070\times$** beyond the JWST DJA v4.5 single-grating Balmer constraint ($|\Delta q / q_0| < 5.5 \times 10^{-6}$ from PR `#21906`), and establishes QOU's **parameter-free coupled molecular-to-optical variation ratio lock**:

$$R_{\mathrm{QOU}} \equiv \frac{\kappa_\mu}{\kappa_\alpha} = +3.07270396051\ldots \quad \left(\mu \equiv \frac{m_p}{m_e}\right),$$

linking molecular rovibrational/torsional-rotational shifts ($\mathrm{H}_2$, $\mathrm{CH}_3\mathrm{OH}$, $\mathrm{NH}_3$) directly to optical Many-Multiplet fine-structure shifts ($\mathrm{Fe\ II}$, $\mathrm{Mg\ II}$, $\mathrm{Zn\ II}$, $\mathrm{Cr\ II}$) with **zero free parameters**.

1. **Parameter-Free QOU Ratio Lock (`Part 1`):** Loading the merged upstream certified witnesses (`quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` and `th229-optical-clock-coupled-drift.witness.json`, SHA-256 verified), both elasticities are strictly negative ($\kappa_\alpha = -6.8333902887\ldots$ for Bring–Schwinger Form C; $\kappa_\mu = -20.9969854039\ldots$). Consequently, any non-zero $u_q = \Delta q / q_0 \neq 0$ drives $\Delta\alpha/\alpha$ and $\Delta\mu/\mu$ with **strictly the same sign** ($\delta_\alpha \delta_\mu > 0$) and **strictly $>3\times$ larger molecular amplitude** ($|\Delta\mu/\mu| > 3|\Delta\alpha/\alpha|$, $9\delta_\alpha^2 < \delta_\mu^2$). This cleanly separates QOU from generic $\alpha$-only varying-constant models ($R = 0$) and typical GUT/dilaton unification scenarios ($R \approx -38$ to $-50$, opposite sign and $\sim 12\times$ larger magnitude).
2. **Exact Many-Multiplet Atomic Lever & Stretch Cancellation (`Part 2`):** Pairing a negative shifter ($\mathrm{Fe\ II}\ \lambda 1608$, $q = -1300\ \mathrm{cm}^{-1}$) with a positive shifter ($\mathrm{Fe\ II}\ \lambda 2382$, $q = +1460\ \mathrm{cm}^{-1}$) amplifies the velocity lever arm by **$1.928\times$** ($33{,}395.8$ vs. $17{,}320.8\ \mathrm{km\,s^{-1}}$ per unit $\Delta\alpha/\alpha$) over the anchor pair $\mathrm{Fe\ II}\ \lambda 2382 - \mathrm{Mg\ II}\ \lambda 2796$. Forming the exact 3-line Wronskian triad eliminates both an arbitrary velocity zero-point $v_0$ and any linear spectrograph wavelength-scale distortion $s\,\lambda_i$ identically (relative error `0e-126` at 128-dps Arb).
3. **Unified Cosmic $|\Delta q / q_0|(z)$ Stability Ladder (`Part 3`):**
   - **Radio $\mathrm{CH}_3\mathrm{OH}$ at $z = 0.88582$ (`PKS 1830-211`, Kanekar et al. 2015):** $|\Delta q / q_0| < 5.13 \times 10^{-9}$ (`95% CL` statistical 2-line, **$1{,}071\times$** tighter than JWST) and $|\Delta q / q_0| < 1.87 \times 10^{-8}$ (`95% CL` systematics-robust matched-frequency 3-line, **$295\times$** tighter than JWST).
   - **VLT/ESPRESSO Laser Frequency Comb at $z = 1.1508$ (`HE 0515-4414`, Murphy et al. 2022):** $|\Delta q / q_0| < 5.80 \times 10^{-7}$ (`95% CL`, **$9.5\times$** tighter than JWST); combined with 28 distortion-mitigated absorbers ($z = 0.6\text{–}2.4$): $|\Delta q / q_0| < 2.57 \times 10^{-7}$ (`95% CL`, **$21.4\times$** tighter than JWST).
   - **10-Quasar Molecular $\mathrm{H}_2$ Lyman/Werner at $z = 2.0\text{–}4.2$ (Ubachs et al. 2016):** $|\Delta q / q_0| < 1.56 \times 10^{-7}$ (`95% CL`, **$35.4\times$** tighter than JWST; $2.38 \times 10^{-7}$ at published $3\sigma$).
   - **VLT/X-SHOOTER at $z = 5.5\text{–}7.1$ (`J1120+0641`, Wilczynska et al. 2020):** $|\Delta q / q_0| < 2.40 \times 10^{-5}$ (`95% CL`).
4. **Coupled QOU Audit of the Historical Webb (2011) / King (2012) Spatial Dipole (`Part 4`):** Under QOU's parameter-free lock $R_{\mathrm{QOU}} = +3.0727$, the archival $4.1\sigma$ VLT/Keck dipole ($A = 9.7 \pm 2.1\ \mathrm{ppm}$ toward $\mathrm{RA} = 17.3^{\mathrm{h}}, \mathrm{Dec} = -61^\circ$) mandates a molecular proton-to-electron mass dipole of $\Delta\mu/\mu = +29.81 \pm 6.45\ \mathrm{ppm}$ at the pole (**$5.96\times$** above Ubachs et al. 2016's $3\sigma$ $\mathrm{H}_2$ ceiling) and $\Delta\mu/\mu = +22.12\ \mathrm{ppm}$ toward `PKS 1830-211` (only $42.07^\circ$ from the dipole pole, $\cos\theta = +0.7423$), exceeding Kanekar et al. (2015)'s systematics-robust 3-line methanol $2\sigma$ bound by **$55.31\times$** (and the statistical 2-line bound by **$201.13\times$**). This provides an independent QOU molecular falsification corroborating VLT/ESPRESSO's laser-frequency-comb wavelength-distortion audit (`fake_retirements = 0`).

---

## Part 1: QOU Coupled Elasticity Lock ($R_{\mathrm{QOU}} = \kappa_\mu / \kappa_\alpha$)

Upstream SHA-256 provenance verified at runtime:
- `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (SHA-256 `582171f33555253f9bc74c8feec5d154df8fbb652d1ab6628b694177db9c1590`, commit `8f04358927b8f4522e0dae5b1cc497e972f041ab`)
- `computations/nuclear/th229-optical-clock-coupled-drift.witness.json` (SHA-256 `868812da1f7319ab6e85fc7228cc6ba1743414f884d53e35500c86db1df391b8`, commit `9798d20453b79452a5333b9a48d982d837f74d03`)

| QOU Elasticity Arm | $\kappa_\alpha$ | $\kappa_\mu$ ($\mu = m_p/m_e$) | $R_{\mathrm{QOU}} = \kappa_\mu / \kappa_\alpha$ | Sign Lock |
|---|---:|---:|---:|:---:|
| Bring–Schwinger Form A | `-6.8333902913991` | `-20.9969854038989` | `+3.07270395931` | Same sign ($\delta_\alpha\delta_\mu > 0$) |
| Bring–Schwinger Form B | `-6.8333902929736` | `-20.9969854038989` | `+3.07270395860` | Same sign ($\delta_\alpha\delta_\mu > 0$) |
| **Bring–Schwinger Form C (canonical)** | **`-6.8333902887342`** | **`-20.9969854038989`** | **`+3.07270396051`** | **Same sign ($\delta_\alpha\delta_\mu > 0$)** |
| Smooth Full (`th229` arm) | `-6.8619330227815` | `-20.9969854038989` | `+3.05992281391` | Same sign ($\delta_\alpha\delta_\mu > 0$) |

Across all four arms, $R_{\mathrm{QOU}} \in (+3.0599, +3.0727)$, proving strict $>3\times$ molecular amplitude dominance ($9\delta_\alpha^2 < \delta_\mu^2$) and positive sign correlation.

---

## Part 2: Many-Multiplet Atomic Sensitivity Lever & 3-Line Stretch Cancellation

Using laboratory rest wavenumbers and relativistic $q_i$ coefficients from Dzuba, Flambaum & Webb (1999) and King et al. (2012):
- **Negative shifter:** $\mathrm{Fe\ II}\ \lambda 1608$ ($\omega_0 = 62171.625\ \mathrm{cm}^{-1}$, $q = -1300\ \mathrm{cm}^{-1}$)
- **Positive shifters:** $\mathrm{Fe\ II}\ \lambda 2382$ ($\omega_0 = 41968.064\ \mathrm{cm}^{-1}$, $q = +1460\ \mathrm{cm}^{-1}$), $\mathrm{Fe\ II}\ \lambda 2600$ ($q = +1330\ \mathrm{cm}^{-1}$)
- **Anchors:** $\mathrm{Mg\ II}\ \lambda 2796$ ($\omega_0 = 35760.851\ \mathrm{cm}^{-1}$, $q = +211\ \mathrm{cm}^{-1}$), $\mathrm{Mg\ II}\ \lambda 2803$ ($q = +120\ \mathrm{cm}^{-1}$)

Key certified results:
- Opposite-sign velocity lever ($\mathrm{Fe\ II}\ \lambda 2382 - \mathrm{Fe\ II}\ \lambda 1608$): **$33{,}395.811\ \mathrm{km\,s^{-1}}$** per unit $\Delta\alpha/\alpha$.
- Anchor velocity lever ($\mathrm{Fe\ II}\ \lambda 2382 - \mathrm{Mg\ II}\ \lambda 2796$): **$17{,}320.839\ \mathrm{km\,s^{-1}}$** per unit $\Delta\alpha/\alpha$.
- Opposite-sign lever-arm amplification factor: **$1.92807\times$**.
- 3-line Wronskian linear wavelength-stretch cancellation ($\mathrm{Fe\ II}\ \lambda 1608, \mathrm{Fe\ II}\ \lambda 2382, \mathrm{Mg\ II}\ \lambda 2796$) injected with synthetic $v_0 + s\lambda_i$: relative recovery error **`0e-126`**.

---

## Part 3: Unified Cosmic $|\Delta q / q_0|(z)$ Stability Ladder

Every published quasar benchmark is translated into $|\Delta q / q_0|$ via Form C $\kappa_\alpha$ (for optical $\Delta\alpha/\alpha$ channels) or $\kappa_\mu$ (for molecular $\Delta\mu/\mu$ channels), where the conservative two-sided `95% CL` upper limit is $|\hat u_q| + 1.959964\,\sigma_{u_q}$:

| Benchmark | $z$ | Lookback (Gyr) | Channel | Published Measurement / Limit | $|\Delta q/q_0|$ (`95% CL`) | $|\Delta q/q_0|$ (from pub. limit) | Tightening vs. JWST (`5.5e-6`) |
|---|---:|---:|:---:|---|---:|---:|---:|
| `B0218+357` ($\mathrm{NH}_3$, Kanekar 2011) | `0.68466` | `6.2` | $\mu$ | $(-3.5 \pm 1.2) \times 10^{-7}$ ($3\sigma < 3.6\times 10^{-7}$) | `2.79e-8` | `1.71e-8` ($3\sigma$) | `197.3x` |
| `PKS 1830-211` ($\mathrm{CH}_3\mathrm{OH}$, Bagdonaite 2013) | `0.88582` | `7.5` | $\mu$ | $(0.0 \pm 1.0) \times 10^{-7}$ | `9.33e-9` | `4.76e-9` ($1\sigma$) | `589.2x` |
| `PKS 1830-211` ($\mathrm{CH}_3\mathrm{OH}$ stat 2-line, Kanekar 2015) | `0.88582` | `7.5` | $\mu$ | $|\Delta\mu/\mu| \le 1.1 \times 10^{-7}$ ($2\sigma$) | **`5.13e-9`** | `5.24e-9` ($2\sigma$) | **`1071.3x`** |
| `PKS 1830-211` ($\mathrm{CH}_3\mathrm{OH}$ robust 3-line, Kanekar 2015) | `0.88582` | `7.5` | $\mu$ | $|\Delta\mu/\mu| \le 4.0 \times 10^{-7}$ ($2\sigma$) | **`1.87e-8`** | `1.91e-8` ($2\sigma$) | **`294.6x`** |
| `HE 0515-4414` (VLT/ESPRESSO LFC, Murphy 2022) | `1.1508` | `8.4` | $\alpha$ | $(+1.3 \pm 1.3_{\mathrm{stat}} \pm 0.4_{\mathrm{sys}}) \times 10^{-6}$ | `5.80e-7` | `1.99e-7` ($1\sigma$) | `9.5x` |
| ESPRESSO + 28 absorbers (Murphy 2022) | `0.6–2.4` | `9.4` | $\alpha$ | $(-0.5 \pm 0.5_{\mathrm{stat}} \pm 0.4_{\mathrm{sys}}) \times 10^{-6}$ | **`2.57e-7`** | `9.37e-8` ($1\sigma$) | **`21.4x`** |
| UVES Large Programme (Molaro 2013 / Evans 2014) | `1.14–1.80` | `9.4` | $\alpha$ | $(-0.6 \pm 1.9_{\mathrm{stat}} \pm 0.9_{\mathrm{sys}}) \times 10^{-6}$ | `6.91e-7` | `3.08e-7` ($1\sigma$) | `8.0x` |
| 10-Quasar $\mathrm{H}_2$ (Ubachs 2016) | `2.0–4.2` | `11.5` | $\mu$ | $|\Delta\mu/\mu| < 5.0 \times 10^{-6}$ ($3\sigma$) | **`1.56e-7`** | `2.38e-7` ($3\sigma$) | **`35.4x`** |
| `J1120+0641` (VLT/X-SHOOTER, Wilczynska 2020) | `5.5–7.1` | `12.9` | $\alpha$ | $(-2.18 \pm 7.27) \times 10^{-5}$ | `2.40e-5` | `1.06e-5` ($1\sigma$) | `0.23x` |

Reference anchors across cosmic history:
- $z = 0$ optical atomic clocks (`Sr/Cs`, PR `#21889`): $|\dot q / q_0| < 1.33 \times 10^{-17}\ \mathrm{yr}^{-1}$.
- $z = 3.4\text{–}6.9$ JWST DJA v4.5 Balmer stack (PR `#21906`): $|\Delta q / q_0| < 5.5 \times 10^{-6}$.
- $z = 1089.9$ Planck 2018 CMB recombination (PR `#21937`): $|\Delta q / q_0| < 2.93 \times 10^{-4}$.

---

## Part 4: Coupled QOU Audit of the Historical Webb (2011) / King (2012) Dipole

We retain the historical archival Keck/VLT dipole claim (`fake_retirements = 0`) and test it directly against QOU's parameter-free coupled lock $R_{\mathrm{QOU}} = +3.07270396051$:

- **Archival dipole pole:** $A = 9.7^{+2.2}_{-2.0} \times 10^{-6}$ ($4.1\sigma$) toward $(\mathrm{RA}, \mathrm{Dec}) = (259.5^\circ, -61.0^\circ)$.
- **QOU-mandated pole $\Delta\mu/\mu$:** $+29.81 \pm 6.45\ \mathrm{ppm}$, exceeding Ubachs et al. (2016)'s 10-quasar $\mathrm{H}_2$ $3\sigma$ null bound ($5\ \mathrm{ppm}$) by **$5.96\times$**.
- **Projection onto `PKS 1830-211` ($z = 0.88582$, $\mathrm{RA} = 278.4163^\circ, \mathrm{Dec} = -21.0611^\circ$):**
  - Angular separation from dipole pole: $\theta = 42.073^\circ$ ($\cos\theta = +0.74230$).
  - Predicted archival $\Delta\alpha/\alpha = +7.200\ \mathrm{ppm}$ $\implies$ QOU-mandated $\Delta\mu/\mu = +22.124\ \mathrm{ppm}$.
  - Exceeds Kanekar et al. (2015)'s systematics-robust matched-frequency 3-line methanol $2\sigma$ upper limit ($0.40\ \mathrm{ppm}$) by **$55.31\times$** and the statistical 2-line limit ($0.11\ \mathrm{ppm}$) by **$201.13\times$**.
- **Projection onto `HE 0515-4414` ($z = 1.1508$, $\mathrm{RA} = 79.2817^\circ, \mathrm{Dec} = -44.1811^\circ$):**
  - Angular separation from dipole pole: $\theta = 74.819^\circ$ ($\cos\theta = +0.26187$), predicting $+2.540\ \mathrm{ppm}$ vs. ESPRESSO's LFC-calibrated $(+1.3 \pm 1.36)\ \mathrm{ppm}$ ($-0.85\sigma$ tension on that single sightline, whereas ESPRESSO's LFC calibration directly diagnoses the archival ThAr/slit long-range wavelength distortions responsible for the apparent dipole).

---

## Stage-`T2` Lean `v4.35.0` Formalization Summary

`QOU/StandardModel/QuasarManyMultipletH2CoupledQVariationBridge.lean` proves 9 theorems over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` with zero global instances:
1. `many_multiplet_two_line_exact_inversion` — cleared 2-line redshift elimination `(w2_obs * q1 - w1_obs * q2) * x = w1_obs * w2_0 - w2_obs * w1_0`.
2. `many_multiplet_zero_point_cancellation` — exact cancellation of $z_0 + v_{\mathrm{cal}}$ in `d2 - d1`.
3. `many_multiplet_three_line_linear_stretch_cancellation` — exact 3-line Wronskian elimination of both zero-point $v_0$ and linear spectrograph wavelength stretch $s\,\lambda_i$.
4. `many_multiplet_opposite_sign_shifter_amplification` — strict lever-arm amplification for `q_neg < 0 < q_pos`.
5. `qou_coupled_mu_alpha_ratio_lock` — parameter-free cleared identity `ka * dmu = kmu * da`.
6. `qou_coupled_same_sign_lock` — strict same-sign theorem `0 < da * dmu` for `u_q ≠ 0` when `ka < 0, kmu < 0`.
7. `qou_mu_magnitude_dominance` — strict $3\times$ molecular amplitude dominance `9 * da ^ 2 < dmu ^ 2` when `3 * (-ka) < -kmu`.
8. `qou_coupled_bound_tightening_from_mu` — exact iff criterion `umu < ua ↔ (-ka) * Bmu < (-kmu) * Ba`.
9. `quasar_many_multiplet_h2_coupled_q_variation_bridge` — capstone combining the ratio lock, strict molecular bound tightening, and Tier-2 observational boundary premises (`EspressoHE0515BoundaryPremise`, `WebbDipoleVsUvesLPBoundaryPremise`, `MolecularMuQuasarBoundaryPremise`).

---

## Verification Gate Summary

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0`
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`
- **Forbidden-token scan (Lean + Audit Doc):** `0` hits
- **`nonexact-compute-audit` (Lean + Python):** `{}`
- **`ruff check`:** All checks passed
- **Dual-Engine Verification (`flint.arb` 128-dps vs. `mpmath` 120-dps across 50 quantities):** `max_rel_diff = 2.44e-115`, `max_arb_rad = 1.63e-124`, `9/9` assertions passed, `0` raw JSON floats, `0` quadrature calls.

---

## Literature

1. Dzuba, V. A., Flambaum, V. V., & Webb, J. K. (1999). *Space-Time Variation of Physical Constants and Relativistic Corrections in Atoms*. Physical Review Letters, 82(5), 888–891. doi:10.1103/PhysRevLett.82.888.
2. Webb, J. K., King, J. A., Murphy, M. T., Flambaum, V. V., Carswell, R. F., & Bainbridge, M. B. (2011). *Indications of a Spatial Variation of the Fine Structure Constant*. Physical Review Letters, 107(19), 191101. doi:10.1103/PhysRevLett.107.191101.
3. King, J. A., Webb, J. K., Murphy, M. T., Flambaum, V. V., Carswell, R. F., Bainbridge, M. B., Wilczynska, M. R., & Koch, F. E. (2012). *Spatial variation in the fine-structure constant — new results from VLT/UVES*. Monthly Notices of the Royal Astronomical Society, 422(4), 3370–3414. arXiv:1202.4758.
4. Molaro, P., Centurión, M., Whitmore, J. B., Evans, T. M., Murphy, M. T., Agafonova, I. I., Bonifacio, P., D'Odorico, S., Levshakov, S. A., Lopez, S., Martins, C. J. A. P., Petitjean, P., Rahmani, H., Reimers, D., Srianand, R., Vladilo, G., & Wendt, M. (2013). *The UVES Large Program for testing fundamental physics: I. Bounds on a change in $\alpha$ towards quasar HE 2217-2818*. Astronomy & Astrophysics, 555, A68. arXiv:1305.1884.
5. Evans, T. M., Murphy, M. T., Whitmore, J. B., Misawa, T., Centurión, M., D'Odorico, S., Lopez, S., Martins, C. J. A. P., Molaro, P., Petitjean, P., Rahmani, H., Srianand, R., & Wendt, M. (2014). *The UVES Large Program for testing fundamental physics — III. Constraints on the fine-structure constant from three telescopes*. Monthly Notices of the Royal Astronomical Society, 445(1), 128–150. arXiv:1409.1923.
6. Kanekar, N. (2011). *Constraining Changes in the Proton-Electron Mass Ratio with Inversion and Rotational Lines*. The Astrophysical Journal Letters, 728(1), L12. arXiv:1101.4029.
7. Bagdonaite, J., Jansen, P., Henkel, C., Bethlem, H. L., Menten, K. M., & Ubachs, W. (2013). *A Stringent Limit on a Drifting Proton-to-Electron Mass Ratio from Alcohol in the Early Universe*. Science, 339(6115), 46–48. doi:10.1126/science.1224898.
8. Kanekar, N., Ubachs, W., Menten, K. M., Bagdonaite, J., Brunthaler, A., Henkel, C., Muller, S., Bethlem, H. L., & Daprà, M. (2015). *Constraints on changes in the proton-electron mass ratio using methanol lines*. Monthly Notices of the Royal Astronomical Society: Letters, 448(1), L104–L108. arXiv:1412.7757.
9. Ubachs, W., Bagdonaite, J., Salumbides, E. J., Murphy, M. T., & Kaper, L. (2016). *Colloquium: Search for a drifting proton-electron mass ratio from $\mathrm{H}_2$*. Reviews of Modern Physics, 88(2), 021003. arXiv:1511.04476.
10. Wilczynska, M. R., Webb, J. K., Bainbridge, M., Barrow, J. D., Bosman, S. E. I., Carswell, R. F., Dąbrowski, M. P., Dumont, V., Lee, C.-C., Leite, A. C., Leszczyńska, K., Liske, J., Marosek, K., Martins, C. J. A. P., Milaković, D., Molaro, P., & Pasquini, L. (2020). *Four direct measurements of the fine-structure constant 13 billion years ago*. Science Advances, 6(17), eaay9672. arXiv:2003.07627.
11. Murphy, M. T., Molaro, P., Leite, A. C. O., Cupani, G., Cristiani, S., D'Odorico, V., Génova Santos, R., Martins, C. J. A. P., Milaković, D., Nunes, N. J., Pepe, F., Rebolo, R., Santos, N. C., Schmidt, T. M., Sousa, S. G., & Zapatero Osorio, M. R. (2022). *Fundamental physics with ESPRESSO: Precise limit on variations in the fine-structure constant towards the bright quasar HE 0515-4414*. Astronomy & Astrophysics, 658, A123. arXiv:2112.05819.
