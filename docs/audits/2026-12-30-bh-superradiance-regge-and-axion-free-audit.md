# Black-Hole Superradiance Spin–Mass Regge Plane (`Cygnus X-1`, `M33 X-7`, `GRS 1915+105`, `GW150914`, `Sgr A*`, `M87*`) & Decisive Axion-Free Strong-CP Falsification Audit

**Date:** 2026-12-30  
**Scope:** Connects QOU's `#21866` real-$q$ axion-free Strong-CP closure ($\bar\theta_{\mathrm{tree}} = 0$, $N_{\mathrm{ULB}} = 0$) and `#21810` GeV-confined `SU(7)_dark` ($m_B \ge 4.38\;\mathrm{GeV}$) to black-hole superradiance Regge-plane spin measurements and `LVK` / `LISA` continuous-GW boson-cloud searches.  
**Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `0` numerical quadrature calls, `0` black-box rootfinders, `0` raw JSON floats.

---

## 1. Executive Summary

| Observable / Channel | Certified QOU Prediction | Empirical Benchmark | Verdict |
|---|---|---|---|
| **QOU Strong-CP Sector (`#21866`)** | Real-$q$ orientation lock, **NO Peccei–Quinn axion** ($N_{\mathrm{ULB}} = 0$) | Stellar BH Regge plane (`10⁻¹³–10⁻¹¹ eV`, $f_a \sim 10^{18}\text{–}10^{19}\;\mathrm{GeV}$) | **ZERO REGGE GAPS PREDICTED** (consistent w/ high-spin BHs) |
| **QOU Dark Sector (`#21810` `SU(7)_dark`)** | Confined dark baryon $m_B \ge 4.379\;\mathrm{GeV} \implies \alpha_g^{\mathrm{dark}}(5\,M_\odot) = \mathbf{1.638 \times 10^{20}} \gg 1/2$ | Lean Theorem 8 proves $\neg(2\alpha_g(1+s) < m\chi)$ for all $\chi \le 1$ | **ALGEBRAICALLY IMMUNE TO SUPERRADIANCE** |
| **Stellar BH Boson-Cloud Lines (`LVK`)** | `Cygnus X-1`: `606.6 Hz`, `M33 X-7`: `821.8 Hz`, `GRS 1915+105`: `1037 Hz`, `GW150914`: `159.3 Hz` (`h_0^{\mathrm{QOU}} = 0`) | **LVK O3 All-Sky (2022):** zero positive-$\dot{f}$ boson-cloud detections (`20–610 Hz`) | **CONSISTENT; DECISIVELY FALSIFIABLE IN `O4/O5`** |
| **SMBH Boson-Cloud Lines (`LISA`)** | `Sgr A*` ($\chi \sim 0.90$): `3.096 mHz` (squarely at **`LISA` `3 mHz` sweet spot**!), `M87*`: `1.98 μHz` (`h_0^{\mathrm{QOU}} = 0`) | `LISA` `10⁻⁴–10⁻¹ Hz` probes `2.08 × 10⁻¹⁹` to `2.08 × 10⁻¹⁶ eV` | **DECISIVE FALSIFIER** if any positive-$\dot{f}$ cloud line is found |
| **Dual-engine parity (`128`-dps FLINT vs `120`-dps mpmath)** | `max_rel_diff = 4.237 × 10⁻¹²⁰` across `64` quantities | Tolerance `< 1e-115` | **PASS (8/8 assertions)** |

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Lean file: `folio/quantum-observable-universe/lean/QOU/StandardModel/BlackHoleSuperradianceReggePlaneAndAxionFreeFalsificationBridge.lean`  
Registered at EOF of `folio/quantum-observable-universe/lean/QOU.lean`.  
Algebraic carrier: pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` (zero division, zero real-analysis postulates, `lean-best-practices-lint --fail-on minor` `0/0/0`).

| # | Lean Theorem | Exact Statement Proved |
|---|---|---|
| 1 | `regge_plane_spin_down_am_gm_bound` | Cleared $(m^2 + 4\alpha_g^2)\chi_{\mathrm{crit}} = 4 m\alpha_g$ ($m, \alpha_g > 0$) proves $0 < \chi_{\mathrm{crit}} \le 1$ with exact AM–GM saturation $\chi_{\mathrm{crit}} = 1 \iff 2\alpha_g = m$. |
| 2 | `kerr_superradiance_threshold_iff_regge_bound` | Exact algebraic equivalence $2\alpha_g(1 + s) < m\chi \iff \chi_{\mathrm{crit}} < \chi$ (for $s^2 + \chi^2 = 1$, $s \ge 0$, $2\alpha_g < m\chi$). |
| 3 | `regge_exclusion_window_monotonicity` | At fixed $\alpha_g$, heavier black holes ($M_1 < M_2$) strictly probe lighter boson masses ($\mu_2 < \mu_1$). |
| 4 | `boson_cloud_annihilation_frequency_binding` | Cleared $2 n^2 \pi\hbar f_{\mathrm{GW}} = \mu_a c^2 (2 n^2 - \alpha_g^2)$ proves strict gravitational binding redshift $f_{\mathrm{GW}} < f_{2C}$ and $0 < f_{\mathrm{GW}}$ for $\alpha_g^2 < 2 n^2$. |
| 5 | `boson_cloud_positive_spinup_drift_vs_pulsar` | Self-gravity depletion ($\dot{M}_c < 0$) forces strictly positive frequency drift $0 < \dot{f}_{\mathrm{cloud}}$, opposite in sign to spinning-down pulsars ($\dot{f}_{\mathrm{pulsar}} < 0 < \dot{f}_{\mathrm{cloud}}$). |
| 6 | `superradiant_cloud_mass_extraction_ceiling` | Cleared angular-momentum conservation $m\,\Delta M = \alpha_g\,\Delta\chi\,M$ forces $10\,\Delta M \le M$ ($\Delta M / M \le 0.10$) whenever $2\alpha_g \le m$ and $5\,\Delta\chi \le 1$. |
| 7 | `axion_free_qou_zero_superradiant_gap_and_gw_null` | Under QOU's `#21866` axion-free lock ($N_{\mathrm{ULB}} = 0$), $\Delta M_{\mathrm{QOU}} = 0$ and $h_{0,\mathrm{QOU}} = 0$; any confirmed positive-drift detection ($0 < h_{0,\mathrm{obs}}$) strictly falsifies $N_{\mathrm{ULB}} = 0$. |
| 8 | `su7_dark_heavy_confinement_no_superradiance` | Heavy confined `SU(7)_dark` ($m < 2\alpha_g^{\mathrm{dark}}$) strictly violates $2\alpha_g^{\mathrm{dark}}(1 + s) < m\chi$ for every physical Kerr spin $\chi \le 1$. |
| 9 | `superradiance_regge_tier2_quarantine_closure` | Joint closure over all 4 explicit zero-global-instance Tier-2 quarantine premises (`StellarReggeSpinPremise`, `SMBHReggeSpinPremise`, `LVKO3BosonCloudSearchPremise`, `LISACWForecastPremise`). |
| 10 | `bh_superradiance_regge_model_witness` | Non-vacuous concrete integer witness `(2, 1, 1, 3, -2, 6, -1, 0, 100, 0)` verified by `decide`. |

