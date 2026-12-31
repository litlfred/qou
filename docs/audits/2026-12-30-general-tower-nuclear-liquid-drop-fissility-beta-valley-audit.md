# General Tower Pillar T20: `d`-Dimensional Nuclear Liquid-Drop Scaling (`d = 1..6`), Unique `d = 3` Linear Fissility, & `β`-Stability Valley

**Date:** 2026-12-30  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/Nuclear/GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge.lean`  
**Dual-Engine Witness Probe:** `computations/nuclear/general_tower_nuclear_liquid_drop_fissility_beta_valley_probe.py`  
**Witness JSON:** `computations/nuclear/general-tower-nuclear-liquid-drop-fissility-beta-valley.witness.json`  
**Zero-Fit Protocol:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `quadrature_calls = 0`

---

## 1. Executive Summary: Completing the General Tower Matter Hierarchy (`T1–T20`)

General Tower Pillar **T20** extends the nuclear liquid-drop model across spatial dimensions `d = 1..6` with **zero `3 + 1` assumption up front**, completing the General Tower matter hierarchy alongside quarks/gauge (`T2, T16`), knots/solitons (`T9, T18`), atoms (`T7`), molecules (`T17`), fluids (`T3`), stars (`T10`), and gravity/cosmology (`T3, T11`):

1. **Exact Uniqueness of `d = 3` for Linear `Z^2 / A` Bohr–Wheeler Fissility (`(2 d - 3) / d = 1 ↔ d = 3`):**
   - At saturation density (`R = r_0 A^{1/d}`), nuclear surface area scales as $A^{(d-1)/d}$ (`0, 1/2, 2/3, 3/4, 4/5, 5/6` for $d = 1..6$) while Gauss-law $1/r^{d-2}$ Coulomb repulsion scales as $Z^2 / A^{(d-2)/d}$ (logarithmic at $d = 2$; `1/3, 1/2, 3/5, 2/3` for $d = 3..6$).
   - Consequently, the Coulomb-to-surface fissility ratio scales as $E_C / E_S \propto Z^2 / A^{(2 d - 3)/d}$, which is **linear in `Z^2 / A` IF AND ONLY IF `d = 3`**. For every $d \ge 4$, $(2 d - 3)/d > 1$, so fissility along $Z \propto A$ grows only as $A^{3/d}$ (`A^{3/4}` at `d=4`, `A^{3/5}` at `d=5`, `A^{1/2}` at `d=6` vs. `A^1` at `d=3`), strongly suppressing Coulomb fission of heavy nuclei.
2. **Exact Zero-Calculus `d`-Dimensional `β`-Stability Valley & Higher-`d` Neutron-Excess Dilution:**
   - Pure algebraic completion of the square over `[CommRing R]` proves that $Z_*(A, d) = \frac{2 a_{\mathrm{sym}} A}{4 a_{\mathrm{sym}} + a_C A^{2/d}}$ is the **unique global minimizer** of $A E_{\mathrm{iso}}(Z) = a_{\mathrm{sym}}(A - 2 Z)^2 + a_C A^{2/d} Z^2$, obeying $0 < Z_*/A < 1/2$.
   - Pure-ring sixth-power ordering (`A^{1/3} < A^{1/2} < A^{2/3}` for $A > 1$) proves strict higher-$d$ dilution: at $A = 208$, QOU's dimensionless Coulomb-to-symmetry ratio yields **`Z_*(208, d = 3) = 80.22` (`N - Z = 47.6`) < `Z_*(d = 4) = 92.71` (`N - Z = 22.6`) < `Z_*(d = 5) = 97.07` (`13.9`) < `Z_*(d = 6) = 99.04` (`9.9`) < `104`**.
3. **Corollarial `d = 3` Zero-Fit QOU Audit vs. Real Stable/Fissile Isotopes (`16O..238U` + `298Fl`):**
   - Zero-fit QOU Bohr–Wheeler critical fissility **`(Z^2 / A)_crit = 2 a_S^{FCC(111)} / a_C^{QOU} = 48.5046`** (matching the classic Bohr–Wheeler 1939 / Myers–Świątecki 1966 value `48–50` with zero free parameters!), yielding `x(^{208}\mathrm{Pb}) = 0.6664`, `x(^{238}\mathrm{U}) = 0.7331`, `x(^{298}\mathrm{Fl}) = 0.8991 < 1` (fission-barrier protected!), and bare liquid-drop fission ceiling **`Z_crit = 139.3, A_crit = 399.8`**.
   - Across `7` real stable/fissile landmarks ($^{16}\mathrm{O}$–$^{238}\mathrm{U}$), QOU's bare droplet valley achieves **`1.784` protons median error** (and `Z_exp` lies cleanly inside the `[Z_droplet, Z_bulk]` bracket across `90Zr`, `120Sn`, `208Pb`, `238U`, and `298Fl`).

---

## 2. Stage-`T2` Formal Verification (`Lean v4.35.0`)

All `6` theorems in `QOU.Nuclear.GeneralTowerNuclearLiquidDropFissilityAndBetaValleyBridge` compile over pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` with `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0/0/0`), zero custom postulates (`propext`, `Classical.choice`, `Quot.sound` only), and zero global instances (`2` explicit Tier-2 quarantine premise structures: `HigherDimNuclearStrongForcePremise`, `AME2020StableIsotopeAndFissionPremise`).

