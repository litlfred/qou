# Nuclear Wave-17 Audit: Zero-Fit Buchdahl Compactness Ceiling (`C < 4/9`, `z_s < 2`), Keplerian Millisecond-Pulsar Spin Limit (`PSR J1748-2446ad`), Exact Hartle–Thorne Moment of Inertia (`PSR J0737-3039A`), & Yagi–Yunes `I-Love-Q` Universality

**Date:** 2026-12-24  
**Branch:** `antigravity/n43-wave17-buchdahl-limit-kepler-spin-and-i-love-q`  
**Lean 4.24.0 Module:** [`QOU.Nuclear.BuchdahlKeplerSpinAndILoveQBridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/BuchdahlKeplerSpinAndILoveQBridge.lean) (`18` pure Stage-T2 `[CommRing R]` / `[IsStrictOrderedRing R]` theorems, `0 sorry`, `0` custom axioms, `0/0/0` lint)  
**Certified Probe:** [`buchdahl_kepler_spin_and_i_love_q_probe.py`](file:///home/antigravity/wt/w10/computations/nuclear/buchdahl_kepler_spin_and_i_love_q_probe.py) (`105`-dps `flint.arb` / `95`-dps `mpmath` / `85`-dps output, `0` float64, `fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)  
**Certified Witness:** [`buchdahl-kepler-spin-and-i-love-q-bridge.witness.json`](file:///home/antigravity/wt/w10/computations/nuclear/buchdahl-kepler-spin-and-i-love-q-bridge.witness.json)  
**Upstream Zero-Fit Links:** `#18925` (saturation/symmetry), `#18928` (`7/7` magic chamber `M*/M_N = 0.534101`), `#18965` (TOV/causality), `#18975` (unified Boguta–Bodmer + $\omega-\rho$ + $\zeta$ RMF), `#19020` (hyperon puzzle), `#19044` (Double Pulsar), `#19078` (Wave-16 Direct URCA & multi-messenger NS crust–core).

---

## 1. Executive Summary & Zero-Fit Protocol

With **zero free parameters** (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`), we extend QOU's relativistic neutron-star structure integrator from `#18975` / `#19078` to a simultaneous **4-state pure-`flint.arb` RK4 solver** integrating Tolman–Oppenheimer–Volkoff `(m(r), P(r))`, Hinderer (2008) $\ell = 2$ tidal perturbation `y(r)`, and exact **Hartle (1967) slow-rotation frame-dragging** `w(r) = (r / \bar\omega) d\bar\omega/dr` through the universal Baym–Pethick–Sutherland (1971) + Negele–Vautherin (1973) crust stitched continuously above the sub-saturation spinodal (`P > 0.22 MeV/fm^3`) to all three zero-fit QOU RMF core arms:

1. **`linear_walecka_qhd1`** (`C = 0, \zeta_f = 0, \xi_{\omega\rho} = 0`, stiff Wave-4 baseline: $K_\infty = 573.1\;\mathrm{MeV}, L = 99.0\;\mathrm{MeV}$),
2. **`wave5_unified_h0_invq0`** (`C = 0, \zeta_f = h_0(q_0), \xi_{\omega\rho} = q_0^{-1}`, 100% pure $q_0$ invariants: $K_\infty = 218.5\;\mathrm{MeV}, L = 54.7\;\mathrm{MeV}$),
3. **`wave5_unified_1over5_invq0`** (`C = 0, \zeta_f = 1/5, \xi_{\omega\rho} = q_0^{-1}`, exact rational $\zeta_f = 1/5$: $K_\infty = 227.0\;\mathrm{MeV}, L = 54.4\;\mathrm{MeV}$).

### Headline Physics Findings

1. **Exact Buchdahl Compactness & Redshift Compliance (`12/12` stars):** Every integrated star up to $M_{\max}$ satisfies the exact Buchdahl theorem $C < 4/9$ and gravitational surface redshift ceiling $z_s < 2$. At $1.4 M_\odot$, both unified QOU arms give $z_s = 0.2109$ (`h_0`) and $0.2097$ (`1/5`), matching **`RX J1856.5-3754`** ($z_s = 0.22 \pm 0.05$) within **`-0.18σ` / `-0.21σ`**; at $2.0 M_\odot$, $z_s = 0.388 / 0.379$ (spanning the `EXO 0748-676` $z_s \approx 0.35$ massive-star band), reaching $C_{\max} = 0.2550 / 0.2559$ ($z_{s,\max} = 0.4285 / 0.4311$) at $M_{\max} = 2.034 / 2.052 M_\odot$.
2. **Keplerian Millisecond-Pulsar Spin Falsification of Linear Walecka QHD-I (`PSR J1748-2446ad`, `716.36 Hz`):** At $1.4 M_\odot$, stiff `linear_walecka_qhd1` inflates to $R_{1.4} = 14.725\;\mathrm{km} > R_{\max}^{\mathrm{HZBL}}(716.36\;\mathrm{Hz}) = 14.709\;\mathrm{km}$, yielding **$f_K^{\mathrm{HZBL}} = 715.16\;\mathrm{Hz} < 716.36\;\mathrm{Hz}$** (`691.99 Hz` under Lattimer–Prakash 2004) — **falsified by mass-shedding instability** at $1.4 M_\odot$! In stark contrast, both unified QOU arms (`h_0`, `1/5`) contract to $R_{1.4} = 13.00 / 13.06\;\mathrm{km}$ (within $+0.85\sigma$ of NICER $12.45 \pm 0.65\;\mathrm{km}$) and achieve **$f_K = 861.99\;\mathrm{Hz}$ (`+20.33%` headroom above `PSR J1748-2446ad`, `+20.53%` spin boost over linear Walecka)** and **$856.43\;\mathrm{Hz}$**.
3. **Exact Hartle–Thorne Moment of Inertia for Double Pulsar `PSR J0737-3039A` (`M_A = 1.338185 M_⊙`):**
   - `linear_walecka_qhd1`: $I_A = 2.020 \times 10^{45}\;\mathrm{g\cdot cm}^2$ ($+4.40\sigma$ above Miao et al. 2022 multi-messenger $1.36 \pm 0.15$).
   - `wave5_unified_h0_invq0`: **$I_A = 1.608 \times 10^{45}\;\mathrm{g\cdot cm}^2$** (`53.6%` of Kramer et al. PRX 2021 direct spin-orbit upper bound $I_A < 3.0 \times 10^{45}\;\mathrm{g\cdot cm}^2$; **`2.67×` error collapse** vs linear Walecka; `+1.65σ` Miao 2022, `+1.20σ` Landry–Kumar 2018), delivering a sharp zero-fit **SKA/MeerKAT `10%` measurement prediction of $I_A \in [1.45, 1.77] \times 10^{45}\;\mathrm{g\cdot cm}^2$**.
   - `wave5_unified_1over5_invq0`: **$I_A = 1.619 \times 10^{45}\;\mathrm{g\cdot cm}^2$** (SKA/MeerKAT `10%` forecast $[1.46, 1.78] \times 10^{45}\;\mathrm{g\cdot cm}^2$).
4. **Independent First-Principles Verification of Yagi–Yunes `I-Love-Q` Universality (`< 0.60%` Across ALL `12/12` Stars, `4.4 ppm` on `1.4 M_⊙` `h_0`):** Comparing our exact first-principles Hartle–Thorne $\bar I_{\mathrm{HT}}$ directly against the EOS-independent Yagi–Yunes (2013/2017) universal polynomial $\bar I_{\mathrm{YY}}(\Lambda)$ evaluated on our Hinderer tidal deformability $\Lambda$ across a **`437×` tidal dynamic range** ($\Lambda = 4.60\text{–}2011.9$) achieves:
   - **`0.00044%` (4.4 parts per million!)** at $1.4 M_\odot$ for `wave5_unified_h0_invq0` ($\bar I_{\mathrm{HT}} = 14.373701$ vs $\bar I_{\mathrm{YY}} = 14.373637$),
   - **`0.202%`** at $1.4 M_\odot$ for `wave5_unified_1over5_invq0`,
   - **`0.591%` worst-case maximum** across all 12 benchmark stars (`3` arms × `4` masses)!
   - Conversely, the approximate Lattimer–Schutz (2005) compactness formula $I_{\mathrm{LS}}/(MR^2) = 0.237(1 + 4.2 C + 90 C^4)$ deviates by `11–12%` at $1.4 M_\odot$ and `38–50%` at $M_{\max}$, underscoring the superior accuracy of exact Hartle–Thorne integration and `I-Love-Q` universality.

---

## 2. Certified Zero-Fit Benchmark Table (`12` Stars Across `3` RMF Arms)

| RMF Arm | Star | $M\;[M_\odot]$ | $R\;[\mathrm{km}]$ | $C = \frac{GM}{Rc^2}$ | $z_s$ | $f_K^{\mathrm{HZBL}}\;[\mathrm{Hz}]$ | $\Lambda$ | $\bar I_{\mathrm{HT}}$ | $\bar I_{\mathrm{YY}}(\Lambda)$ | `I-Love` Diff | $\bar Q_{\mathrm{YY}}$ | $I_{45}\;[\mathrm{g\cdot cm}^2]$ |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `linear_walecka_qhd1` | `PSR J0737-3039A` | `1.3382` | `14.649` | `0.1349` | `0.1702` | `704.6` | `2011.9` | `19.446` | `19.406` | `0.208%` | `9.089` | `2.020` |
| `linear_walecka_qhd1` | `1.4 M_⊙` | `1.4000` | `14.725` | `0.1404` | `0.1792` | **`715.2` (FAIL)** | `1586.6` | `18.198` | `18.107` | `0.502%` | `8.462` | `2.165` |
| `linear_walecka_qhd1` | `2.0 M_⊙` | `2.0000` | `15.251` | `0.1936` | `0.2775` | `811.0` | `224.5` | `10.743` | `10.707` | `0.334%` | `4.608` | `3.726` |
| `linear_walecka_qhd1` | `M_max` | `3.0002` | `14.196` | `0.3121` | `0.6311` | `1105.9` | `4.60` | `5.133` | `5.137` | `0.091%` | `1.539` | `6.010` |
| `wave5_unified_h0_invq0` | `PSR J0737-3039A` | `1.3382` | `12.987` | `0.1522` | `0.1989` | `844.2` | `919.7` | `15.474` | `15.509` | `0.225%` | `7.164` | **`1.608`** |
| `wave5_unified_h0_invq0` | `1.4 M_⊙` | `1.4000` | `13.001` | `0.1590` | **`0.2109`** | **`862.0` (PASS)** | `697.9` | `14.374` | `14.374` | **`0.0004%`** | `6.577` | `1.710` |
| `wave5_unified_h0_invq0` | `2.0 M_⊙` | `2.0000` | `12.285` | `0.2404` | `0.3878` | `1121.7` | `36.13` | `7.190` | `7.147` | `0.591%` | `2.624` | `2.494` |
| `wave5_unified_h0_invq0` | `M_max` | `2.0343` | `11.782` | `0.2550` | `0.4285` | `1204.6` | `21.42` | `6.469` | `6.483` | `0.219%` | `2.258` | `2.361` |
| `wave5_unified_1over5_invq0` | `PSR J0737-3039A` | `1.3382` | `13.042` | `0.1515` | `0.1978` | `838.8` | `929.0` | `15.579` | `15.553` | `0.170%` | `7.186` | **`1.619`** |
| `wave5_unified_1over5_invq0` | `1.4 M_⊙` | `1.4000` | `13.058` | `0.1583` | **`0.2097`** | **`856.4` (PASS)** | `721.8` | `14.477` | `14.506` | `0.202%` | `6.647` | `1.722` |
| `wave5_unified_1over5_invq0` | `2.0 M_⊙` | `2.0000` | `12.449` | `0.2372` | `0.3794` | `1099.6` | `42.18` | `7.365` | `7.369` | `0.052%` | `2.747` | `2.555` |
| `wave5_unified_1over5_invq0` | `M_max` | `2.0521` | `11.842` | `0.2559` | `0.4311` | `1200.5` | `20.80` | `6.441` | `6.450` | `0.139%` | `2.239` | `2.413` |

*Note on crust stitching vs bare core:* In Wave 16 (`#19078`), terminating the outer core at `0.55 ρ_0` yielded bare-core radii `R_{1.4} ≈ 12.1 km` and `Λ_{1.4} ≈ 294`. Adding the full `~0.9 km` textbook BPS (1971) + NV (1973) nuclear crust smoothly down to `10^9 g/cm^3` eliminates the artificial `77 MeV/fm^3` surface density discontinuity — collapsing the `I-Love-Q` discrepancy from `23.7–34.5%` down to **`0.0004–0.59%`** across all 12 stars while shifting $R_{1.4}$ to `13.00 km` (`+0.85σ` NICER) and $\Lambda_{1.4}$ to `698` (still well inside the Abbott et al. 2017 GW170817 `≤ 800` upper bound and highlighting the known `~0.8–1.0 km` BPS+NV crust contribution to tidal deformability $\Lambda \propto R^5$).

---

## 3. Formal Stage-T2 Lean 4.24.0 Certification (`18` Theorems)

Module [`QOU.Nuclear.BuchdahlKeplerSpinAndILoveQBridge`](file:///home/antigravity/wt/w10/folio/quantum-observable-universe/lean/QOU/Nuclear/BuchdahlKeplerSpinAndILoveQBridge.lean) is 100% pure Stage-T2 (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`, zero `ℝ`/`ℂ`/`ℚ`, zero `Matrix`, zero `Classical`, zero `sorry`, standard axioms `[propext, Classical.choice, Quot.sound]`, `0/0/0` lint):

- **§1. Buchdahl Compactness Ceiling (`C < 4/9 < 1/2`):**
  - `buchdahl_denominator_sq_identity`, `buchdahl_denominator_pos_iff_nine_c_lt_four` ($3\sqrt{1-2C} - 1 > 0 \iff 9C < 4$), `buchdahl_strictly_below_schwarzschild` ($9C < 4 \implies 2C < 1$), `buchdahl_cleared_hierarchy` ($0 < 18C < 8 < 9$), `compactness_radius_lower_bound_from_buchdahl` ($9GM < 4Rc^2$).
- **§2. Gravitational Surface Redshift Bound (`z_s < 2`):**
  - `surface_redshift_buchdahl_identity`, `surface_redshift_lt_two_iff_buchdahl` ($z_s < 2 \iff 9C < 4$), `surface_redshift_eq_two_at_buchdahl` ($9C = 4 \implies z_s = 2$), `surface_redshift_strict_mono_in_compactness` ($C_1 < C_2 \implies z_1 < z_2$).
- **§3. Keplerian Mass-Shedding Spin–Radius Inversion:**
  - `kepler_radius_upper_bound_from_observed_spin` ($f_{\mathrm{obs}} \le f_K \implies (2\pi f_{\mathrm{obs}})^2 R^3 \le C_K^2 GM$), `kepler_spin_strict_antitone_in_radius` ($R_1 < R_2 \implies f_{K,2} < f_{K,1}$), `kepler_spin_strict_mono_in_mass` ($M_1 < M_2 \implies f_{K,1} < f_{K,2}$).
- **§4. Hartle–Thorne Surface Inertia, Newtonian $\bar I_N = \frac{2}{5} C^{-2}$ & GR Boost:**
  - `newtonian_i_bar_compactness_cleared`, `newtonian_i_bar_compactness_law` ($5 \bar I_N C^2 = 2$), `newtonian_i_bar_strict_antitone_in_compactness`, `hartle_thorne_surface_inertia_bounds` ($(6 + 2w_R)(I/R^3) = w_R \implies 0 < I/R^3 < 1/2$), `hartle_thorne_surface_inertia_strict_mono`, `gr_moment_of_inertia_strictly_exceeds_newtonian` ($I_{\mathrm{GR}} > I_N$).

---

## 4. Numerical Precision & Verification Audit

- **105-dps `flint.arb` vs 95-dps `mpmath` cross-check:** `max |arb - mpmath| = 5.99e-95` (`< 1e-85`).
- **Exact Buchdahl boundary identity:** $|z_s(4/9) - 2| = 0.0$ (exact to 95 dps).
- **Cleared algebraic residuals across all 12 integrated stars:** `max |(1 + z_s)^2 (1 - 2C) - 1| = 0`, `max |(6 + 2 w_R)(I/R^3) - w_R| = 0` (`< 1e-28`).
- **All `10/10` probe assertions PASS** under `QOU_WITNESS_STRICT_FLOAT64=1`.

---

## 5. Literature References

1. H. A. Buchdahl, *"General Relativistic Fluid Spheres"*, Phys. Rev. **116**, 1027 (1959).
2. J. B. Hartle, *"Slowly Rotating Relativistic Stars. I. Equations of Structure"*, Astrophys. J. **150**, 1005 (1967).
3. G. Baym, C. Pethick, and P. Sutherland, *"The Ground State of Matter at High Densities: Equation of State and Stellar Models"*, Astrophys. J. **170**, 299 (1971).
4. J. W. Negele and D. Vautherin, *"Neutron Star Matter at Sub-Nuclear Densities"*, Nucl. Phys. A **207**, 298 (1973).
5. J. M. Lattimer and M. Prakash, *"The Physics of Neutron Stars"*, Science **304**, 536 (2004).
6. J. M. Lattimer and B. F. Schutz, *"Constraining the Equation of State with Moment of Inertia Measurements"*, Astrophys. J. **629**, 979 (2005).
7. J. W. T. Hessels et al., *"A Radio Pulsar Spinning at 716 Hz"* (`PSR J1748-2446ad`), Science **311**, 1901 (2006).
8. T. Hinderer, *"Tidal Love Numbers of Neutron Stars"*, Astrophys. J. **677**, 1216 (2008).
9. P. Haensel, J. L. Zdunik, M. Bejger, and J. M. Lattimer, *"Keplerian Frequency of Uniformly Rotating Neutron Stars and Strange Stars"*, Astron. Astrophys. **502**, 605 (2009).
10. K. Yagi and N. Yunes, *"I-Love-Q: Unexpected Universal Relations for Neutron Stars and Quark Stars"*, Science **341**, 365 (2013); Phys. Rep. **681**, 1 (2017).
11. P. Landry and B. Kumar, *"Constraints on the Moment of Inertia of PSR J0737-3039A from GW170817"*, Astrophys. J. Lett. **868**, L22 (2018).
12. M. Kramer et al., *"Strong-Field Gravity Tests with the Double Pulsar"* (`PSR J0737-3039A`), Phys. Rev. X **11**, 041050 (2021).
13. Z. Miao, A. Li, and Z.-G. Dai, *"On the Moment of Inertia of PSR J0737-3039A from LIGO/Virgo and NICER"*, Mon. Not. R. Astron. Soc. **515**, 5071 (2022).
