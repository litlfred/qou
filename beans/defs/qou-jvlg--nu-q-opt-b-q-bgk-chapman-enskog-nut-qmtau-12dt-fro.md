---
# qou-jvlg
$schema: bean/1.0.0
title: 'nu_q opt B: q-BGK Chapman-Enskog nu=(T_q/m)(tau-1/2)dt from q-PV=NT'
status: completed
type: task
priority: normal
created_at: 2026-11-30T12:16:35Z
updated_at: 2026-11-30T17:40:00Z
parent: qou-qrrb
blocked_by:
    - qou-s7gn
---

Sibling of qou-0nqs (nu_q). Audit §3 B/B'. Owner pointer 'maybe q-PV=nRT'. Check whether tau=dt is forced by 'temperature is the Reeb tick rate'; d-dependence check (B').

## Progress 2026-11-30 (session_01EucfRpUXqZL9SqEvsftZap, child of session_01EucfRm6SxmV46zcaaJMjVb)
Draft PR #10499, branch claude/nu-q-route-b-star-2026-11-30 (head ffaecd86a). Memo docs/audits/2026-11-30-qns-nu-q-route-b-star.md;
probe computations/qns_nu_q_route_b_star_probe.py (K1-K15 PASS, symbolic); Lean QOU/FluidDynamics/HeckeStochasticTick.lean (0 sorry).
Result, scope (a): the 1/2 is the fair coin p_-(1) of prop:hecke-markov-transition (every clock gives g(1)=1/2); no clock gives hbar_q/2 exactly
(closest gaps (q-1)^2/(2q(q^2+1))). tau != dt. Pre-registered (q-1)^2 hunt: no hit (requirement <S>=(q^2+1)/2 on the unproved anomaly term recorded).
Mass ("Let B* decide"): m_PV = m_Nelson forces dt=1/(2g), m = hbar_q/(4g^2 dx^2) -> hbar_q at q->1 (dx=1); m=1 only in an inconsistent branch (warned).
Owner "do all" (12:46Z): (iv) -> child session_01EucfRn1kiBwRDhYd5QQjgD; O1-O3 drafts -> child session_01EucfRq47BhuccMgVB6T4G3. Open: dx unforced; (iv).

2026-11-30T17:40Z: route B* done and merged (#10499 merge 3cab5f16f, #10501 9ce2f7ad7). Value g(q), g(1)=1/2; on d-dim lattice nu=D acts on j=rho u; m -> hbar_q (never 1). Item (iv) closed as negative (owner). qou-0nqs stays open.
