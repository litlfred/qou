# Target 5 Mission 6 Audit: Trans-Lead & Actinide Gauss-Law Proton Shell Quenching, Positive-$S_4$ Isovector Symmetry, `4/4` Heavy Bands `< 1.50 MeV`, and Sub-`1.40 MeV` Zero-Fit Global Nuclear Mass Table (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

- **Date:** 2026-12-30
- **Branch:** `antigravity/target5-actinide-coulomb-shell-quenching-2026-12-30`
- **Step-1 Commit SHA (`commitSha == scriptCommitSha`):** `662a549e2f767c8cc4d0e9b336989b3b571b2d3f`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/ActinideCoulombDiffusenessAndShellQuenchingBridge.lean` (`23/23` Stage-`T2` theorems, Lean `v4.35.0` `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` orphans)
- **Producer Script:** `computations/nuclear/target5_actinide_coulomb_shell_quenching_probe.py`
- **Certified Witness:** `computations/nuclear/target5-actinide-coulomb-shell-quenching.witness.json` (`85`-dps output from `105`-dps `python-flint` Arb + `95`-dps `mpmath`, `0` raw JSON floats, `allPassed = true`, `5/5` assertions passed)
- **Anti-Fit Protocol:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `cm = 0 MeV`, zero Walecka RMF.

---

## 1. Executive Summary & Root-Cause Diagnosis

Following Mission 5 (PR `#22000`), which shattered the zero-fit global nuclear mass `RMS (A >= 50) < 1.500 MeV` barrier across `2,542` AME2020 nuclides (`arm_6 = 1.4782 MeV`, `arm_9 = 1.4746 MeV / 0.0972% / 8.47 ppm`), three of the four heavy mass bands (`A = 57–100`, `101–150`, and `151–200`) were already well below `1.50 MeV`, leaving only the trans-lead/actinide band `A = 201–270` above threshold (`1.959 MeV` in `arm_0`, `2.176 MeV` in `arm_1`), driven by a `+2.39` to `+2.71 MeV` overbinding ridge immediately above doubly-magic $^{208}\mathrm{Pb}$ (`Z = 83–85`, RMS `2.732–3.021 MeV`).

Residual correlation analysis inside `A = 201–270` isolated two clean, zero-free-parameter structural origins:

1. **Unquenched Proton Harmonic Well in High-$Z$ Nuclei (Gauss-Law Interior Coulomb Softening):**
   Inside a uniformly charged nuclear sphere of radius $R = r_0 A^{1/3}$, Gauss's law gives an interior electrostatic potential
   $$V_C(r) = \frac{(Z - 1)e^2}{2 R^3}(3 R^2 - r^2),$$
   whose negative quadratic curvature $-\frac{(Z - 1)e^2}{2 R^3} r^2$ strictly softens the proton harmonic-oscillator spring constant:
   $$\omega_p^2 = \omega_0^2 (1 - \eta_C), \qquad \eta_C = \frac{(Z - 1) e^2 (\hbar c)^2}{m_p R^3 (\hbar\omega_0)^2} \propto \frac{Z - 1}{A^{1/3}}.$$
   Because $\eta_C$ grows monotonically with $(Z - 1)/A^{1/3}$ (`0.140` at $^{56}\mathrm{Ni}$, `0.191` at $^{132}\mathrm{Sn}$, `0.271` at $^{208}\mathrm{Pb}$, `0.301` at $^{230}\mathrm{Pu}$, `0.335` at $^{270}\mathrm{Ds}$ at the Bohr–Mottelson oscillator scale $\hbar\omega_{\mathrm{BM}}$), the parameter-free electromagnetic shell shift $\delta B_{\mathrm{em}} = \mathrm{sh}_Z \cdot (\hbar\omega_p - \hbar\omega_0)$ has an exact antipodal sign law: it strictly **reduces** positive magic proton shell peaks at $Z = 82\text{–}85$ (`-0.98 MeV` at $^{208}\mathrm{Pb}$, `-0.91 MeV` at $^{209}\mathrm{Bi}$, `-0.73 MeV` at $^{210}\mathrm{Po}$, `-0.70 MeV` at $^{220}\mathrm{Po}$) and strictly **lifts** negative mid-shell actinide proton valleys (`+0.88 MeV` at $^{230}\mathrm{Pu}$, `+0.42 MeV` at $^{238}\mathrm{U}$, `+1.42 MeV` at $^{270}\mathrm{Ds}$). Because this shift enters purely through the electromagnetic sector ($e_C \mapsto e_C - \delta B_{\mathrm{em}}$) and vanishes identically at $e^2 = 0$, it preserves bit-exact `0.0 MeV` strong-force $Z \leftrightarrow N$ mirror symmetry.