---

## 3. Dual-Engine `128/120`-dps Certified Quantitative Tables

Probe: `computations/standard_model/bh_superradiance_regge_and_axion_free_probe.py`  
Witness: `computations/standard_model/bh-superradiance-regge-and-axion-free.witness.json`  
Fundamental exact conversion scales: $\mu_a(\alpha_g = 1, M = 1\,M_\odot) = \hbar c^3 / (G M_\odot e) = 1.3363378 \times 10^{-10}\;\mathrm{eV}$, and $2 f_{\mathrm{Compton}} / \mu_a = e / (\pi\hbar) = 4.8359785 \times 10^{14}\;\mathrm{Hz/eV}$.

### 3.1 Benchmark Black Holes on the Spin–Mass Regge Plane (`m = 1`, `n = 2` Dominant Scalar Cloud)

| Black Hole | $M\;[M_\odot]$ | $\chi_{\mathrm{obs}}$ | $\alpha_{g,\max}$ ($m=1$) | Unstable Window $\mu_a$ [eV] ($\alpha_g \in [0.05, \alpha_{g,\max}]$) | Peak $\mu_a$ [eV] | Peak $f_{\mathrm{GW}}$ [Hz] | QCD Axion $f_a$ [GeV] | Max $\Delta M / M$ |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| **`Cygnus X-1`** | `21.2` | `0.9985` | `0.4733` | `3.15 × 10⁻¹³ – 2.98 × 10⁻¹²` | `1.261 × 10⁻¹²` | **`606.6 Hz`** (`LVK`) | `4.52 × 10¹⁸` | `6.18%` |
| **`M33 X-7`** | `15.65` | `0.84` | `0.2723` | `4.27 × 10⁻¹³ – 2.33 × 10⁻¹²` | `1.708 × 10⁻¹²` | **`821.8 Hz`** (`LVK`) | `3.34 × 10¹⁸` | `3.01%` |
| **`GRS 1915+105`** | `12.4` | `0.98` | `0.4087` | `5.39 × 10⁻¹³ – 4.40 × 10⁻¹²` | `2.155 × 10⁻¹²` | **`1037 Hz`** (`LVK`) | `2.65 × 10¹⁸` | `5.81%` |
| **`GW150914`** | `62.2` | `0.67` | `0.1923` | `1.07 × 10⁻¹³ – 4.13 × 10⁻¹³` | `3.305 × 10⁻¹³` | **`159.3 Hz`** (`LVK`) | `1.73 × 10¹⁹` | `1.66%` |
| **`Sgr A*`** | `4.154 × 10⁶` | `0.90` | `0.3134` | `1.61 × 10⁻¹⁸ – 1.01 × 10⁻¹⁷` | `6.434 × 10⁻¹⁸` | **`3.096 mHz`** (`LISA`) | `8.86 × 10²³` | `4.21%` |
| **`M87*`** | `6.5 × 10⁹` | `0.90` | `0.3134` | `1.03 × 10⁻²¹ – 6.44 × 10⁻²¹` | `4.112 × 10⁻²¹` | **`1.979 μHz`** | `1.39 × 10²⁷` | `4.21%` |

