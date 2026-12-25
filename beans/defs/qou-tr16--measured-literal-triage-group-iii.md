---
# qou-tr16
$schema: bean/1.0.0
title: 'Measured-literal triage: 133 files feed undeclared measured values into predictions (31 tier 1)'
status: todo
type: task
priority: high
tags:
    - fit-audit-2026-12-25
    - antigravity-swarm
created_at: 2026-12-25T16:08:12Z
updated_at: 2026-12-25T18:10:09Z
parent: qou-myts
---
Triage of the warn-only measured-literal audit (PR #19316). Full table: /mnt/project-files/ntable-fit-audit-2026-12-25/triage-216.md (project files). Groups: I declared (Cal_e, Cal_q, Cal_pi, F26/F27 External input) 63 files; II comparison only 20; III undeclared measured value inside a predicted number 133 (tier 1: 31, tier 2: 45, tier 3: 57). No number or row changed.

Group III top five:
1. f20_borromean_pion_cloud_and_recoil_bridge L567: SELECT, r4_eliminated decided by CODATA-required dG (F20, reopened in #19344).
2. n47_fcc_two_pion_and_touching_bag L376: CODATA dG_req multiplies C_pi; N47 row quotes this bracket.
3. ftable_master_frontier L352: PDG M_Z into eval_patch (#19006 capstone).
4. f11_premise_b_bar_even_yukawa L387: PDG m_c excludes bar-broken arms at >100 sigma (selection by measurement; F11 retired).
5. ntable_tier2_n12_boson_swap_audit L330-371: v from G_F, PDG M_W, M_Z give m_H benchmarks in a '0 fitted parameters' probe.

Rows touched (antigravity swarm): N12, N20/F5, N28/F26, N44/N47/F4, N47/F20, N64/F4, N70/N47, F1/F4/F5, F2/F6/F19, F6/F10 (CODATA M_Pl read from comparison dict with comment 'zero F26 tags!', evades ratchet), F11, F20, F22, F23, F25, F27, F30, F-table master.
Before closing an item as comparison-only, check which arm the published row uses (AME-Q half-life and PDG-alpha probes carry a measured arm next to the QOU arm).

2026-12-25 hand-check of all 31 tier-1 files (table: /mnt/project-files/ntable-fit-audit-2026-12-25/tier1-handcheck.md): 22 confirmed, 6 partial, 3 cleared.
- Cleared (published arm is QOU, measured only in benchmark arms): mucap, neutron_beta_correlations, radiative_pion.
- Partial: ftable_master_frontier, F11 premise-B, n12_partition, F1/F4/F5 (ACC:840 rests on an alpha^-1(M_Z)=127.64 literal nothing on main computes), F6/F10 M_Pl, 2548-atlas.
- Confirmed, proposed relabel ('uses measured X'): F20 #1; F22 #8, #9 (ACC:472); F25 #10, #18, #24, #25; F23 #11, #19, #23, #26, #27, #28, #30, #31 (ACC:520); ACC:786 GTGR is the Nakayama-Galeao-Krmpotic 1982 empirical law, labelled Zero-fit.
- Confirmed, proposed swap to a QOU value on main: N47 (drop the CODATA-dG-dressed arm), N12 (QOU v and Form-C alpha), N44 (m_p for (m_p+m_n)/2), F4 (QOU m_t 172.5135 GeV), F27 (Reeb-Coester B_d for AME B_d), F25 (Cloudy-Bag g_A).
- F27 '2 probes' undercounts; Cloudy-Bag rows should read Conditional on F20.
Owner card posted; NO repo change until Carl taps. Comparison-dict evasion now a warn finding (EVADE) in #19316.

2026-12-25 hand-check of the other 102 files (tiers 2-3; table /mnt/project-files/ntable-fit-audit-2026-12-25/tier23-handcheck.md): 36 confirmed, 11 confirmed-minor (CODATA alpha or small PDG mass), 27 confirmed-declared (declared row input under a zero-fit label), 16 partial, 12 cleared.
- Paper tables: strong_coupling_upward (PDG m_c, m_b thresholds in alpha_s) and strong_cp_su3 (m_tau 1.77686 in delta-theta-bar under '0 fitted'); 2 partial.
- One scorecard change would relabel 27+ files: scripts/generate-accuracy-scorecard.py _EXTERNAL_F_TAGS covers only F26/F27; add F22/F23/F25/F30 (now External input).
- Selection by match flagged only: #38, #61, #71, #75, #85.
- Owners: F22 lineage (no QOU M_Z on main), F2/F6 PDG couplings, AME S_n, lattice T_c, m_pi0/eta, Gamma_ee.
No repo change; waiting on the owner's card for the tier-1 set.

14 NEW measured-literal findings on main (probes added after the baseline; left visible, baseline not grown):
- PR #19284 (antigravity wave12 muon/N34/qk25/4-fermion/Cal_q): gauge_yukawa_four_fermion_closure, muon_gap_borel_pade_and_hvp_scheme, muon_proton_gap_triangulation_and_radiative, proton_alpha_radiative_stability_and_triangulation_lock, proton_free_end_to_end_mass_ladder
- PR #19314 (antigravity wave13 F7/F4/qd25/F11r/N28ct): muon_qed_ew_and_figure_eight_framing, n28_linearized_graviton_dispersion_and_ct, n5_koide_s3_circulant_and_radiative_stability, qou_qd25_down_sector_lr_running, qtower_sduality_and_saddle_amplitude
- PR #19323 (antigravity wave14 N18/N32/optionA/F6/N70): down_sector_optionA_threshold_ckm, n70_bring_tower_ceiling_and_majorana_parity
- PR #19362 (antigravity wave15 N28/N47/N12/F9/BBN): f9_ckm_unitarity_triangle_and_fcnc
- PR #19330 (Claude dn2m thread): dn2m_stage19_c1bp_qbeta
Owner cards posted 2026-12-25 ~16:55Z: tier-2/3 labels (extend _EXTERNAL_F_TAGS to F22/F23/F25/F30 + relabel the rest) and the five selection-by-miss files (#38, #61, #71, #75, #85; /mnt/project-files/ntable-fit-audit-2026-12-25/selection-by-miss-five.md).

Owner taps 2026-12-25 17:25-17:28Z, all applied in ready PRs (Anti-gravity merges):
- #19436 tier-1: 16 relabelled, 6 inputs swapped (BBN Y_p 0.24417 -> 0.24103; Higgs CW range shifts; wave-20 arm C 2.912 -> 2.231 %; N47 pure arms only).
- #19461 scorecard _EXTERNAL_F_TAGS += F22/F23/F25/F30 (20 rows), 28 rows + 35 probes relabelled. No number change.
- #19462 structural arms: rotational bands arm A, polarizabilities R_Bor (Conditional on F20) + Form-C alpha, alpha_s pure-q0 thresholds (0.11586), CKM unframed arm (V_ub 0.003425). Triton arm: owner card (A1 conjecture vs A3 full).
Swarm: rebase on these before re-scoring these rows.
