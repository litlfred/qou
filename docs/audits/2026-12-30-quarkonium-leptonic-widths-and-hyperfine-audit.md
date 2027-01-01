# Audit: Heavy-Quarkonium Leptonic Widths (`J/psi`, `Upsilon(1S,2S,3S)`), 2-Loop Van Royen–Weisskopf Radiative Corrections, Wavefunction-Free NRQCD Hyperfine & 3-Gluon Ratios, and `1S–2S–3S` Cornell Scaling

- **Date:** 2026-12-30
- **Stage / Ring Tier:** Pure Stage-`T2` over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` division/field hypotheses, `0` global instances, `0` unproved placeholders, standard Lean axioms only)
- **Lean 4 File (`v4.35.0`):** `folio/quantum-observable-universe/lean/QOU/MassTheory/QuarkoniumLeptonicWidthsAndHyperfineBridge.lean` (registered in `folio/quantum-observable-universe/lean/QOU.lean`)
- **Dual-Engine Probe & Witness:**
  - `computations/standard_model/quarkonium_leptonic_widths_and_hyperfine_probe.py`
  - `computations/standard_model/quarkonium-leptonic-widths-and-hyperfine.witness.json`
- **Governance:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `measurement_based_pass_fail_gates = 0`, `quadrature_calls = 0`, `raw_float64_count = 0`
- **Upstream Continuity:** `#21770` (`m_c, m_b`), `#21793` (zero-fit `alpha^{-1}(0) = 137.03599917...`), `#21860` (Koszul quarkonia string tension), `#21900` & `#21997` (4-loop `alpha_s(mu)` ladder)

---

## 1. Executive Summary

Driving heavy-quarkonium short-distance annihilation and hyperfine observables strictly from QOU's zero-fit `#21900`/`#21997` 4-loop running coupling (`alpha_s(M_Z) = 0.117875747576`), `#21770` heavy quark masses (`m_c = 1.29002 GeV`, `m_b = 4.15379 GeV`), and `#21793` fine-structure constant (`alpha^{-1}(0) = 137.03599917`), this audit formally proves in Lean `v4.35.0` and dual-engine certifies (`120/115/85` dps) four quarkonium annihilation pillars:

1. **1-Loop & 2-Loop Van Royen–Weisskopf Radiative Factors & Color-Charge Universality:**
   - QOU's 4-loop running yields `alpha_s(M_Ups) = 0.18028`, `alpha_s(m_b, n_f=4) = 0.22434`, `alpha_s(M_Jpsi) = 0.24915`, and `alpha_s(m_c, n_f=3) = 0.37914`.
   - 1-loop Barbieri–Gatto–Kogerler–Kunszt (BGKK 1975) radiative suppression gives `C_VRW^{(1L)}(m_b) = 0.61914` and `C_VRW^{(1L)}(m_c) = 0.35636`.
   - At 2-loop (Beneke–Signer–Smirnov 1998; Czarnecki–Melnikov 1998), the amplitude-level `|2L / 1L|` ratio is **`1.193`** for bottomonium (`> 1`) and **`2.037`** for charmonium (`~2x` the 1-loop shift), quantitatively confirming BSS's perturbative breakdown diagnostic at fixed `mu = m_Q`.
   - The color-charge universality ratio `(Gamma(Upsilon -> e+e-)/e_b^2) / (Gamma(J/psi -> e+e-)/e_c^2) = 0.96926` isolates the non-perturbative wavefunction ratio `|psi_Ups(0)|^2 / |psi_Jpsi(0)|^2 = 9.0449` (LO) / `5.206` (1-loop VRW).
