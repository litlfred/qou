---
# qou-bos1
$schema: bean/1.0.0
title: 'Brundan, Theorem 1.1: the oriented skein category is presented by S, T, C, D and five relations'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T05:20:00Z
updated_at: 2026-12-27T11:58:00Z
parent: qou-sfms
---

Claim `arxiv-1712.08953v1#theorem:1.1`, cited in `BraidKnotOctonion/OS/`. Main has the presented category `OSCat`, its universal property (`lift`, `liftIso`), its braiding and its ribbon structure. Missing: the category of oriented ribbon diagrams modulo the moves of the source's Figure 1 and the relations (S), (T), (D), and the isomorphism between the two.

Plan: diagrams are lists of layers whose generators are the cups, caps and crossings of all orientations; the relations are the interchange law and those of Figure 1. The functor from `OSCat` exists by its universal property; the inverse sends each diagram generator to its value in `OSCat`, where the moves hold because the category is ribbon.

Held by "Prove cited quantum-group results in Lean" (lane R5-N1), session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ.

## Done when

- [x] A Lean theorem states the isomorphism over a commutative ring, with no `sorry` and no new axioms.
- [x] The cited-result audit lists the claim as proved.

## Log

- 2026-12-27 05:50Z. Proved: `QOU.OrientedSkein.Diagram.oriented_skein_presentation` (`BraidKnotOctonion/OS/Diagram/Iso.lean`), over every commutative ring with units z, t; axioms propext, Classical.choice, Quot.sound; the audit lists `arxiv-1712.08953v1#theorem:1.1` as proved on the local branch `claude/cited-results-brundan-1-1` (commit 30a24e4272). General part: `MathlibExt/PresentedMonoidal`. Not on main: card posted for opening the PR; patch saved in the project files under `cited-results/brundan-1-1/`.
- 2026-12-27 10:50Z. Owner card tap 10:42Z "Open it, merge when checks pass". PR 20523 opened, head 5abecaf0d2fc0d59f392bc16aca48891fbf177d4 (DR-3383).
- 2026-12-27: PR #20523 merged; head 5abecaf0d2 is an ancestor of main. The cited-result audit on main 3c12f9a249 (with the next local proof on top) lists `arxiv-1712.08953v1#theorem:1.1` as proved. Closed.