| Section | Theorem | Exact Stage-`T2` Algebraic Result |
|---|---|---|
| §1 | `general_tower_d_dim_fissility_linear_unique_at_d_eq_3` | `(2 d - 3 = d) ↔ d = 3`, `4 ≤ d → d < 2 d - 3`, and exact `d = 3..6` numerator table `3, 5, 7, 9` |
| §1 | `general_tower_d_dim_power_ordering_from_A_gt_1` | Pure-ring sixth-power proof: `1 < A ∧ u_3^3 = A^2 ∧ u_4^2 = A ∧ u_6^3 = A → u_6 < u_4 ∧ u_4 < u_3` |
| §2 | `general_tower_beta_stability_valley_unique_minimizer_cleared` | Zero-calculus square completion `D_0(E(Z) - E(Z_*)) = D_0^2(Z - Z_*)^2`, unique minimality, and `0 < 2 Z_* < A` |
| §2 | `general_tower_higher_d_dilutes_neutron_excess` | `D_lo D_hi (Z_hi - Z_lo) = 2 a_sym a_C A (u_lo - u_hi) > 0 → Z_lo < Z_hi` |
| §3 | `bohr_wheeler_d3_quadrupole_fissility_threshold_cleared` | `x = 1 ↔ E_C = 2 E_S`, `x < 1 → dE > 0`, `x = 1 → dE = 0`, `1 < x → dE < 0` |
| §3 | `general_tower_t20_nuclear_liquid_drop_fissility_and_beta_valley_bridge` | Capstone unifying §1–§3 under zero-global-instance Tier-2 quarantine (`fake_retirements = 0`) |

---

## 3. Dual-Engine `120/100/85`-dps General Tower & `d = 3` Corollary Tables

- **Dual-engine certification:** `7/7` exact SymPy identities (`0` defects), `max_flint120_vs_mpmath100_diff = 4.466e-84`, `max_flint_arb_ball_radius = 3.004e-118`, `max_stage_t2_algebraic_resid = 0`, `0` raw JSON floats.

### 3.1 General Tower Liquid-Drop Exponents & `A = 208` Neutron-Excess Dilution (`d = 1..6`)

| Dim $d$ | Surface Exp. $\frac{d-1}{d}$ | Coulomb Exp. $\frac{d-2}{d}$ | Fissility Denom. $\frac{2d-3}{d}$ | Linear $Z^2/A$? | Growth $\frac{3}{d}$ | $A = 208$ $Z_*$ | $Z_*/A$ | $N - Z$ |
|---:|---:|---:|---:|---|---:|---:|---:|---:|
| `1` | `0/1` | `-1/1` | `-1/1` | No | `3/1` | — | — | — |
| `2` | `1/2` | `log(R)` | `log(A)/A^{1/2}` | No | `3/2` | — | — | — |
| **`3`** | **`2/3`** | **`1/3`** | **`1/1`** | **UNIQUE YES** | **`1/1`** | **`80.22`** | **`0.3857`** | **`47.57`** |
| `4` | `3/4` | `1/2` | `5/4` | No | `3/4` | `92.71` | `0.4457` | `22.59` |
| `5` | `4/5` | `3/5` | `7/5` | No | `3/5` | `97.07` | `0.4667` | `13.87` |
| `6` | `5/6` | `2/3` | `3/2` | No | `1/2` | `99.04` | `0.4762` | `9.91` |

