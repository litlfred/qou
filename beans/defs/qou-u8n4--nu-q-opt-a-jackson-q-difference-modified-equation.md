---
# qou-u8n4
$schema: bean/1.0.0
title: 'nu_q opt A: Jackson q-difference modified-equation (numerical viscosity 1/2 hbar_q x v)'
status: completed
type: task
created_at: 2026-11-30T12:16:35Z
updated_at: 2026-12-11T18:50:00Z
parent: qou-qrrb
---

Sibling of qou-0nqs (nu_q). Audit §3 A, probe C4. One probe; record the chart in which xv=1, if any.

## Result (2026-11-30, child session of session_01EucfRm6SxmV46zcaaJMjVb)
- Induced viscosity of a backward Jackson advection term + forward Euler: nu_A = 1/2 hbar_q * w * (1 - C), w = v/x (log-chart speed), C = w dt/hbar_q (exact Warming-Hyett leading order, probe E3).
- No corpus chart makes w = 1 (scope a). def:categorical-q-connection has no difference quotient (zero truncation). The corpus Jackson is FORWARD: nu = -1/2 (q-1) w (anti-diffusive for w>0; q * hbar_q/2 upwind). Spectral ladder [k]_q and C=1 give nu = 0 exactly.
- Memo docs/audits/2026-11-30-qns-nu-q-route-a-jackson-modified-equation.md; probe computations/qns_jackson_modified_equation_probe.py (E1-E5 PASS); Lean QOU/FluidDynamics/JacksonTruncation.lean (0 sorry).
- Awaiting parent/owner review; not completed until the PR is reviewed.

2026-11-30T17:40Z: route A done (PR #10497, JacksonTruncation.lean). nu_A = 1/2 hbar_q w(1-C), state-dependent; corpus forward Jackson anti-diffusive; connection gives 0.
- 2026-12-11: PR #10497 merged by the owner (main 9be26db4ea). Closed by hand: close-merged-pr-beans.py needs gh GraphQL, which this sandbox refuses.
