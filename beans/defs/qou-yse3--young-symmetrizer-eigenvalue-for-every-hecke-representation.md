---
# qou-yse3
$schema: bean/1.0.0
title: "Prove the eigenvalue property of the three-strand Young symmetrizer for every Hecke representation"
status: scrapped
type: task
priority: normal
tags:
    - lean-formalisation
    - citation-lean
created_at: 2026-12-22T20:56:46Z
updated_at: 2026-12-22T21:02:29Z
parent: qou-pcit
---

`QOU.YoungIdempotent.YoungSym3Eigenvalue` assumes, one representation at a time, that the generators act on the symmetrizer of H_3(q) by q (Mathas 1999, Lemma 3.2). It follows for every representation from the quadratic and braid relations, so the assumption can go.

## Done when

`youngSym3_eigenvalue` holds for every `HeckeRep 3 d` with no class hypothesis, and the class is removed.

Claimed 2026-12-22 by thread "Prove cited information and knot results in Lean" (lane R5-N7).

Closed as a duplicate: thread "Complete the universe chapter, blocks A–M" proved `youngSym3_eigenvalue` for every representation on branch claude/gw-theorem17-modular before this claim.
