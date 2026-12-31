# Bright Standard Sirens (`GW170817` / `NGC 4993`), 4D $A_4^*$ Luminosity-Distance Damping ($d_L^{\mathrm{GW}} / d_L^{\mathrm{EM}}$), Running Planck Mass ($\alpha_M$), and `GWTC-3` Graviton-Mass Audit

**Date:** 2026-12-30
**Status:** Stage-`T2` Lean `v4.35.0` formalization + 120/85-dps dual-engine (`python-flint` 400-bit + `mpmath` 120-dps + `SymPy`) certified witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
**Honest `F26` Verdict:** **`F26` (`G_N / M_Pl`) remains OPEN** — bright standard sirens, 4D flux conservation, running Planck-mass friction bounds, and `GWTC-3` graviton-mass limits certify 4D massless spin-2 propagation on $A_4^*$ with zero friction ($\alpha_M = 0$), but do not derive the dimensionless UV hierarchy $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (per `#21859` and `#21872`).

---

## 1. Executive Summary & Architectural Separation

Strictly disjoint from `#21897` (PPN, Double Pulsar, `|c_T - c|/c`) and `#21909` (BH ringdowns, shadows, echoes), this audit formalizes and 120/85-dps dual-engine certifies three modified-GW-propagation and standard-siren pillars under a strict zero-fit contract (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

| Pillar | Stage-`T2` Algebraic Core (`[CommRing R]` / `[LinearOrder R]`) | Dual-Engine Zero-Fit Result (`120/85`-dps) | Descriptive Empirical Comparison (`comparison_boundary_experimental`) |
| --- | --- | --- | --- |
| **1. 4D Flux Conservation & Standard Sirens** | `(d_GW)² R_c^k = (d_EM)² d_EM^k`: `k = 0 (D = 4) ⇒ d_GW = d_EM`, `k ≥ 1 (D > 4) ⇒ d_EM < d_GW`; chirp mass `M_c⁵(m₁+m₂) = (m₁m₂)³`; `4η ≤ 1` (`= 1 ↔ m₁ = m₂`); `(1 + c²) h_× = 2c h_+ ⇒ h_×² ≤ h_+²` (`= ↔ c = ±1`) | `GW170817`/`NGC 4993`: `d_GW/d_EM = 1.0762`; at `R_c = 20 Mpc`, `D = 4` predicts `40.7 Mpc`, `D = 5` `58.06 Mpc` (`1.427×`), `D = 6` `82.82 Mpc` (`2.035×`); VLBI `16°`: `h_×/h_+ = 0.99922` | `NGC 4993` `40.7 ± 2.4 Mpc`, `GW170817` `43.8 (+2.9/-6.9) Mpc`, Pardo 2018 `D = 4.02 (+0.07/-0.10)`; Hotokezaka 2019 VLBI `H_0 = 68.9 (+4.7/-4.6)` (`+0.32σ` vs Planck `67.4`, `-0.88σ` vs SH0ES `73.04`) |
| **2. Running Planck-Mass Friction (`α_M`)** | `M_z d_GW = M_0 d_EM ⇒ (d_GW = d_EM ↔ M_z = M_0)` + sign trichotomy; `H_0 α_M = 2 κ_M (q̇/q₀) ⇒ α_M = 0` at constant `q₀`; cleared optical-clock bound transfer | Exact QOU constant-`q_0`: **`α_M = 0`** (discrete Planck-Hubble ceiling `ℓ_Pl H_0/c = 1.178 × 10⁻⁶¹ ≪ 10⁻¹⁵`); optical-clock + `#21859` (`κ = 37.71`) transfer: **`|α_M| < 5.471 × 10⁻⁷`**; LLR: `< 1.030 × 10⁻³` | `Filzinger 2023` `Yb⁺` clock `(1.8 ± 2.5)×10⁻¹⁹ yr⁻¹`, `Hofmann–Müller 2018` LLR `7.1×10⁻¹⁴ yr⁻¹`, `GW170817` `O(10)`, `LISA/ET/CE` `~10⁻²` |
| **3. `GWTC-3` Graviton-Mass Dispersion** | Massless spin-2 Ward/Bianchi identity on 4D $A_4^*$ (`#21825`, `#21872`) enforces `m_g = 0`, `δΨ_MG = 0` | `λ_g > 9.7625 × 10¹⁶ m` (`3.1638 pc`); Will (1998) dephasing at `100 Hz`: `1.229 × 10⁻³ rad` (`40.7 Mpc`), `2.541 × 10⁻² rad` (`1 Gpc, z = 0.20`) | `LVK GWTC-3`: `m_g < 1.27 × 10⁻²³ eV/c²` (90% CL) |

All mathematical assertions test only pure symbolic identities, dual-engine `FLINT 400-bit` vs `mpmath 120-dps` parity (`max_rel_diff = 1.152 × 10⁻¹¹⁹`), and exact algebraic orderings.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Module: `folio/quantum-observable-universe/lean/QOU/Gravity/StandardSirenAndGravitationalWaveDampingBridge.lean`, registered in `folio/quantum-observable-universe/lean/QOU.lean`.

All theorems are proved field-free over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]`, with zero global instances, compiled locally with `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`) and `lean-best-practices-lint --fail-on minor` (`0/0/0`).

### 2.1 4D Spacetime Flux Conservation & Extra-Dimension Leakage (`Section 1`)
- **`gw_flux_conservation_4d`:** At `k = D - 4 = 0`, `(d_GW)² R_c^0 = (d_EM)² d_EM^0` (`d_GW, d_EM > 0`) forces `d_GW = d_EM` identically at all distances.
- **`gw_extra_dim_strict_damping`:** For every `k ≥ 1` (`D > 4`) with `0 < R_c < d_EM` and `0 < d_GW`, proves strictly `d_EM < d_GW` by induction on `k`.
- **`gw_extra_dim_d5_d6_cleared`:** Specializes to exact cleared `D = 5` (`d_GW5² R_c = d_EM³`) and `D = 6` (`d_GW6 R_c = d_EM²`).

### 2.2 Running Planck-Mass Friction Law (`Section 2`)
- **`planck_mass_friction_damping_iff` & `planck_mass_friction_sign_ordering`:** From `M_z d_GW = M_0 d_EM` (`M_z, d_EM > 0`), proves `d_GW = d_EM ↔ M_z = M_0`, `M_z < M_0 → d_EM < d_GW`, and `M_0 < M_z → d_GW < d_EM`.
- **`qou_constant_q0_zero_friction` & `qou_optical_clock_friction_bound`:** Proves `α_M = 0` when `q̇/q_0 = 0`, and transfers any two-sided optical-clock bound `|a_drift| ≤ ε_α` directly to `|H_0 α_M| ≤ 2 κ_α ε_α`.

### 2.3 Chirp-Mass & Polarization-Inclination Dominance (`Section 3`)
- **`chirp_mass_equal_mass_cleared`:** From `M_c⁵ (m + m) = (m m)³` (`m > 0`), `2 M_c⁵ = m⁵`.
- **`symmetric_mass_ratio_ceiling_iff`:** From `(m₁ + m₂)² η = m₁ m₂` (`m₁ + m₂ > 0`), proves `4 η ≤ 1` with exact equality `4 η = 1 ↔ m₁ = m₂`.
- **`polarization_inclination_identities` & `polarization_amplitude_bound_iff_face_on`:** From `(1 + c²) h_× = 2 c h_+`, proves `(1 + c²) (h_+ - h_×) = (1 - c)² h_+`, `(1 + c²) (h_+ + h_×) = (1 + c)² h_+`, `(1 + c²)² (h_+² - h_×²) = (1 - c²)² h_+²`, hence `h_×² ≤ h_+²` with exact equality `h_×² = h_+² ↔ c = 1 ∨ c = -1` (face-on binary) whenever `h_+ ≠ 0`.

---

## 3. Dual-Engine `120/85`-dps Quantitative Census (`selected = "none"`)

Certified witness: `computations/standard_model/standard-siren-and-gw-damping.witness.json` produced by `computations/standard_model/standard_siren_and_gw_damping_probe.py`.

- **Cross-Engine Parity (16 observables, FLINT 400-bit vs mpmath 120-dps):** $\max |\Delta_{\mathrm{rel}}| = 1.152 \times 10^{-119}$.
- **`GW170817` / `NGC 4993` & Extra-Dimension Leakage (`d_L^EM = 40.7 Mpc`, `R_c = 20 Mpc`):**
  - `D = 4` (4D $A_4^*$ aether): $d_L^{\mathrm{GW}} = 40.70\,\mathrm{Mpc}$ (ratio `1.0000`, consistent with observed `43.8 +2.9/-6.9 Mpc`, ratio `1.0762`).
  - `D = 5`: $d_L^{\mathrm{GW}} = 58.06\,\mathrm{Mpc}$ (ratio `1.4265`); requiring $d_L^{\mathrm{GW}}/d_L^{\mathrm{EM}} < 1.25$ forces $R_c > 26.05\,\mathrm{Mpc}$ (excluding `D = 5` screening below `~20–26 Mpc`).
  - `D = 6`: $d_L^{\mathrm{GW}} = 82.82\,\mathrm{Mpc}$ (ratio `2.0350`, strongly excluded).
  - Source-frame chirp mass $\mathcal{M}_c = 1.186\,M_\odot$ corresponds to equal-mass $m_1 = m_2 = 1.3624\,M_\odot$ ($\eta = 0.25$); VLBI jet viewing angle $\iota = 16^\circ$ (`Hotokezaka et al. 2019`) gives $\cos\iota = 0.96126$, $|h_\times / h_+| = 0.99922$, lifting inclination degeneracy to $H_0 = 68.9^{+4.7}_{-4.6}\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$ (`+0.32σ` vs Planck `67.4`, `-0.88σ` vs SH0ES `73.04`).
- **Running Planck-Mass Friction Ladder (`α_M`, `H_0 = 67.4 km/s/Mpc = 6.8931 × 10⁻¹¹ yr⁻¹`, `#21859` `κ_{M_Pl/α} = 37.713`, `κ_{α/q_0} = 19.237`, `κ_{M_Pl/q_0} = 725.50`):**

