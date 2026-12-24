---
# qou-gp7t
$schema: bean/1.0.0
title: 'Prove in Lean: Geer, Patureau-Mirand and Turaev, modified quantum dimensions (Lemmas 1, 2, 11, 16, Theorem 3, Corollary 17)'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T18:35:00Z
updated_at: 2026-12-23T20:42:00Z
parent: qou-5vkl
---

Twelve rows of cited-120-unstated.tsv: `arxiv-0711.4229v2` and `modified-quantum-dimensions-and-re-normalized-link-invariant`, the same six results. Cited by `QOU/BraidsAndKnots/NucleonIdempotentModifiedTrace.lean`, no Lean statement on main at 3d8b16f51a.

Claimed by lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ (branch claude/project-thread-ulzdgk).

## Plan
1. Partial traces in a ribbon category (corpus classes MathlibExt.RibbonCategory, PivotalCategory, SphericalCategory); ambidextrous objects; S'(V, W).
2. Lemma 1, Lemma 2 for every endomorphism of U (x) V (each is the value of a coupon), then Lemma 11 and Lemma 16.
3. Theorem 3 and Corollary 17 for coloured ribbon graphs: diagrams in the free ribbon category on C with coupons, and the equivalence relation of Turaev's presentation. The invariant is the modified trace at any slice that contains an edge with colour in A(J).
Weakest base: commutative ground ring End(1); S' cancellable where the source divides.

## Done when
- [x] The six results are theorems with no sorry, tagged with both claim ids, and the audit reports them as proved.

## Closed 2026-12-23

PR #18500 merged into main as 4002648c82 at 20:31 UTC. arXiv 0711.4229: Lemmas 1, 2, 11, 16, Theorem 3, Corollary 17 (`MathlibExt/ModifiedTrace/GeerPatureauTuraev.lean`). On main 7abd37c7ec the cited-result audit reports these claims as proved. The theorems use only the axioms propext, Classical.choice and Quot.sound.
