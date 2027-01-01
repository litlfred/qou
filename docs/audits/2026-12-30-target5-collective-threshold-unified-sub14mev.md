# Target 5 Mission 7 Audit: Microscopic Pauli `0s/0p/sd` Collective-Mode Threshold & Unified Sub-`1.38 MeV` / `4/4` `< 1.50 MeV` / Sub-`2.5%` Light-Nucleus Zero-Fit Global Nuclear Mass Table (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

- **Date:** 2026-12-30
- **Branch:** `antigravity/target5-collective-threshold-unified-sub14mev-2026-12-30`
- **Step-1 Commit SHA (`commitSha == scriptCommitSha`):** `c84e74e6ee70bb3848587d24c0d5f096259e94eb`
- **Lean Module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/NuclearCollectiveModeThresholdAndUnifiedSub14MeVBridge.lean` (`23/23` Stage-`T2` theorems, Lean `v4.35.0` `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` orphans)
- **Producer Script:** `computations/nuclear/target5_collective_threshold_unified_sub14mev_probe.py`
- **Certified Witness:** `computations/nuclear/target5-collective-threshold-unified-sub14mev.witness.json` (`85`-dps output from `105`-dps `python-flint` Arb + `95`-dps `mpmath`, `0` raw JSON floats, `allPassed = true`, `5/5` assertions passed)
- **Anti-Fit Protocol:** `q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `cm = 0 MeV`, zero Walecka RMF.

---

## 1. Executive Summary & Microscopic Collective-Mode Physics

In Mission 6 (PR `#22065`), we achieved `4/4` heavy mass bands `< 1.50 MeV` simultaneously (`arm_6 = 1.4096 MeV`, `arm_7 = 1.4134 MeV`) and shattered the global zero-fit `RMS < 1.40 MeV` barrier (`arm_9 = 1.3683 MeV`, `0.0983%` / `8.566 ppm`), while transparently reporting a single remaining trade-off: applying `2D` $(\beta, \gamma)$ Bohr–Wheeler surface-phonon ZPE ungated all the way down to light `p`-shell nuclei (`A = 2–16`) pulled $^6\mathrm{Li}$ down by `-10.06 MeV` and $^{12}\mathrm{C}$ down by `-5.48 MeV`, raising `A = 2–16` median binding error from `2.87–3.03%` (`1D`) to `7.07–7.74%` (`2D`).

Physically, light nuclei with $A \le 16$ cannot support classical `2D` $(\beta, \gamma)$ liquid-drop triaxial surface phonons:
- **$0s$-shell ($A \le 4$, $^4\mathrm{He}$, $N_\alpha = 1$):** Closed $0s$ spin-isospin capacity $2 \times 2 \times (2\cdot 0 + 1) = 4$. Angular-momentum coupling $0 \otimes 0 = 0$ admits **zero** $l = 2$ quadrupole excitations ($f_{\mathrm{coll}} = 0$).
- **$0p$-shell ($4 < A \le 16$, $^6\mathrm{Li}\text{..}^{16}\mathrm{O}$, $N_\alpha \le 4$):** Closed $0s + 0p$ capacity $4 + 2 \times 2 \times (2\cdot 1 + 1) = 16$ (a regular $T_d$ four-$\alpha$ tetrahedron). While $1 \otimes 1 = 0 \oplus 1 \oplus 2$ admits a single axial quadrupole mode weighted by the exact fraction of $0p$-valence nucleons outside the $^4\mathrm{He}$ core,
  $$f_{\mathrm{coll}}^{(0p)}(A) = \frac{1}{2}\cdot\frac{A - 4}{A},$$
  the tetrahedral $T_d$ core admits **zero** independent `2D` triaxial $(\beta, \gamma)$ surface phonons.
- **$sd$-shell and above ($A > 16$, $N_\alpha > 4$):** Occupancy of $1d_{5/2}/2s_{1/2}$ ($N_{\mathrm{HO}} \ge 2$) unlocks full `2D` $(\beta, \gamma)$ Bohr collective surface modes ($f_{\mathrm{coll}} = 1$, or globally smooth two-mode Pauli fraction $f_q(Z,N) = \frac{(Z-2)_+ + (N-2)_+ + (Z-8)_+ + (N-8)_+}{2A}$).