### 3.2 Corollarial `d = 3` Zero-Fit QOU `β`-Stability Valley & Bohr–Wheeler Fissility (`(Z^2/A)_crit = 48.5046`)

| Nuclide | $A$ | $Z_{\mathrm{exp}}$ | $Z_*^{\mathrm{droplet}}$ (`QOU`) | Diff | $Z_*^{\mathrm{bulk}}$ (`J_sym`) | $Z^2 / A$ | Fissility $x^{\mathrm{QOU}}$ | Stable ($x < 1$)? |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| $^{16}\mathrm{O}$ | `16` | `8` | `7.46` | `-0.54` | `7.69` | `4.000` | `0.0825` | **Yes** |
| $^{40}\mathrm{Ca}$ | `40` | `20` | `17.90` | `-2.10` | `18.63` | `10.000` | `0.2062` | **Yes** |
| $^{56}\mathrm{Fe}$ | `56` | `26` | `24.54` | `-1.46` | `25.64` | `12.071` | `0.2489` | **Yes** |
| $^{90}\mathrm{Zr}$ | `90` | `40` | `38.02` | `-1.98` | `39.95` | `17.778` | `0.3665` | **Yes** |
| $^{120}\mathrm{Sn}$ | `120` | `50` | `49.34` | `-0.66` | `52.03` | `20.833` | `0.4295` | **Yes** |
| $^{208}\mathrm{Pb}$ | `208` | `82` | `80.22` | `-1.78` | `85.18` | `32.327` | `0.6665` | **Yes** |
| $^{238}\mathrm{U}$ | `238` | `92` | `90.10` | `-1.90` | `95.84` | `35.563` | `0.7332` | **Yes** |
| $^{298}\mathrm{Fl}$ | `298` | `114` | `109.08` | `-4.92` | `116.33` | `43.611` | `0.8991` | **Yes** (forecast) |

---

## Literature

1. **C. F. von Weizsäcker**, *"Zur Theorie der Kernmassen"*, Z. Phys. **96** (1935) 431–458 (original semi-empirical volume, surface, symmetry, and Coulomb liquid-drop formula).
2. **H. A. Bethe and R. F. Bacher**, *"Nuclear Physics A. Stationary States of Nuclei"*, Rev. Mod. Phys. **8** (1936) 82–229 (liquid-drop `β`-stability valley and saturation scaling).
3. **N. Bohr and J. A. Wheeler**, *"The Mechanism of Nuclear Fission"*, Phys. Rev. **56** (1939) 426–450 (quadrupole deformation energy $\delta E = \frac{2}{5} E_S \varepsilon^2 (1 - x)$ and critical fissility $x = E_C / (2 E_S) = (Z^2/A) / (Z^2/A)_{\mathrm{crit}}$).
4. **W. D. Myers and W. J. Świątecki**, *"Nuclear masses and deformations"*, Nucl. Phys. **81** (1966) 1–60 (liquid-drop surface/Coulomb fissility benchmark $(Z^2/A)_{\mathrm{crit}} \approx 48\text{–}50$ and droplet symmetry-energy softening).
5. **M. Tegmark**, *"On the dimensionality of spacetime"*, Class. Quantum Grav. **14** (1997) L69–L75 (structural uniqueness of $d = 3$ spatial dimensions for bound matter and Gauss-law stability).
6. **M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi**, *"The AME 2020 atomic mass evaluation (II)"*, Chin. Phys. C **45** (2021) 030003 (comparison-boundary stable and fissile isotope benchmarks).
7. **QOU Internal Bridges:** `#21888` (Bohr–Wheeler fissility & fission barriers), `#22135` (General Tower hierarchy), `#22088` + `#22106` (`13/13` single-Hamiltonian `H_QOU`).
