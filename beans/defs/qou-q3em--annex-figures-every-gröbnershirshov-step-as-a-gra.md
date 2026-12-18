---
# qou-q3em
$schema: bean/1.0.0
title: 'Annex figures: every Gröbner–Shirshov step as a graph move, one worked example'
status: completed
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T17:10:47Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-tpzf
---

Owner request 2026-11-29: illustrate how each braid/GS step acts on a graph, full set in an annex, one or two in the main paper. Use only confirmed dictionary rows: quadratic = clique panel / backtrack edge, braid = hexagon (PG(2,q) residue), far commutation = square, Bokut–Shiao rule = hexagon plus squares strip, Markov stabilisation = curl removal. Worked example: one word in H_4 reduced step by step on the permutahedron of S_4, and the same word on the flag graph of F_2^3 (21 flags). Reuse the braid-figures pipeline (/mnt/project-files/braid-figures-2026-11-29/gen/). Ask owner before adding to paper content.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.

## Drain note 2026-12-15

Figure drawn: sim:gs-graph-moves + sympy mirror + snapshot fig:gs-graph-moves, PR #14593 (issue #14592), handed to the merge steward. Placement card posted to the owner (annex recommended); no insertion until the owner picks. (thread "Draw the nine paper figures".)

## Summary of Changes

sim:gs-graph-moves and fig:gs-graph-moves (PR #14593); figure inserted in Annex F after the GS glossary entry (PR #14811, merged 2026-12-15T15:05Z, owner card "Annex, after the GS glossary").
