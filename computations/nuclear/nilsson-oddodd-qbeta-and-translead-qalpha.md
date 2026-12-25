# Nilsson Anisotropic Shell Damping, Gallagher–Moszkowski Odd-Odd `pn` Pairing, & Trans-Lead `N=126` Cliff Skewness (`qou-w7a2`)

- **Backing Stage-`T2` Lean module:** `QOU.Nuclear.NilssonDeformedShellAndOddOddPairing` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ`, `0 Matrix`, `0 ModuleCat`, `0 classical`).
- **Precision & anti-fit protocol:** `110`-dps working / `85`-dps output (`0` float64), `0` fitted parameters (`selected = "none"`, proton-pinned `q_0`).
- **Exact Gallagher–Moszkowski `Q_alpha` invariance residual (`808` non-odd-odd emitters, `arm_1` vs `arm_2`; fixed-`A` across all `1,051`):** `0.0` / `0.0`.

## Five-Arm Zero-Fit Ablation (`2,542` Bindings, `1,009` Composite `Q_{beta^-}`, & `6`-Emitter Derived-`Q_alpha` WKB)

| Arm (`selected = none`) | `2,542` `B` Med `%` | `1,009` `Q_{beta^-}` Med `%` | `odd-A` / `ee->oo` / `oo->ee` `%` | Exothermic | `Q_alpha(208Pb)` | `Q_alpha(210Po)` | `Q_alpha(212Po)` | `Q_alpha(238U)` | 6-Emitter WKB Med `|dex|` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `arm_0_bipartite_staircase_baseline` | `1.051%` | `24.43%` | `21.83 / 17.34 / 29.48` | `974/1009` | `-3.47 MeV` | `2.936 MeV` | `7.849 MeV` | `4.322 MeV` | `1.026 dex` |
| `arm_1_virial_nilsson_no_gm` | `1.089%` | `10.84%` | `11.59 / 11.77 / 9.747` | `1004/1009` | `-3.12 MeV` | `2.255 MeV` | `6.456 MeV` | `4.656 MeV` | `4.694 dex` |
| `arm_2_gallagher_moszkowski_sym_shell` | `1.093%` | `11.15%` | `11.59 / 13.69 / 9.73` | `1004/1009` | `-3.12 MeV` | `2.255 MeV` | `6.456 MeV` | `4.656 MeV` | `4.694 dex` |
| `arm_3_nilsson_gm_strutinsky_skew4` | `1.018%` | `11.32%` | `10.99 / 14.15 / 10.51` | `1002/1009` | `-0.357 MeV` | `4.832 MeV` | `8.723 MeV` | `4.27 MeV` | `1.838 dex` |
| `arm_4_nilsson_gm_strutinsky_skew4_y20_bw` | `0.8605%` | `13.46%` | `14.22 / 15.15 / 11.94` | `993/1009` | `-0.437 MeV` | `4.832 MeV` | `8.745 MeV` | `4.33 MeV` | `2.278 dex` |

## Canonical 6-Emitter End-to-End Derived-`Q_alpha` Fröman + BCS WKB Half-Lives (`arm_3_nilsson_gm_strutinsky_skew4`)

| Nuclide | `Q_alpha` Exp (`MeV`) | `Q_alpha` Derived (`MeV`) | `T_{1/2}` Exp (`s`) | `T_{1/2}` Derived Prolate+BCS (`s`) | `log10(T_pred / T_exp)` (`dex`) |
|---|---:|---:|---:|---:|---:|
| `210Po` | `5.4075` | `4.8321` | `1.1956e+7` | `3.0675e+10` | `3.409` |
| `212Po` | `8.9542` | `8.723` | `2.944e-7` | `1.4531e-6` | `0.6934` |
| `214Po` | `7.8335` | `8.2058` | `0.00016347` | `1.7965e-5` | `-0.959` |
| `222Rn` | `5.5904` | `6.2229` | `3.3018e+5` | `438.57` | `-2.877` |
| `226Ra` | `4.8707` | `5.3009` | `5.0491e+10` | `9.674e+7` | `-2.718` |
| `238U` | `4.2699` | `4.27` | `1.4084e+17` | `1.4468e+17` | `0.01168` |
