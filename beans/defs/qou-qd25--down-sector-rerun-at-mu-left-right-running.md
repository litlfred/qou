---
# qou-qd25
$schema: bean/1.0.0
title: 'Heavy-quark producer: run b-tau at M_U with a left-right stage and k_R free (follow-up of #15476)'
status: todo
type: task
tags:
    - quark-mass
    - producer
    - filed-2026-12-25
created_at: 2026-12-25T14:31:14Z
updated_at: 2026-12-25T14:31:14Z
parent: qou-0uga
---

PR #15476 put b-tau at M_U = Lambda_EWB, but computations/standard_model/heavy_quark_unification_rg_probe.py still runs SM-only up to Lambda_EWB, hard-codes k_R = 14, seeds alpha_s thresholds at (3/4)m_tau and (12/5)m_tau with no derivation, has a mismatched LR B-L slope, and uses the mixed classical charm lock instead of the premise-B norm form.

An analysis re-run (project files A3-rerun.md, script A3-down-sector-at-MU.py) imposed b-tau, GJ and the norm charm lock at M_U, ran left-right (b = (7/5, -7/3, -7), b_BL = 7) to M_R(k_R), then SM with N_H = 2, for k_R = 1..21 and four GJ arms. For k_R = 12-16: m_b(m_b) 5.55-5.60 GeV for every arm; m_s 91/141/139/210 MeV and m_d 9.2/6.0/6.1/4.0 MeV for q^{+4}[3], 3, norm [3], q^{-4}[3]; m_c 1.26-1.38 GeV for the classical and norm arms. QOU gives no LR Yukawa betas (two conventions shown, under 1% apart). selected = none.

To do: decide (owner) whether the producer adopts the M_U/LR stage; give QOU LR Yukawa betas; derive or name the alpha_s seeds. Comparison only: m_b is 32-40% above PDG in every arm.