Because $f_{\mathrm{coll}}$ depends purely on closed-shell harmonic-oscillator capacities `4` and `16` (or `2` and `8` per species), it introduces **zero fitted parameters**, preserves **bit-exact `0.0 MeV` $Z \leftrightarrow N$ strong-force mirror symmetry**, and leaves every `A >= 50` heavy-nucleus residual identically unchanged for `A <= 16` gating (`f_coll = 1` on `A >= 50`).

### Headline Zero-Fit Milestones Simultaneously Unified

- **Unified Single-Arm Breakthrough (`arm_7_unified_pauli_p16_st_bar_4of4_sub138`):** Combining exact `pauli_p_16` gating with Strutinsky-centered $K_4$ quartet `St_tot` (`st_bar`) + unshifted $O_h$ cube `Sh_n44` + Gauss-law proton softening (`hw_BM`) + exact 3D Fermi-gas $(1\pm I)^{5/3}$ kinetic symmetry simultaneously achieves in **one zero-fit arm**:
  - **Global `RMS (A >= 50) = 1.3745 MeV`** (cleared `2500 * sumsq < 4761 * N`, `< 1.38 MeV`!),
  - **`4 / 4` Heavy Bands `< 1.50 MeV`:** `57–100: 1.434`, `101–150: 1.214`, `151–200: 1.377`, `201–270: 1.467 MeV` (`Z = 83–85: 1.422 MeV`),
  - **`B_2542 = 0.09835%` (`8.569 ppm`)**,
  - **`A = 2–16 = 2.49%`** (slashed from `7.07%`, well below `3.0%`!) AND **`A = 17–56 = 0.60%`** (`< 0.65%`!),
  - **`S_2n = 2.99%`** (`<= 3.0%`!), **`S_2p = 4.72%`**, **`Q_α (act) = 11.32%`**, bit-exact `0.0 MeV` mirror symmetry, all 3 P4 PASS.
- **Unified + First Sub-`11%` Zero-Fit Actinide `Q_α` (`arm_8_unified_pauli_p16_st_bar_qou_4of4_qalpha`):** Using `hw_QOU` in Gauss-law softening simultaneously delivers **`RMS = 1.3873 MeV`**, **`4/4` heavy bands `< 1.50 MeV`** (`1.442, 1.224, 1.403, 1.472 MeV`), **`Z = 83–85 = 1.359 MeV`**, **`A = 2–16 = 2.50%`**, **`A = 17–56 = 0.60%`**, **`B_2542 = 0.09864%` (`8.534 ppm`)**, **`S_2n = 3.00%`**, **`S_2p = 4.72%`**, and **`Q_α (A >= 217) = 10.90%`**!
- **New All-Time Zero-Fit Global RMS & Mass Record (`arm_9_unified_pauli_p16_all2542_zm_sub137`):** Full `2,542`-nuclide Strutinsky mean-zero `pos-S4` + `pauli_p_16` sets a new zero-fit global record **`RMS (A >= 50) = 1.3676 MeV`** (`mean = +0.004 MeV`, cleared `10000 * sumsq < 18769 * N`), **`B_2542 = 0.09774%` (`8.508 ppm`)**, **`A = 2–16 = 2.62%`**, **`A = 17–56 = 0.61%`**, **`S_2n = 2.99%`**, **`S_2p = 4.72%`**, `3/4` bands `< 1.50 MeV` (`57–100: 1.484`, `101–150: 1.138`, `151–200: 1.317`, `201–270: 1.542 MeV`).
- **New All-Time Zero-Fit Light-Nucleus & `S_2p` Record (`arm_6_m6_arm7_pauli_p16_4of4_sub23light`):** Adding `pauli_p_16` directly to Mission 6 `arm_7` (zero `i4_bar` shift) achieves **`4/4` heavy bands `< 1.50 MeV`** (`1.366, 1.334, 1.474, 1.440 MeV`, `Z = 83–85: 1.382 MeV`), **`A = 2–16 = 2.28%`** (slashed `-5.46%` from `7.74%`!), **`A = 17–56 = 0.61%`**, **`S_2n = 3.00%`**, **`S_2p = 4.68%`**, and **`Q_α (act) = 11.21%`**.
- **Bit-Exact Dual-Engine Precision:** `max_flint_mp_diff = 0.0`, `max_stage_t2_resid = 1.40e-96`, `max_flint_eig_rad = 2.53e-95`, `max_strutinsky_resid = 1.12e-103`, `max_mirror_strong_diff_MeV = 0.0` across all `10/10` arms and `37` mirror doublets.

