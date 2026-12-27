---
# qou-bos1
$schema: bean/1.0.0
title: 'Brundan, Theorem 1.1: the oriented skein category is presented by S, T, C, D and five relations'
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:20:00Z
updated_at: 2026-12-27T05:20:00Z
parent: qou-sfms
---

Claim `arxiv-1712.08953v1#theorem:1.1`, cited in `BraidKnotOctonion/OS/`. Main has the presented category `OSCat`, its universal property (`lift`, `liftIso`), its braiding and its ribbon structure. Missing: the category of oriented ribbon diagrams modulo the moves of the source's Figure 1 and the relations (S), (T), (D), and the isomorphism between the two.

Plan: diagrams are lists of layers whose generators are the cups, caps and crossings of all orientations; the relations are the interchange law and those of Figure 1. The functor from `OSCat` exists by its universal property; the inverse sends each diagram generator to its value in `OSCat`, where the moves hold because the category is ribbon.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when

- [ ] A Lean theorem states the isomorphism over a commutative ring, with no `sorry` and no new axioms.
- [ ] The cited-result audit lists the claim as proved.
