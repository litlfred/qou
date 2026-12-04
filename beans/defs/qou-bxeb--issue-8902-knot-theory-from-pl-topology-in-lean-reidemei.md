---
# qou-bxeb
title: 'Issue #8902: Knot theory from PL topology in Lean: Reidemeister, Alexander, Markov without citation'
status: todo
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-04T15:51:31Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/8902 (no bean was named in it).
Merged PRs that reference it: #10061, #10314, #8906, #8913, #8920, #8938, #8941, #8943, #8944, #8946, #8962, #9052, #9067, #9071, #9084.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner decision, 2026-11-21 (decision card in the Whitehead/coloured-Jones thread): build the knot-theory infrastructure in Lean, down to piecewise-linear topology, so that **no** topological theorem stays cited. This goes past what `QOU/MathlibExt/MarkovMoves.lean` covers. That file proves only the algebraic descent of an invariant to Markov classes, and its docstring states that Markov's theorem is cited.

Mathlib has no braid groups (the repo supplies `MathlibExt/BraidGroup.lean`), and no links, diagrams, isotopy or PL topology.

## Proposed stages (each its own PR)

1. **Polygonal links.** Closed polygonal curves in ℝ³ (finite vertex lists, embedded, pairwise disjoint). Equivalence by Reidemeister's Δ-moves across triangles disjoint from the rest of the link. This is the classical combinatorial definition (Reidemeister 1932; Burde–Zieschang Ch. 1).
2. **Δ-moves vs ambient PL isotopy.** Prove that Δ-equivalence coincides with ambient PL isotopy, so the definition in stage 1 is not just a convention. This is the hardest foundational stage.
3. **Regular projections.** Every polygonal link is Δ-equivalent to one with a regular projection (general position).
4. **Diagrams.** Planar diagram codes; the diagram of a regular projection; the R1, R2 and R3 moves.
5. **Reidemeister's theorem.** Polygonal links are Δ-equivalent if and only if their diagrams are related by R-moves.
6. **Alexander's theorem** (Vogel / Yamada) and **Markov's theorem** (Traczyk's combinatorial proof).
7. *

[... truncated; see the issue]
