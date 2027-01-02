# Audit: Oklo Natural Nuclear Reactor ($1.80\;\mathrm{Gyr}$, $^{149}\mathrm{Sm}$ $97.3\;\mathrm{meV}$ Resonance) & $^{187}\mathrm{Re}/^{187}\mathrm{Os}$ Meteorite Decay ($4.56\;\mathrm{Gyr}$) Coupled QOU $|\Delta q / q_0|$ Geological Bounds and the Unbroken $13.8\;\mathrm{Gyr}$ Stability Ladder

- **Date:** 2026-12-30
- **Lean Bridge (`v4.35.0`, Stage-`T2`):** `folio/quantum-observable-universe/lean/QOU/StandardModel/OkloSamariumAndRheniumOsmiumCoupledQDriftBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Certified Probe:** `computations/standard_model/oklo_sm149_re187_coupled_q_drift_probe.py`
- **Certified Witness:** `computations/standard_model/oklo-sm149-re187-coupled-q-drift.witness.json`
- **Policy Invariants:** `selected = "none"`, `fitted_parameters = "0"`, `fake_retirements = "0"`, `quadrature_calls = "0"`, `0` raw JSON floats, strict 2-step `commitSha == scriptCommitSha`.

---

## Executive Summary

This work bridges the remaining geological epoch ($t_{\mathrm{lookback}} = 1.80\text{–}4.56\;\mathrm{Gyr}$, $z \approx 0.14\text{–}0.43$) between present-day atomic/nuclear clocks ($z = 0$, PR `#21889`) and quasar absorption spectra ($z = 0.685\text{–}7.085$, PR `#22011`), completing an unbroken **8-epoch, $13.8\;\mathrm{Gyr}$** empirical stability ladder for QOU's global parameter $q_0$.

1. **Constructive QOU No-Cancellation Theorem for Oklo $^{149}\mathrm{Sm}$ (`Part 1`):**
   Loading QOU's merged upstream elasticities directly from disk (SHA-256 verified: Bring–Schwinger Form C $\kappa_\alpha = -6.8333902887\ldots$ from `#21857` and $\kappa_{X_q}^{\mathrm{TypeB}} = +20.7870717065\ldots$ from `th229-optical-clock-coupled-drift.witness.json`), the electromagnetic and strong-sector contributions to the $^{149}\mathrm{Sm}$ ($E_r = 97.3\;\mathrm{meV}$) resonance shift $\Delta E_r = (S_\alpha \kappa_\alpha + S_q \kappa_{X_q})\,u_q$ have the **exact same positive sign** in QOU:
   - Electromagnetic/Coulomb (Damour & Dyson 1996, $S_\alpha = -1.1\;\mathrm{MeV}$): $S_\alpha \kappa_\alpha = +7.5167\;\mathrm{MeV} > 0$ (Davis & Hamdan 2015, $S_\alpha = -2.1\;\mathrm{MeV}$: $+14.3501\;\mathrm{MeV} > 0$).
   - Strong/quark-mass (Flambaum & Wiringa 2009, $S_q = +10.0\;\mathrm{MeV}$): $S_q \kappa_{X_q} = +207.8707\;\mathrm{MeV} > 0$.
   - **Constructive QOU Total:** $S_{\mathrm{QOU}}^{\mathrm{Oklo}} = +215.3874\;\mathrm{MeV}$ (**$28.65\times$** amplified over Damour–Dyson pure Coulomb; $+222.2208\;\mathrm{MeV}$ with Davis–Hamdan $S_\alpha$). Unlike dilaton/GUT models where $\Delta X_q/X_q$ and $\Delta\alpha/\alpha$ share a sign and risk destructive cancellation, **cancellation is algebraically impossible in QOU** for physical $(S_\alpha < 0, S_q > 0)$ (the adversarial cancellation locus sits at $S_q = -0.362\;\mathrm{MeV}$, opposite in sign and $27.7\times$ smaller than $+10\;\mathrm{MeV}$).
   - At Davis & Hamdan (2015)'s `95% CL` resonance ceiling $|\Delta E_r| \le 23\;\mathrm{meV}$, coupled QOU locks **$|\Delta q / q_0| < 1.068 \times 10^{-10}$** ($|\dot q/q_0| < 5.93 \times 10^{-20}\;\mathrm{yr}^{-1}$ over $1.80\;\mathrm{Gyr}$ — within a factor of $1.57\times$ of present-day `Yb+ E3/E2` optical clocks!). Pure-Coulomb Oklo bounds independently span $1.61 \times 10^{-9}$ (Davis & Hamdan 2015) to $1.76 \times 10^{-8}$ (Damour & Dyson 1996).