### 3.2 `LVK` (`50–2000 Hz`) & `LISA` (`10⁻⁴–10⁻¹ Hz`) Continuous-GW Search Bands ($\alpha_g = 0.20$)

| Detector Frequency Marker | $f_{\mathrm{GW}}$ [Hz] | Boson Mass $\mu_a$ [eV] | Optimal BH Mass $M_{\mathrm{opt}}\;[M_\odot]$ |
|---|---:|---:|---:|
| `LVK` low edge | `50` | `1.039 × 10⁻¹³` | `257.2` |
| `LVK` sweet spot | `200` | `4.156 × 10⁻¹³` | `64.30` |
| `LVK` high edge | `2000` | `4.156 × 10⁻¹²` | `6.430` |
| `LISA` low edge | `10⁻⁴` | `2.078 × 10⁻¹⁹` | `1.286 × 10⁸` |
| **`LISA` sweet spot** | **`3 × 10⁻³`** | **`6.235 × 10⁻¹⁸`** | **`4.287 × 10⁶`** (`~ Sgr A*`!) |
| `LISA` high edge | `10⁻¹` | `2.078 × 10⁻¹⁶` | `1.286 × 10⁵` |

### 3.3 QOU's Decisive Axion-Free Strong-CP Falsification Criterion

1. **Zero Ultralight Bosons (`#21866`):** QOU resolves Strong CP algebraically via real-$q$ orientation ($\bar\theta_{\mathrm{tree}} = 0$) without a Peccei–Quinn axion ($N_{\mathrm{ULB}} = 0$), and its confined `#21810` `SU(7)_dark` dark baryons ($m_B \ge 4.379\;\mathrm{GeV}$) sit at $\alpha_g^{\mathrm{dark}}(5\,M_\odot) = 1.638 \times 10^{20}$ (`Cygnus X-1`: $6.946 \times 10^{20}$), algebraically excluded from superradiance (Lean Theorem 8).
2. **Consistency Today:** High-spin stellar black holes (`Cygnus X-1`, `M33 X-7`, `GRS 1915+105`), SMBH spin estimates (`Sgr A*`, `M87*`), and the `LVK O3` all-sky continuous-GW null search (`Abbott+2022 PRD 105, 102001`) show **zero Regge-plane spin gaps** and **zero positive-$\dot{f}$ boson-cloud detections** — 100% consistent with QOU's axion-free spectrum.
3. **Sharp Falsifier (`LVK O4/O5`, `ET/CE`, `LISA`):** Detection of even a single monochromatic continuous-GW source with strictly positive frequency drift $\dot{f}_{\mathrm{GW}} > 0$ (cleanly distinguished from spinning-down pulsars $\dot{f} < 0$, Theorem 5) or a statistically significant Regge-plane spin-depletion gap in `LVK`/`LISA` binary populations would **decisively falsify** QOU's strict axion-free $N_{\mathrm{ULB}} = 0$ prediction.

