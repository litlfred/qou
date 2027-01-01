---
# qou-0ctx
$schema: bean/1.0.0
title: 'Prove or refute conj:qbeta-toroidal-harmonics-basis (continuum limit of the Habiro trefoil trace governed by toroidal harmonics P_{n-1/2}^m)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - mass-endomorphism
    - q-beta
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:qbeta-toroidal-harmonics-basis'
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rule 1). prop:qbeta-toroidal-harmonics-basis is now conj:qbeta-toroidal-harmonics-basis. Its own proof sketch said none of its three steps is proved (span of toroidal harmonics, mode projection, Liouville-Green reduction with c_4 = 2, C = -22 stated not derived) and it had no Lean. The block is not wired into the chapter manifest (c_k claims are convention-C-frame pending qou-cds1).

## Done when

A derivation of the toroidal-harmonic expansion from the Habiro trace and of the constants c_4, C, with a non-vacuous Lean statement, or a refutation; then decide wiring after qou-cds1.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: hyperbolic volume and 3-manifold invariants: route to the hyperbolic 3-space library thread (card G3).

## 2026-12-15 — hyperbolic library map, G3 hand-off (thread "Build a hyperbolic 3-space library in Lean", issue #14395)
Out of library scope (the library is the Poincare polyhedron theorem for ideal tetrahedral gluings, P1-P5). Unchanged; stays open.

_2027-01-01T20:30:00Z_ — Claimed by the QOU project thread "5₂ Kashaev: algebraic route and horn split" (b9cj drain, knot/volume/q-series lane; Carl 2027-01-01 "drain open conjectures milestons"). Settling under the owner relabelling rule of 2027-01-01 (#22398).

## 2027-01-01T21:00:00Z — settle verdict (thread "5₂ Kashaev: algebraic route and horn split", b9cj knot/q-series lane; main 0745b2f493e)
**Sort under the 2027-01-01 rule: known fact plus reading → proposition (cited) with a remark; unsupported constants dropped.** The block's only precise mathematics is Step 3: the toroidal (Legendre P^m_{n−1/2}) ODE reduces to the parabolic-cylinder (Weber) equation near a simple turning point. That is a standard Liouville–Green/Olver result (Olver, *Asymptotics and Special Functions*, Ch. 11–12), so it becomes a cited proposition. Steps 1–2 (that the Habiro trefoil-trace continuum limit is governed by toroidal harmonics, and the mode projection) are not statements with a defined object. 'Governed by' and the 'f-map order gap' have no definition, so they become a remark marked as a reading. The constants c₄ = 2, C = −22 are stated and not derived, and the c_k frame was convention C (retired). They go to the Recycle Bin and are not reintroduced. No real open question remains here, so no conjecture survives. Relabel PR pending Carl's card.

## 2027-01-01T19:56Z — relabel merged: PR #22536 (Carl tap "Open all of them"). Note: the Olver comparison equation at a simple turning point is Airy, not Weber (corrected in the PR).