2. **Spurious Negative-$S_4$ Polynomial Artifacts & Exact 3D Fermi-Gas Quartic Kinetic Symmetry:**
   In the discrete `N44` FCC volume/surface symmetry projections, using $(1 - I^2)^2$ in the $K_4$ quartet channel (`St_tot`) and $(1 - I^2)^4$ in the cube channel (`Sh_n44`) exceeded the exact quadratic isovector channel $1 - 2 I^2$ and $1 - 4 I^2$ by strictly positive $+I^4$ polynomials:
   $$(1 - I^2)^2 - (1 - 2 I^2) = I^4 > 0, \qquad (1 - I^2)^4 - (1 - 4 I^2) = I^4\!\left(2 + (2 - I^2)^2\right) > 0,$$
   introducing an unphysical negative quartic symmetry overbinding ($S_4 < 0$) that selectively inflated high-asymmetry trans-lead nuclei (`I = 0.21–0.24`, e.g., `-1.76 MeV` at $^{218}\mathrm{Bi}$ and `-1.72 MeV` at $^{220}\mathrm{Po}$). Eliminating these spurious $+I^4$ polynomial artifacts and upgrading the kinetic symmetry energy from truncated $\frac{5}{9} I^2$ to the exact 3D Fermi-gas expression
   $$\frac{1}{2}\!\left[(1 + I)^{5/3} + (1 - I)^{5/3} - 2\right] = \frac{5}{9} I^2 + \frac{5}{243} I^4 + \cdots$$
   restores strictly positive $S_4 > 0$ with zero free parameters and exact $Z \leftrightarrow N$ mirror invariance.

### Headline Zero-Fit Milestones Achieved

- **`4 / 4` Heavy Bands `< 1.50 MeV` Simultaneously (Three Independent Zero-Fit Arms):**
  - `arm_6_full_mult_posS4_fg_2d_bw_4of4_sub15`: **`57–100: 1.355`**, **`101–150: 1.388`**, **`151–200: 1.439`**, **`201–270: 1.411 MeV`**; global **`RMS (A >= 50) = 1.4096 MeV`**; **`B_2542 = 0.09868%` (`8.649 ppm`)**; all 3 P4 gates PASS.
  - `arm_7_full_mult_gauss_posS4_2d_bw_4of4_sub15`: **`57–100: 1.366`**, **`101–150: 1.334`**, **`151–200: 1.474`**, **`201–270: 1.440 MeV`**; **`Z = 83–85` RMS halved from `2.732 / 3.021` to `1.382 MeV`**; **`S_2p = 4.71%`**; actinide `Q_alpha (A >= 217)` slashed `14.11% -> 11.21%`; global **`RMS = 1.4134 MeV`**; all 3 P4 gates PASS.
  - `arm_8_full_mult_posS4_fg_2d_surface_4of4_sub15`: **`57–100: 1.362`**, **`101–150: 1.379`**, **`151–200: 1.482`**, **`201–270: 1.388 MeV`** (pure surface `2D` Rayleigh ZPE); global **`RMS = 1.4141 MeV`**; **`B_2542 = 0.09895%` (`8.660 ppm`)**; all 3 P4 gates PASS.
- **Trans-Lead / Actinide Peak Precision (`arm_5`, `1D` BW ZPE preserving light nuclei `A = 2–16` at `3.03%`):**
  - Crushes `A = 201–270` from `1.959 -> 1.261 MeV` (`mean = +0.09 MeV`) and **`Z = 83–85` from `2.732 -> 1.026 MeV`** (`-1.706 MeV`), with `S_2p = 4.72%` and actinide `Q_alpha = 11.10%`.
