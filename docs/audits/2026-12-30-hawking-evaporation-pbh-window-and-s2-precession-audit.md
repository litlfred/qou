# Hawking Evaporation Cubic-Lifetime Law (`τ ∝ M³`), Primordial Black-Hole Survival Threshold (`M_* ≈ 5.1 × 10¹⁴ g` & Asteroid-Mass DM Window), and `GRAVITY 2020` `S2` Schwarzschild Pericenter Precession Audit

**Date:** 2026-12-30
**Status:** Stage-`T2` Lean `v4.35.0` formalization + 120/85-dps dual-engine (`python-flint` 400-bit + `mpmath` 120-dps + `SymPy`) certified witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
**Honest `F26` Verdict:** **`F26` (`G_N / M_Pl`) remains OPEN** — universal Schwarzschild pericenter precession across `10` orders of magnitude in scale and Hawking cubic-lifetime PBH survival thresholds confirm GR geodesic dynamics and horizon thermodynamics, but do not derive the dimensionless UV hierarchy $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (per `#21859` and `#21872`).

---

## 1. Executive Summary & Architectural Separation

Strictly disjoint from `#21885` (horizon entropy/Smarr), `#21897` (PPN/pulsar quadrupole decay), `#21909` (ringdowns/shadows/echoes), `#21920` (lensing), `#21936` (standard sirens), and `#21949` (Kerr GP-B/ISCO), this audit formalizes and 120/85-dps dual-engine certifies two fundamental black-hole pillars under a strict zero-fit contract (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

| Pillar | Stage-`T2` Algebraic Core (`[CommRing R]` / `[LinearOrder R]`) | Dual-Engine Zero-Fit Result (`120/85`-dps) | Descriptive Empirical Comparison (`comparison_boundary_experimental`) |
| --- | --- | --- | --- |
| **1. Universal Pericenter Precession** | `c² a (1 - e²) Δφ = 6 π G M` ⇔ compactness `a (1 - e²) Δφ = 3 π r_s`; strict eccentricity amplification `1 - e₁² < 1 - e₂² → Δφ₂ < Δφ₁` | Mercury: **`42.9805″/cy`** (`0.1035″/orb`); Double Pulsar `PSR J0737`: **`16.89937°/yr`** (`17.03″/orb`); `Sgr A* S2`: **`12.156′/orb`** (`a = 125.058 mas`) / **`12.118′/orb`** (`a = 125.4 mas`, `4.60×` eccentricity boost) | MESSENGER `42.9799 ± 0.0009″/cy`; Kramer 2021 `16.899323 ± 0.000013°/yr`; `GRAVITY 2020` `S2` `f_SP = 1.10 ± 0.19` (**`+0.53σ`** GR lock) |
| **2. Hawking Cubic Lifetime & PBH Window** | `8 π G M k_B T_H = ℏ c³` (`M₁ < M₂ → T₂ < T₁`); exact cancellation `256 π³ G² k_B⁴ M² (A T_H⁴) = ℏ⁴ c⁸` (`P_H ∝ M⁻²`); cubic survival iff `M_*³ τ = M³ t₀ ⇒ (M < M_* ↔ τ < t₀)`; `SU(7)_dark` dof acceleration `τ_dark < τ_SM` | Page `M_* = 5.101 × 10¹⁴ g` (`T_H = 20.73 MeV`); `10¹⁵ g` (`9.03 t₀`); asteroid DM window `10¹⁷–10²² g` (`105.7 keV → 1.06 eV`, `1.42×10⁷–1.42×10²² t₀`); `1 M_⊙` (`61.70 nK`, `2.10×10⁶⁷ yr`); `10⁷ M_⊙` (`6.17 fK`, `2.10×10⁸⁸ yr`); `SU(7)_dark` `6.3 GeV` (`M < 1.678×10¹² g`) adds `Δf = +5.703` (`+37.15%` rate boost) | `Fermi-LAT` / `EGB` bounds below `~10¹⁷ g`; `Subaru HSC` / `OGLE` microlensing bounds above `~10²² g`; `10¹⁷–10²² g` asteroid-mass DM window remains completely open |

All mathematical assertions test only pure symbolic identities, dual-engine `FLINT 400-bit` vs `mpmath 120-dps` parity (`max_rel_diff = 2.890 × 10⁻¹¹⁹`), exact cubic scaling across `21` decades (`1.040 × 10⁻¹²¹`), and strict orderings.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Module: `folio/quantum-observable-universe/lean/QOU/Gravity/HawkingEvaporationPBHWindowAndS2PrecessionBridge.lean`, registered in `folio/quantum-observable-universe/lean/QOU.lean`.

All theorems are proved field-free over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]`, with zero global instances, compiled locally with `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`) and `lean-best-practices-lint --fail-on minor` (`0/0/0`).

### 2.1 Hawking Temperature–Mass Duality, Stefan–Boltzmann Power Law, & Cubic Lifetime (`Section 1`)
- **`hawking_temperature_inverse_mass_mono`:** From `8 π G Mᵢ k_B Tᵢ = ℏ c³` (`0 < M₁ < M₂`), proves strictly `T₂ < T₁`.
- **`hawking_area_sb_power_law`:** Combines `c⁴ A = 16 π G² M²` and `8 π G M k_B T_H = ℏ c³` to prove exact area–temperature cancellation `256 π³ G² k_B⁴ M² (A T_H⁴) = ℏ⁴ c⁸` (`P_H ∝ A T_H⁴ ∝ M⁻²`).
- **`hawking_power_inverse_sq_mono`:** From `Mᵢ² Pᵢ = C_H`, proves `M₁ < M₂ → P₂ < P₁`.
- **`hawking_cubic_lifetime_threshold_iff`:** From `M_*³ τ = M³ t₀` (`0 < M, M_*, t₀`), proves the exact primordial / trans-aeon survival dichotomy `(M < M_* ↔ τ < t₀) ∧ (M_* < M ↔ t₀ < τ)`.
- **`hawking_dark_dof_shortens_lifetime`:** Proves adding positive `SU(7)_dark` degrees of freedom `Δf_dark > 0` strictly shortens the evaporation lifetime `τ_dark < τ_SM`.

### 2.2 Universal Schwarzschild Pericenter Precession (`Section 2`)
- **`schwarzschild_pericenter_compactness_form`:** From `c² a (1 - e²) Δφ = 6 π G M` and `c² r_s = 2 G M`, cancels `G` and `c` identically to yield `a (1 - e²) Δφ = 3 π r_s`.
- **`schwarzschild_pericenter_eccentricity_amplification`:** Proves strict eccentricity amplification `0 < 1 - e₁² < 1 - e₂² → Δφ₂ < Δφ₁`.

---

## 3. Dual-Engine `120/85`-dps Quantitative Census (`selected = "none"`)

Certified witness: `computations/standard_model/hawking-evaporation-pbh-window-and-s2-precession.witness.json` produced by `computations/standard_model/hawking_evaporation_pbh_window_and_s2_precession_probe.py`.

- **Cross-Engine Parity (11 observables, FLINT 400-bit vs mpmath 120-dps):** $\max |\Delta_{\mathrm{rel}}| = 2.890 \times 10^{-119}$.
- **Universal Pericenter Precession Ladder (one law `c² a (1 - e²) Δφ = 6 π G M` across `> 6.6 dex` in central mass):**

| Relativistic System | Central Mass $M$ ($M_\odot$) | Eccentricity $e$ | $1/(1-e^2)$ | Per-Orbit Advance | Secular Rate | Empirical Comparison |
| --- | --- | --- | --- | --- | --- | --- |
| **Mercury** | `1.000` | `0.20563` | `1.0442` | `0.10352″` | **`42.9805″/cy`** | MESSENGER `42.9799 ± 0.0009″/cy` (`+0.69σ`) |
| **`PSR J0737-3039`** | `2.58705` | `0.08778` | `1.0078` | `17.0315″` | **`16.89937°/yr`** | Kramer 2021 `16.899323 ± 0.000013°/yr` |
| **`Sgr A*` Star `S2`** | `4.261 × 10⁶` | `0.88465` | **`4.5999`** | **`12.156′`** (`12.118′` at `125.4 mas`) | `0.757′/yr` | `GRAVITY 2020` `f_SP = 1.10 ± 0.19` (**`+0.53σ`**) |

- **Hawking Evaporation & Primordial / Trans-Aeon BH Survival Table (`t_0 = 13.787 Gyr`, Page $\alpha_0 = 2.828 \times 10^{-4}$):**

| Black-Hole Regime (`selected = "none"`) | Mass $M$ | $T_H$ | Page $f(M)$ | Pure Area-SB $\tau_{\mathrm{SB}}$ (yr) | Page $\tau / t_0$ | Physical Status |
| --- | --- | --- | --- | --- | --- | --- |
| `SU(7)_dark` Threshold (SM only) | $1.678 \times 10^{12}\,\mathrm{g}$ | `6.300 GeV` | `15.35` | `1.260 × 10⁴` | $4.362 \times 10^{-9}$ | Evaporated |
| `SU(7)_dark` Threshold (SM + `48` dark gluons) | $1.678 \times 10^{12}\,\mathrm{g}$ | `6.300 GeV` | **`21.053`** (`+37.15%`) | `1.260 × 10⁴` | $3.180 \times 10^{-9}$ (`-27.09%`) | Accelerated terminal burst |
| Massless Baseline $M_*^{(1.0)}$ | $4.133 \times 10^{14}\,\mathrm{g}$ | `25.58 MeV` | `1.00` | $1.881 \times 10^{11}$ | `1.000` | Evaporating today (massless) |
| **Page Threshold $M_*$** | **`5.101 × 10¹⁴ g`** | **`20.73 MeV`** | `1.88` | $3.537 \times 10^{11}$ | **`1.000`** | **Evaporating today** |
| Low-mass Surviving PBH | $1.000 \times 10^{15}\,\mathrm{g}$ | `10.57 MeV` | `1.569` | $2.665 \times 10^{12}$ | `9.029` | Constrained by `Fermi-LAT` / `EGB` |
| **Asteroid DM Window (Low)** | **`1.000 × 10¹⁷ g`** | `105.7 keV` | `1.00` | $2.665 \times 10^{18}$ | $1.417 \times 10^{7}$ | **Open `f_PBH = 1` window** |
| **Asteroid DM Window (Mid)** | **`1.000 × 10²⁰ g`** | `105.7 eV` | `1.00` | $2.665 \times 10^{27}$ | $1.417 \times 10^{16}$ | **Open `f_PBH = 1` window** |
| **Asteroid DM Window (High)** | **`1.000 × 10²² g`** | `1.057 eV` | `1.00` | $2.665 \times 10^{33}$ | $1.417 \times 10^{22}$ | **Open before `Subaru HSC` wall** |
| Solar-mass BH (`1 M_⊙`) | $1.988 \times 10^{33}\,\mathrm{g}$ | **`61.70 nK`** | `1.00` | **`2.095 × 10⁶⁷`** | $1.114 \times 10^{56}$ | Trans-aeon survivor |
| LRD SMBH (`10⁷ M_⊙`) | $1.988 \times 10^{40}\,\mathrm{g}$ | **`6.170 fK`** | `1.00` | **`2.095 × 10⁸⁸`** | $1.114 \times 10^{77}$ | Trans-aeon survivor |

---

## 4. Honest Open-Boundary Accounting

- **`fake_retirements = 0`:** `F26` (`G_N / M_Pl`) remains honestly **OPEN**. Universal pericenter precession and Hawking cubic-lifetime PBH survival confirm GR geodesic motion and semiclassical horizon evaporation, but do not derive $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (`#21859`, `#21872`).
- **Continuum-bridge caveat:** The Stage-`T2` Lean theorems certify exact cleared polynomial and order identities over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Mapping the discrete Reeb-clock / $A_4^*$ horizon microstates to greybody emission factors $f(M)$ remains a Tier-2 semiclassical bridge.

