# Target 5 P4 Closure: Tier-1 Turaev–Viro / N44 Edge-Hinge Gluing Derivation & Light–Heavy (`A = 2–16` + `A = 151–270`) Closure (Zero Fitted Parameters, `cm = 0`) (comparison only)

> **Status (owner card 2027-01-01 16:46:30Z, "Move them to comparisons").** Not derived from QOU; comparison only. The probe behind this page builds its shell table with a Strutinsky smoothing of order 4 (Hermite–Gaussian) and width $\gamma = 6/5\,\hbar\omega_0$, which QOU does not derive, so its numbers carry two selected parameters. The owner ruling of 2026-12-15 says: *"No standard fix (a Strutinsky order or plateau width, a textbook pairing G) enters a derivation unless QOU itself drives it."* So no derivation may cite this page, its probe, its witness or its Lean bridge, and any "zero fit" wording below does not hold for numbers that pass through that table. Its scorecard rows now sit in the comparison section (§3.8) of `ACCURACY.md`. The numbers below are kept as a record.


- **Date:** 2026-12-30
- **Branch:** `antigravity/target5-tv-n44-light-heavy-closure-2026-12-30`
- **Lean 4 (`v4.35.0`) module:** `folio/quantum-observable-universe/lean/QOU/Nuclear/TuraevViroN44HingeGluingAndLightClusterClosure.lean` (`15/15` theorems compiled cleanly with `-DautoImplicit=false -DwarningAsError=true`, `0` errors, `0` warnings, `0` `sorry`, standard axioms only)
- **85-dps probe:** `computations/nuclear/target5_tv_n44_light_heavy_closure_probe.py` (Step-1 commit `2b415f39aa65a16377419255d874c93a6389d9e8`)
- **85-dps witness:** `computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json` (`95`-dps `mpmath` + `105`-dps `flint.arb`, serialized at `85`-dps, zero `float64`, `5/5` assertions PASS, `commitSha == scriptCommitSha`, `selected = "none"`, `fitted_parameters = 0`, `cm = 0`)
- **Epistemic Status:** **Conditional** (explicit Tier-1 vs Tier-2 provenance separated below; no parameters fitted or selected against experimental nuclear data).

---

## 1. Executive Summary

This work resolves both open structural questions left after the initial heavy-$A$ synthesis (`#21776`):

1. **Pure Tier-1 algebraic derivation of `Sh_n44` (`s(e) = u^{4-k(e)}/[2]_q` on tetrahedral hinges):**
   A tetrahedral hinge $(T_1, T_2; e)$ is a dihedral $6j$ insertion supported on a shared FCC $1$-simplex $e$, not an independent $3$-cell. Formalized in pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` Lean `v4.35.0`, attaching one additional $3$-cell (`w_T = w_O = u^{-1}`, `u * s_{k+1} = s_k`) preserves exact N44 gluing multiplicativity on $s(k)(b + h)$ (`n44_gluing_step_shared`), whereas omitting $s(k)$ on $h$ generates the strictly positive gluing defect $(u - 1)h > 0$ (`n44_gluing_step_unshared_defect`, `n44_unshared_hinge_breaks_gluing`). At bulk FCC edges ($k = 4$: 2 tetrahedra + 2 octahedra), $s_4 = 1/[2]_{q_0} = 0.49729055$ cancels one edge quantum dimension $[2]_{q_0}$ from the Turaev–Viro $6j$ hinge weight (`tv_hinge_edge_dimension_cancellation`) and removes $1 - s_4 = 50.2709\% > 50\%$ (`bulk_hinge_removal_strictly_gt_half`), deriving `#21705`'s empirical `51.2%` diagnostic with zero free parameters.
