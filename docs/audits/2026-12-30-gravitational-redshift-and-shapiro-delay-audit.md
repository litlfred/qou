# Audit: Gravitational Redshift (`LPI`: `Pound–Rebka–Snider`, `Gravity Probe A`, `Galileo 5–6`), Shapiro Radar Time Delay (`Cassini`), Dual-Band `X/Ka` Plasma Cancellation, and QOU `A_4^*` Exterior Vacuum Lock

- **Date:** 2026-12-30
- **Branch:** `antigravity/w11-grav-redshift-shapiro-lpi-2026-12-30`
- **Epistemic Tag:** Tier-1 Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero global instances, zero unproven placeholders or postulates) + Tier-2 120-dps Dual-Engine (`python-flint` `arb` 400-bit + `mpmath` 120-dps + exact `SymPy`) Zero-Fit Witness
- **Selection Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`
- **F26 (`G_N / M_Pl`) Status:** Explicitly **OPEN** (`fake_retirements = 0`)
- **Cross-PR Lineage & Strict Disjointness:** Extends WEP (`#21943`), PPN / Double Pulsar (`#21897`), `²²⁹Th` nuclear optical clocks (`#21889`), and `EHT` / strong-field gravity (`#21909`, `#21924`) to **Local Position Invariance (`LPI`)** and **null-geodesic Shapiro radar time delay** with zero file or theorem overlap.

---

## 1. Executive Summary

This audit formalizes and dual-engine certifies the **Local Position Invariance (`LPI`) gravitational-redshift ladder** (`Pound–Rebka–Snider`, `Gravity Probe A`, `Galileo 5–6` eccentric-orbit atomic clocks), the **PPN Shapiro radar time delay & `Cassini` two-way Doppler derivative**, the **exact `2 × 2` dual-band `X/Ka` solar-corona plasma cancellation identity**, **Brans–Dicke scalar–tensor lower-bound transfer (`ω_BD > 4 × 10⁴`)**, and the **QOU 4D `A_4^*` exterior vacuum lock** outside the Gross–Pitaevskii healing layer (`r ≫ 141.4 ξ_GP`).

1. **Exact Stage-`T2` Lean `v4.35.0` Algebra (`folio/quantum-observable-universe/lean/QOU/Gravity/GravitationalRedshiftShapiroBridge.lean`):**
   - **Static & Eccentric-Orbit `LPI` Gravitational Redshift:** Proves exact cleared static redshift lock `c² r₁ r₂ z_grav = GM h` at `α_LPI = 0`, exact eccentric apsidal geometry (`r_a - r_p = 2 a e`, `r_p r_a = a²(1 - e²)`), exact periodic redshift modulation `c² a (1 - e²) Δ(Δν/ν)_grav = (1 + α_LPI)(2 e) GM`, and vis-viva total clock-rate modulation `(2 + α_LPI)` combining gravitational redshift with second-order Doppler shift.
   - **PPN Shapiro Delay, `Cassini` Doppler Derivative, & Dual-Band `X/Ka` Plasma Cancellation:** Proves exact GR Shapiro lock `γ_PPN = 1`, exact two-way vs. one-way Doppler derivative lock `y_2way = -2 d(Δt_Sh)/dt`, and the exact `2 × 2` `[CommRing R]` dual-band solar-corona plasma cancellation identities:
     $$(f_{Ka}^2 - f_X^2)\,y_{\mathrm{gr}} = f_{Ka}^2\,y_{Ka} - f_X^2\,y_X, \qquad (f_{Ka}^2 - f_X^2)\,K_{\mathrm{pl}} = f_X^2 f_{Ka}^2\,(y_X - y_{Ka}),$$
     eliminating `100%` of dispersive $f^{-2}$ solar-corona plasma noise identically by pure algebra.
   - **Brans–Dicke `ω_BD` Transfer & QOU Exterior Vacuum Lock:** Proves `(2 + ω_BD) γ_PPN = 1 + ω_BD ↔ (2 + ω_BD)(1 - γ_PPN) = 1`, strict lower-bound transfer `1 < (2 + ω_BD) ε_γ` (`ω_BD > 1/ε_γ - 2`), exact `α_LPI = K_q ξ_q` clock-coupling transfer (`ξ_q = 0 → α_LPI = 0`), and exterior healing-layer suppression `N² ξ_GP² ≤ r²` (`6 N² a₀² ≤ r²` on `D4Q31`).
   - **Concrete Realization:** `RedshiftShapiroSystem R` carries zero global instances and is inhabited by `redshiftShapiro_int_model : RedshiftShapiroSystem ℤ`.

