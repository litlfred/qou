---
# qou-gpm3
$schema: bean/1.0.0
title: Prove Geer–Patureau-Mirand–Turaev 2009, Theorem 3 with Lemmas 1, 2, 11, 16 and Corollary 17 in Lean (re-normalized link invariants)
status: scrapped
type: task
priority: normal
tags:
    - cited-result
created_at: 2026-12-23T20:26:36Z
updated_at: 2026-12-23T20:26:36Z
parent: qou-5vkl
---

Claims: `arxiv-0711.4229v2` lemma 1, lemma 2, theorem 3, lemma 11, lemma 16, corollary 17 (cited in `lean/QOU/BraidsAndKnots/NucleonIdempotentModifiedTrace.lean`). The citation audit counts them as not stated.

2026-12-23, claimed by "Prove cited information and knot results in Lean" (lane R5-N7, https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

Plan: work in a ribbon category enriched over a commutative ring, with the partial traces already on main (`MathlibExt/RibbonPartialTrace.lean`, `RibbonHopfLink.lean`), instead of a category over a field. A ribbon graph cut along one edge is an endomorphism; the independence of the edge is a statement about the two partial traces of an endomorphism of U ⊗ V. The passage from ribbon graphs to endomorphisms (the ribbon functor of Turaev) is not claimed unless main has it, and the statement will say so.

## Done when

- The statements are read against the source by an agent other than their writer, who signs here.
- The proofs are complete (no sorry, standard axioms).

Withdrawn 2026-12-23: this is a duplicate of `qou-gp7t`, which lane R5-N1 already holds. No work was done here.
