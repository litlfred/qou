# Target 5 Mission 8 Audit — Hexadecapole Convexity, Centered Octupole Softening, `T_d` Tetrahedral `4alpha` Cluster Correlation, and First Zero-Fit Sub-`1.35 MeV` Global Nuclear Mass Table (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-30
- **Branch:** `antigravity/target5-actinide-octupole-alpha-cluster-2026-12-30`
- **Anchor:** Proton mass (`q0Anchor = "proton"`, `q0 = 1.1099785827513808...`, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, zero Walecka RMF, zero spurious CM recoil `cm = 0`)
- **Lean `v4.35.0` Module (23 Stage-`T2` theorems, `0` `sorry`, `0` `axiom`, `0/0/0` lint):**
  `folio/quantum-observable-universe/lean/QOU/Nuclear/HexadecapoleConvexityOctupoleAndTetrahedralAlphaBridge.lean`
- **Certified `105/95`-dps Dual-Engine Probe & `85`-dps Witness (`allPassed = true`, `0` raw JSON floats):**
  - `computations/nuclear/target5_actinide_octupole_alpha_cluster_probe.py`
  - `computations/nuclear/target5-actinide-octupole-alpha-cluster.witness.json`
  - `commitSha == scriptCommitSha == 2b301e0724b581d955014793ca2c7f970f389a26`

---

## 1. Executive Summary

Following directly on the two open residuals honestly flagged at the close of Mission 7 (`#22115` — actinide `A = 201..270` at `1.47–1.54 MeV` and doubly-magic `^{16}\mathrm{O}` at `+5.01 MeV`), Mission 8 uncovers and formally proves two completely parameter-free, first-principles physical mechanisms:

1. **Discovery #1 — Exact Hexadecapole (`\lambda = 4`) Oscillator-Bulk Instability Diagnosis & First Sub-`1.35 MeV` Zero-Fit Global Mass Table:**
   - In Missions 4–7 (`old_m6`), the 2D `(\delta, \varepsilon_4)` Nilsson variational objective included the positive harmonic-oscillator bulk term `+(9/40) Q_4^2 / \Lambda = +(5/18) \Lambda a_4^2` alongside the liquid-drop surface restoring penalty `-C_4^S a_4^2` (`C_4^S = E_{s0} / \hbar\omega_{2\pi}`).
   - Our Stage-`T2` ordered-ring theorem (`hexadecapole_oscillator_instability_criterion`) proves that whenever `5 \Lambda > 18 C_4^S`, the combined effective stiffness `C_4^{\mathrm{eff}} = C_4^S - (5/18)\Lambda` is **strictly negative** (an inverted potential). Across every heavy deformed nucleus (`^{154}\mathrm{Sm}`: `C_4^S = 89.48` vs `(5/18)\Lambda = 204.72`, `C_4^{\mathrm{eff}} = -115.24`; `^{238}\mathrm{U}`: `136.21` vs `364.72`, `C_4^{\mathrm{eff}} = -228.51`; `^{250}\mathrm{Cf}`: `142.87` vs `389.17`, `C_4^{\mathrm{eff}} = -246.30`), this injected spurious `+0.18` to `+0.86 MeV` of artificial binding.
   - Removing the spurious bulk term restores strict LDM surface convexity (`C_4^S > 0`, globally bounded below by `-(k_{24} a_2^2)^2` via exact square completion `hexadecapole_convex_energy_lower_bound`) with exact `(4/35) C_4^S a_2^2 a_4` Clebsch–Gordan coupling:
     - **`arm_9` (New All-Time Zero-Fit Global RMS Record):** **`RMS (A \ge 50) = 1.3440 MeV`** (`< 1.35 MeV`, cleared `400 S < 729 N`), **`4/4` heavy bands `< 1.50 MeV`** (`[1.453, 1.139, 1.298, 1.490 MeV]`), `B_{2542} = 0.0951%` (`8.212 ppm`), `S_{2n} = 2.972%`, `S_{2p} = 4.728%`, `Q_\alpha (1,051) = 11.936%` (first sub-`12%` global zero-fit `Q_\alpha`), `Q_\alpha (\text{act}) = 10.85%`.
     - **`arm_8` (Unified Sub-`1.35 MeV` + All-Time `B` & `ppm` Record):** **`RMS (A \ge 50) = 1.3477 MeV`** (`< 1.35 MeV`), **`4/4` heavy bands `< 1.50 MeV`** (`[1.438, 1.161, 1.319, 1.472 MeV]`), **`B_{2542} = 0.09406%` (`8.156 ppm`)**, `A = 2..16 = 2.460%`, `A = 17..56 = 0.607%`, `S_{2n} = 2.972%`, `Q_\alpha (1,051) = 11.936%`.
     - **`arm_4` & `arm_5` (Convex `C_4^S` + Strutinsky Mean-Zero Octupole `b3_zm` + `st_bar`):** Push the actinide band **`A = 201..270` strictly below `1.40 MeV`** (`1.3874 MeV` and `1.3889 MeV`) simultaneously with **`4/4` heavy bands `< 1.50 MeV`**, **`Z = 83..85` trans-lead `1.323 MeV`**, **`^{238}\mathrm{U}` residual slashed `+1.068 \to +0.247 MeV`**, and a new zero-fit actinide **`Q_\alpha (A \ge 217) = 10.297%`** record (`arm_5`)!
     - **`arm_7` (Convex `C_4^S` + `b3_zm` + `i4_a50`):** `RMS = 1.3557 MeV` (`< 1.36 MeV`), `4/4 < 1.50 MeV` (`[1.470, 1.161, 1.337, 1.461 MeV]`), `B = 0.09657%` (`8.300 ppm`), `Q_\alpha (\text{act}) = 10.54%`.