2. **Ultra-Low-$Q$ $^{187}\mathrm{Re} \to {}^{187}\mathrm{Os}$ Iron-Meteorite Cosmochronometry (`Part 2`):**
   With $Q_\beta = 2.47\;\mathrm{keV}$, $t_{1/2} = 41.6\;\mathrm{Gyr}$, and unique first-forbidden cubic phase space $\lambda_{187} \propto Q_\beta^3$ ($\Delta\lambda_{187}/\lambda_{187} = 3\,\Delta Q_\beta/Q_\beta$), the Coulomb energy jump $\Delta E_C = 15.0\;\mathrm{MeV}$ produces the giant lever $S_\alpha^{\mathrm{Re}} = -3\,\Delta E_C / Q_\beta = -18{,}218.623$ ($|S_\alpha^{\mathrm{Re}}| > 1.8 \times 10^4$). From Olive et al. (2004)'s iron-meteorite vs. laboratory decay constraint $\Delta\alpha/\alpha = (-8 \pm 8) \times 10^{-7}$ (`1σ`, `95% CL` $|\Delta\alpha/\alpha| < 2.368 \times 10^{-6}$, $|\Delta\lambda_{187}/\lambda_{187}| < 0.04314$) over $4.56\;\mathrm{Gyr}$:
   - **Pure-Coulomb ($S_q^{\mathrm{Re}} = 0$):** $|\Delta q / q_0| < 3.465 \times 10^{-7}$ (`95% CL`, $|\dot q/q_0| < 7.60 \times 10^{-17}\;\mathrm{yr}^{-1}$).
   - **Coupled Strong+Coulomb ($S_q^{\mathrm{Re}} = -24{,}143.4$ from Flambaum–Wiringa $\delta B/B = -1.45\,\delta X_q/X_q$):** $S_{\mathrm{QOU}}^{\mathrm{Re}} = -3.774 \times 10^5$ $\implies$ **$|\Delta q / q_0| < 1.143 \times 10^{-7}$** (`95% CL`, $|\dot q/q_0| < 2.51 \times 10^{-17}\;\mathrm{yr}^{-1}$); intermediate conservative bracket ($S_q^{\mathrm{Re}} = -1.5 \times 10^4$): $< 2.303 \times 10^{-7}$.

3. **Non-Degenerate $2 \times 2$ Oklo + $^{187}\mathrm{Re}/^{187}\mathrm{Os}$ Determinant (`Part 3`):**
   Because Oklo has opposite-sign sensitivities ($S_\alpha^{\mathrm{Oklo}} < 0 < S_q^{\mathrm{Oklo}}$) whereas $^{187}\mathrm{Re}$ has same-sign sensitivities ($S_\alpha^{\mathrm{Re}} < 0, S_q^{\mathrm{Re}} < 0$), both terms of the $2 \times 2$ determinant are strictly positive:
   $$\det M = S_\alpha^{\mathrm{Oklo}} S_q^{\mathrm{Re}} - S_q^{\mathrm{Oklo}} S_\alpha^{\mathrm{Re}} = +208{,}743.95\;\mathrm{MeV} > 0.$$
   Even **without assuming QOU's $\kappa_{X_q}/\kappa_\alpha$ relation**, joint $2 \times 2$ Cramer inversion proves that Oklo and $^{187}\mathrm{Re}/^{187}\mathrm{Os}$ **cannot simultaneously cancel**, unconditionally locking $|\Delta\alpha/\alpha| < 2.069 \times 10^{-6}$ and $|\Delta X_q/X_q| < 2.293 \times 10^{-7}$ simultaneously. Even at $^{187}\mathrm{Re}$'s exact QOU cancellation locus ($S_q^{\mathrm{Re}} = -5{,}989.1$), $\det M = +188{,}774.2\;\mathrm{MeV} > 0$ remains strictly non-degenerate.

4. **Unbroken 8-Epoch $13.8\;\mathrm{Gyr}$ Cosmic $|\Delta q / q_0|(t)$ Stability Ladder (`Part 4`):**
   Unites `BBN` ($z = 4 \times 10^8$), `CMB` ($z = 1089.92$), `21-cm` ($z = 17.2$), `JWST` ($z \approx 5$), `Quasar ESPRESSO/H2/CH3OH` ($z = 0.69\text{–}4.2$), `187Re/187Os` ($4.56\;\mathrm{Gyr}$), `Oklo 149Sm` ($1.80\;\mathrm{Gyr}$), and `Present-Day Optical Clocks / 229Th` ($z = 0$) into a certified strictly ordered ladder spanning $2.74 \times 10^6\times$ from CMB to Oklo (and $51{,}562\times$ from JWST to Oklo).

