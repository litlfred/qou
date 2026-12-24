---
# qou-blv1
$schema: bean/1.0.0
title: 'Blitvic 2012: prove Theorems 1 and 3 (non-commutative central limit theorems); link the growth series of the lattice A_n'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T19:25:00Z
updated_at: 2026-12-23T20:42:00Z
parent: qou-5vkl
---

Rows `arxiv-1205.4003v1#theorem:1`, `#theorem:3` and `arxiv-0809.5123v1#theorem:13` of cited-120-unstated.tsv.

Claimed by lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ (branch claude/project-thread-ulzdgk).

## Plan
1. Theorem 2 is on main. Its algebra and counting steps give Theorem 3 (deterministic coefficients) and Theorem 1 (random signs).
2. Theorem 13 of arXiv:0809.5123 is `MathlibExt.RootLatticeA.coordinator`; the audit reads one claim for each `Cited result:` line, so the second claim needs its own line.

## Done when
- [x] The three results are theorems with no sorry, tagged, and the audit reports them as proved.

## Closed 2026-12-23

PR #18500 merged into main as 4002648c82 at 20:31 UTC. arXiv 1205.4003: Theorems 1 and 3 (`QOU/Transcendental/Analysis/BlitvicTwoParameterClt/`); arXiv 0809.5123: Theorem 13 (`MathlibExt/RootLatticeGrowthA.lean`). On main 7abd37c7ec the cited-result audit reports these claims as proved. The theorems use only the axioms propext, Classical.choice and Quot.sound.
