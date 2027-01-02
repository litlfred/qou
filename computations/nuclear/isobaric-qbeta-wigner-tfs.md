# Shared-`A` Isobaric Perturbation, Unit-Exact Cottingham `Q_n(q₀)`, `4T(T+2)` Linear Symmetry Kink, Lipkin–Nogami Gap Smoothing, & Hartree–Thomas–Fermi–Scott Atomic Rearrangement (`qou-w7a5`)

- **Backing Stage-`T2` Lean module:** `QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0` division `/`, `0 ℝ/ℂ`, `0 Matrix`, `0 Float`, `0` decimal literals).
- **Precision & anti-fit protocol:** `110`-dps working / `85`-dps output (`0` float64), `0` fitted parameters (`selected = "none"`, pre-registered in `PREREGISTRATION_isobaric_qbeta_wigner_tfs.md`).
- **Free-neutron endpoint `Q_n(q₀)`:** `0.782369 MeV` vs CODATA `0.782334 MeV` (`+0.004522%`), replacing legacy `q_n_T3 = 0.76509 MeV`.
- **Categorical Hartree–Thomas–Fermi–Scott `ΔB_e(Z)` (`E_h(q₀) = 27.2114 eV`):** `Z=1: +42.36 eV`, `Z=50: +7.593 keV`, `Z=82: +15.01 keV`, `Z=92: +17.58 keV`.

## Twelve-Arm Pre-Registered Zero-Fit Ablation (`1,009` Composite `Q_{beta^-}`, `2,542` Bindings, & `6`-Emitter Derived-`Q_alpha` WKB)

| Arm (`selected = none`) | `1,009` `Q_{beta^-}` Med `%` | Mean `|ΔQ|` (`keV`) | `odd-A` / `ee->oo` / `oo->ee` Med `%` | Exothermic | `2,542` `B` Med `%` | `Q_alpha(208Pb)` | `Q_alpha(210Po)` | `Q_alpha(238U)` | 6-Emitter WKB Med `|dex|` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `arm_0_w7a2_skew4_baseline` | `11.51%` | `727.84` | `10.91 / 12.97 / 11.09` | `999/1009` | `0.959%` | `0.0567 MeV` | `4.832 MeV` | `4.33 MeV` | `1.858 dex` |
| `arm_1_cottingham_qn_plus_tfs_atomic` | `11.66%` | `731.63` | `11.33 / 13.67 / 11.16` | `1001/1009` | `0.959%` | `0.0567 MeV` | `4.832 MeV` | `4.33 MeV` | `1.858 dex` |
| `arm_2_shared_a_hf_nilsson_ln_virial_su4_skew4` | `11.02%` | `704.68` | `10.89 / 13.46 / 10.25` | `1004/1009` | `0.9632%` | `0.0543 MeV` | `4.833 MeV` | `4.337 MeV` | `1.852 dex` |
| `arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner` | `14.9%` | `870.52` | `14.65 / 20.38 / 13.38` | `974/1009` | `1.596%` | `0.203 MeV` | `4.972 MeV` | `4.478 MeV` | `1.835 dex` |
| `arm_4_shared_a_hf_nilsson_ln_full_wigner_su4` | `23.01%` | `1327.5` | `23.27 / 31.36 / 19.11` | `1009/1009` | `0.9759%` | `-0.0942 MeV` | `4.694 MeV` | `4.196 MeV` | `2.302 dex` |
| `arm_5_shared_a_hf_nilsson_ln_virial_su4_sym_shell` | `10.41%` | `674.4` | `10.73 / 13.07 / 9.092` | `1007/1009` | `1.058%` | `-2.8 MeV` | `2.256 MeV` | `5.066 MeV` | `6.427 dex` |
| `arm_6_shared_a_hf_nilsson_ln_virial_su4_y20_bw` | `11.02%` | `704.68` | `10.89 / 13.46 / 10.25` | `1004/1009` | `0.9632%` | `0.0543 MeV` | `4.833 MeV` | `4.337 MeV` | `1.852 dex` |
| `arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs` | `10.3%` | `664.94` | `10.33 / 13.41 / 9.317` | `1000/1009` | `1.132%` | `0.0938 MeV` | `4.87 MeV` | `4.597 MeV` | `1.796 dex` |
| `arm_8_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs_y20_bw` | `10.3%` | `664.94` | `10.33 / 13.41 / 9.317` | `1000/1009` | `1.132%` | `0.0938 MeV` | `4.87 MeV` | `4.597 MeV` | `1.796 dex` |
| `arm_9_single_yukawa_shared_a_hf_2harm_virial_su4_ln_tfs` | `10.55%` | `661.66` | `10.7 / 12.54 / 9.171` | `999/1009` | `0.959%` | `0.0567 MeV` | `4.832 MeV` | `4.33 MeV` | `1.858 dex` |
| `arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw` | `9.986%` | `642.0` | `10.26 / 11.85 / 8.736` | `1001/1009` | `0.959%` | `0.0567 MeV` | `4.832 MeV` | `4.33 MeV` | `1.858 dex` |
| `arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw` | `10.11%` | `596.38` | `10.26 / 11.85 / 8.832` | `1001/1009` | `0.959%` | `0.0567 MeV` | `4.832 MeV` | `4.33 MeV` | `1.858 dex` |
