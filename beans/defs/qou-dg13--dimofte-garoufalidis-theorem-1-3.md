---
# qou-dg13
$schema: bean/1.0.0
title: 'Dimofte-Garoufalidis 1202.6268 Theorem 1.3: the one-loop invariant does not depend on the choices'
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-result
    - stabilization
created_at: 2026-12-24T05:05:00Z
updated_at: 2026-12-24T07:40:18Z
parent: qou-sfms
---

Claimed by the thread "Prove cited quantum-group results in Lean" (lane R5-N1). Claim id
`arxiv-1202.6268v2#theorem:1.3`. The invariant of an ideal triangulation of a one-cusped manifold, up to sign, does
not depend on the quad type, the omitted edge, the meridian loop and the combinatorial flattening.

The last part needs the symplectic property of the Neumann-Zagier matrices: rows isotropic and of full rank. Both are
to be proved for the gluings of `QOU.Core.IdealGluingCombinatorics`. PR 18590 (qou-wu04) proves the related symplectic
relation for tangent vectors; this work does not depend on it. No scored value uses the theorem.

## Done when

- [x] The invariant is defined from a gluing, with all four choices explicit
- [x] It is the same up to sign for any two sets of choices
- [x] No sorry, standard axioms only, ratchets clean, merged

## Progress 2026-12-24

Proved in full: `OneLoop.dimofte_garoufalidis_theorem_1_3` (commutative ring, 2 invertible, factor u with u*u = 1) and `..._domain` (sign). Figure-eight knot worked out in `OneLoop/FigureEight.lean`. PR #18727, head b65d217ddf, with the merge steward. Close when it merges.

## Closed

Merged in https://github.com/litlfred/qou/pull/18727 (head b65d217ddf, 2026-12-24 07:35Z). On main a63cb6210b the Lean files of the pull request are the same blobs as at that head, where they compiled with the axioms propext, Classical.choice, Quot.sound only. `cited-result-audit.py` on that main gives the rung "proved" for each claim:

- `arxiv-1202.6268v2#theorem:1.3`: `dimofte_garoufalidis_theorem_1_3`, `BraidKnotOctonion/OneLoop/Independence.lean`