---

## Part 1: Oklo $^{149}\mathrm{Sm}$ ($97.3\;\mathrm{meV}$, $1.80\;\mathrm{Gyr}$) Coupled QOU Bounds

Upstream SHA-256 provenance verified at runtime:
- `computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json` (`582171f33555253f9bc74c8feec5d154df8fbb652d1ab6628b694177db9c1590`)
- `computations/nuclear/th229-optical-clock-coupled-drift.witness.json` (`868812da1f7319ab6e85fc7228cc6ba1743414f884d53e35500c86db1df391b8`)

### QOU $X_q$-Arm Stability of Constructive Oklo Sensitivity

| $X_q$ Elasticity Arm | $\kappa_{X_q}$ | $S_{\mathrm{QOU}}^{\mathrm{Oklo}}$ (DD $S_\alpha=-1.1$, FW $S_q=+10$) | $S_{\mathrm{QOU}}^{\mathrm{Oklo}}$ (DH $S_\alpha=-2.1$, FW $S_q=+10$) |
|---|---:|---:|---:|
| **`TypeB` (canonical)** | **`+20.7870717`** | **`+215.38745 MeV`** | **`+222.22084 MeV`** |
| `proton_denom` | `+20.9969854` | `+217.48658 MeV` | `+224.31997 MeV` |
| `bare_cell` | `+21.2732267` | `+220.24900 MeV` | `+227.08239 MeV` |

### Published Oklo Benchmarks Translated into QOU $|\Delta q / q_0|$ and $|\dot q / q_0|$

| Oklo Study | $|\Delta E_r|$ (meV) | Single-Sector $|\Delta q/q_0|$ | Single-Sector $|\dot q/q_0|$ ($\mathrm{yr}^{-1}$) | Coupled QOU $|\Delta q/q_0|$ | Coupled QOU $|\dot q/q_0|$ ($\mathrm{yr}^{-1}$) |
|---|---:|---:|---:|---:|---:|
| Damour & Dyson (1996, `95% CL`) | `120.0` | `1.756e-8` | `9.756e-18` | `5.571e-10` | `3.095e-19` |
| Petrov et al. (2006, RZ2 MCNP) | `79.2` | `1.054e-8` | `5.854e-18` | `3.677e-10` | `2.043e-19` |
| Gould, Sharapov & Lamoreaux (2006, `2σ`) | `26.4` | `3.512e-9` | `1.951e-18` | `1.226e-10` | `6.809e-20` |
| Flambaum & Wiringa (2009, strong) | `40.0` | `1.924e-10` | `1.069e-19` | `1.857e-10` | `1.032e-19` |
| **Davis & Hamdan (2015, `95% CL`)** | **`23.0`** | **`1.610e-9`** | **`8.943e-19`** | **`1.035e-10`** (`1.068e-10` DD $S_\alpha$) | **`5.750e-20`** (`5.932e-20` DD $S_\alpha$) |

---

## Part 2 & Part 3: $^{187}\mathrm{Re}/^{187}\mathrm{Os}$ Meteorites ($4.56\;\mathrm{Gyr}$) & Non-Degenerate $2 \times 2$ Inversion

