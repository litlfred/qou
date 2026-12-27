---
# qou-d7x7
$schema: bean/1.0.0
title: 'Prove or refute that the 25 Hecke relations present the QOU vertex algebra (conj:vertex-algebra-presentation)'
status: todo
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T19:32:15Z
updated_at: 2026-12-15T12:45:00Z
parent: b9cj
targets:
    - 'conj:vertex-algebra-presentation'
    - 'prop:vertex-algebra-relations'
    - 'rem:vertex-algebra-relations-catalogue'
---

Split from prop:vertex-algebra-relations by the result-completeness drain (owner standing rule 2026-12-11, verbatim "Yes, standing rule (Recommended)", rules 1 and 4). The proposition keeps QUO-2 (observability, both directions) and QUO-3a (skein balance of a linear trace), proved in Lean as QOU.VertexAlgebra.vertex_algebra_relations_proved. The catalogue of all 25 relations is rem:vertex-algebra-relations-catalogue. Its old Lean reference, descartes_genus, was the arithmetic identity 2 - 2*4 = -6.

Claim: the vertex operator algebra of a QUO is the quotient of the free algebra on {sigma_i, cup, cap, L_{-1}, tr_M, d, d_q, star} by the 25 relations (13 structural, 12 cohomological) of Tables 2 and 3: they hold, and every relation follows from them.

## Done when

Each catalogued relation is derived from the QU/QUO axioms (in Lean where the objects exist), and completeness is proved; or a relation is refuted (for example C-4b, tr_M(id) = -6, or the naive QUO-3a form) and the conjecture is restated or retired to fsh-guts with the owner's consent.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).