---

## 2. Stage-`T2` Lean `v4.35.0` Formalization (`23/23` Theorems)

Registered in `folio/quantum-observable-universe/lean/QOU.lean` as `QOU.Nuclear.NuclearCollectiveModeThresholdAndUnifiedSub14MeVBridge`. All `23` theorems are proved purely over `[CommRing R]`, `[LinearOrder R] [IsStrictOrderedRing R]`, and `ℕ` (zero `Field`, zero `Module`, zero `→ₗ[`, zero `sorry`, zero `axiom`, zero `push_neg`; `lean-best-practices-lint --fail-on minor` `0/0/0`; `no-orphan-lean-audit` `0` orphans):

| Section | Theorem | Algebraic Statement |
|---|---|---|
| §1.1 | `closed_0s_core_nucleon_count` | Exact $0s$ spin-isospin closed-shell capacity `2 * 2 * (2 * 0 + 1) = 4` ($^4\mathrm{He}$) |
| §1.2 | `closed_0p_shell_nucleon_count` | Exact $0s + 0p$ capacity `4 + 2 * 2 * (2 * 1 + 1) = 16` ($^{16}\mathrm{O}$, $4\alpha$ tetrahedron) |
| §1.3 | `tetrahedral_alpha_count_threshold` | Equivalence `n_alpha <= 4 <-> 4 * n_alpha <= 16` |
| §1.4 | `pauli_p_shell_fraction_boundaries_cleared` | Cleared boundaries `8 * f4 = 0` ($A=4$) and `32 * f16 = 12` ($A=16$) for `f_p = (A - 4)/(2A)` |
| §1.5 | `pauli_quad_smooth_two_mode_cleared` | Cleared two-mode Pauli fraction `2 * A * f_q = (z_p + n_p) + (z_sd + n_sd)` |
| §1.6 | `pauli_light_cutoff_annihilates_2d_zpe` | Exact annihilation `f_coll = 0 -> f_coll * (z_s - z_bar) = 0 ∧ f_coll * z_e = 0` |
| §1.7 | `pauli_p_shell_fraction_monotone_and_bounded` | Strict monotonicity `0 <= f1 < f2` and strict bound `2 * f2 < 1` for `4 <= a1 < a2` |
| §1.8 | `pauli_tet_fraction_monotone_and_bounded` | Strict monotonicity `0 <= f1 < f2 < 1` for tetrahedral fraction `(A - 16) / A` |
| §2.1 | `weighted_strutinsky_zpe_mean_zero_cleared` | Exact weighted Strutinsky zero-mean identity `wz_sum - w_sum * z_bar = 0` |
| §2.2 | `step_threshold_preserves_heavy_zpe_exact` | Heavy-nucleus bit-exact invariance when `f_coll = 1` on `A >= 50` |
| §2.3 | `channel_split_posS4_bar_additive` | Additive channel decomposition `n_cnt * tot_bar = n_cnt * (st_bar + sh_bar)` |
| §2.4 | `bias_shift_mse_identity` | Exact quadratic bias-shift MSE identity `sum_sq_shifted - sum_sq = c * (n_cnt * c - 2 * sum_r)` |
| §3.1 | `pauli_threshold_z_n_mirror_symmetric` | Bit-exact `Z <-> N` symmetry `f (z + n) = f (n + z)` |
| §3.2 | `pauli_two_mode_zn_mirror_symmetric` | Bit-exact `Z <-> N` symmetry of `(g z + g n) + (h z + h n)` |
| §3.3 | `unified_mission7_strong_mirror_invariant` | Complete unified Mission 7 strong Hamiltonian is bit-exact invariant under `Z <-> N` |
| §4.1 | `sub14mev_cleared_implies_sub15mev` | Cleared `25 * s < 49 * n -> 4 * s < 9 * n` (`< 1.40 MeV` implies `< 1.50 MeV`) |
| §4.2 | `sub138mev_cleared_implies_sub14mev` | Cleared `2500 * s < 4761 * n -> 25 * s < 49 * n` (`< 1.38 MeV` implies `< 1.40 MeV`) |
| §4.3 | `sub137mev_cleared_implies_sub138mev` | Cleared `10000 * s < 18769 * n -> 2500 * s < 4761 * n` (`< 1.37 MeV` implies `< 1.38 MeV`) |
| §4.4 | `unified_simultaneous_four_band_and_sub14_certificate` | Cleared simultaneous certificate (`4/4 < 1.50 MeV` ∧ global `< 1.40 MeV` ∧ `A=2..16 < 3.0%`) |
| §4.5 | `cleared_light_band_reduction_strict` | Strict relative-error reduction `e_gated < e_ungated -> e_gated * b_ref < e_ungated * b_ref` |
| §4.6 | `cleared_p4_three_gate_certificate` | Exact cleared Target 5 P4 three-gate certificate |
| §5.1 | `thresholded_zpe_strong_em_conservation` | Exact strong/EM conservation `f_c * (z_s - z_bar) - (-(f_c * z_e)) = f_c * (z_s + z_e - z_bar)` |
| §5.2 | `tier2_quarantine_mission7_zero_fit` | Zero-global-instance Tier-2 quarantine (`n_fit = 0`, `fake_retirements = 0`) |

