# Audit: Complete 4-Decade QCD Asymptotic-Freedom Running Ladder (`M_tau -> 2 TeV`), Exact Gross–Wilczek–Politzer / Caswell–Jones Casimir & Banks–Zaks Windows (`SU(3)` & `SU(7)_dark`), and `CMS / ATLAS` TeV Running

- **Date:** 2026-12-30
- **Stage / Ring Tier:** Pure Stage-`T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` division/field hypotheses, `0` global instances, `0` unproved placeholders, standard Lean axioms only)
- **Lean 4 File (`v4.35.0`):** `folio/quantum-observable-universe/lean/QOU/MassTheory/QCDAsymptoticFreedomCasimirWindowAndTeVRunningBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe & Witness:**
  - `computations/standard_model/qcd_asymptotic_freedom_and_tev_running_probe.py`
  - `computations/standard_model/qcd-asymptotic-freedom-and-tev-running.witness.json`
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, `raw_float64_count = 0`
- **Upstream Continuity:** `#21770` (`m_c, m_b, m_t` matching thresholds), `#21900` (4-loop `alpha_s(M_Z) = 0.117875747576`), `#21967` & `#21981` (exact 56-order Cauchy–Kovalevskaya 4-loop QCD RG engine)

---

## 1. Executive Summary

Starting from QOU's zero-fit `#21900` strong coupling `alpha_s(M_Z) = 0.117875747576` (`-0.14 sigma` vs. PDG 2024 `0.1180 ± 0.0009`) and `#21770` heavy-quark thresholds (`m_c = 1.29002 GeV`, `m_b = 4.15379 GeV`, `m_t = 163.4125 GeV`), this audit formally proves and dual-engine certifies:

1. **Exact Gross–Wilczek–Politzer `beta_0` & Caswell–Jones `beta_1` Casimir Windows (`SU(3)` & `SU(7)_dark`):**
   - Asymptotic freedom `3 beta_0 = 11 N_c - 2 n_f > 0 <-> 2 n_f < 11 N_c` holds up to `n_f <= 16` for `SU(3)` and `n_f <= 38` for `SU(7)_dark`, with exact pure-YM (`n_f = 0`) ratios `beta_0(7)/beta_0(3) = 7/3` and `beta_1(7)/beta_1(3) = 49/9`.
   - The cleared 2-loop Caswell–Jones polynomial `3 N_c beta_1 = 34 N_c^3 - (13 N_c^2 - 3) n_f` flips sign at `n_f = 153/19 = 8.053` for `SU(3)` (opening the Banks–Zaks conformal window `n_f in {9..16}`) and at `n_f = 5831/317 = 18.394` for `SU(7)_dark` (opening `n_f in {19..38}`). Consequently, Standard Model QCD (`n_f <= 6`) and pure-YM `SU(7)_dark` (`n_f = 0`) both have `beta_0 > 0` and `beta_1 > 0`, placing them strictly outside the conformal window and unconditionally in the confining IR regime.
2. **4-Decade 4-Loop Asymptotic-Freedom Running Ladder (`1.777 GeV` to `2000 GeV`):**
   Using exact 56-order Cauchy–Kovalevskaya polynomial Taylor stepping (`0` quadrature calls) with 3-loop Chetyrkin–Kniehl–Steinhauser decoupling, **all `8` world benchmarks from `M_tau` to `CMS 1.5 TeV` multi-jets lock within `±0.40 sigma`** (`-0.40 sigma` to `+0.17 sigma`) with zero free parameters!
3. **Exact 4-Loop `Lambda_MSbar^{(5, 4, 3)}` (`0` Quadrature Calls):**
   Evaluated via exact 120-term analytical Maclaurin integration of the rational RG-invariant remainder, yielding `Lambda_MSbar^{(5)} = 207.182 MeV` (`-0.068 sigma` vs. PDG 2024 `208 ± 12 MeV`, with `34 GeV vs. M_Z` exact RG invariance `6.49e-101`), `Lambda_MSbar^{(4)} = 286.851 MeV` (`-0.22 sigma`), and `Lambda_MSbar^{(3)} = 327.396 MeV` (`-0.33 sigma`).