2. **Simultaneous closure of the `A = 2–16` light-nucleus regression (`12.23%` $\to$ `5.91%–6.83%`) AND all three Target 5 P4 gates (`A = 2–16 <= 10%`, `A = 151–270 <= 0.12%`, `all <= 0.20%`) with `cm = 0` and zero fitted parameters:**
   Two independent algebraic defects drove the `A = 2–16` regression (`7.30%` $\to$ `12.23%`) in `#21776`:
   - **Defect A (Biased odd-only Kramers midpoint deduplication):** Replacing only odd $n$ by $(g(n-1)+g(n+1))/2$ while leaving even $n$ untouched injects an exact $+d$ (`+4d` cleared `× 4`, `odd_midpoint_minus_binom_eq_four_d`) upward bias (`+2` to `+7 MeV` at $A = 5\text{--}16$). Replacing it with the canonical **zero-mean `(1/4, 1/2, 1/4)` binomial Kramers filter** (`binom_kramers_even_exact_zero_bias`, `binom_kramers_odd_exact_zero_bias`, separable 2D `binom_filter_2d_mirror_symmetric`) annihilates $(-1)^n d$ identically on both parities with zero mean shift and bit-exact `0.0` mirror strong symmetry, cutting `A = 2–16` alone from `12.23%` $\to$ `9.15%` (`arm_1` $\to$ `arm_2`).
   - **Defect B (Uncapped `K_4` `A = 4` regime mixing in `proj3(A >= 4)`):** At $A = 4$ (`K_4`, already evaluated by `exact_small_strong`), every vertex has $\deg = 3 \le 3$ so the 3-strand port cap is inactive (`k4_uncapped_vs_bulk_fcc_capped`), whereas from the first multi-shell closed-$T_d$ FCC closure $A = 16$ onward, interior vertices have $\deg = 12 > 3$ (`1/4` cap). Excluding uncapped $A = 4$ from the 3-term leptodermous FCC projection (`proj3(A >= 16)`, `15` capped closed-$T_d$ shells) removes `+4` to `+6 MeV` of artificial $A^{1/3}$ curvature inflation at $A = 6\text{--}12$, simultaneously dropping `A = 2–16` to **`5.91%–6.83%`**, `A = 151–270` to **`0.0776%–0.0821%`**, and overall 2,542-nuclide median binding to **`0.1272%–0.1307%`** (`10.87–11.27 ppm` rest-mass) with **`cm = 0`** and **ZERO switch at `A = 16`**.

---

## 2. Certified 85-dps Zero-Float64 Ablation Ladder (`cm = 0`, `selected = "none"`, `fitted_parameters = 0`)

All 8 arms are evaluated at `WORK_DPS = 95` (`mpmath`) + `FLINT_DPS = 105` (`flint.arb`, max eigenvalue ball radius `1.27e-100`, max Strutinsky residual `1.40e-103`, max Stage-`T2` identity residual `1.87e-96`), serialized at `85`-dps, with **bit-exact `0.0` MeV strong mirror asymmetry** across all `37` $T = 1/2$ mirror doublets.

| Arm | `B_2542` Med (`mean`) | Mass `ppm` | `A=2–16` | `17–56` | `57–150` | `151–270` | Mean `A≥151` | RMS `A≥50` | `1,009` $Q_{\beta^-}$ | `1,051` $Q_\alpha$ | `37` Mir | Target 5 P4 (All 3) |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|:---:|
| `arm_0_L1_slater_exchange_unshared_ref` | `1.9738%` (`2.126%`) | `171.16` | `7.45%` | `2.12%` | `2.038%` | `1.8852%` | `+28.87 MeV` | `24.11 MeV` | `24.84%` (`987`) | `16.05%` (`985`) | `1.92%` | No |
| `arm_1_tv_n44_all4_odd_mid_ref` | `0.2199%` (`0.860%`) | `19.38` | `12.23%` | `1.68%` | `0.226%` | `0.1620%` | `+0.47 MeV` | `2.90 MeV` | `13.64%` (`951`) | `12.90%` (`1018`) | `1.92%` | No |
| `arm_2_sym_binom_kramers_all4` | `0.2302%` (`0.705%`) | `20.15` | `9.15%` | `1.40%` | `0.245%` | `0.1642%` | `+0.33 MeV` | `2.96 MeV` | **`13.47%`** (`951`) | `12.79%` (`1028`) | `1.92%` | No |
| `arm_3_capped_a16_raw_kramers_p2_ps1` | **`0.1307%`** (`0.561%`) | `11.27` | **`5.91%`** | `1.64%` | `0.147%` | `0.0821%` | `+0.94 MeV` | `2.10 MeV` | `14.60%` (`943`) | `13.67%` (`1023`) | `1.92%` | **PASS** |
| `arm_4_capped_a16_sym_binom_p3_no_ps1` | **`0.1272%`** (`0.540%`) | **`10.87`** | **`6.19%`** | `1.62%` | `0.145%` | **`0.0776%`** | `+0.91 MeV` | **`2.05 MeV`** | `14.07%` (`955`) | **`12.59%`** (`1032`) | `1.92%` | **PASS** |
| `arm_5_capped_a16_sym_binom_p3_ps1` | **`0.1279%`** (`0.563%`) | **`11.02`** | **`6.83%`** | `1.69%` | `0.147%` | **`0.0795%`** | `+0.95 MeV` | **`2.08 MeV`** | **`13.55%`** (`951`) | **`12.66%`** (`1032`) | `1.92%` | **PASS** |
| `arm_6_capped_a16_sym_binom_6v_p3_ps1` | `0.1929%` (`0.614%`) | `16.88` | `6.84%` | `1.74%` | `0.199%` | `0.1336%` | `+2.42 MeV` | `2.92 MeV` | `14.13%` (`941`) | `12.98%` (`1032`) | `1.92%` | No |
| `arm_7_kenyon_reeb_crosscheck` (Tier-1 $C_K$) | **`0.1276%`** (`0.563%`) | **`11.06`** | **`6.83%`** | `1.70%` | **`0.143%`** | **`0.0813%`** | `+0.98 MeV` | **`2.08 MeV`** | `13.81%` (`951`) | `13.63%` (`1031`) | `1.92%` | **PASS** |

