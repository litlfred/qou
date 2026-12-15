---
# qou-ihlj
$schema: bean/1.0.0
title: 'Settle conj:per-nucleon-shift-additive-linearity: prove, refute, or narrow'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - mass-theory
created_at: 2026-12-07T23:39:38Z
updated_at: 2026-12-15T19:37:55Z
parent: b9cj
---

Tracking bean for the conjecture `conj:per-nucleon-shift-additive-linearity` (folio/quantum-observable-universe/mass-theory/per-nucleon-shift-additive-linearity.ts), required by the result-completeness rule (case b: a conjecture names its tracking work). Created by thread "Drain mass-theory proofs, blocks i–p" (epic qou-hitc).

## Done when
The conjecture is proved (narrative proof plus consistent Lean), refuted, or restated on an owner card; or the owner decides to keep it open with this bean as its tracker.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).

## 2026-12-15 — proved and restated (thread "Prove the nuclear pole-order pullbacks", https://claude.ai/code/session_01Qmmkt8NtK3JQjSYfoLhf7d)
Owner card tap 19:34:20Z, "Proposition, 12Z+20N+14". The atom trace is a product over nucleons and bonds (tr_atomWord), so any valuation is affine in (Z, N) (Lean QOU.Mass.AtomTracePoleOrder). Convention D orders at q=0: P_p = P_n = -9, bonds pp 3, nn -1, pn -5, giving pole order 12Z + 20N + 14 in u; 18Z + 21N + 1 refuted (deuteron 46). Branch claude/project-thread-c5y9kw. Follow-up: rem:crystal-bases-path-a, confinement-nf-partial-proof and recomputed-low-isotope-mass-table still quote 18Z + 21N + 1 (caveats added).