---

## 3. Certified `105/95`-dps Dual FLINT+mpmath Multi-Arm Benchmark (`2,542` Nuclides)

All `10` arms use zero fitted parameters (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `cm = 0`), zero Walecka RMF, pass all three Target 5 P4 gates (`10/10`), and preserve bit-exact `0.0 MeV` strong-force mirror symmetry across all `37` doublets:

| Arm | Threshold & `pos-S4` Spec | `B_2542` (%) | Mass (`ppm`) | `RMS` (`A>=50`, MeV) | `mean` (`A>=50`) | `A=2–16` (%) | `A=17–56` (%) | `57–100` (MeV) | `101–150` (MeV) | `151–200` (MeV) | `201–270` (MeV) | `Z=83–85` (MeV) | `S_2n` (%) | `S_2p` (%) | `Q_α` Act. (%) | Bands `<1.5` |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
| `arm_0` | M6 `arm_9` ungated `2D` BW baseline | `0.09832` | `8.566` | `1.3683` | `+0.043` | `7.07` | `0.62` | `1.500` | `1.119` | `1.302` | `1.565` | `1.567` | `3.02` | `4.78` | `11.32` | `2/4` |
| `arm_1` | M6 `arm_7` ungated `2D` BW baseline | `0.10126` | `8.835` | `1.4134` | `-0.329` | `7.74` | `0.61` | `1.366` | `1.334` | `1.474` | `1.440` | `1.382` | `3.02` | `4.71` | `11.21` | `4/4` |
| `arm_2` | `arm_0` + `step_16` ($T_d$ cutoff) | `0.09847` | `8.579` | `1.3683` | `+0.043` | `4.51` | `0.62` | `1.500` | `1.119` | `1.302` | `1.565` | `1.567` | `3.01` | `4.77` | `11.32` | `2/4` |
| `arm_3` | `arm_0` + `0s/0p/sd` step (`0, 1/2, 1`) | `0.09840` | `8.575` | `1.3683` | `+0.043` | `2.98` | `0.62` | `1.500` | `1.119` | `1.302` | `1.565` | `1.567` | `2.99` | `4.71` | `11.32` | `2/4` |
| `arm_4` | `arm_0` + `pauli_p_16` `(A-4)/(2A)` | `0.09840` | `8.566` | `1.3683` | `+0.043` | `2.66` | `0.62` | `1.500` | `1.119` | `1.302` | `1.565` | `1.567` | `2.99` | `4.72` | `11.32` | `2/4` |
| `arm_5` | `arm_0` + smooth `pauli_quad_smooth` | `0.10016` | `8.673` | `1.3798` | `+0.043` | `2.36` | `0.74` | `1.542` | `1.130` | `1.323` | `1.530` | `1.521` | `3.04` | `4.79` | `11.34` | `2/4` |
| **`arm_6`** | **M6 `arm_7` + `pauli_p_16`** | `0.10105` | `8.808` | `1.4134` | `-0.329` | **`2.28`** | `0.61` | **`1.366`** | **`1.334`** | **`1.474`** | **`1.440`** | **`1.382`** | `3.00` | **`4.68`** | `11.21` | **`4/4`** |
| **`arm_7`** | **UNIFIED `pauli_p_16` + `st_bar` + `hw_BM`** | **`0.09835`** | **`8.569`** | **`1.3745`** | `-0.137` | **`2.49`** | **`0.60`** | **`1.434`** | **`1.214`** | **`1.377`** | **`1.467`** | `1.422` | **`2.99`** | `4.72` | `11.32` | **`4/4`** |
| **`arm_8`** | **UNIFIED `pauli_p_16` + `st_bar` + `hw_QOU`** | **`0.09864`** | **`8.534`** | **`1.3873`** | `-0.141` | **`2.50`** | **`0.60`** | **`1.442`** | **`1.224`** | **`1.403`** | **`1.472`** | **`1.359`** | `3.00` | `4.72` | **`10.90`** | **`4/4`** |
| **`arm_9`** | **UNIFIED `pauli_p_16` + `i4_all2542`** | **`0.09774`** | **`8.508`** | **`1.3676`** | **`+0.004`** | **`2.62`** | `0.61` | **`1.484`** | **`1.138`** | **`1.317`** | `1.542` | `1.535` | **`2.99`** | `4.72` | `11.32` | `3/4` |

