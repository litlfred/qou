---
# qou-k0za
$schema: bean/1.0.0
title: 'GAP: bulk gap at the one-density Coulomb radius is not one vertex class (g_v -0.99, g_s +2.47 MeV)'
status: todo
type: task
priority: normal
created_at: 2026-12-14T21:08:59Z
updated_at: 2026-12-27T10:50:00Z
parent: qou-2tzh
---

T10: under r0 = c_fcc lambda_pi the arm_4 binding gap is g_v = -0.987 +- 0.011, g_s = +2.47 +- 0.06 MeV (AME comparison only). a_vol = 14.76 splits exactly into b_pair 4.489, b_like 1.769, w_face 5.326, w_tet 1.577, w_hinge 0.484, oct 1.115; no class or half-class within 2 se. Volume and surface must move together (ratio 2.3x a uniform rescale). Bulk-share sibling (thread 'Work the open-problem attack strategies', BulkBondPortHalving) informed. PR #14257, computations/probes/heavy_overbinding_macroscopic/ (PREREGISTRATION.md, RESULTS.md). Thread 'Pinpoint outstanding decay, binding and mass errors', 2026-12-14. Owner card 21:05Z 'Both: file beans, then stiffness'.

## 2026-12-15 — reconciled (milestone drain round 2, thread "Probe lattice stiffness and anisotropy")
Checked against main 129211883. Status unchanged (todo). Live work: PR #14430 (open) probes the bulk terms on the site-sum geometry. Grouped under Theme C (Coulomb radius and shape).

## 2026-12-26/27 — heavy binding, owner-chosen routes all scope (a) negative (PR 19850, branch claude/project-thread-562le5)
Each was preregistered before running. Wulff edges/corners give +3.3·A^(1/3) MeV extra binding, not the cost (`wulff_edge_energy/`). The pooled-port cap is excluded by the Fréchet bound (owner: record as closed). The TV log bridge at spin 1: face −1.01 × bond, tet 0.43, hinge 9× (`tv_log_bridge/`). The open-shell Wigner premise has the wrong sign (Spearman +0.24; median 0.556 → 1.285 %) (`wigner_open_shell/`). Spin ½ with a third strand: face −2.99, Z(tet) < 0 (`tv_half_spin_bridge/`). A sibling (PR 20388) finds that one face-weight change cannot carry both gaps; only the hinge fits, and it would need tripling. Heavy signed median dB is still +16 MeV (A 151–208) and +30 MeV (A > 208). No derived route is left in this thread. Stays todo: the gap is open.
