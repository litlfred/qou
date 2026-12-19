---
# qou-8jld
$schema: bean/1.0.0
title: 'Prove or refute conj:heavy-quark-yukawa-boundary-locks'
status: in-progress
type: task
priority: normal
tags:
    - conjecture
    - result-completeness
    - sm-26
created_at: 2026-12-18T18:30:00Z
updated_at: 2026-12-19T06:05:00Z
parent: qou-8lxd
---

Tracking bean for conj:heavy-quark-yukawa-boundary-locks (folio/quantum-observable-universe/observations/heavy-quark-yukawa-boundary-locks.ts), added for result-completeness case (b) on PR #15446 (finding `structural|conjecture-untracked`). The conjecture is the hypothesis behind the Conditional heavy-quark and down-sector rows 25 and 26 of the Standard Model ledger: the Yukawa boundary locks with one q-Clebsch g = -q^(±4)[3]_q (y_t = g_U, y_b = y_tau, y_mu = -g y_s, y_d = -g y_e, y_b^2 y_c = g^2 y_s^2 y_t). Lean: class `QOU.StandardModel.QuarkMassConditionalConjectures.HeavyQuarkYukawaBoundaryLocks` (no instance).

## Done when

The conjecture is proved here (narrative + Lean instance or theorem + agreement pass), cited as proved elsewhere (provedIn + Lean bean), refuted, or retired to fsh-guts with the owner's consent. A proof would make m_t, m_c, m_b, m_s and m_d Derived up to the running; a counterexample would remove them.

## 2026-12-19 claimed (thread "Finish flavour mass PRs", session_0151ZZJyiRTckgRP7mWhuznd)
First step: derive the value of the q-Clebsch, not the locks. Hypothesis tested: g is the B−L generator of U_q(sl4) on the fundamental, made q-traceless with the quantum-trace weights q^{2ρ} = (q³, q, q⁻¹, q⁻³), with the lepton at an end of the weight chain. Branch claude/qclebsch-q-traceless-2026-12-19.

## 2026-12-19 result 1
The value g = -q^{±4}[3]_q is forced by q-tracelessness (quantum trace, weights q^{2rho} = (q^3, q, q^-1, q^-3)) of diag(1,1,1,lambda) or diag(lambda,1,1,1): QOU/StandardModel/QTracelessBLClebsch.lean (propext, Quot.sound), audit docs/audits/2026-12-19-q-clebsch-q-traceless-bl.md, branch claude/qclebsch-q-traceless-2026-12-19 (PR offered to owner on a card). A middle slot gives -(q^2+q^-2+q^-4), also -3 at q=1. Still open: why an end slot; why the B-L weight is the Clebsch (second-generation 15/45 coupling); the locks themselves. Also found main's QuarkMassConditionalConjectures.lean did not compile (stale field name); fixed in PR #15842.