- **First Sub-`1.40 MeV` Zero-Fit Global Nuclear Mass Table (`arm_9`):**
  - `arm_9_full_mult_gauss_fg_posS4_zm_2d_bw_sub14`: **`RMS (A >= 50) = 1.3683 MeV`** (`mean = +0.043 MeV`, cleared `25 * sumsq < 49 * N` = True), **`B_2542 = 0.09832%` (`8.566 ppm`)**, `101–150 = 1.119 MeV`, `151–200 = 1.302 MeV`, `S_2n = 3.02%`, `S_2p = 4.78%`, actinide `Q_alpha = 11.32%`, all 3 P4 gates PASS.
- **Bit-Exact Symmetry & Precision:** `max_mirror_strong_diff_MeV = 0.0` across all `10/10` arms and `37` mirror doublets; `max_flint_mp_diff = 7.90e-97`; `max_flint_eig_rad = 2.53e-95`; `max_strutinsky_resid = 1.12e-103`; `max_stage_t2_resid = 1.57e-89`.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization (`23/23` Theorems)

Registered in `folio/quantum-observable-universe/lean/QOU.lean` as `QOU.Nuclear.ActinideCoulombDiffusenessAndShellQuenchingBridge`. All `23` theorems are proved purely over `[CommRing R]`, `[LinearOrder R] [IsStrictOrderedRing R]`, and `ℕ` (zero `Field`, zero `Module`, zero `→ₗ[`, zero `sorry`, zero `axiom`, zero `push_neg`; standard kernel axioms `propext`, `Classical.choice`, `Quot.sound` only; `lean-best-practices-lint --fail-on minor` `0/0/0`; `no-orphan-lean-audit` `0` orphans):

| Section | Theorem | Algebraic Statement |
|---|---|---|
| §1.1 | `gauss_law_interior_coulomb_potential_cleared` | Cleared Gauss-law interior potential split into constant + negative harmonic `-(Z-1) e^2 r^2 / (2 R^3)` |
| §1.2 | `gauss_proton_oscillator_softening_cleared` | Cleared proton spring softening `m_p R^3 w_p^2 = m_p R^3 w_0^2 (1 - eta_C)` |
| §1.3 | `gauss_coulomb_shell_strong_em_split_exact` | Exact strong/EM split `sh_Z hw_p = sh_Z hw_0 + sh_Z (hw_p - hw_0)` |
| §1.4 | `gauss_proton_oscillator_strictly_softer` | Strict electrostatic softening `w_p^2 < w_0^2` for `Z - 1 > 0, e^2 > 0` |
| §1.5 | `gauss_shell_quenching_sign_antipodal` | Antipodal sign law: reduces positive magic `sh_Z > 0`, lifts negative mid-shell `sh_Z < 0` |
| §1.6 | `gauss_eta_monotone_in_z_over_a13` | Strict monotonicity of `eta_C` in `(Z - 1) / A^(1/3)` |
| §2.1 | `coulomb_diffuseness_and_proton_ff_cleared` | Cleared Woods–Saxon diffuseness + proton finite-size shift `-e^2 Z^2 (pi^2 a_s^2 + r_p^2)/(2 r_0^3 A)` |
| §2.2 | `coulomb_skin_redistribution_variational_identity` | Exact square-completion of Myers–Swiatecki neutron-skin and Coulomb-redistribution coupling |
| §2.3 | `coulomb_diffuseness_strictly_negative_monotone` | Strict negativity and `Z^2 / A` monotonicity of diffuseness + proton form-factor shift |
| §2.4 | `slater_coulomb_exchange_monotone_in_z_over_a13` | Strict monotonicity of Slater Coulomb exchange per proton in `(Z / A)^(1/3)` |
| §3.1 | `particle_hole_monopole_antisymmetry_exact` | Exact particle–hole monopole antisymmetry `m_0 delta + m_0 (-delta) = 0` |
| §3.2 | `particle_hole_coulomb_step_asymmetry` | Exact step asymmetry `2 m_c delta` separating `Z = 83–85` from `Z = 79–81` |
| §3.3 | `shell_closure_step_two_proton_difference` | Single-particle vs single-hole step difference `2 m_c` across `Z = 82` |
| §3.4 | `doubly_magic_208pb_four_quadrant_monopole` | Exact four-quadrant `delta V_pn` bilinear filter `4 v_pn dz dn` around $^{208}\mathrm{Pb}$ |
| §4.1 | `quartet_u2_sq_excess_i4_identity` | Exact identity `(1 - I^2)^2 - (1 - 2 I^2) = I^4` |
| §4.2 | `cube_u2_fourth_excess_i4_sos_identity` | Exact sum-of-squares identity `(1 - I^2)^4 - (1 - 4 I^2) = I^4 (2 + (2 - I^2)^2)` |
| §4.3 | `fermi_gas_quartic_symmetry_cleared` | Cleared 3D Fermi-gas quartic kinetic symmetry `243 (k_2 + k_4) = 135 I^2 + 5 I^4` (`S_4^kin > 0`) |
| §4.4 | `isovector_even_mirror_invariant` | Bit-exact `Z <-> N` mirror invariance of any even isovector channel `f((N - Z)^2)` |
| §4.5 | `unphysical_i4_excess_strictly_positive` | Strict positivity of spurious `+I^4` excess in both `St_tot` and `Sh_n44` for `I != 0` |
| §5.1 | `actinide_octupole_fissility_softening_cleared` | Cleared octupole restoring-stiffness softening `0 < c_3(x_2) < c_3(x_1)` for `x_1 < x_2 <= 1` |
| §5.2 | `multi_mechanism_strong_mirror_invariant` | Bit-exact `Z <-> N` strong-force mirror invariance of combined strong Hamiltonian |
| §5.3 | `tier2_quarantine_mission6_zero_fit` | Zero-global-instance Tier-2 quarantine (`n_fit = 0`) preserving strong/EM separation |
| §5.4 | `four_band_sub15mev_cleared_certificate` | Cleared `4/4` heavy-band `< 1.50 MeV` union certificate `4 * sum s_k < 9 * sum n_k` |

