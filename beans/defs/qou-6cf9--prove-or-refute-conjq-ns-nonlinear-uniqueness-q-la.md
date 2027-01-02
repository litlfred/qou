---
# qou-6cf9
$schema: bean/1.0.0
title: 'Prove or refute conj:q-ns-nonlinear-uniqueness (q-Ladyzhenskaya bound and uniqueness for q-NS)'
status: completed
type: task
tags:
    - conjecture
    - fluid-dynamics
created_at: 2026-12-07T23:48:18Z
updated_at: 2027-01-02T11:22:00Z
parent: b9cj
targets:
    - 'prop:q-ns-nonlinear-uniqueness'
---

Tracking bean for conj:q-ns-nonlinear-uniqueness (folio/quantum-observable-universe/fluid-dynamics/p1-nonlinear-uniqueness.ts), relabelled from prop: to conj: because no Lean proof with a human semantic equivalent exists. Open: prove the q-Ladyzhenskaya inequality ||B(v)||_A <= C_q ||v||_A ||d_q v||_A and the uniqueness it feeds, or refute. Created by thread Drain fluid-dynamics and quantum-networks proofs (https://claude.ai/code/session_01Qmmkt6usaV2qRSarLvW9rh).

## Done when
The conjecture is proved (narrative + agreeing Lean, relabelled prop:) or refuted, with the block updated.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: q-fluid conjectures (card G2).

## 2027-01-02: PR 22819

prop:q-ns-nonlinear-uniqueness proves the enstrophy bound for all time and uniqueness for finitely many modes whose advection does no work. The old bounds (energy where the Sobolev norm is needed) are false: prop:modal-plain-norm-bounds-fail. Close when the PR merges; the infinite-mode case is conj:q-ns-wellposedness (qou-t28w).

## Summary of Changes

PR 22819 merged 2027-01-02T11:19:51Z. The finite-mode statement is proved; the old bounds are disproved.
