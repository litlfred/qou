---
# qou-ep3y
$schema: bean/1.0.0
title: 'q-NS statement observations for owner: viscous-term sign, double viscous term, q-heat D, #quantum-pressure id collision'
status: completed
type: task
created_at: 2026-11-30T12:16:36Z
updated_at: 2026-12-31T23:45:00Z
parent: qou-qrrb
targets:
    - 'def:q-navier-stokes'
---

Sibling of qou-0nqs (nu_q). Audit §4. No edits; owner decision.

## 2026-12-22T11:21:27Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Item 1 (sign of the viscous term) settled by owner card 2026-12-22, "Add it and fix the sign" (DR-1171): in def:q-navier-stokes delta_q is minus the adjoint, so Delta_q <= 0. The same choice gives the continuity equation and Q_q their classical signs. PR follows #17180. Items 2 to 4 stay open. Also seen in review: kelvin-dispersion-derivation-steps.md writes the damping as -nu_q Delta_q d_t eta while its Delta_q f = -mu f, which is anti-damping; and sigma_q has coefficient 2 nu_q rho in the definition but nu_q rho in q-navier-stokes-archimedean.md.

2026-12-31 (session_01EucfRm6SxmV46zcaaJMjVb, qou-lpep sweep, verified on origin/main f5c90ea0fc): item 1 settled (owner card 2026-12-22, #17325). Item 3 settled by #15427 (merge f277b4409): def:q-heat-equation says t = t_P s, coefficient 1, not the Nelson diffusion. Item 4 settled: def:q-navier-stokes names Q_q "Madelung quantum potential" (link rem:madelung-fluid), and only the thermodynamic P_q uses #quantum-pressure. STILL OPEN, item 2: def:q-navier-stokes keeps both 1/2 hbar_q Delta_q v and rho^-1 delta_q sigma_q with sigma_q = hbar_q rho (d_q v + (d_q v)^dagger - 2/3 (delta_q v) id). For constant rho the second is a viscous term of coefficient hbar_q, so the total is not nu_q = hbar_q/2 unless one term goes. Relevant to N75 (PR #22245). Owner question sent to swarm manager #2. Not closed.

2026-12-31T23:10Z (session_01EucfRm6SxmV46zcaaJMjVb): item 2 EXACT CHECK (owner "A Check first, then a fix"). Probe computations/probes/qns_viscous_terms/qns_viscous_terms_probe.py, pre-registered at c4d71720ab, branch claude/nu-q-viscous-terms-check-2026-12-31, V1-V5 PASS. With Delta_q = vector Laplacian (owner sign), constant rho, div v = 0: the definition sums to 3 nu_q lap v (double counting). The Archimedean remark carries stress coefficient nu_q rho, so 2 nu_q there. sigma_q in Omega^2 is ill-typed (V4). Lean has the scalar nu_q only. No downstream block uses sigma_q; all use nu_q Delta_q v. Fix options sent to swarm manager #2 for a card; recommended: one term nu_q Delta_q v, sigma_q out of the definition, Archimedean keeps the stress with a reduction sentence.

2026-12-31T23:45Z (session_01EucfRm6SxmV46zcaaJMjVb): COMPLETED. Item 2 is resolved by PR #22295 (merge 0c3f2fe4849309c5519530800e4cdcbfc828fa51), owner taps "A One term (Recommended)" and "A Say where it holds (Recommended)": def:q-navier-stokes keeps one viscous term nu_q Delta_q v, and sigma_q is moved to fsh-guts retired-text/q-navier-stokes-viscous-terms-2026-12-31. rem:q-navier-stokes-archimedean keeps the stress form (coefficient nu_q rho), with the sentence: equal to nu_q Delta_q v in flat coordinates at constant rho and zero divergence; on the curved state bundle it differs by curvature terms. Items 1, 3 and 4 were settled earlier (see above). All four items are done.