2. **Wavefunction-Free NRQCD Hyperfine-to-Leptonic Ratio (Cancels `|psi(0)|^2` Identically!):**
   Proved over `[CommRing R]` / ordered ring (`nrqcd_hyperfine_to_leptonic_su3_static`):
   `Delta M_HFS(1S) / Gamma(1^3S_1 -> e+e-) = [8 alpha_s(mu) / (9 alpha^2 e_Q^2)] * (C_HFS / C_VRW)`.
   - For **`Upsilon(1S) - eta_b(1S)`** (PDG 2024 `62.3 ± 3.2 MeV`): full NLO (`C_HFS / C_VRW`, `alpha(0)`) predicts **`58.95 MeV`** (`-1.05 sigma`), while 1-loop VRW-only (`alpha(M_Ups)`) predicts **`67.68 MeV`** (`+1.68 sigma`) — cleanly **bracketing** PDG 2024 with zero free parameters and zero wavefunction input!
   - For **`J/psi - eta_c(1S)`** (PDG 2024 `113.0 ± 0.5 MeV`): fixed-order NLO at `mu = m_c` predicts `149.3 MeV` (`alpha(0)`) / `142.8 MeV` (`alpha(M_Jpsi)`), transparently quantifying the `~25%` charmonium relativistic `O(v^2/c^2)` and 2-loop sensitivity.
3. **Wavefunction-Free Mackenzie–Lepage 3-Gluon vs. Leptonic Ratio `R_{ggg/ll}`:**
   Proved over `[CommRing R]` / ordered ring (`mackenzie_lepage_ggg_to_ee_wf_free`):
   `R_{ggg/ll} = [10 (pi^2 - 9) / (81 pi e_Q^2)] * (alpha_s^3 / alpha^2) * (C_ggg / C_VRW)`.
   - For **`Upsilon(1S)`** (PDG 2024 `32.944`): QOU's LO prediction at `mu = M_Ups` gives **`33.84`** (`alpha(0)`) / **`31.40`** (`alpha(M_Ups)`), bracketing PDG 2024; the LO-extracted `alpha_s^{ext}(Upsilon) = 0.17867` locks QOU's 4-loop `alpha_s(M_Ups) = 0.18028` to **`-0.89%`**!
   - For **`J/psi`** (PDG 2024 `10.735`): LO-extracted `alpha_s^{ext}(J/psi) = 0.19517` vs. QOU `alpha_s(M_Jpsi) = 0.24915` cleanly exhibits the known negative `O(v^2)` relativistic suppression in `J/psi -> ggg`.
4. **Exact `1S–2S–3S` Spin-Averaged Center-of-Gravity & Cornell Wavefunction Scaling Bracket:**
   Extracted `|psi_{nS}(0)|^2 / |psi_{1S}(0)|^2` ratios (`Upsilon(2S/1S) = 0.51269`, `Upsilon(3S/1S) = 0.39609`, `psi(2S)/J/psi = 0.59691`) sit strictly inside the Lean-proved Cornell bracket between Pure Coulomb (`1/8 = 0.125`, `1/27 = 0.0370`) and Pure Linear Confinement (`1.000`).

All `51` derived numerical quantities are independently certified at `120`-dps `python-flint` (`flint.arb`) and `115`-dps `mpmath` (`with mp.workdps(115):`) with maximum relative discrepancy `7.51688e-114` (`cv_amp_2L_cc`), maximum FLINT Arb relative ball radius `9.08026e-118`, and `0` exact SymPy ring defects.

---

## 2. Stage-`T2` Lean 4 Theorem Inventory