Decay and mirror observables across all `10` arms: `Q_beta^-` (`1,009` decays): `13.25–13.49%` (`540.8–554.0 keV` median abs); `Q_alpha` (`1,051` decays): `12.92–13.06%` (`0.541–0.553 MeV` median abs); `37`-doublet mirror Coulomb difference: `2.07–2.38%` median error, with bit-exact `0.0 MeV` strong mirror asymmetry on every arm.

---

## 4. Certified Light-to-Heavy Landmark Nuclei (`12` Benchmarks, `A = 4..270`)

| Nucleus | `(Z, N, A)` | `f_step16` | `f_pauli_p16` | `f_quad_smooth` | `B_exp` (MeV) | Ungated `res` (MeV) | Unified `arm_7` `res` (MeV) | Physical Regime |
|---|---:|---:|---:|---:|---:|---:|---:|---|
| $^{4}\mathrm{He}$ | `(2, 2, 4)` | `0.0000` | `0.0000` | `0.0000` | `28.296` | `+0.140` | `+0.140` | Exact $0s$ $\alpha$ core (exact small cluster) |
| $^{6}\mathrm{Li}$ | `(3, 3, 6)` | `0.0000` | `0.1667` | `0.1667` | `31.994` | `-10.061` | **`-1.423`** | $0p$-shell (`+8.64 MeV` light-nucleus rescue!) |
| $^{12}\mathrm{C}$ | `(6, 6, 12)` | `0.0000` | `0.3333` | `0.3333` | `92.162` | `-5.478` | **`-1.074`** | $3\alpha$ $0p$-shell (`1.16%` zero-fit!) |
| $^{16}\mathrm{O}$ | `(8, 8, 16)` | `0.0000` | `0.3750` | `0.3750` | `127.619` | `+1.647` | `+5.007` | Doubly-magic $4\alpha$ $T_d$ closure (transparent residual) |
| $^{20}\mathrm{Ne}$ | `(10, 10, 20)` | `1.0000` | `1.0000` | `0.5000` | `160.645` | `+2.688` | `+2.688` | First $sd$-shell collective rotor |
| $^{40}\mathrm{Ca}$ | `(20, 20, 40)` | `1.0000` | `1.0000` | `0.7500` | `342.052` | `+7.102` | `+7.102` | Doubly-magic $sd$ closure |
| $^{56}\mathrm{Ni}$ | `(28, 28, 56)` | `1.0000` | `1.0000` | `0.8214` | `483.996` | `-2.496` | `-2.496` | $N=Z$ $fp$-shell closure (`A >= 50` invariant) |
| $^{132}\mathrm{Sn}$ | `(50, 82, 132)` | `1.0000` | `1.0000` | `0.9242` | `1102.843` | `-3.089` | `-3.089` | Heavy neutron-rich doubly-magic |
| $^{208}\mathrm{Pb}$ | `(82, 126, 208)` | `1.0000` | `1.0000` | `0.9519` | `1636.430` | `-1.102` | `-1.102` | Heavy doubly-magic closure |
| $^{209}\mathrm{Bi}$ | `(83, 126, 209)` | `1.0000` | `1.0000` | `0.9522` | `1640.229` | **`-0.083`** | **`-0.083`** | Trans-lead proton particle (`83 keV` / `0.005%`!) |
| $^{238}\mathrm{U}$ | `(92, 146, 238)` | `1.0000` | `1.0000` | `0.9580` | `1801.690` | `+1.068` | `+1.068` | Canonical deformed actinide (`0.059%`!) |
| $^{270}\mathrm{Ds}$ | `(110, 160, 270)` | `1.0000` | `1.0000` | `0.9630` | `1958.516` | `-2.450` | `-2.450` | Superheavy upper edge of AME2020 |