---

## 4. Honest Quarantine Ledger (`fake_retirements = 0`)

- **Proved at Stage-`T2` (Tier 1):** All 10 algebraic and order theorems (AM–GM critical-spin saturation $\chi_{\mathrm{crit}} \le 1$, exact Kerr superradiance $\iff \chi > \chi_{\mathrm{crit}}$ equivalence, mass-window monotonicity, gravitational binding redshift, positive-drift vs. pulsar sign separation, $10\%$ mass ceiling, axion-free falsifier, and `SU(7)_dark` superradiance immunity) hold over any strictly ordered commutative ring without division or extra postulates.
- **Explicitly Quarantined at Tier 2:** Full relativistic Detweiler/Dolan superradiant growth rates $\Gamma_{\mathrm{SR}}(\alpha_g, \chi)$, quartic axion self-interaction bosenova cutoffs ($f_a$-dependent level mixing, Baryakhtar+2021), X-ray continuum-fitting/reflection spin systematics, and `LVK`/`LISA` matched-filter continuous-GW strain upper limits remain explicit zero-global-instance premises in §4 of the Lean bridge and isolated external references in `comparison_boundary_observational`.

---

## Literature

1. A. Arvanitaki & S. Dubovsky, *"Exploring the String Axiverse with Precision Black Hole Physics,"* Phys. Rev. D **83**, 044026 (2011), arXiv:1004.3558.
2. A. Arvanitaki, M. Baryakhtar, & X. Huang, *"Discovering the QCD Axion with Black Holes and Gravitational Waves,"* Phys. Rev. D **91**, 084011 (2015), arXiv:1411.2263.
3. R. Brito, V. Cardoso, & P. Pani, *"Superradiance: New Frontiers in Black Hole Physics,"* Lect. Notes Phys. **971**, Springer (2015/2020), arXiv:1501.06570.
4. V. Cardoso, Ó. J. C. Dias, G. S. Hartnett, M. Middleton, P. Pani, & J. E. Santos, *"Constraining the Mass of Dark Photons and Axion-Like Particles through Black-Hole Superradiance,"* JCAP **03**, 043 (2018), arXiv:1801.01420.
5. M. Baryakhtar, M. Galanis, R. Lasenby, & O. Simon, *"Black Hole Superradiance of Self-Interacting Scalar Fields,"* Phys. Rev. D **103**, 095019 (2021), arXiv:2011.11646.
6. C. Ünal, F. Pacucci, & A. Loeb, *"Properties of Ultralight Bosons from Heavy Quasar Spins via Superradiance,"* JCAP **05**, 007 (2021), arXiv:2012.12790.
7. LIGO Scientific, Virgo, & KAGRA Collaborations (R. Abbott et al.), *"All-Sky Search for Gravitational Wave Emission from Scalar Boson Clouds around Spinning Black Holes in LIGO O3 Data,"* Phys. Rev. D **105**, 102001 (2022), arXiv:2111.15507.
8. G. Grilli di Cortona, E. Hardy, J. Pardo Vega, & G. Villadoro, *"The QCD Axion, Precisely,"* JHEP **01**, 034 (2016), arXiv:1511.02867.
9. J. C. A. Miller-Jones et al., *"Cygnus X-1 Contains a 21-Solar Mass Black Hole,"* Science **371**, 1046–1049 (2021); J. Liu et al., Astrophys. J. **679**, L37 (2008) (`M33 X-7`); J. E. McClintock et al., Astrophys. J. **652**, 518 (2006) (`GRS 1915+105`).