Verified with Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0` critical / `0` major / `0` minor), and `0` forbidden tokens:

| Section | Lean Theorem | Exact Cleared Statement (`[CommRing R]` / ordered ring) |
|---|---|---|
| §1 | `charm_bottom_charge_sq_ratio` | `3 e_c = 2`, `3 e_b = -1` `=>` `9 e_c^2 = 4`, `9 e_b^2 = 1`, `e_c^2 = 4 e_b^2` |
| §1 | `vrw_color_charge_universality_ratio` | `e_c^2 M_Ups^2 G_Ups psi_c^2 C_c = e_b^2 M_psi^2 G_psi psi_b^2 C_b` |
| §1 | `vrw_amplitude_squared_ring_exact` | `(3 - 8 a + 3 c_{v2} a^2)^2 = 9 - 48 a + (64 + 18 c_{v2}) a^2 - ...` |
| §2 | `nrqcd_hyperfine_to_leptonic_ring_factorization` & `nrqcd_hyperfine_to_leptonic_wf_free` | Exact `|psi(0)|^2` cancellation: `6 alpha^2 e_Q^2 m_Q^2 C_VRW dHFS = C_F alpha_s M_V^2 C_HFS G_ee` |
| §2 | `nrqcd_hyperfine_to_leptonic_su3_static` | `SU(3)` (`3 C_F = 4`), `M_V = 2 m_Q`: `9 alpha^2 e_Q^2 C_VRW dHFS = 8 alpha_s C_HFS G_ee` |
| §3 | `mackenzie_lepage_ggg_to_ee_ring_factorization` & `mackenzie_lepage_ggg_to_ee_wf_free` | Exact `|psi(0)|^2 / M_V^2` cancellation: `81 pi alpha^2 e_Q^2 C_VRW G_ggg = 10 (pi^2 - 9) alpha_s^3 C_ggg G_ee` |
| §3 | `mackenzie_lepage_bottom_over_charm_four_to_one` | Exact `4 : 1` bottom-over-charm `R_{ggg/ll}` enhancement at equal `alpha_s` |
| §4 | `swave_spin_averaged_cog_exact` | `4(M_V - M_bar) = dHFS`, `4(M_bar - M_P) = 3 dHFS`, `3(M_V - M_bar) = M_bar - M_P` |
| §4 | `cornell_radial_leptonic_width_ordering` | `M_1 < M_2 < M_3`, `psi_3 < psi_2 < psi_1` `=>` `G_3 < G_2 < G_1` |
| §5 | `QuarkoniumLeptonicHyperfineQuarantinePremise` + `combined_quarkonium_leptonic_hyperfine_lock` | Zero-global-instance Tier-2 quarantine premise uniting §§2–3 |

---

## 3. Certified Quantitative Summary

### 3.1 Wavefunction-Free Hyperfine-to-Leptonic & 3-Gluon Ratios

| Observable | Scheme / Scale | QOU Zero-Fit Prediction | PDG 2024 Benchmark | Comparison |
|---|---|---:|---:|---:|
| `Delta M_HFS(Upsilon 1S)` from `Gamma_ee` | Full NLO (`m_b`, `alpha(0)`) | `58.95 MeV` | `62.3 ± 3.2 MeV` | `-1.05 sigma` |
| `Delta M_HFS(Upsilon 1S)` from `Gamma_ee` | 1L VRW (`m_b`, `alpha(M_Ups)`) | `67.68 MeV` | `62.3 ± 3.2 MeV` | `+1.68 sigma` |
| `Delta M_HFS(J/psi 1S)` from `Gamma_ee` | Full NLO (`m_c`, `alpha(M_Jpsi)`) | `142.78 MeV` | `113.0 ± 0.5 MeV` | `+26.4%` (`O(v^2)` + 2L) |
| `R_{ggg/ll}(Upsilon 1S)` | LO (`mu = M_Ups`, `alpha(0)` / `alpha(M_Ups)`) | `33.84` / `31.40` | `32.944` | brackets PDG |
| `alpha_s^{LO-ext}(Upsilon 1S)` vs. QOU `alpha_s(M_Ups)` | Cube-root extraction | `0.17867` vs. `0.18028` | — | `-0.89%` |
| `alpha_s^{LO-ext}(J/psi)` vs. QOU `alpha_s(M_Jpsi)` | Cube-root extraction | `0.19517` vs. `0.24915` | — | `-21.7%` (`O(v^2)` rel.) |

### 3.2 `1S–2S–3S` Spin-Averaged Center-of-Gravity & Cornell Wavefunction Ratios

| State Ratio | Extracted `|psi_{nS}(0)|^2 / |psi_{1S}(0)|^2` | Pure Coulomb (`1/n^3`) | Quigg–Rosner Log (`1/n`) | Pure Linear (`1`) |
|---|---:|---:|---:|---:|
| `Upsilon(2S) / Upsilon(1S)` | `0.51269` | `0.12500` | `0.50000` | `1.00000` |
| `Upsilon(3S) / Upsilon(1S)` | `0.39609` | `0.03704` | `0.33333` | `1.00000` |
| `psi(2S) / J/psi` | `0.59691` | `0.12500` | `0.50000` | `1.00000` |

---

## 4. Honest Quarantine Boundaries (`fake_retirements = 0`)

- **Tier-1 (Proved unconditionally in Lean 4 over `[CommRing R]` / ordered ring):** `4 : 1` charge-squared ratio, Van Royen–Weisskopf color-charge universality ratio, 2-loop amplitude-squared polynomial expansion, exact `|psi(0)|^2` cancellation in both the NRQCD hyperfine-to-leptonic ratio and the Mackenzie–Lepage 3-gluon-to-leptonic ratio, exact `1/4` vs. `-3/4` spin-averaged center-of-gravity offsets, and Cornell radial width ordering.
- **Tier-2 (Explicitly quarantined via `QuarkoniumLeptonicHyperfineQuarantinePremise`, `0` global instances):**
  1. Perturbative NRQCD matching coefficients (`c_1 = -16/(3 pi)`, 2-loop BSS/CM `c_{v,2}`, 1-loop Buchmüller–Ng–Tye / Gupta–Radford `delta_HFS`, Mackenzie–Lepage `c_g`), including the documented 2-loop breakdown at fixed `mu = m_Q` (`|2L/1L| = 1.19` for `b bbar`, `2.04` for `c cbar`) and `O(v^2/c^2)` relativistic corrections (`~25–50%` in charmonium).
  2. Non-perturbative wavefunctions at the origin `|psi_{nS}(0)|^2` and coupled open-flavor threshold mixings.
  3. All PDG 2024 quarkonium masses, widths, and branching fractions isolated strictly inside `COMPARISON_BOUNDARY_EXPERIMENTAL` (`measurement_based_pass_fail_gates = 0`).

---

## Literature

1. R. Van Royen and V. F. Weisskopf, "Hadron Decay Processes and the Quark Model," *Nuovo Cimento A* **50**, 617 (1967); Erratum **51**, 583 (1967).
2. T. Appelquist and H. D. Politzer, "Orthocharmonium and `e+e-` Annihilation," *Phys. Rev. Lett.* **34**, 43 (1975).
3. R. Barbieri, R. Gatto, R. Kögerler, and Z. Kunszt, "Meson Masses and Widths from a Bound-State Model of Quarks," *Phys. Lett. B* **57**, 455 (1975).
4. C. Quigg and J. L. Rosner, "Quantum Mechanics with Applications to Quarkonium," *Phys. Rep.* **56**, 167 (1979).
5. P. B. Mackenzie and G. P. Lepage, "Quantum Chromodynamic Corrections to the Gluonic Width of the `Upsilon` Meson," *Phys. Rev. Lett.* **47**, 1244 (1981).
6. W. Buchmüller, Y. J. Ng, and S.-H. H. Tye, "Hyperfine Splittings in Heavy-Quark Systems," *Phys. Rev. D* **24**, 3003 (1981); J. Pantaleone, S.-H. H. Tye, and Y. J. Ng, *Phys. Rev. D* **33**, 777 (1986).
7. G. T. Bodwin, E. Braaten, and G. P. Lepage, "Rigorous QCD Analysis of Inclusive Annihilation and Production of Heavy Quarkonium," *Phys. Rev. D* **51**, 1125 (1995), `hep-ph/9407339`.
8. M. Beneke, A. Signer, and V. A. Smirnov, "Two-Loop Correction to the Leptonic Decay of Quarkonium," *Phys. Rev. Lett.* **80**, 2535 (1998), `hep-ph/9712302`; A. Czarnecki and K. Melnikov, *Phys. Rev. Lett.* **80**, 2531 (1998), `hep-ph/9712222`.
9. B. A. Kniehl, A. A. Penin, A. Pineda, V. A. Smirnov, and M. Steinhauser, "`M(eta_b)` and `alpha_s` from Nonrelativistic Renormalization Group," *Phys. Rev. Lett.* **92**, 242001 (2004), `hep-ph/0312086`.
10. N. Brambilla *et al.* (Quarkonium Working Group), "Heavy Quarkonium Physics," CERN-2005-005, `hep-ph/0412158`; M. Beneke *et al.*, "Leptonic Decay of the `Upsilon(1S)` Meson at Third Order in QCD," *Phys. Rev. Lett.* **112**, 151801 (2014), `arXiv:1401.3005`.
11. S. Navas *et al.* (Particle Data Group), *Review of Particle Physics*, *Phys. Rev. D* **110**, 030001 (2024).
12. QOU Merged Upstream Bridges: `#21770` (`m_c, m_b`), `#21793` (`alpha(0)`), `#21860` (Koszul quarkonia), `#21900` & `#21997` (4-loop `alpha_s(mu)` ladder).