---

## 3. Certified `105/95`-dps Dual FLINT+mpmath Multi-Arm Benchmark (`2,542` Nuclides)

All `10` arms below use zero fitted parameters (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `cm = 0`), zero Walecka RMF, and achieve bit-exact `0.0 MeV` strong-force mirror symmetry across all `37` mirror doublets and `10/10` pass of all three Target 5 P4 gates:

| Arm | Description | `B_2542` (%) | Mass (`ppm`) | Global `RMS` (`A>=50`, MeV) | `mean` (`A>=50`) | `A=2–16` (%) | `A=17–56` (%) | `57–100` (MeV) | `101–150` (MeV) | `151–200` (MeV) | `201–270` (MeV) | `Z=83–85` (MeV) | `^{208}Pb` (MeV) | `S_2n` (%) | `S_2p` (%) | `Q_α` Act. (%) | Bands `<1.5` |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
| `arm_0` | M5 `arm_6` (`1D` BW ZPE baseline) | `0.10263` | `8.811` | `1.4782` | `-0.008` | `2.88` | `0.76` | `1.440` | `1.193` | `1.320` | `1.959` | `2.732` | `+0.50` | `3.05` | `4.92` | `14.11` | `3/4` |
| `arm_1` | M5 `arm_9` (`2D` BW ZPE baseline) | `0.09717` | `8.471` | `1.4746` | `-0.008` | `7.79` | `0.58` | `1.277` | `1.177` | `1.201` | `2.176` | `3.021` | `+0.81` | `3.03` | `4.81` | `13.95` | `3/4` |
| `arm_2` | `+` exact FG `(1±I)^(5/3)` (`1D` BW) | `0.10192` | `8.768` | `1.4612` | `-0.078` | `2.92` | `0.76` | `1.433` | `1.212` | `1.359` | `1.847` | `2.563` | `+0.34` | `3.05` | `4.96` | `13.96` | `3/4` |
| `arm_3` | `+` Gauss proton softening (`hw_BM`, `1D` BW) | `0.10106` | `8.706` | `1.4668` | `-0.037` | `2.96` | `0.77` | `1.485` | `1.141` | `1.404` | `1.846` | `2.119` | `-0.48` | `2.95` | `4.77` | `11.55` | `3/4` |
| `arm_4` | `+` Gauss + exact FG (`1D` BW) | `0.10235` | `8.881` | `1.4614` | `-0.110` | `2.87` | `0.76` | `1.488` | `1.168` | `1.467` | `1.729` | `1.895` | `-0.75` | `2.99` | `4.74` | `11.29` | `3/4` |
| `arm_5` | Full mult + Gauss + FG + `pos-S4` (`1D` BW) | `0.10302` | `8.933` | `1.4803` | `-0.399` | `3.03` | `0.75` | `1.510` | `1.363` | `1.682` | **`1.261`** | **`1.026`** | `-1.67` | `3.02` | `4.72` | **`11.10`** | `2/4` |
| **`arm_6`** | **Full mult + `pos-S4` + FG (`2D` BW)** | **`0.09868`** | **`8.649`** | **`1.4096`** | `-0.365` | `7.81` | `0.59` | **`1.355`** | **`1.388`** | **`1.439`** | **`1.411`** | `1.816` | `-0.38` | `3.07` | `4.93` | `13.63` | **`4/4`** |
| **`arm_7`** | **Full mult + Gauss + `pos-S4` (`2D` BW)** | `0.10126` | `8.835` | **`1.4134`** | `-0.329` | `7.74` | `0.61` | **`1.366`** | **`1.334`** | **`1.474`** | **`1.440`** | **`1.382`** | `-1.20` | `3.02` | **`4.71`** | `11.21` | **`4/4`** |
| **`arm_8`** | **Full mult + `pos-S4` + FG (`2D` surf ZPE)** | **`0.09895`** | **`8.660`** | **`1.4141`** | `-0.365` | `7.09` | `0.60` | **`1.362`** | **`1.379`** | **`1.482`** | **`1.388`** | `1.759` | `-0.44` | `3.07` | `4.97` | `13.49` | **`4/4`** |
| **`arm_9`** | **Full mult + Gauss + FG + `zm pos-S4` (`2D` BW)** | **`0.09832`** | **`8.566`** | **`1.3683`** | **`+0.043`** | `7.07` | `0.62` | `1.500` | **`1.119`** | **`1.302`** | `1.565` | `1.567` | `-0.92` | `3.02` | `4.78` | `11.32` | `2/4` (`<1.40`) |