2. **Dual-Engine 120-dps Certification (`computations/standard_model/gravitational-redshift-and-shapiro-delay.witness.json`):**
   - `python-flint` (`arb`, 400-bit) and `mpmath` (120-dps) agree across all 33 certified observables to **`max_rel_diff = 7.292 × 10⁻¹²⁰`**, with synthetic `10×` solar-corona `X/Ka` plasma cancellation accurate to **`6.841 × 10⁻¹²¹`**, `0` quadrature calls, `0` raw JSON floats, `allPassed = true`, `selected = "none"`, `fitted_parameters = 0`, and `fake_retirements = 0`.

---

## 2. Pillar 1 — `LPI` Gravitational Redshift Ladder (`Pound–Rebka`, `GP-A`, `Galileo 5–6`)

| Experiment | Geometry / Orbit | Predicted GR Redshift Signal | Vis-Viva / Proper-Time Benchmark | Empirical `|α_LPI|` Bound | `|ξ_q^LPI|` Bound (Unit `K_q`) |
|---|---|---:|---:|---:|---:|
| **`Pound–Rebka–Snider`** (1960/1965) | Harvard Tower $h = 22.5\,\mathrm{m}$ | `2.4544 × 10⁻¹⁵` (1-way) / `4.9088 × 10⁻¹⁵` (2-way) | — | `< 1.0 × 10⁻²` (`0.9990 ± 0.0076`) | `< 1.0 × 10⁻²` |
| **`Gravity Probe A`** (1980) | Suborbital H-maser $h = 10{,}000\,\mathrm{km}$ | `4.2456 × 10⁻¹⁰` | — | `< 7.0 × 10⁻⁵` (`1σ`) | `< 7.0 × 10⁻⁵` |
| **`Galileo 5–6`** (2018) | $a = 27{,}977.6\,\mathrm{km}$, $e = 0.162$ ($\Delta r = 9{,}064.7\,\mathrm{km}$) | **`5.2745 × 10⁻¹¹`** p-p (`2.6372 × 10⁻¹¹` amp.) | `1.0549 × 10⁻¹⁰` total p-p / **`380.70 ns`** amp. | **`≤ 2.5 × 10⁻⁵`** (`(0.19 ± 2.48) × 10⁻⁵`) | **`≤ 2.5 × 10⁻⁵`** (`1.07 × 10⁻⁵` hyperfine) |

---

## 3. Pillar 2 — Shapiro Radar Delay (`Viking` & `Cassini`), Dual-Band `X/Ka` Cancellation, & Brans–Dicke `ω_BD`

Using exact solar gravitational time unit `GM_⊙ / c³ = 4.925491 μs`:

- **`Viking` Mars Superior Conjunction (`Reasenberg et al. 1979`, $b = 1.0\,R_\odot$):** Two-way Shapiro delay **`247.24 μs`** (`γ - 1 = (0 ± 2) × 10⁻³`).
- **`Cassini` 2002 Solar Conjunction (`Bertotti, Iess & Tortora 2003 Nature`, $r_E = 1.016\,\mathrm{AU}, r_R = 7.43\,\mathrm{AU}, b = 1.6\,R_\odot$):**
  - Logarithmic geometry factor $\ln(4 r_E r_R / b^2) = 13.20926$.
  - One-way Shapiro delay **`130.12 μs`**; two-way Shapiro delay **`260.25 μs`**.
  - One-way delay rate $|d(\Delta t_{\mathrm{Sh}}^{(1)})/dt| = 5.2719 \times 10^{-10}$; two-way Doppler shift peak **`1.0544 × 10⁻⁹`** (matching `Bertotti et al. 2003` Fig. 2).
  - Dual-band `X` (`8.43 GHz`) & `Ka` (`32.0 GHz`) exact `2 × 2` plasma-free extraction weights: $w_{Ka} = f_{Ka}^2/(f_{Ka}^2 - f_X^2) = 1.074575$, $w_X = f_X^2/(f_{Ka}^2 - f_X^2) = 0.074575$ ($w_{Ka} - w_X = 1$ identically; synthetic `10×` corona contamination cancelled to `6.84 × 10⁻¹²¹`!).
  - **Brans–Dicke Lower Bounds from `Cassini` ($\gamma_{\mathrm{PPN}} - 1 = (2.1 \pm 2.3) \times 10^{-5}$):**
    - `1σ` (`|γ - 1| ≤ 2.3 × 10⁻⁵`): **`ω_BD > 43,476`**
    - `2σ` (`1 - γ < 2.5 × 10⁻⁵`): **`ω_BD > 39,998 ≈ 4.0 × 10⁴`**

