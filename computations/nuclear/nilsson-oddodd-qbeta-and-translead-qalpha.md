# Nilsson Anisotropic Shell Damping, Gallagher–Moszkowski Odd-Odd `pn` Pairing, & Trans-Lead `N=126` Cliff Skewness (`qou-w7a2`)

- **Backing Stage-`T2` Lean module:** `QOU.Nuclear.NilssonDeformedShellAndOddOddPairing` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0 ℝ/ℂ`, `0 Matrix`, `0 ModuleCat`, `0 classical`).
- **Precision & anti-fit protocol:** `110`-dps working / `85`-dps output (`0` float64), `0` fitted parameters (`selected = "none"`, proton-pinned `q_0`).
- **Exact Gallagher–Moszkowski `Q_alpha` invariance residual (`808` non-odd-odd emitters, `arm_1` vs `arm_2`; fixed-`A` across all `1,051`):** `0.0` / `0.0`.

## Five-Arm Zero-Fit Ablation (`2,542` Bindings, `1,009` Composite `Q_{beta^-}`, & `6`-Emitter Derived-`Q_alpha` WKB)

| Arm (`selected = none`) | `2,542` `B` Med `%` | `1,009` `Q_{beta^-}` Med `%` | `odd-A` / `ee->oo` / `oo->ee` `%` | Exothermic | `Q_alpha(208Pb)` | `Q_alpha(210Po)` | `Q_alpha(212Po)` | `Q_alpha(238U)` | 6-Emitter WKB Med `|dex|` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `arm_0_bipartite_staircase_baseline` | `1.051%` | `24.43%` | `21.83 / 17.34 / 29.48` | `974/1009` | `-3.47 MeV` | `2.936 MeV` | `7.849 MeV` | `4.322 MeV` | `1.235 dex` |
| `arm_1_virial_nilsson_no_gm` | `1.049%` | `10.51%` | `11.22 / 12.84 / 8.782` | `1006/1009` | `-2.79 MeV` | `2.255 MeV` | `6.339 MeV` | `5.059 MeV` | `6.415 dex` |
| `arm_2_gallagher_moszkowski_sym_shell` | `1.054%` | `10.6%` | `11.22 / 14.42 / 8.39` | `1004/1009` | `-2.79 MeV` | `2.255 MeV` | `6.339 MeV` | `5.059 MeV` | `6.415 dex` |
| `arm_3_nilsson_gm_strutinsky_skew4` | `0.959%` | `11.51%` | `10.91 / 12.97 / 11.09` | `999/1009` | `0.0567 MeV` | `4.832 MeV` | `8.627 MeV` | `4.33 MeV` | `1.858 dex` |
| `arm_4_nilsson_gm_strutinsky_skew4_y20_bw` | `0.959%` | `11.51%` | `10.91 / 12.97 / 11.09` | `999/1009` | `0.0567 MeV` | `4.832 MeV` | `8.627 MeV` | `4.33 MeV` | `1.858 dex` |

## Canonical 6-Emitter End-to-End Derived-`Q_alpha` Fröman + BCS WKB Half-Lives (`arm_3_nilsson_gm_strutinsky_skew4`)

| Nuclide | `Q_alpha` Exp (`MeV`) | `Q_alpha` Derived (`MeV`) | `T_{1/2}` Exp (`s`) | `T_{1/2}` Derived Prolate+BCS (`s`) | `log10(T_pred / T_exp)` (`dex`) |
|---|---:|---:|---:|---:|---:|
| `210Po` | `5.4075` | `4.8321` | `1.1956e+7` | `9.9276e+9` | `2.919` |
| `212Po` | `8.9542` | `8.6273` | `2.944e-7` | `1.8443e-6` | `0.7969` |
| `214Po` | `7.8335` | `7.993` | `0.00016347` | `5.678e-5` | `-0.4592` |
| `222Rn` | `5.5904` | `6.6325` | `3.3018e+5` | `36.391` | `-3.958` |
| `226Ra` | `4.8707` | `6.1148` | `5.0491e+10` | `9733.3` | `-6.715` |
| `238U` | `4.2699` | `4.3304` | `1.4084e+17` | `5.1621e+16` | `-0.4359` |