| Constraint / Prediction Arm (`selected = "none"`) | Scale of $|\alpha_M|$ | Margin Below `LISA/ET/CE` (`10⁻²`) |
| --- | --- | --- |
| Exact QOU constant-$q_0$ vacuum (`q̇_0 = 0`) | **`0`** | exact |
| Discrete $A_4^*$ Planck-Hubble drift ceiling ($\ell_{\mathrm{Pl}} H_0 / c$) | $1.178 \times 10^{-61}$ | `58.9 dex` |
| Optical clock (`Filzinger 2023` `5 × 10⁻¹⁹ yr⁻¹`) + `#21859` elasticity | $< 5.471 \times 10^{-7}$ | `4.26 dex` |
| Optical clock (`Lange 2021` `1 × 10⁻¹⁸ yr⁻¹`) + `#21859` elasticity | $< 1.094 \times 10^{-6}$ | `3.96 dex` |
| Lunar Laser Ranging (`Hofmann–Müller 2018` `7.1 × 10⁻¹⁴ yr⁻¹`) | $< 1.030 \times 10^{-3}$ | `0.99 dex` |
| `LISA` / `Einstein Telescope` / `Cosmic Explorer` forecasts | $\sim 10^{-2}$ | baseline |
| `GW170817` alone (`z = 0.0101`, `d_GW/d_EM = 1.076`) | $O(10)$ (consistent with `0`) | — |