- **Cubic Phase-Space Lever:** For $^{187}\mathrm{Re} \to {}^{187}\mathrm{Os} + e^- + \bar\nu_e$ ($Q_\beta = 2.47\;\mathrm{keV}$, $t_{1/2} = 41.6\;\mathrm{Gyr}$, $\Delta E_C = 15.0\;\mathrm{MeV}$):
  - $S_\alpha^{\mathrm{Re}} = -3\Delta E_C / Q_\beta = -18{,}218.623$ ($|S_\alpha^{\mathrm{Re}}| > 1.8 \times 10^4$).
  - Strong-binding lever ($\Delta B_{\mathrm{strong}} = 13.709\;\mathrm{MeV}$, Flambaum–Wiringa slope $-1.45$): $S_q^{\mathrm{Re}} = -24{,}143.381$.
  - Olive et al. (2004, `arXiv:astro-ph/0309252`) $\Delta\alpha/\alpha = (-8 \pm 8) \times 10^{-7}$ $\implies$ `95% CL` $|\Delta\alpha/\alpha| < 2.368 \times 10^{-6}$, $|\Delta\lambda_{187}/\lambda_{187}| < 0.04314$:
    - Pure Coulomb ($S_q^{\mathrm{Re}} = 0$): $|\Delta q/q_0| < 3.465 \times 10^{-7}$ ($|\dot q/q_0| < 7.60 \times 10^{-17}\;\mathrm{yr}^{-1}$).
    - Coupled FW ($S_q^{\mathrm{Re}} = -24{,}143.4$): **$|\Delta q/q_0| < 1.143 \times 10^{-7}$** ($|\dot q/q_0| < 2.51 \times 10^{-17}\;\mathrm{yr}^{-1}$).
    - Intermediate bracket ($S_q^{\mathrm{Re}} = -1.5 \times 10^4$): $|\Delta q/q_0| < 2.303 \times 10^{-7}$.
    - Honest cancellation-locus audit (`fake_retirements = 0`): $^{187}\mathrm{Re}$ alone would cancel at $S_q^{\mathrm{Re}} = -5{,}989.1$, where $\det M(\text{Oklo}, \text{Re}) = +188{,}774.2\;\mathrm{MeV} > 0$ remains strictly non-zero and Oklo locks $|\Delta q/q_0| < 1.07 \times 10^{-10}$.
- **Joint $2 \times 2$ Model-Independent Bounds (Zero QOU Coupling Assumption):**
  - $\det M = +208{,}743.95\;\mathrm{MeV} > 0$ (both terms strictly positive).
  - Unconditional $2 \times 2$ Cramer bounds: $|\Delta\alpha/\alpha| < 2.069 \times 10^{-6}$ and $|\Delta X_q/X_q| < 2.293 \times 10^{-7}$.

---

## Part 4: Unbroken 8-Epoch $13.8\;\mathrm{Gyr}$ Cosmic $|\Delta q / q_0|(t)$ Stability Ladder

| # | Epoch | Redshift $z$ | Lookback (Gyr) | Certified $|\Delta q/q_0|$ Upper Bound | Notes & Provenance |
|---:|---|---:|---:|---:|---|
| 1 | Big Bang Nucleosynthesis | $4 \times 10^8$ | `13.80` | `7.31e-5` (`D/H`) / `2.49e-4` (`Y_p`) | PR `#21978` (BFD2010 chiral EFT, `2σ`) |
| 2 | CMB Recombination | `1089.92` | `13.80` | `2.93e-4` | PR `#21919` (Planck 2018; CMB-S4 proj `7.32e-5`) |
| 3 | 21-cm Cosmic Dawn | `17.2` | `13.58` | `1.22e-4` | PR `#21937` (`HERA/SKA-Low 10^-3`; `10^-4`: `1.22e-5`) |
| 4 | JWST/NIRSpec DJA v4.5 | `3.4–6.9` | `12.6` | `5.51e-6` | PR `#21906` (`200`-spectrum `R_[O III]`, `95% CL`) |
| 5 | Quasar Many-Multiplet & $\mathrm{H}_2/\mathrm{CH}_3\mathrm{OH}$ | `0.69–4.2` | `6.2–11.5` | `1.87e-8` (`CH3OH` robust) / `5.13e-9` (stat) | PR `#22011` (`ESPRESSO+28`: `2.57e-7`; `H2`: `1.56e-7`) |
| 6 | **$^{187}\mathrm{Re}/^{187}\mathrm{Os}$ Iron Meteorites** | **`~0.43`** | **`4.56`** | **`1.14e-7` (coupled) / `3.47e-7` (Coulomb)** | **THIS PR (Olive et al. 2004, `95% CL`)** |
| 7 | **Oklo $^{149}\mathrm{Sm}$ Natural Reactor** | **`~0.14`** | **`1.80`** | **`1.07e-10` (coupled) / `1.61e-9` (Coulomb)** | **THIS PR (Damour–Dyson / Gould / FW / Davis–Hamdan)** |
| 8 | Present-Day Optical Clocks & $^{229}\mathrm{Th}$ | `0` | `0.00` | `6.82e-11` (`1.8 Gyr` equiv) / `3.79e-20 yr^-1` | PR `#21889` (`Yb+ E3/E2`; `229Th/Sr` proj `6.14e-25 yr^-1`) |

---

## Stage-`T2` Lean `v4.35.0` Formalization & Verification Gates

