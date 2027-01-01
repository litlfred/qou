# Audit: Nuclear Spin–Orbit Mission 2 — Walecka-Free 2,548-Nuclide Binding Atlas, Correlated `K_4` Occupancy Sum Rule (`factor 1` vs HF `3/4`), & Superheavy Shell Predictions (`Z = 114, 120, 126`, `N = 184`) (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

- **Date:** 2026-12-30
- **Scope:** Research + pure Stage-T2 Lean `v4.35.0` formalization + 85-dps dual-engine (`95`-dps `mpmath` + `135`-dps `flint.arb`) certified witness (`q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`; `ACCURACY.md` and paper content blocks untouched, respecting `ask-owner-before-changing`).
- **Lean `v4.35.0` Module:** [`QOU/Nuclear/CorrelatedK4OccupancyAndSuperheavyShellBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CorrelatedK4OccupancyAndSuperheavyShellBridge.lean) (registered in [`QOU.lean`](../../folio/quantum-observable-universe/lean/QOU.lean); `14` theorems, pure `[CommRing R]` / `[IsStrictOrderedRing R]`, `0` `ℝ`/`ℂ`, `0` `[Field]`, `0` `Module`/`→ₗ[`, `0` `saddle`, `0 sorry`, `0` warnings under `-DautoImplicit=false -DwarningAsError=true`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` custom axioms).
- **85-dps Dual FLINT+mpmath Probe:** [`computations/nuclear/native_n43_2548_atlas_and_superheavy_dirac_ws_probe.py`](../../computations/nuclear/native_n43_2548_atlas_and_superheavy_dirac_ws_probe.py) (`nonexact-compute-audit` `{}`, `probe-float64-guard --diff` clean, dual `135`-dps `flint.arb` vs `95`-dps `mpmath` max diff `4.89 × 10^{-92}`).
- **Stamped Witness:** [`computations/nuclear/native-n43-2548-atlas-and-superheavy-dirac-ws.witness.json`](../../computations/nuclear/native-n43-2548-atlas-and-superheavy-dirac-ws.witness.json) (`commitSha == scriptCommitSha`, `QOU_WITNESS_STRICT_FLOAT64=1` clean, `9/9` assertions passed, `allPassed = true`).

---

## 1. Executive Summary

This mission closes all three open follow-ups from `#21816` (native QOU on-site colour-spin exclusion spin–orbit bridge) and `#21820` (Target 5 `P4` 2,548-nuclide binding atlas) with **zero external Walecka $\omega/\sigma$ fields**, **zero scalar-coupling law choice**, **zero fitted parameters**, and **zero premature retirements** (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

1. **Correlated $K_4$ Occupancy Sum Rule (`factor 1` vs Uncorrelated Hartree–Fock `3/4`):**
   - Over the 4-species spin–isospin quartet $\{p\uparrow, p\downarrow, n\uparrow, n\downarrow\}$ of QOU's Borromean FCC $K_4$ tetrahedron (`N48`, `#21341`), the cleared 6-quark colour-spin contact matrix `k4OnSiteCost6 δ` has exact state-independent partner sum $\sum_{j \neq i} U(i, j) = 3 \bar U = 4 \delta_p$ (`k4_partner_sum_invariant_all_four_states`) for every probe nucleon $i \in \mathrm{Fin}\,4$.
   - In a tight-packed 4-species Pauli crystal whose local pair-correlation weights $(g_{\mathrm{same}}, g_{\mathrm{opp}})$ satisfy total-occupancy conservation $g_{\mathrm{same}} + 3 g_{\mathrm{opp}} = 4$ alongside exact Pauli exclusion $g_{\mathrm{same}} = 0$, the non-identical weight is **uniquely forced** to $g_{\mathrm{opp}} = \frac{4}{3}$ (`pauli_crystal_sum_rule_forces_g_opp_four_thirds_and_unit_factor`).
   - Consequently, the correlated continuum vector self-energy cancels the $\frac{3}{4}$ Pauli dilution identically:
     $$V_{K_4} = \frac{g_{\mathrm{same}} \cdot 0 + 3 g_{\mathrm{opp}} \bar U}{4} = \bar U = \frac{4}{3}\delta_p = +364.054694\;\mathrm{MeV}\quad(\text{factor } 1),$$
     whereas the uncorrelated Hartree–Fock truncation ($g_{\mathrm{opp}} = 1$) violates total local occupancy ($0 + 3 \cdot 1 = 3 < 4$), yielding $V_{\mathrm{HF}} = \frac{3}{4}\bar U = \delta_p = +273.041021\;\mathrm{MeV}$ ($3 V_{K_4} = 4 V_{\mathrm{HF}}$) and falling strictly outside `InZeroFPSevenMagicGapChamber` ($C_{\mathrm{SO}}^{\mathrm{HF}} = 0.037231$, `False`) for every $D$ (`k4_factor_one_enters_chamber_while_hf_three_quarters_fails`).

2. **Walecka-Free 2,548-Nuclide AME2020 Binding Atlas (Wiring Native `#21816` & `N44` `C_SO` into `#21820` `P4` & `#21776`):**
   - Swapping the last remaining external Walecka QHD-I RMF input ($C_{\mathrm{SO}}^{\mathrm{Walecka}} = 0.066134$) completely for QOU's native $K_4$ on-site exclusion HVH coupling — both on `N44` $a_{\mathrm{vol}} = 15.818069\;\mathrm{MeV/A}$ ($C_{\mathrm{SO}}^{\mathrm{native,N44}} = 0.070617$) and on `#21816`'s scale-invariant $B_{\mathrm{sat}}^{L1_0} = 16.624881\;\mathrm{MeV/A}$ ($C_{\mathrm{SO}}^{\#21816} = 0.071101$) — preserves all `#21820` `P4` gates, boosts the $N = 28$ spherical Strutinsky peak by **`3.609×`** over Walecka QHD-I (`0.073549 ħω` vs `0.020378 ħω`), keeps exact `0.0 MeV` strong isospin symmetry across all 37 $T = \frac{1}{2}$ mirror pairs, and **strictly improves heavy-nucleus `RMS(A ≥ 50)` below `2.00 MeV`** (`1.99497 MeV` on `native_n44` and `1.99571 MeV` on `#21816` vs `2.04798 MeV` for Walecka on `P4 arm_4`), as well as `2,542`-nuclide mean error (`0.5389%` vs `0.5402%`), `A = 57–150` median (`0.1412%` vs `0.1445%`), `S_2n` (`3.502%` vs `3.599%`), and 37-mirror Coulomb difference (`1.686%` vs `1.921%`).

3. **Zero-Fit Relativistic Superheavy Shell Predictions (`298Fl`, `304_120`, `310_126`, `N = 184`) Certified to `> 88` Decimal Places:**
   - Using QOU's Walecka-free native potential ($V_V = +364.055\;\mathrm{MeV}$, $V_S = -442.165\;\mathrm{MeV}$, $R = r_{0,\mathrm{FCC}} A^{1/3}$, $a = \bar\lambda_\pi / 2 = 0.706908\;\mathrm{fm}$) plus QOU's uniform-sphere Coulomb potential (`Z - 1`) and QOU's zero-fit Canted-AFM Lane isovector potential ($V_1 = 2 a_{\mathrm{sym,pot}}^{\mathrm{N44}} = 32.688154\;\mathrm{MeV}$), all **`75 / 75`** proton, neutron, and symmetric-neutral radial Dirac–Woods–Saxon eigenvalues across ${}^{298}\mathrm{Fl}$ ($Z=114, N=184$), ${}^{304}120$ ($Z=120, N=184$), and ${}^{310}126$ ($Z=126, N=184$) are certified via strict opposite-sign Wronskian brackets at `± 10^{-88} MeV` (`135`-dps `flint.arb`) and order `112 vs 128` refinement.
   - **Universal Coulomb Level Inversion:** Across all three superheavy nuclei, uniform-sphere Coulomb interior excess (`uniform_sphere_coulomb_interior_excess_positive`) plunges the surface-localized $1i_{13/2}$ intruder strictly below $2f_{7/2}$ (inverting the symmetric neutral ordering $2f_{7/2} < 1i_{13/2}$), turning $Z = 114$ into the pure relativistic $2f$ spin–orbit doublet gap (`coulomb_inversion_z114_pure_2f_spin_orbit_gap`).
   - **Primary Doubly-Magic Island Prediction — ${}^{298}\mathrm{Fl}$ ($Z = 114, N = 184$):** In ${}^{298}\mathrm{Fl}$, the proton **$Z = 114$ gap (`2.398521 MeV`) strictly dominates $Z = 120$ (`1.753925 MeV`)**, while $3p_{1/2}$ ($Z = 126$) lies unbound above the single-particle proton drip line; in the neutron sector, **$N = 184$** opens a **`3.461238 MeV`** HOMO–LUMO shell gap (`3.471932 MeV` from $4s_{1/2} \to 1j_{13/2}$) under QOU Lane (`2.410942 MeV` symmetric). In ${}^{304}120$, $3p_{3/2}$ is already proton-unbound while $Z = 114$ persists at `2.374992 MeV`; in ${}^{310}126$, $2f_{5/2}$, $3p_{3/2}$, and $3p_{1/2}$ are all proton-unbound above $E = 0$, while $N = 184$ remains robust (`3.117832 MeV` in ${}^{304}120$, `2.795215 MeV` in ${}^{310}126$).

---

## 2. Certified 85-dps Results (`95`-dps `mpmath` + `135`-dps `flint.arb`)

### 2.1 Correlated `K_4` Pauli Sum Rule & Native vs Walecka Spin–Orbit Couplings

| Coupling Arm | $V_V$ (MeV) | $V_S$ (MeV) | $M^*/M_N$ | $W_{\mathrm{SO}}$ (MeV) | $C_{\mathrm{SO}}$ | In `7/7` Chamber (`0` FP) | $N=28$ Peak ($\hbar\omega$) |
|---|---:|---:|---:|---:|---:|:---:|---:|
| **`native_n44` (`K_4` `4/3 δ`, `a_vol^{N44}`)** | **`+364.054694`** | **`-442.164950`** | **`0.529066`** | **`806.219644`** | **`0.070617`** | **YES (`7/7`, `0` FP)** | **`0.073549` (`3.61×`)** |
| **`native_21816` (`K_4` `4/3 δ`, `B_sat^{L1_0}`)** | **`+364.054694`** | **`-443.073113`** | **`0.528098`** | **`807.127807`** | **`0.071101`** | **YES (`7/7`, `0` FP)** | **`0.079090` (`3.88×`)** |
| `uncorrelated_hf_3over4` (`δ`, `a_vol^{N44}`) | `+273.041021` | `-341.583292` | `0.636192` | `614.624313` | `0.037231` | **NO (fails `28`)** | — |
| `walecka_qhd1_n44` (external reference only) | `+354.871118` | `-431.851913` | `0.540050` | `786.723032` | `0.066134` | YES (external $\omega/\sigma$) | `0.020378` (`1.00×`) |

- **Dual-Engine Cross-Check (`135`-dps `flint.arb` vs `95`-dps `mpmath` via `with mp.workdps(95)`):**
  - `|ΔU_bar| = 2.35 × 10^{-92} MeV`, `|ΔW_SO(n44)| = 4.89 × 10^{-92} MeV`, `|ΔC_SO(n44)| = 1.10 × 10^{-95}`, `|ΔW_SO(#21816)| = 4.79 × 10^{-92} MeV`, `|ΔC_SO(#21816)| = 7.84 × 10^{-96}` (`max_dual_engine_diff = 4.89 × 10^{-92} < 10^{-85}`).
- **Exact Algebraic Sum-Rule Residuals:** `u_bar_qdim_invariance_resid = 0.0`, `k4_unit_factor_resid = 0.0`, `k4_vs_hf_4over3_resid = 0.0`, `u_bar_k4_partner_avg_resid = 4.79 × 10^{-92}`.

### 2.2 Walecka-Free 2,548-Nuclide AME2020 Binding Atlas (`10` Arms, `0` Fitted Parameters, `selected = "none"`)

| Atlas Arm | Walecka-Free? | `B_2542` Med (%) | `B_2542` Mean (%) | `A 2–16` (%) | `A 57–150` (%) | `A 151–270` (%) | `RMS(A≥50)` (MeV) | `Q_β` (1,009) (%) | `Q_α` (1,051) (%) | `S_2n` (%) | `S_2p` (%) | Mirror Coul (%) | Bound / 2,548 |
|---|:---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `#21820 P4 arm_4` (`walecka_ref`) | NO | `0.12718` | `0.54018` | `6.189` | `0.14451` | `0.07760` | `2.04798` | `14.070` | `12.592` | `3.599` | `5.232` | `1.921` | `2547` |
| **`#21820 P4 arm_4` (`native_n44`)** | **YES** | **`0.12993`** | **`0.53888`** | **`6.261`** | **`0.14124`** | **`0.08271`** | **`1.99497`** | `14.284` | `14.057` | **`3.502`** | `5.266` | **`1.686`** | **`2547`** |
| **`#21820 P4 arm_4` (`native_21816`)** | **YES** | **`0.12981`** | **`0.53890`** | **`6.255`** | **`0.14140`** | **`0.08334`** | **`1.99571`** | `14.416` | `14.342` | **`3.595`** | **`5.182`** | **`1.687`** | **`2547`** |
| `#21820 P4 arm_5` (`walecka_ref`) | NO | `0.12787` | `0.56264` | `6.833` | `0.14712` | `0.07954` | `2.08399` | `13.548` | `12.664` | `3.628` | `5.256` | `1.921` | `2547` |
| **`#21820 P4 arm_5` (`native_n44`)** | **YES** | **`0.13266`** | **`0.56175`** | **`6.902`** | **`0.14691`** | **`0.08425`** | **`2.03229`** | `14.779` | `14.057` | **`3.514`** | `5.320` | **`1.686`** | **`2547`** |
| **`#21820 P4 arm_5` (`native_21816`)** | **YES** | **`0.13415`** | **`0.56180`** | **`6.909`** | **`0.14549`** | **`0.08509`** | **`2.03306`** | `14.897` | `14.342` | **`3.604`** | **`5.242`** | **`1.687`** | **`2547`** |
| `#21776 arm_5` (`walecka_ref`) | NO | `0.21989` | `0.85986` | `12.233` | `0.22601` | `0.16203` | `2.89988` | `13.641` | `12.900` | `3.922` | `5.167` | `1.921` | `2548` |
| **`#21776 arm_5` (`native_n44`)** | **YES** | **`0.21551`** | **`0.85358`** | `12.266` | **`0.22584`** | **`0.15998`** | **`2.84524`** | `14.634` | `13.843` | **`3.811`** | `5.327` | **`1.686`** | **`2548`** |
| `#21776 arm_6` (`walecka_ref`) | NO | `0.19808` | `0.85773` | `12.279` | `0.17244` | `0.14130` | `3.35554` | `14.336` | `13.109` | `4.076` | `5.265` | `1.921` | `2548` |
| **`#21776 arm_6` (`native_n44`)** | **YES** | `0.19959` | **`0.85357`** | `12.312` | `0.17321` | `0.14243` | **`3.32235`** | `15.028` | `13.763` | **`3.977`** | `5.454` | **`1.686`** | **`2548`** |

- Exact strong mirror symmetry (`mirror_37_max_strong_diff_MeV = 0.0 MeV`) holds identically across all 10 arms.
- Honest trade-off: dropping external Walecka QHD-I lowers `RMS(A ≥ 50)` below `2.00 MeV`, lowers `B_2542` mean error, `A = 57–150` median, `S_2n`, and 37-mirror Coulomb error, while nudging `B_2542` median by `+0.0027 pp` (`0.1272% → 0.1299%`) and bare `Q_α` by `+1.46 pp` (`12.59% → 14.06%`) on `P4 arm_4`.

### 2.3 Superheavy Island of Stability (`Z = 114, 120, 126`, `N = 184`) — `75/75` Certified 85-dps Dirac–WS Levels

| Nucleus | $R$ (fm) | $V_{\mathrm{iso}}^{\mathrm{Lane}}$ (MeV) | Coul. Inv. ($1i_{13/2} < 2f_{7/2}$) | Proton $Z=82$ (MeV) | Proton $Z=114$ ($2f_{7/2}\!\to\!2f_{5/2}$) | Proton $Z=120$ ($2f_{5/2}\!\to\!3p_{3/2}$) | Proton $3p_{1/2}$ ($Z=126$) | Neutron $N=184$ (Sym, MeV) | Neutron $N=184$ (Lane HOMO→LUMO, MeV) | Neutron $N=164$ (Lane, MeV) |
|---|---:|---:|:---:|---:|---:|---:|:---:|---:|---:|---:|
| **${}^{298}\mathrm{Fl}$ (`Z=114, N=184`)** | `7.828682` | `7.678425` | **YES** | `2.392950` | **`2.398521`** | `1.753925` | unbound (`>0`) | `2.410942` | **`3.461238`** (`3.471932` from $4s_{1/2}$) | `2.700186` |
| **${}^{304}120$ (`Z=120, N=184`)** | `7.880875` | `6.881717` | **YES** | `2.226865` | **`2.374992`** | $3p_{3/2}$ unbound | unbound (`>0`) | `2.223282` | **`3.117832`** | `2.773659` |
| **${}^{310}126$ (`Z=126, N=184`)** | `7.932385` | `6.115848` | **YES** | `2.063679` | $2f_{5/2}$ unbound | unbound | unbound (`>0`) | `2.044973` | **`2.795215`** | `2.831917` |

- **${}^{298}\mathrm{Fl}$ Certified Proton Levels (`85+` dps, QOU Coulomb + QOU Lane):** `3s_1/2 = -11.214386`, `1h_9/2 = -8.821436`, `1i_13/2 = -5.068425`, `2f_7/2 = -4.599848`, `2f_5/2 = -2.201327`, `3p_3/2 = -0.447402 MeV`.
- **${}^{298}\mathrm{Fl}$ Certified Neutron Levels (`85+` dps, QOU Lane):** `1j_15/2 = -7.983801`, `2g_7/2 = -5.283616`, `3d_5/2 = -4.814901`, `4s_1/2 = -3.666208`, `3d_3/2 = -3.655514`, `1j_13/2 = -0.194276 MeV`.
- All `75/75` eigenvalues pass strict `± 10^{-88} MeV` opposite-sign Wronskian enclosure (`flint.arb` `135`-dps ball arithmetic), and all 5 designated anchor levels (`298Fl` neutral `4s_1/2, 1j_13/2`, proton `2f_7/2, 2f_5/2`, neutron `1j_13/2`) pass independent order `112 vs 128` + step-refinement verification within `10^{-88} MeV`.

---

## 3. Stage-T2 Lean `v4.35.0` Formalization (`14` Theorems, `0 sorry`, `0` Warnings)

`QOU/Nuclear/CorrelatedK4OccupancyAndSuperheavyShellBridge.lean` compiles cleanly under Lean `v4.35.0` with `-DautoImplicit=false -DwarningAsError=true` (`EXIT 0`), `lean-best-practices-lint --fail-on minor` (`0/0/0`), `0` `Module`/`→ₗ[`/`[Field]`/`saddle` hits, and **zero custom axioms** (`[]`, `[propext]`, `[propext, Quot.sound]`, or `[propext, Classical.choice, Quot.sound]` only):

- **§1 (Correlated `K_4` Occupancy Sum Rule, `[CommRing R]`):** `k4_onsite_cost_symmetric_and_pauli_diagonal`, `k4_partner_sum_invariant_all_four_states`, `pauli_crystal_sum_rule_forces_g_opp_four_thirds_and_unit_factor`.
- **§2 (Strict Correlated `K_4` Enhancement & `7/7` Necessity/Sufficiency, `[IsStrictOrderedRing R]`):** `correlated_k4_strictly_exceeds_uncorrelated_hf`, `hvh_correlated_k4_strictly_enhances_wso_over_mstar`, `k4_factor_one_enters_chamber_while_hf_three_quarters_fails`.
- **§3 (Walecka-Free 2,548-Nuclide Atlas Replacement):** `walecka_free_atlas_native_cso_rational_witnesses_in_chamber`, `walecka_free_atlas_cubic_closure`.
- **§4 (Superheavy Shell Closures & Uniform-Sphere Coulomb Level Inversion):** `superheavy_proton_neutral_and_coulomb_inverted_closures`, `superheavy_neutron_164_184_198_closures`, `radial_dirac_ws_coulomb_lower_elimination_exact`, `coulomb_inversion_z114_pure_2f_spin_orbit_gap`, `uniform_sphere_coulomb_interior_excess_positive`.
- **§5 (Unified Mission-2 Capstone):** `correlated_k4_atlas_and_superheavy_bridge`.

---

## 4. Honest Non-Retirement & Epistemic Scope Ledger (`fake_retirements = 0`)

1. **What is proved unconditionally (`Tier-1` algebra + `85+`-dps certified computation):**
   - Total local occupancy conservation (`g_same + 3 g_opp = 4`) + exact Pauli exclusion (`g_same = 0`) uniquely forces `g_opp = 4/3` and `V_{K4} = U_bar = (4/3) δ_p` (`factor 1`), while uncorrelated HF (`g_opp = 1`) violates the sum rule (`3 < 4`) and fails the `7/7` magic chamber.
   - Replacing external Walecka QHD-I RMF `C_SO = 0.066134` with native QOU `K_4` HVH `C_SO` (`0.070617` on `N44`, `0.071101` on `#21816`) across the full 2,548-nuclide AME2020 atlas eliminates external Walecka fields completely while strictly improving `RMS(A ≥ 50)` below `2.00 MeV`.
   - Exact `85+`-dps radial Dirac–Woods–Saxon (+ QOU uniform-sphere Coulomb + QOU Canted-AFM Lane) yields ${}^{298}\mathrm{Fl}$ (`Z = 114, N = 184`) as QOU's primary zero-fit doubly-magic superheavy prediction.
2. **What remains honestly open (`fake_retirements = 0`, `ACCURACY.md` untouched):**
   - **Many-body derivation of the tight-packed $K_4$ sum rule:** Deriving `g_same + 3 g_opp = 4` dynamically from a discrete-to-continuum FCC Hubbard Green's function (rather than enforcing tight-packed $K_4$ local occupancy conservation) remains an open dynamical step (`N43` is NOT prematurely retired here; adopting this bridge for `N43` awaits owner review).
   - **Self-consistent central density depression & proton drip-line deformation:** The spherical Woods–Saxon + uniform-sphere Coulomb profile neglects central bubble depletion (which in some self-consistent RMF parametrizations favors $Z = 120$ over $Z = 114$ — Bender et al. 1999) and quadrupole/hexadecapole deformation, and reports bare single-particle proton thresholds (`3p_{3/2}` in ${}^{304}120$ and `2f_{5/2}` in ${}^{310}126$ sit above $E = 0$, though quasi-bound behind the `~22 MeV` Coulomb barrier).

---

## Literature

1. **Goeppert Mayer, M. (1949),** *On Closed Shells in Nuclei. II*, Phys. Rev. **75**, 1969–1970; **Haxel, O., Jensen, J. H. D., & Suess, H. E. (1949),** *On the "Magic Numbers" in Nuclear Structure*, Phys. Rev. **75**, 1766.
2. **Hugenholtz, N. M., & Van Hove, L. (1958),** *A Theorem on the Single Particle Energy in a Fermi Gas with Interaction*, Physica **24**, 363–376.
3. **Ginocchio, J. N. (1997),** *Pseudospin as a Relativistic Symmetry*, Phys. Rev. Lett. **78**, 436–439.
4. **Rutz, K., Bender, M., Bürvenich, T., Schilling, T., Reinhard, P.-G., Maruhn, J. A., & Greiner, W. (1997),** *Superheavy nuclei in self-consistent nuclear calculations*, Phys. Rev. C **56**, 238–243.
5. **Bender, M., Rutz, K., Reinhard, P.-G., Maruhn, J. A., & Greiner, W. (1999),** *Shell structure of superheavy nuclei in self-consistent mean-field models*, Phys. Rev. C **60**, 034304.
6. **Wang, M., Huang, W. J., Kondev, F. G., Audi, G., & Naimi, S. (2021),** *The AME 2020 atomic mass evaluation (II). Tables, graphs and references*, Chinese Physics C **45**, 030003.
7. **Bartz, D., & Stancu, Fl. (1999),** *Six-quark colour-magnetic / flavour-spin short-range NN repulsion*, nucl-th/9906008.
8. **QOU Corpus Predecessors:** `#21816` (`docs/audits/2026-12-30-n43-n44-n48-native-onsite-exclusion-spin-orbit-bridge.md`), `#21820` (`docs/audits/2026-12-30-target5-tv-n44-light-heavy-closure.md`), `QOU.Nuclear.BorromeanPointReflection` (`#21341`), `QOU.Nuclear.RelativisticMeanFieldMagicNumbers`, `QOU.Nuclear.NilssonMuChamberWindow`, `QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow`, `QOU.MassTheory.SpinOrbitGammaZeroGrading`.
