---
# qou-ep3y
$schema: bean/1.0.0
title: 'q-NS statement observations for owner: viscous-term sign, double viscous term, q-heat D, #quantum-pressure id collision'
status: todo
type: task
created_at: 2026-11-30T12:16:36Z
updated_at: 2026-12-22T11:21:27Z
parent: qou-qrrb
targets:
    - 'def:q-navier-stokes'
---

Sibling of qou-0nqs (nu_q). Audit §4. No edits; owner decision.

## 2026-12-22T11:21:27Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Item 1 (sign of the viscous term) settled by owner card 2026-12-22, "Add it and fix the sign" (DR-1171): in def:q-navier-stokes delta_q is minus the adjoint, so Delta_q <= 0. The same choice gives the continuity equation and Q_q their classical signs. PR follows #17180. Items 2 to 4 stay open. Also seen in review: kelvin-dispersion-derivation-steps.md writes the damping as -nu_q Delta_q d_t eta while its Delta_q f = -mu f, which is anti-damping; and sigma_q has coefficient 2 nu_q rho in the definition but nu_q rho in q-navier-stokes-archimedean.md.