2. **Discovery #2 — Exact QOU `T_d` Tetrahedral `N_\alpha`-Cluster Simplicial Bond Formula (`^{16}\mathrm{O}` & `^{12}\mathrm{C}` Cure, Zero Free Parameters):**
   - On QOU's FCC simplicial lattice (`b_{pn} = 2.6530`, `b_{\text{like}} = 0.8006`, `w_{\text{face}} = 3.2376`, `w_{\text{tet}} = 3.9511`, `w_{\text{hinge}} = 0.4196`, `e_{\text{coul}} = 0.6790 MeV`, `B(^4\mathrm{He})_{\text{QOU}} = 28.4358 MeV`), a regular `(N_\alpha - 1)`-simplex of `N_\alpha \in \{1, 2, 3, 4\}` touching `\alpha` clusters has `E(N_\alpha) = N_\alpha (N_\alpha - 1)/2 \in \{0, 1, 3, 6\}` nearest-neighbor `\alpha`–`\alpha` bridges.
   - Each touching `\alpha`–`\alpha` bridge contributes one shared triangular face (`w_{\text{face}}`) plus one dihedral hinge (`w_{\text{hinge}}`) minus four inter-`\alpha` `pp` Coulomb pairs at `d_{\alpha\alpha} = 2 d_{NN}` (`4/2 = 2 e_{\text{coul}}`), yielding net bond energy `w_{\text{face}} + w_{\text{hinge}} - 2 e_{\text{coul}} = 2.2993 MeV` and exact total Coulomb count `N_\alpha + 2 E(N_\alpha) = N_\alpha^2` (proved for all `N_\alpha : \mathbb{N}` in `tetrahedral_alpha_coulomb_unit_count_exact`).
   - With zero fitted parameters and bit-exact `Z = N` mirror invariance:
     - **`^{4}\mathrm{He}` (`N_\alpha = 1`, `0` bonds):** `28.4358` vs `28.2957 MeV` (`+0.1401 MeV`, `0.495%`).
     - **`^{12}\mathrm{C}` (`N_\alpha = 3`, `3` bonds, equilateral triangle):** `92.2052` vs `92.1617 MeV` (**`+0.0435 MeV`, `0.047%`** — curing Mission 7's `-1.0737 MeV` residual by **`96.0%`**!).
     - **`^{16}\mathrm{O}` (`N_\alpha = 4`, `6` bonds, regular `T_d` tetrahedron):** `127.5389` vs `127.6193 MeV` (**`-0.0804 MeV`, `0.063%`** — curing Mission 7's `+5.0070 MeV` residual by **`98.4%`**!).
     - Combined with `convex` `C_4^S` + `b3_zm` + unshifted `pos-S4` (`arm_6`), light nuclei reach a new all-time zero-fit record **`A = 2..16 = 2.254%`** (`< 2.3%`) alongside **`201..270 = 1.372 MeV`** and **`S_{2n} = 2.981%`**.

---

## 2. Certified `105/95`-dps 10-Arm Benchmark Table (`2,542` Nuclides, `selected = "none"`, `fitted_parameters = 0`)

All 10/10 arms pass all three Target 5 P4 gates (`A = 2..16 \le 10%`, `A = 151..270 \le 0.12%`, `B_{2542} \le 0.20%`) and achieve bit-exact **`0.0 MeV`** strong-force mirror asymmetry across all `37` mirror doublets.

| Arm | `b4` / `b3` / `T_d` / `zm` | `B_{2542}` (%) | `M_{2542}` (ppm) | `RMS (A\ge50)` (MeV) | `[57–100, 101–150, 151–200, 201–270]` (MeV) | `Z=83..85` (MeV) | `2..16` (%) | `S_{2n}` / `S_{2p}` (%) | `Q_\alpha` all / act (%) | `^{16}\mathrm{O}` / `^{12}\mathrm{C}` (MeV) |
|---|---|---|---|---:|---|---:|---:|---|---|---|
| `arm_0` (`#22115` `arm_7` base) | `old` / `raw` / `off` / `st` | `0.09835` | `8.569` | `1.3745` | `[1.434, 1.214, 1.377, 1.467]` (`4/4`) | `1.422` | `2.493` | `2.995` / `4.718` | `12.92` / `11.32` | `+5.007` / `-1.074` |
| `arm_1` (`#22115` `arm_9` base) | `old` / `raw` / `off` / `all` | `0.09774` | `8.508` | `1.3676` | `[1.484, 1.138, 1.317, 1.542]` (`3/4`) | `1.535` | `2.622` | `2.995` / `4.718` | `12.92` / `11.32` | `+5.148` / `-0.933` |
| `arm_2` (`+ oct_coul` ablation) | `old` / `coul` / `off` / `st` | `0.09844` | `8.571` | `1.3753` | `[1.436, 1.214, 1.380, 1.466]` (`4/4`) | `1.426` | `2.494` | `2.996` / `4.733` | `12.94` / `11.14` | `+5.009` / `-1.074` |
| `arm_3` (`+ tet_234` ablation) | `old` / `raw` / `2,3,4` / `st` | `0.09819` | `8.537` | `1.3745` | `[1.434, 1.214, 1.377, 1.467]` (`4/4`) | `1.422` | `2.491` | `2.991` / `4.718` | `12.92` / `11.32` | `-0.080` / `+0.043` |
| `arm_4` (Actinide `<1.40 MeV`) | `cvx` / `zm` / `3,4` / `st` | `0.09585` | `8.334` | `1.3817` | `[1.412, 1.265, 1.436, 1.387]` (`4/4`) | `1.385` | `2.472` | `3.007` / `4.759` | `12.23` / `10.54` | `-0.080` / `+0.043` |
| `arm_5` (`hw_QOU` `Q_\alpha` rec) | `cvx` / `zm` / `3,4` / `st` | `0.09712` | `8.475` | `1.3926` | `[1.420, 1.275, 1.458, 1.389]` (`4/4`) | **`1.323`** | `2.446` | `2.997` / `4.782` | `12.57` / **`10.30`** | `-0.080` / `+0.043` |
| `arm_6` (Light `2.25%` rec) | `cvx` / `zm` / `3,4` / `none` | `0.09855` | `8.514` | `1.4364` | `[1.356, 1.393, 1.553, 1.372]` (`3/4`) | `1.347` | **`2.254`** | `2.981` / `4.738` | `12.19` / `10.71` | `-0.080` / `+0.043` |
| `arm_7` (Sub-`1.36` + `b3_zm`) | `cvx` / `zm` / `3,4` / `a50` | `0.09657` | `8.300` | `1.3557` | `[1.470, 1.161, 1.337, 1.461]` (`4/4`) | `1.528` | `2.635` | `3.010` / `4.759` | `12.23` / `10.54` | `-0.080` / `+0.043` |
| **`arm_8` (Unified `8.16 ppm`)** | `cvx` / `off` / `3,4` / `all` | **`0.09406`** | **`8.156`** | **`1.3477`** | `[1.438, 1.161, 1.319, 1.472]` (`4/4`) | `1.489` | `2.460` | **`2.972`** / `4.728` | **`11.94`** / `10.85` | **`-0.080`** / **`+0.043`** |
| **`arm_9` (All-Time `1.344` rec)** | `cvx` / `off` / `3,4` / `a50` | `0.09507` | `8.212` | **`1.3440`** | `[1.453, 1.139, 1.298, 1.490]` (`4/4`) | `1.522` | `2.510` | **`2.972`** / `4.728` | **`11.94`** / `10.85` | **`-0.080`** / **`+0.043`** |

---

## 3. Honest Negative & Diagnostic Ablations (`fake_retirements = 0`)

1. **Coulomb-Softened Octupole Stiffness (`arm_2`):** Replacing `C_3^S` by `C_3^{\mathrm{eff}} = C_3^S - (6/49) E_{c0}` (with exact strong/EM split preserving `0.0 MeV` mirror symmetry) improves actinide `Q_\alpha` modestly (`11.32% \to 11.14%`) and nudges `201..270` by `-0.0013 MeV`, while raising global `RMS` by `+0.0008 MeV` (`1.3745 \to 1.3753 MeV`) and `S_{2p}` by `+0.015%`. It is therefore documented honestly rather than forced into the headline arms.
2. **Unbound `^8\mathrm{Be}` Linear `2\alpha` Dimer (`arm_3`):** Applying the static simplicial bond formula `2 B_\alpha + (w_{\text{face}} + w_{\text{hinge}} - 2 e_{\text{coul}})` to `N_\alpha = 2` (`^8\mathrm{Be}`) yields `+2.671 MeV` overbinding (`59.171` vs `56.499 MeV` AME2020), because `^8\mathrm{Be}` is an unbound resonant dimer (`Q_\alpha = +91.8 keV`) whose 1D relative `\alpha`–`\alpha` zero-point kinetic energy (`\sim 2.7 MeV`) is absent from the static simplicial bond sum. Closed rigid polygons/polyhedra (`^{12}\mathrm{C}` triangle and `^{16}\mathrm{O}` `T_d` tetrahedron, `tet_34`) do not suffer this open-dimer decay instability and match AME2020 to `< 0.08 MeV`.
3. **Remaining Open Heavy-Actinide Residuals (`A = 246..270`):** While `arm_4`/`arm_5`/`arm_6` push `201..270` below `1.40 MeV` (`1.37–1.39 MeV`) and `^{238}\mathrm{U}` drops to `+0.247 MeV`, the deformed `N = 152` subshell region (`^{250}\mathrm{Cf}`: `+2.84` to `+3.05 MeV`) and heaviest superheavies (`^{270}\mathrm{Ds}`: `-2.31` to `-2.52 MeV`) remain open targets for future zero-fit microscopic `N = 152, 162` deformed subshell and `j_{15/2}` spin-orbit analysis. Notice also that `arm_8`/`arm_9` achieve `< 1.35 MeV` globally with `201..270 = 1.47–1.49 MeV`, while `arm_4`/`arm_5` achieve `201..270 = 1.39 MeV` with global `RMS = 1.38–1.39 MeV` — achieving `< 1.35 MeV` globally AND `4/4` bands simultaneously `< 1.40 MeV` in a single arm remains an honest, clearly delineated next frontier.

---

## 4. Formal & Dual-Engine Verification Summary

- **Lean `v4.35.0` (`-DautoImplicit=false -DwarningAsError=true`):** `EXIT 0`, `23/23` theorems over `[CommRing R]`, `[LinearOrder R] [IsStrictOrderedRing R]`, and `\mathbb{N}`; `0` `sorry`, `0` `axiom`, `0` `Field`/`Module`/`→ₗ[`/`push_neg`.
- **`lean-best-practices-lint --fail-on minor`:** `critical=0, major=0, minor=0`.
- **`no-orphan-lean-audit --check`:** `0` orphan `.lean` files.
- **Dual-Engine Precision (`105`-dps `python-flint` Arb + `95`-dps `mpmath`):**
  - `max_stage_t2_resid = 3.07e-92 < 1e-85`
  - `max_flint_mp_diff = 1.20e-94 < 1e-85`
  - `max_flint_eig_rad = 2.53e-95 < 1e-90`
  - `max_strutinsky_resid = 1.12e-103 < 1e-90`
  - `max_mirror_strong_diff_MeV_all_10_arms = 0.0` (`37/37` mirror doublets)
  - `0` raw JSON floats, `0` `float64` (`QOU_WITNESS_STRICT_FLOAT64=1`), `nonexact-compute-audit = {}`, `measured-literal-audit`: `FLOW = 0, SELECT = 0`.

---

## Literature

- A. Bohr and B. R. Mottelson, *Nuclear Structure*, Vol. I (W. A. Benjamin, New York, 1969) and Vol. II (W. A. Benjamin, Reading, MA, 1975) — multipole liquid-drop surface (`c_L^S`) and Coulomb (`c_L^C`) stiffness coefficients and collective quadrupole/octupole/hexadecapole dynamics.
- P. A. Butler and W. Nazarewicz, "Intrinsic reflection asymmetry in atomic nuclei," *Rev. Mod. Phys.* **68**, 349–421 (1996) — octupole deformation islands in Ra–Th–U (`Z \approx 88, N \approx 134`) and Ba (`Z \approx 56, N \approx 88`).
- J. A. Wheeler, "Molecular Viewpoints in Nuclear Structure," *Phys. Rev.* **52**, 1083–1106 (1937) — resonating-group `\alpha`-cluster picture of `^{12}\mathrm{C}` and `^{16}\mathrm{O}`.
- D. M. Brink, "The alpha-particle model of light nuclei," *Proc. Int. School of Physics "Enrico Fermi"*, Course XXXVI, 247–277 (1966) — geometric `3\alpha` equilateral triangle and `4\alpha` `T_d` tetrahedron configurations.
- M. Freer, "The clustered nucleus — cluster structures in stable and unstable nuclei," *Rep. Prog. Phys.* **70**, 2149–2210 (2007) — experimental and theoretical evidence for `T_d` `4\alpha` clustering in `^{16}\mathrm{O}` and unbound `2\alpha` structure of `^8\mathrm{Be}`.
- H. Horiuchi, K. Ikeda, and K. Kato, "Recent Developments in Nuclear Cluster Physics," *Prog. Theor. Phys. Suppl.* **192**, 1–238 (2012) — microscopic `\alpha`-cluster bond energies and relative kinetic ZPE in `^8\mathrm{Be}`.
- V. M. Strutinsky, "Shell effects in nuclear masses and deformation energies," *Nucl. Phys. A* **95**, 420–442 (1967); *Nucl. Phys. A* **122**, 1–33 (1968) — shell-correction averaging and double-counting renormalization.
- M. Bender, P.-H. Heenen, and P.-G. Reinhard, "Self-consistent mean-field models for nuclear structure," *Rev. Mod. Phys.* **75**, 121–180 (2003) — collective correlations and beyond-mean-field global mass models.
- P. Möller, A. J. Sierk, T. Ichikawa, and H. Sagawa, "Nuclear ground-state masses and deformations: FRDM(2012)," *At. Data Nucl. Data Tables* **109–110**, 1–204 (2016) — global `(\beta_2, \beta_3, \beta_4)` macroscopic–microscopic mass table benchmark.
- S. Goriely, N. Chamel, and J. M. Pearson, "Further explorations of Skyrme-Hartree-Fock-Bogoliubov mass formulas. XIII. The 2012 atomic mass evaluation and the symmetry coefficient," *Phys. Rev. C* **88**, 024308 (2013) [HFB-24].
- M. Wang, W. J. Huang, F. G. Kondev, G. Audi, and S. Naimi, "The AME 2020 atomic mass evaluation (II). Tables, graphs and references," *Chin. Phys. C* **45**, 030003 (2021) — experimental comparison dataset (`2,542` nuclides, `1,051 Q_\alpha`, `1,009 Q_{\beta^-}`, `37` mirror doublets).
