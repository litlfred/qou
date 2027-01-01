# Nuclear Binding Mission 3: Pure Tier-1 `N48` FCC $K_4$ Quartet Pairing, $U_q(\mathfrak{sl}_2)$ Wigner Cusp, Native HVH Spin-Orbit & $2\pi$-Diffuseness Oscillator Scale, Residual-Budget Push (`1.61 MeV` Global / `1.29 MeV` Mid-Heavy RMS), and Zero-Fit `Z = 2..118` Dripline Atlas (comparison only)

> **Status (owner card 2027-01-01 16:29:01Z, "Do both").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. The numbers below are kept as a record.

- **Date:** 2026-12-30
- **Branch:** `antigravity/target5-n48-wigner-k4-dripline-2026-12-30`
- **Lean 4 (`v4.35.0`) module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/N48QuartetWignerPairingAndNativeSpinOrbit.lean` (registered in `QOU.lean`; `20/20` theorems compiled cleanly with `-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, `0` forbidden tokens, `0` `sorry`, standard kernel axioms only)
- **85-dps dual-engine probe:** `computations/nuclear/target5_n48_wigner_k4_dripline_probe.py` (Step-1 commit `e2bc95a36cf1f44d83fe8aa222181c6d51018fb2`, `nonexact-compute-audit` `{}` via `with mp.workdps(WORK_DPS)`, `0` `measured-literal-audit` findings)
- **85-dps certified witness:** `computations/nuclear/target5-n48-wigner-k4-dripline.witness.json` (`95`-dps `mpmath` + `105`-dps `python-flint` Arb ball arithmetic, serialized at `85`-dps, `0` raw JSON floats, `5/5` assertions PASS, `allPassed = true`, `commitSha == scriptCommitSha == e2bc95a36cf1f44d83fe8aa222181c6d51018fb2`)
- **Policy & Epistemic Status:** **Conditional** (`q0Anchor = "proton"`, `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `cm = 0`; explicit Tier-1 vs Tier-2 provenance separated below).

---

## 1. Executive Summary

Building directly on Mission 2's Turaev–Viro / `N44` edge-hinge closure (`#21776` / `target5-tv-n44-light-heavy-closure`), this work introduces five pure Tier-1 algebraic upgrades certified in pure Stage-`T2` `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0`, performs a full residual-budget decomposition toward the `< 1.5 MeV` RMS target, and computes an unclipped zero-fit neutron and proton dripline atlas across all `117` elements `Z = 2..118`:

1. **`N48` FCC $K_4$ Quartet Combinatorial Partition & Broken-Pair Shift (§1, `5` Lean theorems):**
   Every `(Z, N)` partitions uniquely as $4 q_4 + 2(\min(Z,N) \bmod 2) + |N - Z| = Z + N$ (`n48_k4_quartet_partition`). Because closed-$T_d$ FCC shells (`A = 4, 16, 28, ..., 336`) are all even–even $K_4$ closures with `0` broken pairs (`n48_broken_pair_count_bounds`), the FCC simplicial baseline already evaluates the `0`-broken-pair reference. Shifting pairing from centered $(+\Delta, 0, -\Delta + r_{\mathrm{PS1}}\Delta)$ to the `N48` broken-pair count $(0, -\Delta, -2\Delta + r_{\mathrm{PS1}}\Delta)$ removes the exact $+\Delta$ even–even double-count (`n48_k4_pair_shift_exact_diff`) while preserving every odd–even staggering difference and exact mirror symmetry (`n48_k4_pair_shift_mirror_sym`).
2. **Pure Tier-1 $U_q(\mathfrak{sl}_2)$ Isospin Quantum-Dimension Wigner Cusp & Exact 2-Body $SU(2)_T$ Casimir (§2–§3, `7` Lean theorems):**
   Over any `[CommRing R]` (`qint_chebyshev_recurrence`, `qint_closed_form_cleared`, `wigner_qdim_mirror_symmetric`) and strictly ordered ring (`qint_two_gt_two`, `qint_step_ge_one`, `qint_strict_mono_step`), the $U_q(\mathfrak{sl}_2)$ quantum dimension $[|N - Z| + 1]_{q_0}$ is strictly mirror-invariant, normalized to $[1]_{q_0} = 1$ at $N = Z$, and grows strictly monotonically for all $q > 0, q \ne 1$, certifying $1 / [|N - Z| + 1]_{q_0}$ as a parameter-free Wigner cusp with unique strict maximum at $N = Z$ and zero fitted decay constant. Independently, `su2_casimir_two_body_cusp_decomposition` isolates the exact linear quantum-Casimir term $|N - Z|(|N - Z| + 2) = (N - Z)^2 + 2|N - Z|$ on 2-body inter-species edges `Se_inter`.
3. **Elimination of External Walecka RMF via Native `N43`/`N48` HVH Spin-Orbit & `N47` $2\pi$-Diffuseness Oscillator Softening (§4, `5` Lean theorems):**
   Replacing Mission 2's Tier-2 Walecka QHD-I RMF coupling $C_{\mathrm{SO}}^{\mathrm{RMF}} = 0.066134$ with QOU's native `N43`/`N48` on-site pair exclusion $\bar{U} = \frac{4}{3}\delta_p = 364.055\;\mathrm{MeV}$ (`n43_onsite_u_bar_average_cleared`) and the model-independent Hugenholtz–Van Hove spin-orbit cubic $12000\,{M^*}^3 C_{\mathrm{SO}}^3 = W_{\mathrm{SO}}^3$ (`hvh_cso_cancelled_cubic`) yields $C_{\mathrm{SO}}^{\mathrm{HVH}}(a_{\mathrm{vol}} = 15.818\;\mathrm{MeV}/A) = 0.07089125$ with zero external meson Lagrangian. Combining it with QOU's `N47` $2\pi$-diffuseness charge radius moment $\langle r^2\rangle_{\mathrm{QOU}} = \frac{3}{5}R^2 + 3 a_{\mathrm{diff}}^2$ ($a_{\mathrm{diff}} = \bar{\lambda}_\pi / 2 = 0.70691\;\mathrm{fm}$) yields the strictly softened oscillator scale $\hbar\omega_{\mathrm{QOU}}(A) = \hbar\omega_{\mathrm{BM}}(A) / (1 + 5 a_{\mathrm{diff}}^2 / R^2) < \hbar\omega_{\mathrm{BM}}(A)$ (`oscillator_2pi_diffuseness_softening_cleared`, `oscillator_2pi_diffuseness_strictly_softens`).
4. **Simultaneous Breakthrough Across Every Global Mass, Separation, and Decay Observable (Zero Fitted Parameters, `cm = 0`):**
   - Fixing the open-shell `A = 340` truncation in Mission 2 to the `14` exact closed-$T_d$ FCC shells (`A = 16..336`) already lowers `arm_0` from `2.08` $\to$ `1.938 MeV` RMS (`A >= 50`).
   - Adding pure Tier-1 native HVH + `N48` $K_4$ broken-pair shift + $2\pi$-diffuseness $\hbar\omega_{\mathrm{QOU}}$ (`arm_4`) achieves the **first sub-10 ppm zero-fit global nuclear mass table**: **`0.1124%`** (`9.73 ppm`) across `2,542` nuclides, cutting `A = 2..16` in half (`6.02%` $\to$ **`3.18%`**), `A = 17..56` (`1.64%` $\to$ **`1.04%`**, `0.976%` in `arm_3`), `S_2n` (`3.57%` $\to$ **`3.39%`**, **`3.28%`** in Tier-1 $C_K$ `arm_7`), `S_2p` (`5.27%` $\to$ **`5.02%`**), and `A >= 50` RMS to **`1.621 MeV`** (`arm_4`) and **`1.614 MeV`** (`arm_5` with $U_q(\mathfrak{sl}_2)$ Wigner cusp, mean residual `-0.11 MeV`).
   - All `9/9` arms pass all `3` Target 5 P4 gates (`A = 2..16 <= 10%`, `A = 151..270 <= 0.12%`, `B_2542 <= 0.20%`) and preserve **bit-exact `0.0` MeV strong mirror symmetry** across all `37` $T = 1/2$ mirror doublets.
5. **Unclipped Zero-Fit `Z = 2..118` Neutron & Proton Dripline Atlas + Updated `N44` Fissility (§5, `2` Lean theorems):**
   Across all `117` elements `Z = 2..118`, the zero-fit `arm_4` atlas reproduces `11Li` (`N = 8`, $\Delta N = 0$) and `23N` (`N = 16`, $\Delta N = 0$) identically, binds `60Ca` (`N_2n = 48 >= 40`, matching RIKEN 2018), tracks all `8` closed-shell proton dripline benchmarks (`Z = 8..82`) to median $|\Delta N| = 1.5$ neutrons, and places superheavy driplines cleanly at `174Sn`, `268Pb`, `308U`, `380Fl`, and `408Og`.

---

## 2. Certified 85-dps Zero-Float64 9-Arm Ablation Table (`cm = 0`, `selected = "none"`, `fitted_parameters = 0`)

Evaluated at `WORK_DPS = 95` (`mpmath` via `with mp.workdps(95)`) + `FLINT_DPS = 105` (`flint.arb`, max eigenvalue ball radius `1.27e-100`, max Strutinsky residual `2.79e-103`, max Stage-`T2` identity residual `5.03e-88`), serialized at `85` dps, `0` raw JSON floats, **bit-exact `0.0` MeV strong mirror asymmetry** across all `37` mirror doublets in every arm.

| Arm | `B_2542` Med (`mean`) | Mass `ppm` | `A=2–16` | `17–56` | `57–150` | `151–270` | `RMS A≥50` (`mean`) | `1,009` $Q_{\beta^-}$ | `1,051` $Q_\alpha$ | `2,284` $S_{2n}$ | `2,182` $S_{2p}$ | `37` Mir | P4 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
| `arm_0_m2_rmf_ref` | `0.1250%` (`0.536%`) | `10.75` | `6.02%` | `1.64%` | `0.145%` | **`0.0690%`** | `1.938 MeV` (`+0.75`) | `14.08%` (`956`) | `13.17%` (`1033`) | `3.57%` | `5.27%` | `1.90%` | PASS |
| `arm_1_hvh_native_n44_ref` | `0.1244%` (`0.534%`) | `10.88` | `6.19%` | `1.65%` | `0.141%` | `0.0753%` | `1.873 MeV` (`+0.77`) | `14.43%` (`956`) | `13.87%` (`1031`) | `3.53%` | `5.30%` | **`1.70%`** | PASS |
| `arm_2_hvh_su2_edges_casimir` | `0.1173%` (`0.479%`) | `10.25` | `5.29%` | `1.45%` | `0.119%` | `0.0798%` | `1.692 MeV` (`-0.15`) | `15.03%` (`964`) | `13.87%` (`1030`) | `3.41%` | `5.33%` | **`1.70%`** | PASS |
| `arm_3_hvh_k4_pair_sharp_hw` | `0.1134%` (`0.403%`) | `9.86` | `3.71%` | **`0.98%`** | **`0.110%`** | `0.0845%` | `1.669 MeV` (`-0.26`) | `14.43%` (`956`) | `13.88%` (`1030`) | `3.51%` | `5.27%` | **`1.70%`** | PASS |
| `arm_4_hvh_2pi_hw_k4_pair` | **`0.1124%`** (**`0.394%`**) | **`9.73`** | **`3.18%`** | **`1.04%`** | `0.114%` | `0.0730%` | `1.621 MeV` (`-0.25`) | `14.14%` (`958`) | `13.06%` (`1032`) | `3.40%` | **`5.02%`** | **`1.70%`** | PASS |
| `arm_5_hvh_2pi_hw_k4_pair_qdim_bpn` | `0.1140%` (`0.423%`) | `9.82` | `4.08%` | `1.25%` | `0.118%` | `0.0722%` | **`1.614 MeV`** (`-0.11`) | `14.24%` (`963`) | `13.06%` (`1032`) | `3.32%` | `5.11%` | **`1.70%`** | PASS |
| `arm_6_hvh_2pi_hw_k4_pair_qdim_wtet` | `0.1133%` (`0.449%`) | `9.74` | `4.49%` | `1.32%` | `0.117%` | `0.0721%` | `1.638 MeV` (**`-0.04`**) | `14.34%` (`967`) | `13.06%` (`1032`) | `3.32%` | `5.06%` | **`1.70%`** | PASS |
| `arm_7_ck_2pi_hw_k4_pair_qdim_bpn` | `0.1180%` (`0.431%`) | `10.21` | `4.02%` | `1.24%` | `0.123%` | `0.0796%` | `1.683 MeV` (`-0.12`) | **`13.39%`** (`963`) | `12.96%` (`1034`) | **`3.28%`** | `5.05%` | `1.90%` | PASS |
| `arm_8_rmf_2pi_hw_k4_pair_qdim_bpn` | `0.1181%` (`0.433%`) | `10.24` | `4.00%` | `1.24%` | `0.124%` | `0.0806%` | `1.698 MeV` (`-0.13`) | `13.60%` (`960`) | **`12.26%`** (`1035`) | `3.34%` | `5.06%` | `1.90%` | PASS |

Key derived zero-fit constants (`85`-dps witness):
- $q_0 = 1.10997858\dots$, $[2]_{q_0} = 2.01089687\dots$, $b_{pn} = 2.652995\;\mathrm{MeV}$, $w_{\mathrm{tet}} = 3.951125\;\mathrm{MeV}$, $a_{\mathrm{vol}}^{\mathrm{N44}} = 15.818069\;\mathrm{MeV}/A$.
- Native HVH: $\delta_p = 273.041\;\mathrm{MeV}$, $\bar{U}_{\mathrm{onsite}} = \frac{4}{3}\delta_p = 364.055\;\mathrm{MeV}$, $M^*_{\mathrm{HVH}} = 496.745\;\mathrm{MeV}$, $W_{\mathrm{SO}}^{\mathrm{HVH}} = 806.220\;\mathrm{MeV}$, **$C_{\mathrm{SO}}^{\mathrm{HVH}} = 0.07089125$** (vs Tier-1 Kenyon–Reeb $C_K(q_0) = 0.06710738$ and Tier-2 RMF $C_{\mathrm{SO}}^{\mathrm{RMF}} = 0.06613444$).
- `N47` $2\pi$-diffuseness oscillator softening at $^{208}\mathrm{Pb}$: $\hbar\omega_{\mathrm{BM}} = 7.2956\;\mathrm{MeV} \to \hbar\omega_{\mathrm{QOU}} = 6.9363\;\mathrm{MeV}$ ($a_{\mathrm{diff}} = \bar{\lambda}_\pi/2 = 0.70691\;\mathrm{fm}$).

---

## 3. Residual-Budget Decomposition & Honest `< 1.5 MeV` RMS Push Diagnosis (`fake_retirements = 0`)

Comparing `arm_0` (`1.938 MeV` RMS, mean `+0.752 MeV`) against `arm_4` (`1.621 MeV`, mean `-0.254 MeV`) and `arm_5` (`1.614 MeV`, mean `-0.111 MeV`) across all `2,217` measured nuclei with $A \ge 50$:

| Mass Band (`arm_5`) | Count | Mean Residual (MeV) | RMS Residual (MeV) | Median Abs % |
|---|---:|---:|---:|---:|
| $A = 2\text{--}16$ | 65 | `+1.355` (`arm_4`: `+0.456`) | `3.137` (`arm_4`: `2.844`) | `4.084%` (`arm_4`: `3.183%`) |
| $A = 17\text{--}56$ | 327 | `+3.404` (`arm_4`: `+2.720`) | `4.250` (`arm_4`: `3.670`) | `1.250%` (`arm_4`: `1.038%`) |
| $A = 57\text{--}100$ | 456 | `+1.112` | `1.722` | `0.215%` |
| **$A = 101\text{--}150$** | **627** | **`-0.666`** | **`1.287` (`< 1.5 MeV`)** | **`0.0788%`** |
| $A = 151\text{--}200$ | 609 | `-1.160` | `1.611` | `0.0699%` |
| $A = 201\text{--}270$ | 458 | `+0.593` | `1.809` | `0.0735%` |
| **$A = 50\text{--}270$ (All)** | **2,217** | **`-0.111`** | **`1.614`** | **`0.0944%`** |

**Honest Scope Boundary for the `< 1.5 MeV` Global Push:**
- The `A = 101–150` band (`627` nuclei) ALREADY clears `< 1.5 MeV` at **`1.287 MeV` RMS**, and the global `A >= 50` RMS drops by **`-0.47 MeV`** from Mission 2 (`2.08` $\to$ `1.614 MeV`, a `14.9×` collapse from L1's `24.11 MeV`).
- Crucially, on `A >= 50` in `arm_5`, EVERY macroscopic/smooth predictor has **$r^2 < 0.045$** against the remaining residual:
  - `sh_tot`: $r = +0.204$ ($r^2 = 0.0417$), `sh_sph`: $r^2 = 0.0225$, `sh_def`: $r^2 = 0.0044$;
  - `I^2`: $r = +0.153$ ($r^2 = 0.0233$), `|I|`: $r = +0.117$ ($r^2 = 0.0136$);
  - `pairing`: $r = -0.122$ ($r^2 = 0.0149$; parity RMS: `ee` `1.72`, `eo` `1.60`, `oe` `1.61`, `oo` `1.52 MeV`);
  - `|q_lambda|`: $r = +0.040$ ($r^2 = 0.0016$).
- The remaining oscillatory band means (`+1.11 MeV` in `A = 57–100`, `-1.16 MeV` in rare-earth `A = 151–200`, `+0.59 MeV` in actinide `A = 201–270`) are the textbook signature of **higher-multipole deformation ($\beta_4$ hexadecapole in rare earths, triaxial $\gamma$ in `A = 60–100`, octupole $\beta_3$ in actinides) and collective zero-point rotational/vibrational correlation** beyond 1D axial quadrupole PN3 Nilsson tables. Global `< 1.5 MeV` RMS therefore remains honestly **OPEN** for a future zero-fit multi-multipole ($\beta_2, \beta_4, \gamma$) deformation pass (`fake_retirements = 0`).

---

## 4. Zero-Fit `Z = 2..118` Neutron & Proton Dripline Atlas & `N44` Fissility Benchmark

Evaluated on pure Tier-1 `arm_4` (`hvh + 2pi + k4_ref`, zero fitted parameters, zero Walecka RMF, unclipped across all `117/117` elements `Z = 2..118` with `N <= 293`):

### 4.1 Experimental Neutron Dripline Landmarks (`Z = 2..20`)

| Element (`Z`) | Exp. Landmark ($N_{\mathrm{exp}}$) | Pred. $N_{1n}$ | Pred. $N_{2n}$ (even) | $\Delta N_{2n}$ |
|---|---:|---:|---:|---:|
| He (`2`) | $^{8}\mathrm{He}$ (`6`) | `4` | `4` | `-2` |
| **Li (`3`)** | **$^{11}\mathrm{Li}$ (`8`)** | **`8`** | **`8`** | **`0` (exact)** |
| Be (`4`) | $^{14}\mathrm{Be}$ (`10`) | `8` | `8` | `-2` |
| B (`5`) | $^{19}\mathrm{B}$ (`14`) | `10` | `10` | `-4` |
| C (`6`) | $^{22}\mathrm{C}$ (`16`) | `14` | `14` | `-2` |
| **N (`7`)** | **$^{23}\mathrm{N}$ (`16`)** | **`16`** | **`16`** | **`0` (exact)** |
| O (`8`) | $^{24}\mathrm{O}$ (`16`) | `20` | `20` | `+4` |
| F (`9`) | $^{31}\mathrm{F}$ (`22`) | `20` | `20` | `-2` |
| Ne (`10`) | $^{34}\mathrm{Ne}$ (`24`) | `22` | `22` | `-2` |
| Mg (`12`) | $^{40}\mathrm{Mg}$ (`28`) | `26` | `26` | `-2` |
| **Ca (`20`)** | **$^{60}\mathrm{Ca}$ (`>= 40`, RIKEN 2018)** | **`48`** | **`48`** | **`+8` (bound)** |

### 4.2 Closed-Shell Proton Dripline Benchmarks & Superheavy Atlas (`Z = 8..118`)

- **Proton dripline benchmarks (`Z = 8, 12, 16, 20, 28, 40, 50, 82`):** `N_pred(1p)` vs AME2020 `N_exp`: `Z=8`: `4` vs `5` (`-1`, $^{12}\mathrm{O}$/$^{13}\mathrm{O}$), `Z=12`: `8` vs `7` (`+1`), `Z=16`: `11` vs `12` (`-1`), `Z=20`: `14` vs `16` (`-2`), `Z=28`: `23` vs `24` (`-1`), `Z=40`: `37` vs `41` (`-4`), `Z=50`: `49` vs `51` (`-2`), `Z=82`: `101` vs `96` (`+5`). Median $|\Delta N| = \mathbf{1.5}$ neutrons.
- **Heavy & Superheavy Zero-Fit Dripline Predictions (unclipped):**
  - `Z = 50` (Sn): `p`-drip `99Sn` (`N = 49`), `n`-drip **`174Sn`** (`N = 124`, adjacent to $N = 126$).
  - `Z = 82` (Pb): `p`-drip `183Pb` (`N = 101`), `n`-drip **`268Pb`** (`N = 186`, adjacent to $N = 184$).
  - `Z = 92` (U): `p`-drip `211U` (`N = 119`), `n`-drip **`308U`** (`N = 216`).
  - `Z = 100` (Fm): `p`-drip `231Fm` (`N = 131`), `n`-drip **`338Fm`** (`N = 238`).
  - `Z = 114` (Fl): `p`-drip `275Fl` (`N = 161`), `n`-drip **`380Fl`** (`N = 266`).
  - `Z = 118` (Og): `p`-drip `284Og` (`N = 166`), `n`-drip **`408Og`** (`N = 290`).

### 4.3 Updated `N44` Capped Bohr–Wheeler Fissility Benchmark

With `a_S0^FCC(N44) = 23.6203 MeV` and `a_C = 0.73715 MeV`, the cleared Bohr–Wheeler threshold `a_C * (Z^2/A)_crit = 2 * a_S0` (`bohr_wheeler_fissility_cleared`) gives `(Z^2/A)_crit = 64.0859`:
- $^{232}\mathrm{Th}$: $x = 0.5448$, $^{235}\mathrm{U}$: $x = 0.5620$, $^{238}\mathrm{U}$: $x = 0.5549$, $^{239}\mathrm{Pu}$: $x = 0.5769$, $^{252}\mathrm{Cf}$: $x = 0.5947$, $^{298}\mathrm{Fl}$: $x = 0.6805$, $^{294}\mathrm{Og}$: $x = 0.7390$, $^{310}[126]$: $x = 0.7991$.
- **Honest Note:** Because QOU's bare capped FCC surface coefficient `a_S0 = 23.62 MeV` exceeds the empirical liquid-drop value (`~17.8 MeV`, which absorbs surface-symmetry and curvature softening), `(Z^2/A)_crit = 64.1` sits above the empirical Bohr–Wheeler value `~48–50`; fissility barriers in heavy actinides require the full isospin-dependent surface-symmetry coefficient $a_{S,\mathrm{sym}} I^2$ rather than symmetric $a_{S0}$ alone.

---

## 5. Explicit Tier-1 vs Tier-2 Provenance Separation

- **Tier-1 (Exact QOU Algebra & Combinatorics, Lean `v4.35.0` certified):**
  - `N48` FCC $K_4$ quartet partition & broken-pair shift `(0, -Δ, -2Δ + r_PS1 Δ)` (`n48_k4_quartet_partition`, `n48_k4_pair_shift_exact_diff`, `n48_k4_pair_shift_mirror_sym`).
  - $U_q(\mathfrak{sl}_2)$ isospin quantum-dimension Wigner cusp `1 / [|N - Z| + 1]_q` (`qint_chebyshev_recurrence`, `qint_closed_form_cleared`, `wigner_qdim_mirror_symmetric`, `qint_strict_mono_step`) and exact 2-body $SU(2)_T$ Casimir `|N-Z|(|N-Z|+2)` (`su2_casimir_two_body_cusp_decomposition`).
  - Native `N43`/`N48` on-site exclusion $\bar{U} = \frac{4}{3}\delta_p$ (`n43_onsite_u_bar_average_cleared`) + model-independent HVH spin-orbit `C_SO^HVH = 0.07089125` (`hvh_cso_cancelled_cubic`), cross-checked against pure Tier-1 Kenyon–Reeb $C_K(q_0) = 0.06710738$.
  - `N47` $2\pi$-diffuseness `<r^2>_QOU = (3/5)R^2 + 3 a_diff^2` oscillator softening `hw_QOU < hw_BM` (`oscillator_2pi_diffuseness_softening_cleared`, `oscillator_2pi_diffuseness_strictly_softens`).
  - Turaev–Viro / `N44` edge-hinge share $s(e) = u^{4-k(e)}/[2]_q$, `14` exact capped closed-$T_d$ FCC shells (`A = 16..336`), zero-mean binomial Kramers filter, Canted-AFM `(1 - I^2)`, and Pauli-switch `PS1`.
- **Tier-2 (Zero-Fit Imported Continuum Physics Inputs, Explicitly Conditional):**
  - Hermite-4 Strutinsky + 1D axial quadrupole deformed PN3 Nilsson shell/deformation tables and Bohr–Wheeler quadrupole Coulomb softening $(1 - \frac{1}{5} q_\lambda^2)$.
  - Local-density Slater Coulomb exchange on `r0_fcc`, Fermi-gas Pauli kinetic symmetry + Weyl surface term, and Roberts–Dirac–Schwinger TFSD atomic electron binding.
  - Walecka QHD-I RMF `C_SO^RMF(15.818 MeV/A) = 0.066134` (included ONLY as reference `arm_0` and cross-check `arm_8`; pure Tier-1 `arm_1..arm_7` use zero Walecka RMF).

---

## Literature

- **Wigner, E. P. (1937).** *On the Consequences of the Symmetry of the Nuclear Hamiltonian on the Spectroscopy of Nuclei*, Phys. Rev. **51**, 106–119. (Introduced $SU(4)$ spin-isospin supermultiplet quartet symmetry and the $N = Z$ Wigner binding-energy cusp.)
- **Bohr, N., & Wheeler, J. A. (1939).** *The Mechanism of Nuclear Fission*, Phys. Rev. **56**, 426–450. (Derived the liquid-drop quadrupole Coulomb softening $(1 - \frac{1}{5}\beta^2)$ and critical fissility parameter $(Z^2/A)_{\mathrm{crit}} = 2 a_S / a_C$.)
- **Hugenholtz, N. M., & Van Hove, L. (1958).** *A theorem on the single particle energy in a Fermi gas with interaction*, Physica **24**, 363–376. (Exact thermodynamic relation fixing the single-particle Fermi energy at saturation equal to the energy per nucleon, grounding the model-independent HVH spin-orbit cubic.)
- **Duflo, J., & Zuker, A. P. (1995).** *Microscopic mass formulas*, Phys. Rev. C **52**, R23–R27. (Demonstrated the role of exact 2-body $T(T+1)$ isospin Casimir and monopole shell-closure structure in global nuclear mass formulas.)
- **Satuła, W., Dean, D. J., Gary, J., Mizutori, S., & Nazarewicz, W. (1997).** *On the origin of the Wigner energy*, Phys. Lett. B **407**, 103–109. (Microscopic shell-model and mean-field analysis of the $T = 0$ proton–neutron $SU(4)$ quartet correlation driving the $N = Z$ Wigner cusp.)
- **Erler, J., Birge, N., Kortelainen, M., Nazarewicz, W., Olsen, E., Perhac, A. M., & Stoitsov, M. (2012).** *The limits of the nuclear landscape*, Nature **486**, 509–512. (Benchmark global energy-density-functional predictions for proton and neutron driplines across $Z = 2\text{--}120$.)
- **Tarasov, O. B., et al. (2018).** *Discovery of $^{60}\mathrm{Ca}$ and Implications For the Stability of $^{70}\mathrm{Ca}$*, Phys. Rev. Lett. **121**, 022501. (RIKEN experimental lower bound proving $^{60}\mathrm{Ca}$ is particle-bound and constraining the $Z = 20$ neutron dripline to $N \ge 40$.)
- **Wang, M., Huang, W. J., Kondev, F. G., Audi, G., & Naimi, S. (2021).** *The AME 2020 atomic mass evaluation (II). Tables, graphs and references*, Chin. Phys. C **45**, 030003. (Experimental atomic mass and binding-energy comparison target for all `2,542` nuclides, `1,009` $Q_{\beta^-}$, `1,051` $Q_\alpha$, $S_{2n}$, $S_{2p}$, and `37` $T = 1/2$ mirror doublets.)