- **`GWTC-3` Graviton-Mass Ceiling ($m_g < 1.27 \times 10^{-23}\,\mathrm{eV}/c^2$):**
  - Compton wavelength $\lambda_g > 9.76254 \times 10^{16}\,\mathrm{m} = 3.1638\,\mathrm{pc}$,
  - Will (1998) inspiral dephasing at `100 Hz`: $|\delta\Psi_{\mathrm{MG}}| < 1.229 \times 10^{-3}\,\mathrm{rad}$ at `GW170817` (`40.7 Mpc`) and $< 2.541 \times 10^{-2}\,\mathrm{rad}$ at `1 Gpc` (`z = 0.20`), fully consistent with QOU's massless spin-2 Ward identity ($m_g = 0$, $\delta\Psi_{\mathrm{MG}} = 0$).

---

## 4. Honest Open-Boundary Accounting

- **`fake_retirements = 0`:** `F26` (`G_N / M_Pl`) remains honestly **OPEN**. Bright standard sirens, extra-dimension flux conservation, zero Planck-mass friction ($\alpha_M = 0$), and `GWTC-3` graviton-mass limits test gravitational-wave propagation in 4D spacetime, but do not derive the dimensionless UV ratio $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (`#21859`, `#21872`).
- **Continuum-bridge caveat:** The Stage-`T2` Lean theorems certify exact cleared polynomial and order identities over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Mapping the discrete Reeb-clock / $A_4^*$ action to macroscopic tensor-mode propagation relies on `#21825` and `#21872`.

