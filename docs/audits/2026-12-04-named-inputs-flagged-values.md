# Named inputs whose typed digits disagree with the reference (flagged, not corrected)

Milestone qou-sdx0, beans qou-sdx7 / qou-sdx12. Written by `scripts/drain-literals-to-named-inputs.py --apply`.

Each row is a decimal that compute used to type in and now reads from `computations/named_inputs.json` **with its typed value unchanged**. The typed digits are not a correct rounding or truncation of the AME2020 (or CODATA 2022) value they name: an older AME edition, a different u, or a typo. Correcting one changes compute output, so each is the owner's call (bean qou-sdx12).

205 names, sorted by relative difference.

| Name | Typed | AME2020 | Relative difference | How | Used in |
|---|---|---|---|---|---|
| `AME2020_QBETA_Bi210_MEV` | 1.163 | 1.1611549 | 0.0016 | last digit off | `computations/level1-qvalues.py` |
| `AME2020_QBETA_H3_MEV` | 0.01861 | 0.01859202 | 0.00097 | last digit off | `crates/hecke-engine/src/main.rs` |
| `AME2020_QBETA_He6_MEV` | 3.508 | 3.5052147 | 0.00079 | last digit off | `computations/branching-qvalue-chain.py`, `computations/categorical_q_decay_ba_low_isotopes.py`, `computations/garside-irrep-qvalues.py`, `computations/markov-free-energy-qvalues.py` |
| `AME2020_BA_Pm145_MEV` | 8.3040 | 8.3026583 | 0.00016 | older edition or typo | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Ge74_MEV` | 8.7264 | 8.7252011 | 0.00014 | older edition or typo | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_QBETA_Sr90_MEV` | 0.54590 | 0.5459674 | 0.00012 | older edition or typo | `crates/hecke-engine/src/main.rs` |
| `AME2020_B_Be9_MEV_2DP` | 58.17 | 58.1640237 | 0.0001 | last digit off | `computations/crt_markov.py` |
| `AME2020_B_Li5_MEV` | 26.328 | 26.3306625 | 0.0001 | last digit off | `computations/mass_sweep_wiring_status.py`, `computations/run_jones_markov_atlas_all_atoms.py` |
| `AME2020_B_He6_MEV_5DP` | 29.26836 | 29.2711194 | 9.4e-5 | older edition or typo | `computations/phase5/phase3c_a5_a7_knot_volume_targets.py` |
| `AME2020_BA_In115_MEV` | 8.5160 | 8.5165472 | 6.4e-5 | older edition or typo | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Sn120_MEV` | 8.5050 | 8.504488 | 6.0e-5 | older edition or typo | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Ru102_MEV` | 8.6070 | 8.6074275 | 5.0e-5 | older edition or typo | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Ac227_MEV` | 7.6510 | 7.6507084 | 3.8e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Eu153_MEV` | 8.2290 | 8.2287011 | 3.6e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Ag107_MEV` | 8.5536 | 8.5539012 | 3.5e-5 | older edition or typo | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Ba138_MEV` | 8.3937 | 8.3934222 | 3.3e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Li9_MEV` | 45.3414 | 45.3399165 | 3.3e-5 | older edition or typo | `computations/delta_lambda_imme_quartet.py` |
| `AME2020_BA_Ne20_MEV` | 8.0325 | 8.0322412 | 3.2e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Ne20_MEV_2DP` | 160.65 | 160.644824 | 3.2e-5 | last digit off | `computations/crt_markov.py` |
| `AME2020_BA_Li6_MEV_4DP` | 5.3325 | 5.3323312 | 3.2e-5 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_BA_Kr84_MEV` | 8.7172 | 8.7174473 | 2.8e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Be6_MEV_5DP` | 26.92274 | 26.9234868 | 2.8e-5 | older edition or typo | `computations/phase5/phase3c_a5_a7_knot_volume_targets.py` |
| `AME2020_BA_Li7_MEV_4DP` | 5.6063 | 5.6064401 | 2.5e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py`, `computations/knot-particle-generation.py` |
| `AME2020_BA_Y89_MEV` | 8.7138 | 8.714011 | 2.4e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Zn64_MEV` | 8.7357 | 8.7359057 | 2.4e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Ce140_MEV` | 8.3765 | 8.3763045 | 2.3e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Be6_MEV_4DP` | 26.9241 | 26.9234868 | 2.3e-5 | older edition or typo | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_BA_Se80_MEV` | 8.7110 | 8.7108142 | 2.1e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_H2_MEV_5DP` | 2.22452 | 2.2245662 | 2.1e-5 | older edition or typo | `computations/canonical_plus_multibrane.py`, `computations/canonical_tower.py`, `computations/delta_lambda_binding_full_evaluation.py`, `computations/deltalambda/deltalambda_extensivity_gap_synthesis_probe.py`, `computations/jet_tower_delta_max.py`, `computations/kahler_lift.py`, `computations/kl_betti_cell_dependence_probe.py`, `computations/mass_at_3A_proper.py`, `computations/multi_level_jet_sum.py`, `computations/pn_alpha_lp_dual.py`, `computations/probes/adjacent_vs_full_probe.py`, `computations/probes/binding_energy_scale_probe.py`, `computations/probes/delta_lambda_bar_involution_probe.py`, `computations/unified_lift.py` |
| `AME2020_B_Li6_MEV_5DP` | 31.99464 | 31.9939872 | 2.0e-5 | older edition or typo | `computations/binding_fewbody_bondcount.py`, `computations/binding_wn_multianchor_tower_refute.py` |
| `AME2020_BA_Be9_MEV_4DP` | 6.4628 | 6.4626693 | 2.0e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py`, `computations/knot-particle-generation.py` |
| `AME2020_BA_Zr90_MEV` | 8.7098 | 8.7099699 | 2.0e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Li6_MEV_4DP_ALT2` | 31.9946 | 31.9939872 | 1.9e-5 | older edition or typo | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_B_Be9_MEV_4DP_ALT3` | 58.1651 | 58.1640237 | 1.9e-5 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_Li6_MEV_6DP_ALT2` | 31.994576 | 31.9939872 | 1.8e-5 | older edition or typo | `computations/audits/canonical_a_k_magnitude_audit.py` |
| `AME2020_B_Be10_MEV_4DP_ALT2` | 64.9775 | 64.976306 | 1.8e-5 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_Li6_MEV_6DP` | 31.994564 | 31.9939872 | 1.8e-5 | older edition or typo | `computations/delta_lambda_borromean_ascaling.py`, `computations/entanglement_binding_variants.py`, `computations/probes/interface_operator_pairwise_ceiling_probe.py` |
| `AME2020_BA_B10_MEV_4DP` | 6.4752 | 6.4750835 | 1.8e-5 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_B_Be9_MEV_5DP_ALT4` | 58.16505 | 58.1640237 | 1.8e-5 | older edition or typo | `computations/bw_chirality_isotopes.py` |
| `AME2020_B_Li8_MEV` | 41.2770 | 41.2776992 | 1.7e-5 | older edition or typo | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_B_Be9_MEV_3DP` | 58.165 | 58.1640237 | 1.7e-5 | last digit off | `computations/deltalambda/wlambda_level_selection_kA_probe.py`, `computations/shell_binding_transfer_matrix.py` |
| `AME2020_B_Be9_MEV_4DP_ALT2` | 58.1650 | 58.1640237 | 1.7e-5 | older edition or typo | `computations/mass_at_3A_proper.py`, `computations/multi_level_jet_sum.py`, `computations/probes/adjacent_vs_full_probe.py` |
| `AME2020_B_Be9_MEV_5DP_ALT3` | 58.16500 | 58.1640237 | 1.7e-5 | older edition or typo | `computations/mass_sweep_wiring_status.py` |
| `AME2020_B_Be9_MEV_5DP_ALT2` | 58.16498 | 58.1640237 | 1.6e-5 | older edition or typo | `computations/categorical_q_decay_ba_low_isotopes.py` |
| `AME2020_BA_Ar40_MEV` | 8.5954 | 8.5952594 | 1.6e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Be9_MEV_5DP` | 58.16497 | 58.1640237 | 1.6e-5 | older edition or typo | `computations/binding_fewbody_bondcount.py`, `computations/binding_wn_multianchor_tower_refute.py` |
| `AME2020_BA_Ni58_MEV` | 8.7322 | 8.7320621 | 1.6e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_B9_MEV` | 56.3145 | 56.3136417 | 1.5e-5 | older edition or typo | `computations/delta_lambda_imme_quartet.py` |
| `AME2020_BA_Mo98_MEV` | 8.6353 | 8.6351691 | 1.5e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Xe132_MEV` | 8.4275 | 8.4276229 | 1.5e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Li7_MEV_5DP` | 39.24451 | 39.2450807 | 1.5e-5 | older edition or typo | `computations/phase5/phase3c_a5_a7_knot_volume_targets.py` |
| `AME2020_BA_As75_MEV` | 8.7010 | 8.7008748 | 1.4e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Li7_MEV_5DP_ALT2` | 39.24452 | 39.2450807 | 1.4e-5 | older edition or typo | `computations/bw_chirality_isotopes.py` |
| `AME2020_BA_Mn55_MEV` | 8.7649 | 8.7650247 | 1.4e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Li7_MEV_6DP` | 39.244529 | 39.2450807 | 1.4e-5 | older edition or typo | `computations/mass_at_3A_proper.py`, `computations/probes/adjacent_vs_full_probe.py` |
| `AME2020_B_Li7_MEV_5DP_ALT3` | 39.24453 | 39.2450807 | 1.4e-5 | older edition or typo | `computations/categorical_q_decay_ba_low_isotopes.py`, `computations/mass_sweep_wiring_status.py`, `computations/prototype_gs_nf_shell_binding.py`, `computations/run_jones_markov_atlas_all_atoms.py` |
| `AME2020_B_Li7_MEV_5DP_ALT4` | 39.24454 | 39.2450807 | 1.4e-5 | older edition or typo | `computations/binding_fewbody_bondcount.py`, `computations/binding_wn_multianchor_tower_refute.py` |
| `AME2020_B_C12_MEV_3DP_ALT2` | 92.163 | 92.1617352 | 1.4e-5 | last digit off | `computations/shell_binding_transfer_matrix.py` |
| `AME2020_B_O16_MEV_3DP_ALT2` | 127.621 | 127.6193152 | 1.3e-5 | last digit off | `computations/shell_binding_transfer_matrix.py` |
| `AME2020_BA_Rh103_MEV` | 8.5843 | 8.5841927 | 1.2e-5 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Li7_MEV_4DP` | 39.2446 | 39.2450807 | 1.2e-5 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_Be10_MEV_4DP` | 64.9771 | 64.976306 | 1.2e-5 | older edition or typo | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_B_Fe56_MEV` | 492.254 | 492.2599528 | 1.2e-5 | older edition or typo | `computations/delta_lambda_borromean_ascaling.py` |
| `AME2020_B_Be7_MEV` | 37.60040 | 37.6008409 | 1.2e-5 | older edition or typo | `computations/phase5/phase3c_a5_a7_knot_volume_targets.py` |
| `AME2020_B_C10_MEV` | 60.3210 | 60.320426 | 9.5e-6 | older edition or typo | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_BA_S32_MEV` | 8.4932 | 8.4931301 | 8.2e-6 | last digit off | `computations/all-elements-knot-table.py`, `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_Be9_MEV_4DP` | 58.1645 | 58.1640237 | 8.2e-6 | older edition or typo | `computations/delta_lambda_imme_quartet.py` |
| `AME2020_B_Li7_MEV_6DP_ALT2` | 39.245389 | 39.2450807 | 7.9e-6 | older edition or typo | `computations/entanglement_binding_variants.py` |
| `AME2020_B_He3_MEV_4DP_ALT2` | 7.7181 | 7.71804132 | 7.6e-6 | last digit off (hand-placed) | `computations/from_scratch/derive_he3.py` |
| `AME2020_B_He3_MEV_5DP` | 7.71810 | 7.71804132 | 7.6e-6 | older edition or typo | `computations/phase5/phase3_triton_binding_convention_b.py` |
| `AME2020_B_B8_MEV` | 37.7375 | 37.7372408 | 6.9e-6 | last digit off | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_BA_Sc45_MEV` | 8.6190 | 8.618941 | 6.8e-6 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_BA_Cu63_MEV` | 8.7522 | 8.7521404 | 6.8e-6 | last digit off | `computations/all-elements-knot-table.py`, `computations/generate-appendix-table-v2.py`, `computations/generate-appendix-table.py` |
| `AME2020_B_H2_MEV_5DP_ALT3` | 2.22458 | 2.2245662 | 6.2e-6 | last digit off | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_B11_MEV_5DP_ALT3` | 76.20550 | 76.2050553 | 5.8e-6 | older edition or typo | `computations/mass_sweep_wiring_status.py` |
| `AME2020_B_B10_MEV_4DP_ALT2` | 64.7512 | 64.750835 | 5.6e-6 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_B11_MEV_5DP_ALT2` | 76.20548 | 76.2050553 | 5.6e-6 | older edition or typo | `computations/categorical_q_decay_ba_low_isotopes.py` |
| `AME2020_B_C9_MEV` | 39.0366 | 39.0368097 | 5.4e-6 | last digit off | `computations/delta_lambda_imme_quartet.py` |
| `AME2020_B_B11_MEV_5DP` | 76.20546 | 76.2050553 | 5.3e-6 | older edition or typo | `computations/bw_chirality_isotopes.py` |
| `AME2020_B_B11_MEV_4DP` | 76.2054 | 76.2050553 | 4.5e-6 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_N12_MEV` | 74.0410 | 74.04132 | 4.3e-6 | older edition or typo | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_B_B10_MEV_4DP` | 64.7511 | 64.750835 | 4.1e-6 | last digit off | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_B_O17_MEV_4DP` | 131.7629 | 131.7623947 | 3.8e-6 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_Li6_MEV_4DP` | 31.9941 | 31.9939872 | 3.5e-6 | last digit off | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_B_H2_MEV_6DP_ALT2` | 2.224573 | 2.2245662 | 3.1e-6 | last digit off (hand-placed) | `computations/per_braid_tower.py` |
| `AME2020_B_H3_MEV_6DP_ALT2` | 8.481821 | 8.4817962 | 2.9e-6 | older edition or typo | `computations/binding_edge_set_selection.py`, `computations/binding_fewbody_bondcount.py`, `computations/canonical_tower.py`, `computations/delta_lambda_shape_probe.py`, `computations/mass_at_3A_proper.py`, `computations/multi_level_jet_sum.py`, `computations/phase5/phase3c_a5_a7_knot_volume_targets.py`, `computations/probes/adjacent_vs_full_probe.py`, `computations/probes/dynamic_pn_occupancy_probe.py`, `computations/probes/rho_binding_constancy_probe.py`, `computations/unified_lift.py` |
| `AME2020_ATOMIC_MASS_Th232_MEV` | 216142.695 | 216142.078773 | 2.9e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Nd142_MEV` | 132186.585 | 132186.212672 | 2.8e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_N14_MEV_4DP` | 104.6589 | 104.6586072 | 2.8e-6 | last digit off | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_ATOMIC_MASS_U238_MEV` | 221743.520 | 221742.904417 | 2.8e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_He6_MEV_4DP` | 29.2712 | 29.2711194 | 2.8e-6 | last digit off | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_ATOMIC_MASS_In115_MEV` | 107032.578 | 107032.285571 | 2.7e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Po209_MEV` | 194666.433 | 194665.901662 | 2.7e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ra226_MEV` | 210541.895 | 210541.335016 | 2.7e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_O18_MEV_4DP` | 139.8074 | 139.8077658 | 2.6e-6 | older edition or typo | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_ATOMIC_MASS_Ru102_MEV` | 94923.539 | 94923.2921441 | 2.6e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Bi209_MEV` | 194664.510 | 194664.009088 | 2.6e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Pb208_MEV` | 193729.498 | 193729.025054 | 2.4e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_La139_MEV` | 129390.768 | 129390.458036 | 2.4e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Zr90_MEV` | 83745.896 | 83745.696787 | 2.4e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Xe132_MEV` | 122868.232 | 122867.942716 | 2.4e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Eu153_MEV` | 142445.563 | 142445.230403 | 2.3e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ce140_MEV` | 130321.404 | 130321.100294 | 2.3e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ac227_MEV` | 211475.484 | 211475.011059 | 2.2e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_I127_MEV` | 118211.030 | 118210.767955 | 2.2e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Sm152_MEV` | 141512.653 | 141512.340787 | 2.2e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_He3_MEV_6DP_ALT2` | 7.718058 | 7.71804132 | 2.2e-6 | older edition or typo | `computations/binding_alpha_shift_witness.py`, `computations/binding_bring_enhancement_compare.py`, `computations/binding_edge_set_selection.py`, `computations/binding_fewbody_bondcount.py`, `computations/delta_lambda_shape_probe.py`, `computations/probes/rho_binding_constancy_probe.py` |
| `AME2020_ATOMIC_MASS_Pr141_MEV` | 131254.937 | 131254.65409 | 2.2e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_N14_MEV_5DP` | 104.65880 | 104.6586072 | 1.8e-6 | older edition or typo | `computations/mass_sweep_wiring_status.py` |
| `AME2020_ATOMIC_MASS_Cs133_MEV` | 123800.872 | 123800.644851 | 1.8e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Sn120_MEV` | 111688.399 | 111688.194705 | 1.8e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Nb93_MEV` | 86541.895 | 86541.7388059 | 1.8e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_NUCLEAR_MASS_Na23_MEV_3DP` | 21409.175 | 21409.2135436 | 1.8e-6 | older edition or typo | `computations/knot-particle-generation.py` |
| `AME2020_ATOMIC_MASS_Ba138_MEV` | 128458.145 | 128457.924508 | 1.7e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ag107_MEV` | 99581.627 | 99581.4623983 | 1.7e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_F19_MEV_3DP_ALT2` | 17696.929 | 17696.9005256 | 1.6e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Kr84_MEV` | 78163.190 | 78163.0653671 | 1.6e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Sb121_MEV` | 112621.361 | 112621.187393 | 1.5e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ti48_MEV` | 44663.291 | 44663.2240261 | 1.5e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ge74_MEV` | 68857.041 | 68857.1412235 | 1.5e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_Ne22_MEV_4DP` | 177.7700 | 177.7702432 | 1.4e-6 | last digit off | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_ATOMIC_MASS_Pm145_MEV` | 134985.560 | 134985.377533 | 1.4e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Rb85_MEV` | 79094.938 | 79094.8314754 | 1.3e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ga69_MEV` | 64203.849 | 64203.7653369 | 1.3e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Rh103_MEV` | 95855.979 | 95855.8609768 | 1.2e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Mo98_MEV` | 91198.408 | 91198.3061841 | 1.1e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_As75_MEV` | 69789.098 | 69789.0235758 | 1.1e-6 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_He4_MEV_7DP_ALT2` | 28.2956912 | 28.2956624 | 1.0e-6 | older edition or typo | `computations/per_atom_rho_deviation.py` |
| `AME2020_ATOMIC_MASS_Ni58_MEV` | 53966.388 | 53966.429144 | 7.6e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Cu63_MEV` | 58618.504 | 58618.5486658 | 7.6e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Y89_MEV` | 82815.327 | 82815.2640286 | 7.6e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Mg24_MEV_3DP` | 22341.908 | 22341.9249108 | 7.6e-7 | older edition or typo | `computations/unified-mass-molecular.py` |
| `AME2020_B_Mg24_MEV_5DP` | 198.25690 | 198.2570472 | 7.4e-7 | older edition or typo | `computations/mass_sweep_wiring_status.py`, `computations/per_atom_audit_witnesses.py`, `computations/per_atom_rho_deviation.py` |
| `AME2020_B_C12_MEV_4DP_ALT2` | 92.1618 | 92.1617352 | 7.0e-7 | last digit off | `computations/delta_lambda_imme_triplet.py` |
| `AME2020_B_C13_MEV_4DP` | 97.1081 | 97.1080435 | 5.8e-7 | last digit off | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_ATOMIC_MASS_Zn64_MEV` | 59549.584 | 59549.6186202 | 5.8e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Sr88_MEV` | 81883.607 | 81883.5594976 | 5.8e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_V51_MEV` | 47453.970 | 47453.9961842 | 5.5e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_He3_MEV_7DP` | 7.7180375 | 7.71804132 | 4.9e-7 | older edition or typo | `computations/per_atom_rho_deviation.py` |
| `AME2020_B_Ne20_MEV_4DP` | 160.6449 | 160.644824 | 4.7e-7 | last digit off | `computations/sweeps/low_isotope_binding_sweep.py` |
| `AME2020_NUCLEAR_MASS_Fe56_MEV_3DP_ALT2` | 52089.801 | 52089.776672 | 4.7e-7 | older edition or typo | `computations/knot-particle-generation.py` |
| `AME2020_B_Be8_MEV_5DP` | 56.49951 | 56.4994848 | 4.5e-7 | last digit off | `computations/mass_sweep_wiring_status.py`, `computations/per_atom_audit_witnesses.py`, `computations/per_atom_rho_deviation.py`, `computations/prototype_gs_nf_shell_binding.py`, `computations/run_jones_markov_atlas_all_atoms.py` |
| `AME2020_ATOMIC_MASS_Co59_MEV` | 54895.898 | 54895.922281 | 4.4e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_B_He4_MEV_6DP_ALT2` | 28.295674 | 28.2956624 | 4.1e-7 | older edition or typo | `computations/binding_alpha_shift_witness.py` |
| `AME2020_B_He4_MEV_6DP` | 28.295673 | 28.2956624 | 3.7e-7 | older edition or typo | `computations/delta_lambda_l1_ceiling_sign_prune.py`, `computations/delta_lambda_magnitude_deficit_profile.py` |
| `AME2020_ATOMIC_MASS_Sc45_MEV` | 41876.178 | 41876.1623454 | 3.7e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Mn55_MEV` | 51174.480 | 51174.4631617 | 3.3e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Se80_MEV` | 74441.790 | 74441.7688102 | 2.8e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ne20_MEV_3DP` | 18622.835 | 18622.8401422 | 2.8e-7 | older edition or typo | `computations/unified-mass-molecular.py` |
| `AME2020_ATOMIC_MASS_Si28_MEV_3DP_ALT2` | 26060.349 | 26060.342107 | 2.6e-7 | older edition or typo | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_NUCLEAR_MASS_Si28_MEV_3DP_ALT2` | 26053.195 | 26053.1881217 | 2.6e-7 | older edition or typo | `computations/knot-particle-generation.py` |
| `AME2020_B_H3_MEV_7DP_ALT2` | 8.4817984 | 8.4817962 | 2.6e-7 | older edition or typo | `computations/per_atom_rho_deviation.py` |
| `AME2020_B_Ca40_MEV_5DP` | 342.05210 | 342.052184 | 2.5e-7 | older edition or typo | `computations/mass_sweep_wiring_status.py`, `computations/per_atom_audit_witnesses.py` |
| `Q_BETA_MEV_AME_7DP` | 0.7823336 | 0.78233341 | 2.4e-7 | last digit off (hand-placed) | `computations/evaluate_fmap_impact.py` |
| `AME2020_NUCLEAR_MASS_Al27_MEV_3DP_ALT2` | 25126.507 | 25126.50095 | 2.4e-7 | older edition or typo | `computations/knot-particle-generation.py` |
| `AME2020_B_F19_MEV_5DP` | 147.80140 | 147.8013648 | 2.4e-7 | older edition or typo | `computations/mass_sweep_wiring_status.py` |
| `AME2020_B_Ne20_MEV_5DP` | 160.64486 | 160.644824 | 2.2e-7 | older edition or typo | `computations/mass_sweep_wiring_status.py`, `computations/per_atom_audit_witnesses.py`, `computations/per_atom_rho_deviation.py`, `computations/prototype_gs_nf_shell_binding.py` |
| `AME2020_ATOMIC_MASS_P31_MEV_3DP_ALT2` | 28851.883 | 28851.8766709 | 2.2e-7 | older edition or typo | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_B_He3_MEV_6DP` | 7.718043 | 7.71804132 | 2.2e-7 | last digit off | `computations/delta_lambda_l1_ceiling_sign_prune.py`, `computations/delta_lambda_magnitude_deficit_profile.py` |
| `AME2020_B_H3_MEV_6DP` | 8.481798 | 8.4817962 | 2.1e-7 | last digit off | `computations/binding_alpha_shift_witness.py`, `computations/delta_lambda_l1_ceiling_sign_prune.py`, `computations/delta_lambda_magnitude_deficit_profile.py` |
| `AME2020_ATOMIC_MASS_Na23_MEV_3DP` | 21414.830 | 21414.834532 | 2.1e-7 | older edition or typo | `computations/unified-mass-molecular.py` |
| `AME2020_BA_He4_MEV_8DP` | 7.07391420 | 7.0739156 | 2.0e-7 | older edition or typo | `computations/b_over_a_evaluator.py` |
| `AME2020_B_O16_MEV_5DP` | 127.61929 | 127.6193152 | 2.0e-7 | last digit off | `computations/categorical_q_decay_ba_low_isotopes.py`, `computations/mass_sweep_wiring_status.py`, `computations/per_atom_audit_witnesses.py`, `computations/per_atom_rho_deviation.py`, `computations/prototype_gs_nf_shell_binding.py` |
| `AME2020_B_Ca40_MEV_5DP_ALT2` | 342.05212 | 342.052184 | 1.9e-7 | older edition or typo | `computations/per_atom_rho_deviation.py` |
| `AME2020_ATOMIC_MASS_Li7_MEV_3DP_ALT2` | 6535.367 | 6535.36583069 | 1.8e-7 | last digit off | `computations/unified-mass-molecular.py` |
| `AME2020_ATOMIC_MASS_Ca40_MEV_3DP_ALT2` | 37224.924 | 37224.9177461 | 1.7e-7 | older edition or typo | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_NUCLEAR_MASS_Be9_MEV_3DP` | 8392.750 | 8392.7513881 | 1.7e-7 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_B_C12_MEV_5DP` | 92.16172 | 92.1617352 | 1.6e-7 | last digit off | `computations/binding_fewbody_bondcount.py`, `computations/binding_wn_multianchor_tower_refute.py` |
| `AME2020_ATOMIC_MASS_Be9_MEV` | 8394.794 | 8394.7953839 | 1.6e-7 | last digit off | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/unified-mass-molecular.py` |
| `AME2020_B_C12_MEV_5DP_ALT2` | 92.16175 | 92.1617352 | 1.6e-7 | last digit off | `computations/bw_chirality_isotopes.py`, `computations/categorical_q_decay_ba_low_isotopes.py`, `computations/mass_sweep_wiring_status.py`, `computations/per_atom_audit_witnesses.py`, `computations/per_atom_rho_deviation.py`, `computations/prototype_gs_nf_shell_binding.py` |
| `AME2020_BA_Ca40_MEV_8DP` | 8.55130323 | 8.5513046 | 1.6e-7 | older edition or typo | `computations/b_over_a_evaluator.py` |
| `AME2020_B_O16_MEV_6DP` | 127.619296 | 127.6193152 | 1.5e-7 | older edition or typo | `computations/entanglement_binding_variants.py` |
| `AME2020_ATOMIC_MASS_S32_MEV` | 29781.800 | 29781.7957819 | 1.4e-7 | older edition or typo | `computations/unified-mass-molecular.py` |
| `AME2020_ATOMIC_MASS_Ar40_MEV_3DP` | 37224.719 | 37224.7242488 | 1.4e-7 | older edition or typo | `computations/unified-mass-molecular.py` |
| `AME2020_ATOMIC_MASS_Mg24_MEV_3DP_ALT2` | 22341.922 | 22341.9249108 | 1.3e-7 | last digit off | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_P31_MEV_3DP` | 28851.873 | 28851.8766709 | 1.3e-7 | older edition or typo | `computations/unified-mass-molecular.py` |
| `AME2020_ATOMIC_MASS_Au197_MEV` | 183473.176 | 183473.198681 | 1.2e-7 | older edition or typo | `crates/hecke-engine/src/bin/v19_nuclear_mass.rs` |
| `AME2020_ATOMIC_MASS_At210_MEV` | 195601.766 | 195601.789682 | 1.2e-7 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_NUCLEAR_MASS_Ne20_MEV_3DP` | 18617.728 | 18617.7301527 | 1.2e-7 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_ATOMIC_MASS_Ne20_MEV_3DP_ALT2` | 18622.838 | 18622.8401422 | 1.2e-7 | last digit off | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Ar40_MEV_3DP_ALT2` | 37224.720 | 37224.7242488 | 1.1e-7 | older edition or typo | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_NUCLEAR_MASS_C12_MEV_3DP` | 11174.862 | 11174.8632509 | 1.1e-7 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_NUCLEAR_MASS_O16_MEV_3DP` | 14895.079 | 14895.0806657 | 1.1e-7 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_NUCLEAR_MASS_Mg24_MEV_3DP_ALT2` | 22335.795 | 22335.7929234 | 9.3e-8 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_ATOMIC_MASS_Cl35_MEV` | 32573.283 | 32573.2800983 | 8.9e-8 | last digit off | `computations/unified-mass-molecular.py` |
| `AME2020_NUCLEAR_MASS_F19_MEV_3DP` | 17692.300 | 17692.301535 | 8.7e-8 | last digit off | `computations/first-20-elements.py`, `computations/knot-particle-generation.py` |
| `AME2020_B_C12_MEV_6DP` | 92.161728 | 92.1617352 | 7.8e-8 | older edition or typo | `computations/delta_lambda_borromean_ascaling.py`, `computations/entanglement_binding_variants.py`, `computations/mass_at_3A_proper.py`, `computations/multi_level_jet_sum.py`, `computations/probes/adjacent_vs_full_probe.py` |
| `AME2020_ATOMIC_MASS_Si28_MEV_3DP` | 26060.344 | 26060.342107 | 7.3e-8 | last digit off | `computations/unified-mass-molecular.py` |
| `AME2020_NUCLEAR_MASS_N15_MEV` | 13968.935 | 13968.9360012 | 7.2e-8 | last digit off | `computations/knot-particle-generation.py` |
| `AME2020_ATOMIC_MASS_Na23_MEV_3DP_ALT2` | 21414.836 | 21414.834532 | 6.9e-8 | last digit off | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_C12_MEV_3DP_ALT2` | 11177.930 | 11177.9292446 | 6.8e-8 | last digit off | `computations/unified-mass-molecular.py` |
| `AME2020_ATOMIC_MASS_Fe56_MEV` | 52103.066 | 52103.0626447 | 6.4e-8 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_ATOMIC_MASS_Cr52_MEV` | 48382.277 | 48382.2738853 | 6.4e-8 | older edition or typo | `computations/generate-appendix-table-v2.py` |
| `AME2020_NUCLEAR_MASS_Fe56_MEV_3DP` | 52089.780 | 52089.776672 | 6.4e-8 | older edition or typo | `crates/hecke-engine/src/bin/v19_nuclear_mass.rs` |
| `AME2020_B_H2_MEV_8DP` | 2.22456607 | 2.2245662 | 5.8e-8 | last digit off (hand-placed) | `computations/binding_depth_stratified_knot_weighted.py`, `computations/binding_depth_stratified_selfconj.py`, `computations/deuteron_real_sdp.py` |
| `AME2020_NUCLEAR_MASS_Sn120_MEV` | 111662.639 | 111662.644757 | 5.2e-8 | older edition or typo | `crates/hecke-engine/src/bin/v19_nuclear_mass.rs` |
| `AME2020_B_H2_MEV_8DP_ALT2` | 2.22456612 | 2.2245662 | 3.6e-8 | older edition or typo | `computations/per_atom_rho_deviation.py` |
| `AME2020_ATOMIC_MASS_K39_MEV` | 36294.464 | 36294.4628497 | 3.2e-8 | last digit off | `computations/first-20-elements.py`, `computations/generate-appendix-table-v2.py`, `computations/unified-mass-molecular.py` |
| `AME2020_BA_C12_MEV_8DP` | 7.68014481 | 7.6801446 | 2.7e-8 | older edition or typo | `computations/b_over_a_evaluator.py` |
| `AME2020_NUCLEAR_MASS_He3_MEV` | 2808.39160743 | 2808.39153216 | 2.7e-8 | older edition or typo | `computations/audits/canonical_a_k_magnitude_audit.py` |
| `AME2020_NUCLEAR_MASS_Li6_MEV_6DP` | 5601.518600 | 5601.51850593 | 1.7e-8 | older edition or typo | `computations/audits/canonical_a_k_magnitude_audit.py` |
| `AME2020_NUCLEAR_MASS_He4_MEV_6DP` | 3727.379378 | 3727.37933285 | 1.2e-8 | older edition or typo | `computations/audits/canonical_a_k_magnitude_audit.py` |
| `AME2020_NUCLEAR_MASS_H2_MEV` | 1875.61294257 | 1875.6129314 | 6.0e-9 | older edition or typo | `computations/audits/canonical_a_k_magnitude_audit.py` |
| `AME2020_NUCLEAR_MASS_Pb208_MEV` | 193687.122 | 193687.12314 | 5.9e-9 | last digit off | `crates/hecke-engine/src/bin/v19_nuclear_mass.rs` |
| `AME2020_NUCLEAR_MASS_H3_MEV` | 2808.92113298 | 2808.92112313 | 3.5e-9 | older edition or typo | `computations/audits/canonical_a_k_magnitude_audit.py` |