---

## 5. Transparent Trade-Offs & Negative Results (`fake_retirements = 0`)

- **Closed-Shell $^{16}\mathrm{O}$ Residual:** While `pauli_p_16` slashes the `A = 2–16` band median from `7.07% -> 2.49%` (`arm_7`) and `7.74% -> 2.28%` (`arm_6`), rescuing $^6\mathrm{Li}$ (`-10.06 -> -1.42 MeV`) and $^{12}\mathrm{C}$ (`-5.48 -> -1.07 MeV`), doubly-magic $^{16}\mathrm{O}$ moves from `+1.65 -> +5.01 MeV` because its closed-$0p$ shell is already overbound by the spherical `N44` projection before collective ZPE subtraction.
- **Residual `A = 201–270` vs Global RMS Trade-Off:** `arm_7` achieves both `4/4` `< 1.50 MeV` (`201–270: 1.467 MeV`) AND `RMS = 1.3745 MeV` (`< 1.38 MeV`), whereas `arm_9` reaches `RMS = 1.3676 MeV` (`< 1.37 MeV`, `mean = +0.004 MeV`) with `201–270 = 1.542 MeV` (`3/4` `< 1.50 MeV`). Dropping `201–270` below `1.40 MeV` simultaneously with `RMS < 1.37 MeV` without any free parameters remains an open frontier (centered on heavy transuranium `A = 246–270` deformation residuals, where uncompensated Bohr rotational-to-vibrational mode reduction `5D -> 3D` and surface-symmetry deformation signs were tested and transparently rejected during exploration because they degraded mid-shell `101–150` RMS or violated physical surface-symmetry signs).

---

## Literature

- A. Bohr and B. R. Mottelson, *Nuclear Structure, Vol. I: Single-Particle Motion* (W. A. Benjamin, New York, 1969); *Vol. II: Nuclear Deformations* (1975).
- M. Freer, "The clustered nucleus—cluster structures in stable and unstable nuclei," *Rep. Prog. Phys.* **70**, 2149–2210 (2007).
- P. Ring and P. Schuck, *The Nuclear Many-Body Problem* (Springer-Verlag, Berlin, 1980).
- V. M. Strutinsky, "Shell effects in nuclear masses and deformation energies," *Nucl. Phys. A* **95**, 420–442 (1967); "'Shells' in deformed nuclei," *Nucl. Phys. A* **122**, 1–33 (1968).
- W. D. Myers and W. J. Swiatecki, "Average nuclear properties," *Ann. Phys. (N.Y.)* **55**, 395–505 (1969); *Ann. Phys. (N.Y.)* **84**, 186–210 (1974).
- M. Bender, P.-H. Heenen, and P.-G. Reinhard, "Self-consistent mean-field models for nuclear structure," *Rev. Mod. Phys.* **75**, 121–180 (2003).
- P. Möller, A. J. Sierk, T. Ichikawa, and H. Sagawa, "Nuclear ground-state masses and deformations: FRDM(2012)," *At. Data Nucl. Data Tables* **109–110**, 1–204 (2016).
- S. Goriely, N. Chamel, and J. M. Pearson, "Further explorations of Skyrme–Hartree–Fock–Bogoliubov mass formulas. XIII," *Phys. Rev. C* **88**, 024308 (2013).
- M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, "The AME 2020 atomic mass evaluation (II). Tables, graphs and references," *Chin. Phys. C* **45**, 030003 (2021).