Additional decay/mirror observables across the `10` arms: `Q_beta^-` (`1,009` decays): `12.77–13.57%` (`518–552 keV` median abs); `Q_alpha` (`1,051` decays): `12.46–13.43%` (`0.512–0.547 MeV` median abs); `37`-doublet mirror Coulomb difference: `1.72–2.31%` median error, with `0.0 MeV` strong-sector asymmetry on every arm.

---

## 4. Certified Landmark Trans-Lead & Actinide Nuclei (`12` Benchmarks)

| Nucleus | `(Z, N, A)` | `I = (N-Z)/A` | `eta_C` (`hw_QOU`) | `eta_C` (`hw_BM`) | Gauss `dB_em` (`hw_BM`, MeV) | `pos-S4` `dB` (MeV) | Physical Role |
|---|---:|---:|---:|---:|---:|---:|---|
| $^{56}\mathrm{Ni}$ | `(28, 28, 56)` | `0.0000` | `0.1771` | `0.1401` | `+0.001` | `0.000` | $N=Z$ doubly-magic control |
| $^{132}\mathrm{Sn}$ | `(50, 82, 132)` | `0.2424` | `0.2188` | `0.1910` | `-0.385` | `-1.055` | Heavy neutron-rich doubly-magic |
| $^{154}\mathrm{Sm}$ | `(62, 92, 154)` | `0.1948` | `0.2554` | `0.2259` | `+0.728` | `-0.529` | Mid-shell rare-earth deformed rotor |
| $^{207}\mathrm{Tl}$ | `(81, 126, 207)` | `0.2174` | `0.2971` | `0.2684` | `-0.794` | `-1.148` | Sub-lead single proton-hole |
| $^{208}\mathrm{Pb}$ | `(82, 126, 208)` | `0.2115` | `0.3002` | `0.2714` | `-0.977` | `-1.036` | Doubly-magic closure |
| $^{209}\mathrm{Bi}$ | `(83, 126, 209)` | `0.2057` | `0.3033` | `0.2743` | `-0.910` | `-0.933` | Trans-lead single proton-particle |
| $^{210}\mathrm{Po}$ | `(84, 126, 210)` | `0.2000` | `0.3064` | `0.2772` | `-0.727` | `-0.838` | Trans-lead two-proton ridge |
| $^{218}\mathrm{Bi}$ | `(83, 135, 218)` | `0.2385` | `0.2983` | `0.2704` | `-0.885` | `-1.760` | High-`I` trans-lead peak overbinding |
| $^{220}\mathrm{Po}$ | `(84, 136, 220)` | `0.2364` | `0.3008` | `0.2729` | `-0.704` | `-1.715` | High-`I` `N=136` isotone ridge |
| $^{230}\mathrm{Pu}$ | `(94, 136, 230)` | `0.1826` | `0.3312` | `0.3013` | `+0.881` | `-0.646` | Mid-shell `N=136` isotone valley (antipodal lift) |
| $^{238}\mathrm{U}$ | `(92, 146, 238)` | `0.2269` | `0.3197` | `0.2915` | `+0.422` | `-1.593` | Canonical deformed actinide |
| $^{270}\mathrm{Ds}$ | `(110, 160, 270)` | `0.1852` | `0.3645` | `0.3347` | `+1.421` | `-0.818` | Superheavy upper edge of AME2020 |

