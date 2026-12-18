---
# qou-m1js
$schema: bean/1.0.0
title: 'Doob transform of the W_lambda bond transfer matrix: spectral gap as correlation length for the binding connected part'
status: todo
type: task
priority: normal
created_at: 2026-12-04T09:19:02Z
updated_at: 2026-12-14T23:38:51Z
parent: qou-10v9
---

From the Markov-lens survey §6 (PR #11253). The W_lambda bond transfer matrix of docs/audits/2026-07-11-wlambda-transfer-matrix-connected-part.md is positive; its Doob transform is the TL-Bratteli walk. Conditional lead: does the chain's spectral gap bound the connected (extensive) part of tr(prod T_b)? Preregister before any compute; no anchor input. Tier: Conditional.

## 2026-12-04 — bulk deficit is per-contact (PR #11260, issue #11259)
Above A=40 the residual is 0.567–0.573 MeV per uncapped FCC contact (2484 rows, preregistered). Volume-like with surface (m_V 3.86, m_S 6.82). Port-capped edges saturate, so production lacks edge surface energy. w/b_pair 0.2486 ≈ 1/4 flagged, not adopted. Open: derive a per-contact weight not consumed by the strand-pair cap (sl_3 web). qou-m1js spectral gap gives no size (scope a).
