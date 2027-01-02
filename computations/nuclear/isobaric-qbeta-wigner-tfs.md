# Shared-`A` Isobaric Perturbation, Unit-Exact Cottingham `Q_n(q₀)`, `4T(T+2)` Linear Symmetry Kink, Lipkin–Nogami Gap Smoothing, & Hartree–Thomas–Fermi–Scott Atomic Rearrangement (`qou-w7a5`)

- **Backing Stage-`T2` Lean module:** `QOU.Nuclear.IsobaricPerturbationWignerAndAtomicRearrangement` (`0 sorry`, `0` custom axioms, `0 [Field]`, `0` division `/`, `0 ℝ/ℂ`, `0 Matrix`, `0 Float`, `0` decimal literals).
- **Precision & anti-fit protocol:** `110`-dps working / `85`-dps output (`0` float64), `0` fitted parameters (`selected = "none"`, pre-registered in `PREREGISTRATION_isobaric_qbeta_wigner_tfs.md`).
- **Free-neutron endpoint `Q_n(q₀)`:** `0.782369 MeV` vs CODATA `0.782334 MeV` (`+0.004522%`), replacing legacy `q_n_T3 = 0.76509 MeV`.
- **Categorical Hartree–Thomas–Fermi–Scott `ΔB_e(Z)` (`E_h(q₀) = 27.2114 eV`):** `Z=1: +42.36 eV`, `Z=50: +7.593 keV`, `Z=82: +15.01 keV`, `Z=92: +17.58 keV`.

## Twelve-Arm Pre-Registered Zero-Fit Ablation (`1,009` Composite `Q_{beta^-}`, `2,542` Bindings, & `6`-Emitter Derived-`Q_alpha` WKB)

| Arm (`selected = none`) | `1,009` `Q_{beta^-}` Med `%` | Mean `|ΔQ|` (`keV`) | `odd-A` / `ee->oo` / `oo->ee` Med `%` | Exothermic | `2,542` `B` Med `%` | `Q_alpha(208Pb)` | `Q_alpha(210Po)` | `Q_alpha(238U)` | 6-Emitter WKB Med `|dex|` |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| `arm_0_w7a2_skew4_baseline` | `11.32%` | `717.27` | `10.99 / 14.15 / 10.51` | `1002/1009` | `1.018%` | `-0.357 MeV` | `4.832 MeV` | `4.27 MeV` | `1.653 dex` |
| `arm_1_cottingham_qn_plus_tfs_atomic` | `11.48%` | `720.29` | `11.35 / 14.06 / 10.31` | `1002/1009` | `1.018%` | `-0.357 MeV` | `4.832 MeV` | `4.27 MeV` | `1.653 dex` |
| `arm_2_shared_a_hf_nilsson_ln_virial_su4_skew4` | `11.26%` | `698.99` | `10.82 / 13.67 / 10.68` | `1004/1009` | `1.02%` | `-0.359 MeV` | `4.833 MeV` | `4.277 MeV` | `1.706 dex` |
| `arm_3_shared_a_hf_nilsson_ln_parabola_no_wigner` | `15.63%` | `889.49` | `15.26 / 20.76 / 13.8` | `972/1009` | `1.647%` | `-0.211 MeV` | `4.972 MeV` | `4.417 MeV` | `1.756 dex` |
| `arm_4_shared_a_hf_nilsson_ln_full_wigner_su4` | `21.58%` | `1300.7` | `21.68 / 28.41 / 18.19` | `1008/1009` | `0.9821%` | `-0.508 MeV` | `4.694 MeV` | `4.136 MeV` | `1.457 dex` |
| `arm_5_shared_a_hf_nilsson_ln_virial_su4_sym_shell` | `10.25%` | `667.21` | `10.36 / 11.87 / 8.989` | `1006/1009` | `1.094%` | `-3.13 MeV` | `2.256 MeV` | `4.663 MeV` | `4.578 dex` |
| `arm_6_shared_a_hf_nilsson_ln_virial_su4_y20_bw` | `11.26%` | `698.96` | `10.79 / 13.67 / 10.68` | `1004/1009` | `0.8596%` | `-0.44 MeV` | `4.833 MeV` | `4.337 MeV` | `2.085 dex` |
| `arm_7_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs` | `10.56%` | `666.17` | `10.53 / 13.33 / 9.339` | `999/1009` | `1.237%` | `-0.556 MeV` | `4.87 MeV` | `4.537 MeV` | `1.599 dex` |
| `arm_8_shared_a_hf_2harm_strutinsky_vol_wigner_ln_tfs_y20_bw` | `10.56%` | `666.13` | `10.53 / 13.33 / 9.34` | `999/1009` | `1.067%` | `-0.636 MeV` | `4.87 MeV` | `4.597 MeV` | `1.796 dex` |
| `arm_9_single_yukawa_shared_a_hf_2harm_virial_su4_ln_tfs` | `10.55%` | `661.66` | `10.7 / 12.54 / 9.171` | `999/1009` | `1.018%` | `-0.357 MeV` | `4.832 MeV` | `4.27 MeV` | `1.653 dex` |
| `arm_10_single_yukawa_shared_a_hf_sym_virial_su4_ln_tfs_y20_bw` | `9.986%` | `642.0` | `10.26 / 11.85 / 8.736` | `1001/1009` | `0.8605%` | `-0.437 MeV` | `4.832 MeV` | `4.33 MeV` | `2.083 dex` |
| `arm_11_single_yukawa_jm4_spliced_shared_a_hf_sym_ln_tfs_y20_bw` | `10.11%` | `596.38` | `10.26 / 11.85 / 8.832` | `1001/1009` | `0.8605%` | `-0.437 MeV` | `4.832 MeV` | `4.33 MeV` | `2.083 dex` |
