---
# qou-f7lt
$schema: bean/1.0.0
title: 'b9cj lot: q-NS conjectures (nu_q / fluid worker) - triage and P/R work'
status: in-progress
type: task
priority: normal
created_at: 2027-01-01T03:45:00Z
updated_at: 2027-01-01T03:45:00Z
parent: qou-cj90
targets:
    - 'conj:critical-exponent'
    - 'conj:universality'
    - 'conj:q-aubin-lions'
    - 'conj:vorticity-lower-bound'
    - 'conj:q-ns-nonlinear-uniqueness'
    - 'conj:q-bkm'
    - 'conj:q-ns-wellposedness'
    - 'conj:helicity-conservation'
    - 'conj:ns-kummer-specialisation'
    - 'conj:ns-obstruction-computation'
    - 'conj:ns-obstruction-tower'
    - 'conj:qou-obstruction-reduction'
---

CLAIMED by session_01EucfRm6SxmV46zcaaJMjVb (nu_q / fluid worker), assigned by swarm manager #2 (session_01EucfRmMzrEARLFNgZfhwsQ). Owner 2027-01-01, verbatim: "then drain math conjecture backlog".

Triage 2027-01-01, sent to the manager:
- D: qou-obstruction-reduction (Lean proof conditional on conj:wigner-axiom); ns-kummer-specialisation (Kummer sequence + Poincare-Hopf).
- R: ns-obstruction-computation, ns-obstruction-tower (the equivalences restate their hypotheses; the true content is H^2 = 0 on a curve); universality (v0 = 0 gives Omega_max = 0, so alpha is not data-independent; restrict to divergent data).
- S(+D): helicity-conservation (Moreau-Moffatt, Moffatt-Ricca; Gamma^(q) is an identification; Lean ref broken).
- B: q-ns-nonlinear-uniqueness, q-ns-wellposedness (q > 1), q-bkm, critical-exponent, q-aubin-lions (no solution theory / no uniform compactness).
- X: vorticity-lower-bound (classical 3D Euler blow-up).
General: the Lean for q-bkm, q-ns-nonlinear-uniqueness and universality is a Context class whose fields are the conclusion, so it is vacuous.
Beans on open conjectures stay open. No kind or wording change without an owner card.