---

## 5. Transparent Trade-Offs & Negative Results (`fake_retirements = 0`)

- **Light-Nucleus `2D` ZPE Trade-Off:** As inherited from Mission 5, `2D` Bohr–Wheeler / surface ZPE arms (`arm_1, arm_6, arm_7, arm_8, arm_9`) raise the light-nucleus `A = 2–16` median percentage error to `7.07–7.81%` (because `2D` collective ZPE scales as `A^{-1/2}`), whereas `1D` BW ZPE arms (`arm_0, arm_2, arm_3, arm_4, arm_5`) preserve `A = 2–16` at `2.87–3.03%`. No arm is silently promoted (`selected = "none"`).
- **Abandoned / Rejected Approaches (Documented Transparently):**
  - Unrenormalized Myers–Swiatecki Droplet surface-symmetry Padé / Coulomb-diffuseness / proton form-factor additive shifts double-counted bulk offsets already absorbed into the discrete `N44` FCC lattice projection (`coul_c0 = 0.7326`, `coul_c2 = 0.7333`), shifting all mass bands by `5–37 MeV`.
  - Pauli `2:1` isovector spin-orbit `C_SO (1 ± I/3)` applied to spherical `db_sym` degraded `A = 201–270` (`1.96 -> 2.96 MeV`) because `d(db_sym)/d(ln C_SO) < 0` at `N = 126`.
  - Unrenormalized spherical-spectrum BCS pairing condensation double-counted quadrupole deformation energy `edef` in mid-shell rotors.
- **Next Physics Frontier:** Combining `arm_7`'s `4/4` `< 1.50 MeV` heavy-band balance with `arm_9`'s `1.368 MeV` global RMS while smoothly switching collective ZPE dimensionality in light nuclei (`A <= 16`) without introducing free parameters remains an open first-principles target.

---

## Literature

- W. D. Myers and W. J. Swiatecki, "Average nuclear properties," *Ann. Phys. (N.Y.)* **55**, 395–505 (1969); "The nuclear droplet model for arbitrary shapes," *Ann. Phys. (N.Y.)* **84**, 186–210 (1974).
- A. Bohr and B. R. Mottelson, *Nuclear Structure, Vol. I: Single-Particle Motion* (W. A. Benjamin, New York, 1969); *Vol. II: Nuclear Deformations* (1975).
- P. Ring and P. Schuck, *The Nuclear Many-Body Problem* (Springer-Verlag, Berlin, 1980).
- P. Möller, J. R. Nix, W. D. Myers, and W. J. Swiatecki, "Nuclear ground-state masses and deformations," *At. Data Nucl. Data Tables* **59**, 185–381 (1995).
- P. Möller, A. J. Sierk, T. Ichikawa, and H. Sagawa, "Nuclear ground-state masses and deformations: FRDM(2012)," *At. Data Nucl. Data Tables* **109–110**, 1–204 (2016).
- M. Bender, P.-H. Heenen, and P.-G. Reinhard, "Self-consistent mean-field models for nuclear structure," *Rev. Mod. Phys.* **75**, 121–180 (2003).
- S. Goriely, N. Chamel, and J. M. Pearson, "Further explorations of Skyrme–Hartree–Fock–Bogoliubov mass formulas. XIII. The 2012 atomic mass evaluation and the symmetry coefficient," *Phys. Rev. C* **88**, 024308 (2013).
- M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, "The AME 2020 atomic mass evaluation (II). Tables, graphs and references," *Chin. Phys. C* **45**, 030003 (2021).
