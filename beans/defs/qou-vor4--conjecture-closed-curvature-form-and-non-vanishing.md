---
# qou-vor4
$schema: bean/1.0.0
title: 'Conjecture: closed curvature form and non-vanishing of d_q squared'
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:28:48Z
updated_at: 2026-12-22T13:09:53Z
parent: qou-u3jb
---

Block conj:categorical-dq-squared-curvature. Would prove it: show that the two surviving terms of the proved expansion of d_q^2 alpha through pi_V d alpha (QOU.QExtDeriv.dq_comp_dq) combine into q^-1(1-q^-1) omega_V wedge_q [xi, alpha] with omega_V = d Theta_A, using pi_V = Theta_A wedge iota_xi and Cartan's formula; the converse (vanishing only for q = 1 or [xi, alpha] = 0) additionally needs injectivity of omega_V wedge_q (related Lean work item qou-bgxl). Would refute it: a contact model and form alpha where the two terms do not combine into that single curvature term.

## 2026-12-22T09:52Z thread "Drain the exposition backlog lane"

Claimed with qou-pbgp, qou-1byl, qou-m3ui, qou-fps7 (one Lean batch). Statement changes go to an owner card first.

## 2026-12-22T10:20Z thread "Drain the exposition backlog lane"

Proved in Lean and restated as a result in PR #17149 (issue #17141, owner card 2026-12-22 'Open one PR with all seven', DR-1162). Close when it merges.

## 2026-12-22T13:09Z thread "Drain the exposition backlog lane"

Settled on main: PR #17149 merged 2026-12-22 (b1a81f4928) with the owner's OK. The conjecture is now a proved result with statement, narrative proof, Lean (compiled, no sorry, standard axioms) and an independent agreement review. Issue #17141, decision record DR-1172.