All `67` derived numerical quantities are independently certified at `120`-dps `python-flint` (`flint.arb`) and `115`-dps `mpmath` (`with mp.workdps(115):`) with maximum relative discrepancy `1.56798e-115` (`Lambda_nf5_MeV`), maximum FLINT Arb relative ball radius `4.72161e-117`, and `0` exact SymPy ring defects.

---

## 2. Stage-`T2` Lean 4 Theorem Inventory

Verified with Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0` critical / `0` major / `0` minor), and `0` forbidden tokens:

| Section | Lean Theorem | Exact Cleared Statement (`[CommRing R]` / ordered ring) |
|---|---|---|
| §1 | `caswell_jones_b1_casimir_cleared` | `34 N_c^3 - 10 N_c^2 n_f - 3 (N_c^2 - 1) n_f = 34 N_c^3 - (13 N_c^2 - 3) n_f` |
| §1 | `caswell_jones_su3_and_su7_factorizations` | `N_c = 3 => 6(153 - 19 n_f)`; `N_c = 7 => 2(5831 - 317 n_f)` |
| §1 | `pure_ym_su7_over_su3_beta_ratios` | Pure-YM (`n_f = 0`) ratios `b_0(7)/b_0(3) = 7/3` and `b_1(7)/b_1(3) = 49/9` |
| §1 | `asymptotic_freedom_b0_pos_iff` | `0 < b_0 <-> 2 n_f < 11 N_c` |
| §1 | `su3_and_su7_pure_ym_b0_ratio` | `3 b_0(7) = 7 b_0(3)` and `0 < b_0(3) < b_0(7)` |
| §1 | `su3_asymptotic_freedom_and_banks_zaks_boundaries` | `n_f <= 6 => b_0, b_1 > 0`; `9 <= n_f <= 16 => b_0 > 0, b_1 < 0`; `n_f >= 17 => b_0 < 0` |
| §1 | `su7_dark_asymptotic_freedom_and_banks_zaks_boundaries` | `n_f <= 18 => b_0, b_1 > 0`; `19 <= n_f <= 38 => b_0 > 0, b_1 < 0`; `n_f >= 39 => b_0 < 0` |
| §1 | `banks_zaks_ir_fixed_point_pos` | `b_0 > 0`, `b_1 < 0`, `b_0 + b_1 a_* = 0` `=>` `a_* > 0` |
| §2 | `one_loop_rg_cleared_difference` | `a_2(1 + b_0 L a_1) = a_1` `=>` `a_1 - a_2 = b_0 L a_1 a_2` |
| §2 | `one_loop_asymptotic_freedom_strict_decrease` | `b_0 > 0, L > 0, a_1 > 0, a_2 > 0` `=>` `a_2 < a_1` |
| §2 | `flavor_threshold_b0_step_cleared` + `flavor_threshold_strict_slope_flattening` | `3(b_0(n_f) - b_0(n_f+1)) = 2` and `b_0(n_f+1) < b_0(n_f)` |
| §3 | `QCDAsymptoticFreedomQuarantinePremise` + `combined_asymptotic_freedom_and_conformal_window_lock` | Zero-global-instance Tier-2 quarantine premise class uniting §§1–2 |

---

## 3. Certified 4-Decade QCD Running Ladder (`1.777 GeV -> 2000 GeV`)

| Scale | `mu` [GeV] | `n_f` | QOU Zero-Fit `alpha_s^{(4L)}` | Benchmark (`COMPARISON_BOUNDARY_EXPERIMENTAL`) | Pull |
|---|---:|---:|---:|---|---:|
| `M_tau` | `1.77686` | `3` | `0.310369` | `0.314 ± 0.014` (PDG 2024 `tau`-decay compilation) | `-0.26 sigma` |
| `m_b` | `4.18` | `5` | `0.224144` | `0.225 ± 0.006` (PDG 2024 heavy-quarkonia / lattice) | `-0.14 sigma` |
| `Upsilon` | `10.5` | `5` | `0.175932` | `0.178 ± 0.008` (PDG 2024 `Upsilon` / `e+e-`) | `-0.26 sigma` |
| `PETRA` | `34.0` | `5` | `0.138614` | `0.141 ± 0.006` (PDG 2024 `e+e-` event shapes / `R`) | `-0.40 sigma` |
| `Z`-pole | `91.1876` | `5` | `0.117876` | `0.1180 ± 0.0009` (PDG 2024 world average) | `-0.14 sigma` |
| `t tbar` | `173.0` | `6` | `0.107609` | `0.1079 ± 0.0028` (CMS / ATLAS `t tbar` compilation) | `-0.10 sigma` |
| LHC jets | `500.0` | `6` | `0.095143` | `0.0947 ± 0.0026` (ATLAS 2023 / CMS 2024 inclusive jets) | `+0.17 sigma` |
| CMS multi-jet | `1500.0` | `6` | `0.084984` | `0.0846 ± 0.0026` (CMS 2024 `13 TeV` multi-jet running) | `+0.15 sigma` |
| LHC frontier | `2000.0` | `6` | `0.082677` | Falsifiable `2 TeV` high-`p_T` frontier prediction | — |

### Exact 4-Loop `Lambda_MSbar^{(5, 4, 3)}`

| Active Flavors | QOU Exact 4-Loop `Lambda_MSbar` [MeV] | PDG 2024 Benchmark [MeV] | Pull | Exact RG Invariance (`34 GeV vs. M_Z`) |
|---:|---:|---:|---:|---:|
| `n_f = 5` | `207.182` | `208 ± 12` | `-0.068 sigma` | `6.49e-101` |
| `n_f = 4` | `286.851` | `290 ± 14` | `-0.22 sigma` | — |
| `n_f = 3` | `327.396` | `332 ± 14` | `-0.33 sigma` | — |

---

## 4. `SU(3)` vs. `SU(7)_dark` Banks–Zaks Conformal-Window Boundaries

In standard `a = alpha_s / pi` normalization (`b_0 = (11 N_c - 2 n_f)/12`, `b_1 = [34 N_c^3 - (13 N_c^2 - 3) n_f]/(48 N_c)`):

| Gauge Group | `n_f` | `b_0` | `b_1` | Regime | 2-Loop IR Fixed Point `alpha_* = -pi b_0 / b_1` |
|---|---:|---:|---:|---|---:|
| `SU(3)` | `0` (pure YM) | `2.75000` | `6.37500` | Confining (`b_0 > 0, b_1 > 0`) | none |
| `SU(3)` | `3, 4, 5, 6` (SM) | `2.250 -> 1.750` | `4.000 -> 1.625` | Confining (`b_0 > 0, b_1 > 0`) | none |
| `SU(3)` | `8` | `1.41667` | `+0.04167` | Last confining integer `n_f` | none |
| `SU(3)` | `9` | `1.25000` | `-0.75000` | Banks–Zaks window onset | `5.23599` |
| `SU(3)` | `12` | `0.75000` | `-3.12500` | Banks–Zaks window interior | `0.75398` |
| `SU(3)` | `16` | `0.08333` | `-6.29167` | Perturbative Banks–Zaks limit | `0.04161` |
| `SU(3)` | `17` | `-0.08333` | `-7.08333` | Loss of asymptotic freedom | IR-free |
| `SU(7)_dark` | `0` (pure YM) | `6.41667` | `34.70833` | Confining (`7/3` × `SU(3)` `b_0`) | none |
| `SU(7)_dark` | `18` | `3.41667` | `+0.74405` | Last confining integer `n_f` | none |
| `SU(7)_dark` | `19` | `3.25000` | `-1.14286` | Banks–Zaks window onset | `4.46695` |
| `SU(7)_dark` | `28` | `1.75000` | `-18.12500` | Banks–Zaks window interior | `0.15166` |
| `SU(7)_dark` | `38` | `0.08333` | `-36.99405` | Perturbative Banks–Zaks limit | `0.00354` |
| `SU(7)_dark` | `39` | `-0.08333` | `-38.88095` | Loss of asymptotic freedom | IR-free |

---

## 5. Honest Quarantine Boundaries (`fake_retirements = 0`)

- **Tier-1 (Proved unconditionally in Lean 4 over `[CommRing R]` / ordered ring):** Gross–Wilczek–Politzer `beta_0` asymptotic-freedom equivalence, Caswell–Jones `beta_1` Casimir expansion and `SU(3)` / `SU(7)_dark` factorizations, pure-YM `7/3` and `49/9` beta ratios, exact Banks–Zaks window inequalities (`n_f in {9..16}` for `SU(3)`, `{19..38}` for `SU(7)_dark`), IR fixed-point positivity, 1-loop running monotonicity, and heavy-flavor slope flattening.
- **Tier-2 (Explicitly quarantined via `QCDAsymptoticFreedomQuarantinePremise`, `0` global instances):**
  1. Higher-loop `MSbar` beta-function coefficients (`beta_2, beta_3`, van Ritbergen–Vermaseren–Larin 1997; 5-loop `beta_4` Baikov–Chetyrkin–Kühn 2017) and 3-loop Chetyrkin–Kniehl–Steinhauser decoupling relations at `m_c, m_b, m_t`.
  2. Non-perturbative lower edge of the conformal window (where 2-loop `alpha_*` becomes strong near `n_f = 9–11` for `SU(3)` and lattice QCD determines chiral symmetry breaking).
  3. All experimental running compilations (`PDG 2024`, `CMS 2024`, `ATLAS 2023`) isolated strictly inside `COMPARISON_BOUNDARY_EXPERIMENTAL` (`measurement_based_pass_fail_gates = 0`).

---

## Literature

1. D. J. Gross and F. Wilczek, "Ultraviolet Behavior of Non-Abelian Gauge Theories," *Phys. Rev. Lett.* **30**, 1343 (1973).
2. H. D. Politzer, "Reliable Perturbative Results for Strong Interactions?," *Phys. Rev. Lett.* **30**, 1346 (1973).
3. W. E. Caswell, "Asymptotic Behavior of Non-Abelian Gauge Theories to Two-Loop Order," *Phys. Rev. Lett.* **33**, 244 (1974).
4. D. R. T. Jones, "Two-Loop Diagrams in Yang–Mills Theory," *Nucl. Phys. B* **75**, 531 (1974).
5. T. Banks and A. Zaks, "On the Phase Structure of Vector-Like Gauge Theories with Massless Fermions," *Nucl. Phys. B* **196**, 189 (1982).
6. T. van Ritbergen, J. A. M. Vermaseren, and S. A. Larin, "The Four-Loop Beta-Function in Quantum Chromodynamics," *Phys. Lett. B* **400**, 379 (1997), `hep-ph/9701390`.
7. K. G. Chetyrkin, B. A. Kniehl, and M. Steinhauser, "Strong Coupling Constant with Flavour Thresholds at Four Loops in the `MSbar` Scheme," *Phys. Rev. Lett.* **79**, 2184 (1997), `hep-ph/9706430`.
8. ATLAS Collaboration, "Determination of the Strong Coupling Constant from Transverse Energy–Energy Correlations in Multijet Events at `sqrt(s) = 13 TeV` with the ATLAS Detector," *JHEP* **07**, 085 (2023), `arXiv:2301.09351`.
9. CMS Collaboration, "Measurement of Multi-Jet Azimuthal Correlations and Determination of the Strong Coupling Constant in Proton–Proton Collisions at `sqrt(s) = 13 TeV`," *Eur. Phys. J. C* **84**, 842 (2024), `arXiv:2404.16082`; and CMS `t tbar` `alpha_s(m_t)` combination, *Eur. Phys. J. C* **80**, 658 (2020).
10. S. Navas *et al.* (Particle Data Group), *Review of Particle Physics* (Quantum Chromodynamics Review), *Phys. Rev. D* **110**, 030001 (2024).
11. QOU Merged Upstream Bridges: `#21770` (six quark masses), `#21900` (4-loop `alpha_s(M_Z)`), `#21967` (4-loop DIS sum rules), and `#21981` (4-loop Adler `R(s)` threshold staircase).
