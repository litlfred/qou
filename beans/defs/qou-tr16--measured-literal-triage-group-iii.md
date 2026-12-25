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
updated_at: 2026-12-25T16:08:12Z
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