---

## Literature

1. **LIGO Scientific Collaboration, Virgo Collaboration et al.**, *"A gravitational-wave standard siren measurement of the Hubble constant"* (`GW170817` / `NGC 4993`), *Nature* **551**, 85–88 (2017), arXiv:1710.05835.
2. **M. Cantiello et al.**, *"A Precise Distance to the Host Galaxy of the Binary Neutron Star Merger GW170817 Using Surface Brightness Fluctuations"*, *ApJL* **854**, L31 (2018) — $d_L^{\mathrm{EM}}(\mathrm{NGC\,4993}) = 40.7 \pm 2.4\,\mathrm{Mpc}$.
3. **K. Pardo, M. Fishbach, D. E. Holz, and D. N. Spergel**, *"Limits on the number of spacetime dimensions from GW170817"*, *JCAP* **07**, 048 (2018), arXiv:1801.08160 — $D = 4.02^{+0.07}_{-0.10}$ and $D = 5$ screening scale $R_c \gtrsim 20\,\mathrm{Mpc}$.
4. **K. Hotokezaka et al.**, *"A Hubble constant measurement from superluminal motion of the jet in GW170817"*, *Nature Astronomy* **3**, 940–944 (2019), arXiv:1806.10596 — VLBI inclination-lifted $H_0 = 68.9^{+4.7}_{-4.6}\,\mathrm{km\,s^{-1}\,Mpc^{-1}}$.
5. **E. Belgacem, Y. Dirian, S. Foffa, and M. Maggiore**, *"Gravitational-wave luminosity distance in modified gravity theories"*, *PRD* **97**, 104066 (2018), arXiv:1712.08108; **M. Lagos et al.**, *PRD* **99**, 083504 (2019) — running Planck-mass friction $d_L^{\mathrm{GW}} / d_L^{\mathrm{EM}} = M_*(0) / M_*(z)$ and `LISA`/`ET`/`CE` forecasts.
6. **M. Filzinger et al.**, *"Improved Limits on the Coupling of Ultralight Bosonic Dark Matter to Photons from Optical Atomic Clock Comparisons"*, *PRL* **130**, 253001 (2023) — `Yb⁺` E3/E2 clock $\dot\alpha/\alpha = (1.8 \pm 2.5)\times 10^{-19}\,\mathrm{yr}^{-1}$; **R. Lange et al.**, *PRL* **126**, 011102 (2021).
7. **F. Hofmann and J. Müller**, *"Relativistic tests with lunar laser ranging"*, *CQG* **35**, 035015 (2018) — $|\dot G_N / G_N| < 7.1 \times 10^{-14}\,\mathrm{yr}^{-1}$.
8. **C. M. Will**, *"Bounding the mass of the graviton using gravitational-wave observations of inspiralling compact binaries"*, *PRD* **57**, 2061–2068 (1998), gr-qc/9709011 — massive-graviton inspiral phase dephasing $\delta\Psi_{\mathrm{MG}}$.
9. **LIGO Scientific Collaboration, Virgo Collaboration, and KAGRA Collaboration**, *"Tests of General Relativity with GWTC-3"*, arXiv:2112.06861 (2021) — $m_g < 1.27 \times 10^{-23}\,\mathrm{eV}/c^2$ (90% CL).
10. **Planck Collaboration (2018)**, *A&A* **641**, A6 (2020) — $H_0 = 67.4 \pm 0.5$; **A. G. Riess et al. (`SH0ES`)**, *ApJL* **934**, L7 (2022) — $H_0 = 73.04 \pm 1.04$.
11. **QOU Upstream Bridges & Audits:** `#21825` (Einstein–Hilbert continuum pullback), `#21859` (`f26-dimensional-transmutation-and-induced-gravity.witness.json`), `#21872` (4D $A_4^*$ Regge action), `#21897` (PPN / `GW170817` speed bound).