---

## 4. Pillar 3 — QOU `A_4^*` Exterior Vacuum Lock & Cross-Mission Comparison

- **Exterior Healing-Layer & Planck Suppression:** On QOU's `D4Q31` lattice (`ξ_GP = √6 a_0`), outside the healing layer ($r \ge 100\sqrt{2}\,\xi_{\mathrm{GP}} \approx 141.42\,\xi_{\mathrm{GP}}$, where $(\xi_{\mathrm{GP}}/r)^2 \le 5 \times 10^{-5}$), QOU locks $\alpha_{\mathrm{LPI}} = 0$ and $\gamma_{\mathrm{PPN}} = 1$ up to Planck-suppressed $(a_0 / r)^2$ corrections:
  - `Cassini` ($b = 1.6\,R_\odot$): $(\ell_{\mathrm{Pl}} / b)^2 = 2.108 \times 10^{-88}$ (`83.0` decades below `Cassini` `2.3 × 10⁻⁵`)
  - `Galileo 5–6` ($r_p = 23{,}445\,\mathrm{km}$): $(\ell_{\mathrm{Pl}} / r_p)^2 = 4.752 \times 10^{-85}$ (`79.7` decades below `Galileo 5–6` `2.5 × 10⁻⁵`)
  - `Gravity Probe A` ($R_\oplus = 6{,}378\,\mathrm{km}$): $(\ell_{\mathrm{Pl}} / R_\oplus)^2 = 6.421 \times 10^{-84}$ (`79.0` decades below `GP-A` `7.0 × 10⁻⁵`)
- **Honest Cross-Mission Comparison:**
  - `MICROSCOPE 2022` (`#21943`): tests composition-dependent WEP (`|η_EP| < 1.5 × 10⁻¹⁵`), 10 orders of magnitude tighter on composition-dependent couplings than `Galileo 5–6` (`2.5 × 10⁻⁵`), whereas `Galileo 5–6` directly tests universal clock-rate LPI (`α_LPI`).
  - `²²⁹Th` Nuclear Optical Clocks (`#21889`): with `|K_α| ≈ 5900` sensitivity enhancement, a future eccentric-orbit `²²⁹Th` clock at `Galileo` precision would sharpen `|ξ_q^LPI|` from `~10⁻⁵` down to **`4.24 × 10⁻⁹`**.
  - `EHT / Double Pulsar` (`#21909`, `#21897`, `#21924`): strong-field photon-sphere (`M87*`, `Sgr A*`) and `0.0063%` binary-pulsar quadrupole-decay tests complement these weak-field solar-system null-geodesic and atomic-clock locks.
- **`F26` (`G_N / M_Pl`) Status:** Explicitly **OPEN** (`fake_retirements = 0`).

---

## 5. Verification Gates

| Gate | Command / Scope | Result |
|---|---|---|
| Lean `v4.35.0` | `lean -DautoImplicit=false -DwarningAsError=true folio/quantum-observable-universe/lean/QOU/Gravity/GravitationalRedshiftShapiroBridge.lean` | `EXIT 0` |
| Lean Lint | `python3 scripts/lean-best-practices-lint.py --fail-on minor folio/quantum-observable-universe/lean/QOU/Gravity/GravitationalRedshiftShapiroBridge.lean` | `0 / 0 / 0` (`EXIT 0`) |
| Restricted Tokens | Zero restricted algebra/terminology hits across Lean, Python, and audit files | `0` hits |
| Non-Exact Compute Audit | `scripts/nonexact-compute-audit.py` on probe + Lean file | `{}` / `{}` |
| Python Lint | `ruff check computations/standard_model/gravitational_redshift_and_shapiro_delay_probe.py` | `All checks passed!` |
| Dual-Engine Witness | `gravitational-redshift-and-shapiro-delay.witness.json` | `allPassed = true`, `max_rel_diff = 7.292e-120`, `0` raw floats |
| Witness Parity | `python3 scripts/witness-parity.py computations/standard_model/gravitational-redshift-and-shapiro-delay.witness.json --run` | `PASS` (`EXIT 0`) |
| Literature-First Gate | `python3 scripts/literature-first-check.py --base origin/main` | `EXIT 0` |