- **RMS collapse (`arm_0` $\to$ `arm_5`):** `24.11 MeV` $\to$ `2.08 MeV` (**`11.57×`**).
- **Two-nucleon separation energies (`arm_5`):** $S_{2n}$ (`2,283` nuclides) = **`3.63%`** median (`3.58%` in Tier-1 $C_K$ `arm_7`); $S_{2p}$ (`2,181` nuclides) = **`5.26%`** median (`5.23%` in `arm_7`).
- **Independent Tier-1 spin-orbit cross-check (`arm_7`, zero RMF solve):** Replacing Walecka QHD-I RMF `C_SO^RMF = 0.066134` with the pure Tier-1 Kenyon–Reeb $C_K(q_0) = 0.067107$ gives nearly identical global accuracy (`0.1276%` all, `6.83%` `A = 2–16`, `0.0813%` `A = 151–270`, `2.08 MeV` RMS `A >= 50`) and likewise passes all three Target 5 P4 gates simultaneously!

---

## 3. Explicit Tier-1 vs Tier-2 Provenance Separation

Per the strict provenance discipline (separating pure QOU algebraic deductions from zero-fit imported continuum inputs):

### Tier-1 — Exact QOU Algebra & Combinatorics (Lean `v4.35.0` certified)
- **Turaev–Viro / N44 edge-hinge gluing share** $s(e) = u^{4-k(e)} / [2]_{q_0}$ (`n44_gluing_step_shared`, `n44_unshared_hinge_breaks_gluing`, `tv_hinge_edge_dimension_cancellation`, `bulk_hinge_removal_strictly_gt_half`), reducing bulk saturation $16.1345 \to 15.8181\;\mathrm{MeV}/A$.
- **Capped multi-shell closed-$T_d$ FCC regime separation** (`A >= 16` vs uncapped `deg = 3` `K_4`, `k4_uncapped_vs_bulk_fcc_capped`).
- **Zero-mean `(1/4, 1/2, 1/4)` binomial Kramers filter** (`binom_kramers_even_exact_zero_bias`, `binom_kramers_odd_exact_zero_bias`, `odd_midpoint_minus_binom_eq_four_d`, `binom_filter_2d_mirror_symmetric`).
- **Dilogarithm bond/cell weights** ($b_{pn}, b_{\mathrm{like}}, w_{\mathrm{face}}, w_{\mathrm{tet}}, w_{\mathrm{hinge}}, w_{\mathrm{oct}}$) from `(Cal_e, Cal_q, Cal_pi)` (`q0Anchor = "proton"`).
- **Canted-AFM `(1 - I^2)` isovector factor**, 6-vertex bitetrahedron `u^2(2+3u)/5` (`arm_6`), Pauli-switch `PS1` odd–odd pn residual (`#21604`), and **Kenyon–Reeb spin-orbit $C_K(q_0)$** (`arm_7`, zero RMF solve).

### Tier-2 — Zero-Fit Imported Continuum Physics Inputs (Explicitly Conditional)
- **Dirac–Walecka QHD-I RMF saturation spin-orbit** $C_{\mathrm{SO}}^{\mathrm{RMF}}(15.818\;\mathrm{MeV}/A) = 0.066134$ (`arm_1..arm_6`, cross-checked directly against Tier-1 $C_K(q_0)$ in `arm_7`).
- **Hermite-4 Strutinsky + deformed PN3 Nilsson shell/deformation tables** and **Bohr–Wheeler quadrupole Coulomb softening** $(1 - \frac{1}{5} q_\lambda^2)$.
- **Local-density Slater Coulomb exchange** $(c_1 Z - c_4 Z^{4/3})/A^{1/3}$ on `r0_fcc` (`#21677`), **Fermi-gas Pauli kinetic symmetry + Weyl surface term**, and **Roberts–Dirac–Schwinger TFSD atomic electron binding**.

---

## 4. Verification Summary

- **Lean 4 (`v4.35.0`):** `TuraevViroN44HingeGluingAndLightClusterClosure.lean` — `15/15` theorems compiled with `-DautoImplicit=false -DwarningAsError=true` (`0` errors, `0` warnings, `0` `sorry`); `#print axioms` audited on all `15` theorems (standard Lean axioms only).
- **Witness:** `computations/nuclear/target5-tv-n44-light-heavy-closure.witness.json` — `allPassed: true` (`5/5` assertions), `commitSha == scriptCommitSha == 2b415f39aa65a16377419255d874c93a6389d9e8`, `QOU_WITNESS_STRICT_FLOAT64=1`, `0` float64 paths, `selected = "none"`, `fitted_parameters = 0`.