`QOU/StandardModel/OkloSamariumAndRheniumOsmiumCoupledQDriftBridge.lean` proves 9 pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` theorems + 3 zero-global-instance Tier-2 boundary premises (`OkloSm149BoundaryPremise`, `Rhenium187MeteoriteBoundaryPremise`, `EightEpochCosmicLadderPremise`):
1. `oklo_coupled_resonance_shift_law`
2. `oklo_destructive_cancellation_locus`
3. `oklo_qou_constructive_no_cancellation`
4. `oklo_rhenium_non_degenerate_determinant`
5. `oklo_rhenium_simultaneous_cancellation_impossible`
6. `rhenium187_cubic_phase_space_sensitivity`
7. `rhenium187_coulomb_lever_amplification`
8. `cosmic_eight_epoch_stability_ladder_certificate`
9. `oklo_rhenium_coupled_q_drift_bridge` (capstone)

**Gate Summary:**
- Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`): `EXIT 0`
- `lean-best-practices-lint --fail-on minor`: `critical=0, major=0, minor=0`
- Forbidden-token scan (Lean + Audit Doc): `0` hits
- `nonexact-compute-audit` (Lean + Python): `{}`
- `ruff check`: All checks passed
- Dual-Engine Verification (`flint.arb` 128-dps vs `mpmath` 120-dps across `57` quantities): `max_rel_diff = 1.94e-115`, `max_arb_rad = 1.29e-122`, `9/9` assertions passed, `0` raw JSON floats, `0` quadrature calls.

---

## Literature

1. Shlyakhter, A. I. (1976). *Direct test of the constancy of fundamental nuclear constants*. Nature, 264, 340. doi:10.1038/264340a0.
2. Damour, T., & Dyson, F. (1996). *The Oklo bound on the time variation of the fine-structure constant revisited*. Nuclear Physics B, 480(1–2), 37–54. arXiv:hep-ph/9606486.
3. Smoliar, M. I., Walker, R. J., & Morgan, J. W. (1996). *Re-Os Ages of Group IIA, IIIA, IVA, and IVB Iron Meteorites*. Science, 271(5252), 1099–1102. doi:10.1126/science.271.5252.1099.
4. Fujii, Y., Iwamoto, A., Fukahori, T., Ohnuki, T., Nakagawa, M., Hidaka, H., Oura, Y., & Möller, P. (2000). *The nuclear interaction at Oklo 2 billion years ago*. Nuclear Physics B, 573(1–2), 377–401. arXiv:hep-ph/9809549.
5. Flambaum, V. V., & Shuryak, E. V. (2002). *Limits on cosmological variation of strong interaction and quark masses from big bang nucleosynthesis, cosmic, laboratory and Oklo data*. Physical Review D, 65, 103503. arXiv:hep-ph/0201303.
6. Flambaum, V. V., & Shuryak, E. V. (2003). *Dependence of hadronic properties on quark masses and constraints on their cosmological variation*. Physical Review D, 67, 083507. arXiv:hep-ph/0212403.
7. Fujii, Y., & Iwamoto, A. (2003). *Re/Os Constraint on the Time Variability of the Fine-Structure Constant*. Physical Review Letters, 91(26), 261101. arXiv:hep-ph/0309087.
8. Olive, K. A., Pospelov, M., Qian, Y.-Z., Manhès, G., Vangioni-Flam, E., Coc, A., & Cassé, M. (2004). *Re-examination of the $^{187}\mathrm{Re}$ bound on the variation of fundamental couplings*. Physical Review D, 69, 027701. arXiv:astro-ph/0309252.
9. Petrov, Yu. V., Nazarov, A. I., Onegin, M. S., Petrov, V. Yu., & Sakhnovsky, E. G. (2006). *Natural nuclear reactor at Oklo and variation of fundamental constants: Computation of neutronics of a fresh core*. Physical Review C, 74, 064610. arXiv:hep-ph/0506186.
10. Gould, C. R., Sharapov, E. I., & Lamoreaux, S. K. (2006). *Time variability of $\alpha$ from realistic models of Oklo reactors*. Physical Review C, 74, 024607. arXiv:nucl-ex/0701019.
11. Flambaum, V. V., & Wiringa, R. B. (2009). *Enhanced effect of quark mass variation in $^{229}\mathrm{Th}$ and limits from Oklo data*. Physical Review C, 79, 034302. arXiv:0807.4943.
12. Davis, E. D., & Hamdan, L. (2015). *Reappraisal of the limit on the variation in $\alpha$ implied by the Oklo natural fission reactors*. Physical Review C, 92, 014319. arXiv:1503.06011.
13. Uzan, J.-P. (2011). *Varying Constants, Gravitation and Cosmology*. Living Reviews in Relativity, 14, 2; updated (2025), Living Reviews in Relativity, 28, 1. arXiv:2410.07281.
