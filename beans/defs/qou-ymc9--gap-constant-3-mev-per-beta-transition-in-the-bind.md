---
# qou-ymc9
$schema: bean/1.0.0
title: 'GAP: constant ~+3 MeV per beta- transition in the binding-difference residual'
status: todo
type: task
priority: normal
tags:
    - compute-accuracy
created_at: 2026-12-04T09:40:22Z
updated_at: 2026-12-15T11:57:50Z
parent: qou-2tzh
---

Diagnostic regression of the composite beta- dDB residual (1009 transitions, production B_pred) on asymmetry, pairing and Coulomb shape differences leaves a constant +3.0 MeV per transition (asym +14.0, pairing -9.2/sqrt(A), Coulomb ~0). A per-conversion constant is what a strong part that treats pn and like-nucleon edges differently (like edge = 0.788 x pn) would give. Preregister: compute the model's own change in strong part per n->p conversion at fixed A, split into edge/face/tet/hinge pieces, before comparing. Coefficients are comparison only.

## 2026-12-05 — preregistered per-piece test (light-nucleus β thread)

Preregistered per-piece test is negative (scope a). The +3 MeV constant comes from the |N−Z| cusp of the face/tetra mixed-simplex counts under p_pref-first placement. Audit: docs/audits/2026-12-05-beta-conversion-strong-split.md. Status stays todo: the cusp is identified, not removed.

## 2026-12-15 — reconciled (milestone drain round 2, qou-sfms, batch decay-mass-errors)
Checked against origin/main: not completed and not superseded. Where this bean's last progress came from a batch PR closed unmerged (2026-11-20 triage, #8531, or the 2026-11-29 reset), its Lean files and probes are not on main (checked by path). Stays todo. Grouped under drain theme T3-binding-decay-residuals (theme cards in /mnt/project-files/milestone-drain-2026-12-15/batch-decay-mass-errors-cards/).