---

## Literature

1. **S. W. Hawking**, *"Black hole explosions?"*, *Nature* **248**, 30–31 (1974); *"Particle Creation by Black Holes"*, *Commun. Math. Phys.* **43**, 199–220 (1975) — Hawking temperature $T_H = \hbar c^3 / (8\pi G M k_B)$ and cubic evaporation lifetime.
2. **D. N. Page**, *"Particle emission rates from a black hole: Massless particles from an uncharged, nonrotating hole"*, *Physical Review D* **13**, 198–206 (1976) — exact spin-dependent greybody emission factors; **J. H. MacGibbon**, *PRD* **44**, 376 (1991).
3. **B. Carr, K. Kohri, Y. Sendouda, and J. Yokoyama**, *"Constraints on primordial black holes"*, *Reports on Progress in Physics* **84**, 116902 (2021), arXiv:2002.12778 — $M_* \approx 5 \times 10^{14}\,\mathrm{g}$, `Fermi-LAT`/`EGB` bounds, and `10¹⁷–10²² g` asteroid-mass DM window.
4. **H. Niikura et al. (`Subaru HSC`)**, *"Microlensing constraints on primordial black holes with Subaru/HSC Andromeda observations"*, *Nature Astronomy* **3**, 524–534 (2019), arXiv:1701.02151.
5. **GRAVITY Collaboration (R. Abuter et al.)**, *"Detection of the Schwarzschild precession in the orbit of the star S2 near the Galactic centre massive black hole"*, *Astronomy & Astrophysics* **636**, L5 (2020), arXiv:2004.07187 — `S2` precession `12.1′/orbit`, $f_{\mathrm{SP}} = 1.10 \pm 0.19$.
6. **M. Kramer et al.**, *"Strong-Field Gravity Tests with the Double Pulsar"*, *PRX* **11**, 041050 (2021) — `PSR J0737-3039` $\dot\omega = 16.899323 \pm 0.000013^\circ/\mathrm{yr}$.
7. **R. S. Park et al. (`MESSENGER`)**, *AJ* **153**, 121 (2017) — Mercury perihelion `42.9799 ± 0.0009″/cy`.
8. **QOU Upstream Bridges & Audits:** `#21859` (`F26` dimensional transmutation), `#21872` (4D $A_4^*$ Regge action), `#21885` ($A_4^*$ horizon entropy), `#21897` (PPN/pulsars), `#21909` (QNM/shadows), `#21920` (lensing), `#21936` (standard sirens), `#21949` (Kerr GP-B/ISCO).
