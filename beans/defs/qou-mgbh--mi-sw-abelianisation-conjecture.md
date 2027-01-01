---
# qou-mgbh
$schema: bean/1.0.0
title: Prove or refute conj:mi-sw-abelianisation (multiplicative integral on the exceptional divisor abelianises to a prolonged SW period under a Cartan hypothesis)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - brings-surface
created_at: 2026-12-11T19:00:00Z
updated_at: 2026-12-28T07:33:51Z
parent: b9cj
---

Result-completeness drain vol3, 2026-12-11 (owner standing rule 2026-12-11, rule 1). prop:mi-sw-abelianisation is now conj:mi-sw-abelianisation. The proof sketch reduces the claim to Step 2: for Cartan-valued data, Yekutieli's nonabelian multiplicative surface integral becomes the exponential of an ordinary integral, and its Killing-form norm on the n-jet component equals the absolute value of the prolonged SW period over a pole-enclosing cycle. Neither the commuting-case reduction nor the norm identity is proved, and the Lean declaration mi_sw_abelianisation projects a class field equal to the conclusion.

## Done when

Either a proof of the commuting-case reduction for the multiplicative integral (with a precise definition of the J^n Killing-form norm) and the norm identity, with a non-vacuous Lean statement, or a counterexample; then restore a proposition or record the refutation.

## Fill-lean 2026-12-11 (qou PR #13693, branch claude/fill-lean-E-2026-12-11)

RESEARCH: Yekutieli's multiplicative integral is not defined in Lean/Mathlib; the J^n Killing-form norm is not defined precisely. Needs definitions first (owner card).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

2026-12-22 (thread "Complete the lifting and climax-volume results"): `conj:mi-sw-abelianisation` is restated on branch `claude/project-thread-r08moh` (owner card, "Compare the group elements"): the integral equals exp(a_D^(n) H). Proved for the path-ordered integral around a circle, granted the Cartan hypothesis (`tendsto_orderedProd_circle`). Open: the Cartan hypothesis, the surface-ordered to path-ordered limit, the jet prolongation step.



## 2026-12-28 07:34Z: litlfred/qou#21181 merged at 07:33Z
Closed.
