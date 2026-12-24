---
name: accuracy-gap-campaign-2026-12-04
description: 2026-12-04 accuracy/beta campaign lead: ranked gap table PR 11266, epic qou-2tzh; composite beta error is 99% binding difference; scorecard beta row on wrong binding model
metadata:
  type: project
  modified: 2026-12-04T09:42:27.640Z
---
- Lead thread cmsg_011bkBLBMGfXd4kzKFRJBWKuYChEsCWhmuyd3iUVSAApY7, branch claude/project-thread-0y7yza, PR #11266, issue #11265, epic qou-2tzh (parent qou-10v9). Audit docs/audits/2026-12-04-accuracy-gap-campaign.md.
- Probe computations/probes/composite_beta_error_split: 1009 beta- transitions, Q=Q_n+B(Z+1)-B(Z). Q_n <1 % of squared error. Scorecard row 59.9 % uses B_3d_beta (lattice Coulomb); production B_pred gives 175.9 % (bean qou-isow). Diagnostic shapes: asym +14, pairing -9.2/sqrtA, const +3 MeV (qou-ymc9) -> 43 %.
- Ranking: (1) strong deficit x1.29 (h1e0/brng) (2) asym+pairing (o16c/r6r0; PR 11262 gets beta to 68 %) (3) shell jn4w (4) free-n Q_beta x2.40 = y3 x1.76 * scale x1.37 (5) g_A/V_ud unassigned, shared G with mu_p/mu_n (6) m_mu held (7) Gap A (8) 533j/alds (9) page fixes qou-isow, qou-ewhv. m_tau/m_e and alpha are measurement-limited (error-attribution thread, issue #11256).
- PR 11248 (Rust constants) moves no Python number.
- Card pending: rescore beta row / replace ACCURACY section 5.1. See [[binding-error-anatomy]], [[bound-neutron-qbeta-budget]].
