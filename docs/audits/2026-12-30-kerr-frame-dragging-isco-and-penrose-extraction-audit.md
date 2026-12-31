# Kerr Frame-Dragging (`Gravity Probe B`, `LAGEOS` / `LARES`), Exact `ISCO` Radiative Efficiency (`3.77% → 42.26%`), and Penrose Extraction Limit (`29.29%`) Audit

**Date:** 2026-12-30
**Status:** Stage-`T2` Lean `v4.35.0` formalization + 120/85-dps dual-engine (`python-flint` 400-bit + `mpmath` 120-dps + `SymPy`) certified witness (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`).
**Honest `F26` Verdict:** **`F26` (`G_N / M_Pl`) remains OPEN** — weak-field Earth gravitomagnetism (`Gravity Probe B`, `LAGEOS`/`LARES`), strong-field Kerr `ISCO` accretion energetics, and the Christodoulou–Ruffini Penrose extraction ceiling certify rotating-spacetime GR geometry, but do not derive the dimensionless UV hierarchy $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (per `#21859` and `#21872`).

---

## 1. Executive Summary & Architectural Separation

Strictly disjoint from `#21885` (horizon entropy/Smarr), `#21897` (PPN/pulsar), `#21909` (QNM/shadows), `#21920` (lensing), and `#21936` (standard sirens), this audit formalizes and 120/85-dps dual-engine certifies four rotating-spacetime relativistic-gravity pillars under a strict zero-fit contract (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

| Pillar | Stage-`T2` Algebraic Core (`[CommRing R]` / `[LinearOrder R]`) | Dual-Engine Zero-Fit Result (`120/85`-dps) | Descriptive Empirical Comparison (`comparison_boundary_experimental`) |
| --- | --- | --- | --- |
| **1. `GP-B` & `LAGEOS`/`LARES` Frame-Dragging** | Exact Schiff polar-orbit ratio canceling `G`, `c`, and `M_E`: `3 r² n_orb Ω_LT = C_norm R_E² ω_E Ω_geo` | `GP-B` (`7027.4 km`, IM Pegasi `16.841°`): geodetic **`-6603.88 mas/yr`**, frame-dragging **`-39.05 mas/yr`** (Schiff residual `0`); `LAGEOS-1`: **`30.663 mas/yr`**, `LAGEOS-2`: `31.487 mas/yr`, `LARES`: `118.430 mas/yr` | Everitt et al. 2011 PRL: `-6601.8 ± 18.3` (`-0.23σ` full GR `-6606.1`), `-37.2 ± 7.2` (`-0.28σ` full GR `-39.2`); Ciufolini 2019/2023 `LAGEOS`/`LARES` `μ = 0.994 ± 0.002 ± 0.02` |
| **2. Kerr `ISCO` & Novikov–Thorne Efficiency** | BPT quartic `u⁴ - 6u² + 8 a_* u - 3 a_*²`: roots `r = 1M, 6M, 9M`; universal identity `3(u³ - 2u + a_*)² - (3u² - 2)(u⁴ - 3u² + 2a_*u) = -kerrISCOPoly` ⇒ `3 r (1 - η)² = 3 r - 2`; strict `η_retro < η_Schw < η_pro` | Retrograde `9M` (**`3.7750%`**) < Schwarzschild `6M` (**`5.7191%`**) < `GW150914` `3.439M` (`10.2157%`) < Thorne `a_*=0.998` `1.237M` (**`32.0994%`**) < Prograde `1M` (**`42.2650%`**); quartic & energy residual `< 2.48 × 10⁻¹¹⁹` | Quasar Soltan radiative efficiency & Thorne (1974) astrophysical spin limit `a_* = 0.998` |
| **3. Christodoulou–Ruffini & Penrose Ceiling** | `2 M_irr² = M² + S`, `S² = M⁴ - J²` ⇒ `4 M_irr⁴ + J² = 4 M_irr² M²`, `M² ≤ 2 M_irr²` (`= ↔ J² = M⁴`), Penrose ceiling `1 ≤ 2 (1 - ε_P)²` | Exact extraction ladder: `0%` (`a_*=0`) → `7.161%` (`0.69`) → `27.089%` (`0.998`) → **`29.2893%`** (`a_*=1`, exact `1 - 1/√2`) | Universal GR rotational-energy extraction ceiling (`Christodoulou 1970`) |

All mathematical assertions test only pure symbolic identities, dual-engine `FLINT 400-bit` vs `mpmath 120-dps` parity (`max_rel_diff = 1.222 × 10⁻¹¹⁹`), BPT quartic & universal energy residuals (`2.478 × 10⁻¹¹⁹`), exact Schiff ratio (`0`), and strict orderings.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization

Module: `folio/quantum-observable-universe/lean/QOU/Gravity/KerrFrameDraggingISCOAndPenroseExtractionBridge.lean`, registered in `folio/quantum-observable-universe/lean/QOU.lean`.

All theorems are proved field-free over `[CommRing R]` or `[LinearOrder R] [IsStrictOrderedRing R]`, with zero global instances, compiled locally with `lean -DautoImplicit=false -DwarningAsError=true` (`EXIT 0`) and `lean-best-practices-lint --fail-on minor` (`0/0/0`).

### 2.1 Exact Bardeen–Press–Teukolsky `ISCO` Polynomial (`Section 1`)
For `kerrISCOPoly a_star u = u⁴ - 6 u² + 8 a_star u - 3 a_star²` (`u = √(r/M)`):
- **`kerrISCO_schwarzschild`:** Vanishes at `a_star = 0, u² = 6` (`r = 6 M`).
- **`kerrISCO_extremal_prograde_factor`:** Exact factorization `(u - 1)³ (u + 3)` at `a_star = 1` (triple root `u = 1`, `r = M`).
- **`kerrISCO_extremal_retrograde_factor`:** Exact factorization `(u - 3) (u + 1)³` at `a_star = -1` (root `u = 3`, `r = 9 M`).
- **`kerrISCO_extremal_roots_and_ordering`:** Certifies both extremal roots and strict ordering `M < 6 M < 9 M`.

### 2.2 Universal Novikov–Thorne `ISCO` Efficiency Identity (`Section 2`)
- **`novikov_thorne_universal_isco_energy_identity`:** Pure `[CommRing R]` identity
  $$3(u^3 - 2u + a_*)^2 - (3u^2 - 2)(u^4 - 3u^2 + 2 a_* u) = -\operatorname{kerrISCOPoly}(a_*, u),$$
  locking `3 r_ISCO (1 - η)² = 3 r_ISCO - 2 M` for every Kerr spin `a_*`!
- **`novikov_thorne_canonical_efficiencies` & `novikov_thorne_strict_efficiency_hierarchy`:** Certifies `3 (1 - η_pro)² = 1`, `9 (1 - η_Schw)² = 8`, `27 (1 - η_retro)² = 25`, and proves strict ordering `η_retro < η_Schw < η_pro`.

### 2.3 Christodoulou–Ruffini Irreducible Mass & Penrose Extraction (`Section 3`)
- **`christodoulou_irreducible_mass_bound`:** From `2 M_irr² = M² + S` and `S² = M⁴ - J²` (`0 ≤ S`), proves `4 M_irr² M² = 2 M² (M² + S)`, `4 M_irr⁴ + J² = 4 M_irr² M²`, `M² ≤ 2 M_irr²`, and `2 M_irr² = M² ↔ J² = M⁴`.
- **`penrose_extraction_ceiling`:** Proves universal Penrose extraction bound `1 ≤ 2 (1 - ε_P)²` (`ε_P ≤ 1 - 1/√2 ≈ 29.2893%`).

### 2.4 Schiff Geodetic vs Frame-Dragging Ratio (`Section 4`)
- **`schiff_geodetic_vs_frame_dragging_ratio`:** From `2 c² r³ Ω_geo = 3 G M_E r² n_orb`, `2 c² r³ Ω_LT = G J_E`, and `J_E = C_norm M_E R_E² ω_E`, proves exact `3 r² n_orb Ω_LT = C_norm R_E² ω_E Ω_geo` (canceling `G`, `c`, and `M_E` identically).

---

## 3. Dual-Engine `120/85`-dps Quantitative Census (`selected = "none"`)

Certified witness: `computations/standard_model/kerr-frame-dragging-isco-and-penrose-extraction.witness.json` produced by `computations/standard_model/kerr_frame_dragging_isco_and_penrose_extraction_probe.py`.

- **Cross-Engine Parity (11 observables, FLINT 400-bit vs mpmath 120-dps):** $\max |\Delta_{\mathrm{rel}}| = 1.222 \times 10^{-119}$.
- **Earth Gravitomagnetism (WGS84 / IERS `GM_E = 3.986004418 × 10¹⁴ m³/s²`, `R_E = 6378.137 km`, `C_norm = 0.3307007`, `ω_E = 7.292115 × 10⁻⁵ rad/s`):**
  - **`Gravity Probe B`** (`a = 7027.4 km`, IM Pegasi $\delta = 16.841^\circ$): spherical polar-orbit geodetic **`-6603.88 mas/yr`** (`-0.11σ`; Everitt full $J_2$ + solar GR `-6606.1 mas/yr`, `-0.23σ` vs obs `-6601.8 ± 18.3 mas/yr`); frame-dragging projected on IM Pegasi **`-39.05 mas/yr`** (`-0.26σ`; Everitt full GR `-39.2 mas/yr`, `-0.28σ` vs obs `-37.2 ± 7.2 mas/yr`).
  - **`LAGEOS-1`** (`a = 12270.0 km, e = 0.0045`): **`30.663 mas/yr`** (published `30.67 mas/yr`); **`LAGEOS-2`** (`12163.0 km, 0.0135`): **`31.487 mas/yr`**; **`LARES`** (`7820.3 km, 0.0008`): **`118.430 mas/yr`** (Ciufolini et al. 2019/2023 combined `μ = 0.994 ± 0.002 ± 0.02`).
- **Complete Kerr `ISCO` & Novikov–Thorne Efficiency Ladder (`max quartic & energy residual = 2.478 × 10⁻¹¹⁹`):**

| Spin Regime | $a_*$ | $r_{\mathrm{ISCO}} / M$ | $E_{\mathrm{ISCO}}$ | Radiative Efficiency $\eta$ (%) | Penrose Limit $\epsilon_P(|a_*|)$ (%) |
| --- | --- | --- | --- | --- | --- |
| Extremal Retrograde | `-1.000` | `9.000000` | `0.962250` ($5/\sqrt{27}$) | **`3.774955%`** | `29.289322%` |
| Schwarzschild | `0.000` | `6.000000` | `0.942809` ($\sqrt{8}/3$) | **`5.719096%`** | `0.000000%` |
| `GW150914` Remnant | `+0.690` | `3.438574` | `0.897843` | `10.215748%` | `7.161178%` |
| Thorne Ceiling (1974) | `+0.998` | `1.236971` | `0.679006` | **`32.099417%`** | `27.088618%` |
| Extremal Prograde | `+1.000` | `1.000000` | `0.577350` ($1/\sqrt{3}$) | **`42.264973%`** | **`29.289322%`** ($1 - 1/\sqrt{2}$) |

---

## 4. Honest Open-Boundary Accounting

- **`fake_retirements = 0`:** `F26` (`G_N / M_Pl`) remains honestly **OPEN**. Weak-field gravitomagnetism (`GP-B`, `LAGEOS`/`LARES`), strong-field `ISCO` accretion energetics, and the Penrose irreducible-mass ceiling certify rotating Kerr General Relativity, but do not derive the dimensionless UV ratio $\bar M_{\mathrm{Pl}} / M_{\mathrm{GUT}}$ (`#21859`, `#21872`).
- **Continuum-bridge caveat:** The Stage-`T2` Lean theorems certify exact cleared polynomial and order identities over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`. Mapping the discrete Reeb-clock / $A_4^*$ action to the Kerr spacetime metric relies on `#21825` and `#21872`.

---

## Literature

1. **L. I. Schiff**, *"Possible New Experimental Test of General Relativity Theory"*, *Physical Review Letters* **4**, 215–217 (1960) — geodetic and frame-dragging gyroscope precession formulas.
2. **D. Christodoulou**, *"Reversible and Irreversible Transformations in Black-Hole Physics"*, *Physical Review Letters* **25**, 1596–1597 (1970); **D. Christodoulou and R. Ruffini**, *PRD* **4**, 3552 (1971) — irreducible mass $M_{\mathrm{irr}}$ and `29.29%` rotational extraction ceiling.
3. **J. M. Bardeen, W. H. Press, and S. A. Teukolsky**, *"Rotating Black Holes: Locally Nonrotating Frames, Energy Extraction, and Scalar Synchrotron Radiation"*, *ApJ* **178**, 347–370 (1972) — exact Kerr `ISCO` quartic and binding energy.
4. **I. D. Novikov and K. S. Thorne**, *"Astrophysics of Black Holes"*, in *Black Holes (Les Houches)*, Gordon & Breach (1973) — thin-disk accretion radiative efficiency $\eta = 1 - E_{\mathrm{ISCO}}$.
5. **K. S. Thorne**, *"Disk-Accretion onto a Black Hole. II. Evolution of the Hole"*, *ApJ* **191**, 507–520 (1974) — canonical radiative-capture spin limit $a_* = 0.998$ ($\eta = 32.1\%$).
6. **C. W. F. Everitt et al. (`Gravity Probe B`)**, *"Gravity Probe B: Final Results of a Space Experiment to Test General Relativity"*, *Physical Review Letters* **106**, 221101 (2011), arXiv:1105.3456 — geodetic `-6601.8 ± 18.3 mas/yr` and frame-dragging `-37.2 ± 7.2 mas/yr`.
7. **I. Ciufolini et al. (`LAGEOS / LARES`)**, *"An improved test of the general relativistic effect of frame-dragging using the LARES and LAGEOS satellites"*, *EPJC* **79**, 872 (2019); **I. Ciufolini et al.**, *EPJC* **83**, 87 (2023) — `LAGEOS-1` `30.67 mas/yr` and `μ = 0.994 ± 0.002 ± 0.02`.
8. **QOU Upstream Bridges & Audits:** `#21825` (Einstein–Hilbert continuum pullback), `#21859` (`F26` dimensional transmutation), `#21872` (4D $A_4^*$ Regge action), `#21885` ($A_4^*$ horizon entropy), `#21897` (PPN/pulsars), `#21909` (BH QNM/shadows), `#21920` (gravitational lensing), `#21936` (standard sirens).
