---
# qou-vfmg
$schema: bean/1.0.0
title: 'Formalise the Riemann–Hurwitz formula (Forster Thm. 17.14) in Lean (lem:riemann-hurwitz, provedIn)'
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-11T21:30:00Z
updated_at: 2026-12-22T15:11:57Z
parent: qou-pcit
---

lem:riemann-hurwitz (folio/quantum-observable-universe/lifting-and-descent/riemann-hurwitz.ts) is provedIn forster1981, Thm. 17.14: for a non-constant holomorphic n-sheeted map of compact Riemann surfaces of genera g, g' with total branching order b, 2g − 2 = b + n(2g' − 2). It is the cited input of item 4 of thm:qu-to-qou. Owner card 2026-12-11 for thm:qu-to-qou, verbatim: "Split: prove, cite, remark" ("Keep item 6 (proved), prove item 1 and item 3's arithmetic in Lean, cite items 2 and 4 (Euler class, Riemann–Hurwitz), move vague item 5 to a remark."), and owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean". Related: lem:brings-riemann-hurwitz proves only the degree-4 arithmetic.

## Done when

Lean states and proves Riemann–Hurwitz for a finite morphism of smooth projective curves or compact Riemann surfaces (an algebraic version, Hartshorne IV Cor. 2.4, over a ring-first base, would also do), and lem:riemann-hurwitz gets a lean.ref to it.

## 2026-12-22T15:11:57Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed (round 5, lane R5-N2).

## 2026-12-22T15:58:04Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Done on a local branch for combinatorial branched covers: BranchedCover.Cover.riemann_hurwitz_of_connected. Not in Lean: triangulating a holomorphic map; that statement stays cited. Waiting for the owner's card to open the PR (not on main yet).
