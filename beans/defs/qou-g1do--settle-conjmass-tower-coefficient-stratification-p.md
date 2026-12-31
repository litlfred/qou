---
# qou-g1do
$schema: bean/1.0.0
title: 'Settle conj:mass-tower-coefficient-stratification: prove, refute, or narrow'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - mass-theory
created_at: 2026-12-07T23:39:38Z
updated_at: 2026-12-31T15:48:36Z
parent: b9cj
targets:
    - 'conj:mass-tower-coefficient-stratification'
---

Tracking bean for the conjecture `conj:mass-tower-coefficient-stratification` (folio/quantum-observable-universe/mass-theory/mass-tower-coefficient-stratification.ts), required by the result-completeness rule (case b: a conjecture names its tracking work). Created by thread "Drain mass-theory proofs, blocks i–p" (epic qou-hitc).

## Done when
The conjecture is proved (narrative proof plus consistent Lean), refuted, or restated on an owner card; or the owner decides to keep it open with this bean as its tracker.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — not a finite check (owner card "Both of those"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Read for the "finite ones first" pass and found it is not finite as it stands: the statement rests on objects with no derivation on main (the coefficients are extracted or interpreted, not defined from the trace), so there is nothing exact to compute until those are defined. Left todo; no narrowing made without the owner.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

COMPLETED (settled by narrowing; it is no longer an open conjecture). Verified on origin/main 8238b4b1a4: PR #21218 (commit ce681fb75e0, 2026-12-28) replaced conj:mass-tower-coefficient-stratification with prop:mass-tower-coefficient-stratification (renamedFrom the conj label, lean validation leanok). File: folio/meqou-standard-model/mass-archimedean-realisation/mass-tower-coefficient-stratification.ts. The proposition proves that the curvature-rank mass puts each coefficient α_k in one stratum (item 1), and that it does not force their values, since every sequence occurs (item 2). The forcing half of the old conjecture is thereby refuted, which settles the bean's 'prove, refute, or narrow'.