---

## Literature

1. **Pound, R. V., & Rebka, G. A., Jr. (1960).** *Apparent weight of photons.* Physical Review Letters, **4**(7), 337–341. https://doi.org/10.1103/PhysRevLett.4.337
2. **Pound, R. V., & Snider, J. L. (1965).** *Effect of gravity on gamma radiation.* Physical Review, **140**(3B), B788–B803. https://doi.org/10.1103/PhysRev.140.B788
3. **Vessot, R. F. C., Levine, M. W., Mattison, E. M., Blomberg, E. L., Hoffman, T. E., Nystrom, G. U., Farrel, B. F., Decher, R., Eby, P. B., Baugher, C. R., Watts, J. W., Teuber, D. L., & Wills, F. D. (1980).** *Test of relativistic gravitation with a space-borne hydrogen maser.* Physical Review Letters, **45**(26), 2081–2084. https://doi.org/10.1103/PhysRevLett.45.2081
4. **Delva, P., Puchades, N., Schönemann, E., Dilssner, F., Courde, C., Bertone, S., Gonzalez, F., Hees, A., Le Poncin-Lafitte, C., Meynadier, F., Prieto-Cerdeira, R., Sohet, B., Ventura-Traveset, J., & Wolf, P. (2018).** *Gravitational redshift test using eccentric Galileo satellites.* Physical Review Letters, **121**(23), 231101. https://doi.org/10.1103/PhysRevLett.121.231101
5. **Herrmann, S., Finke, F., Lülf, M., Kichakova, O., Puetzfeld, D., Knickmann, D., List, M., Rievers, B., Giorgi, G., Günther, C., Dittus, H., Prieto-Cerdeira, R., Dilssner, F., Gonzalez, F., Schönemann, E., Ventura-Traveset, J., & Lämmerzahl, C. (2018).** *Test of the gravitational redshift with Galileo satellites in an eccentric orbit.* Physical Review Letters, **121**(23), 231102. https://doi.org/10.1103/PhysRevLett.121.231102
6. **Shapiro, I. I. (1964).** *Fourth test of general relativity.* Physical Review Letters, **13**(26), 789–791. https://doi.org/10.1103/PhysRevLett.13.789
7. **Reasenberg, R. D., Shapiro, I. I., MacNeil, P. E., Goldstein, R. B., Breidenthal, J. C., Brenkle, J. P., Cain, D. L., Kaufman, T. M., Komarek, T. A., & Zygielbaum, A. I. (1979).** *Viking relativity experiment: Verification of signal retardation by solar gravity.* The Astrophysical Journal Letters, **234**, L219–L221. https://doi.org/10.1086/183144
8. **Bertotti, B., Iess, L., & Tortora, P. (2003).** *A test of general relativity using radio links with the Cassini spacecraft.* Nature, **425**(6956), 374–376. https://doi.org/10.1038/nature01997
9. **Brans, C., & Dicke, R. H. (1961).** *Mach's principle and a relativistic theory of gravitation.* Physical Review, **124**(3), 925–935. https://doi.org/10.1103/PhysRev.124.925
10. **Will, C. M. (2014).** *The confrontation between general relativity and experiment.* Living Reviews in Relativity, **17**, 4. https://doi.org/10.12942/lrr-2014-4
11. **Touboul, P., et al. (MICROSCOPE Collaboration) (2022).** *MICROSCOPE mission: Final results of the test of the equivalence principle.* Physical Review Letters, **129**(12), 121102. https://doi.org/10.1103/PhysRevLett.129.121102
