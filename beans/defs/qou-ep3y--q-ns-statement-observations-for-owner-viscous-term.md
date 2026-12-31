---
# qou-ep3y
$schema: bean/1.0.0
title: 'q-NS statement observations for owner: viscous-term sign, double viscous term, q-heat D, #quantum-pressure id collision'
status: todo
type: task
created_at: 2026-11-30T12:16:36Z
updated_at: 2026-12-31T18:30:00Z
parent: qou-qrrb
targets:
    - 'def:q-navier-stokes'
---

Sibling of qou-0nqs (nu_q). Audit §4. No edits; owner decision.

## 2026-12-22T11:21:27Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Item 1 (sign of the viscous term) settled by owner card 2026-12-22, "Add it and fix the sign" (DR-1171): in def:q-navier-stokes delta_q is minus the adjoint, so Delta_q <= 0. The same choice gives the continuity equation and Q_q their classical signs. PR follows #17180. Items 2 to 4 stay open. Also seen in review: kelvin-dispersion-derivation-steps.md writes the damping as -nu_q Delta_q d_t eta while its Delta_q f = -mu f, which is anti-damping; and sigma_q has coefficient 2 nu_q rho in the definition but nu_q rho in q-navier-stokes-archimedean.md.

2026-12-31 (session_01EucfRm6SxmV46zcaaJMjVb, qou-lpep sweep, verified on origin/main f5c90ea0fc): item 1 settled (owner card 2026-12-22, #17325). Item 3 settled by #15427 (merge f277b4409): def:q-heat-equation says t = t_P s, coefficient 1, not the Nelson diffusion. Item 4 settled: def:q-navier-stokes names Q_q "Madelung quantum potential" (link rem:madelung-fluid), and only the thermodynamic P_q uses #quantum-pressure. STILL OPEN, item 2: def:q-navier-stokes keeps both 1/2 hbar_q Delta_q v and rho^-1 delta_q sigma_q with sigma_q = hbar_q rho (d_q v + (d_q v)^dagger - 2/3 (delta_q v) id). For constant rho the second is a viscous term of coefficient hbar_q, so the total is not nu_q = hbar_q/2 unless one term goes. Relevant to N75 (PR #22245). Owner question sent to swarm manager #2. Not closed.
