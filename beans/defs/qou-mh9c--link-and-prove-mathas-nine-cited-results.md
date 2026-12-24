---
# qou-mh9c
$schema: bean/1.0.0
title: 'Mathas 1999, nine cited results: prove Theorem 1.11, Propositions 2.7, 2.9, 3.3 and Corollary 3.4 in full, link 3.7, 3.8, 3.9, 3.14'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T18:55:00Z
updated_at: 2026-12-23T20:42:00Z
parent: qou-5vkl
---

Nine rows `hecke-alg#...` of cited-120-unstated.tsv (theorem 1.11, propositions 2.7, 2.9, 3.3, 3.7, corollaries 3.4, 3.8, lemmas 3.9, 3.14). Lemma 3.12 (qou-i94k) and Proposition 3.20 (qou-z4dt) belong to lane 3, pull request 18488.

Claimed by lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ (branch claude/project-thread-ulzdgk).

## Plan
1. 3.7, 3.8, 3.9, 3.14 were proved under qou-mth3 by another thread; read each against the source and add the `Cited result:` line.
2. 1.11, 3.3 and 3.4 are on main in pieces; assemble each into one theorem in the form of the source.
3. 2.7 and 2.9 are about every cellular algebra; main has them only for the Hecke algebra. Prove them for a general cellular basis over a commutative ring, 2.9 with the hypothesis its generality needs, and the field case as printed.

## Done when
- [x] The nine results are theorems with no sorry, tagged, and the audit reports them as proved.

## Closed 2026-12-23

PR #18500 merged into main as 4002648c82 at 20:31 UTC. Mathas: Theorem 1.11, Corollary 2.3, Propositions 2.7, 2.9, 3.3, 3.7, Corollaries 3.4, 3.8, Lemmas 3.9, 3.14 (`BraidKnotOctonion/MathasPermutationModule.lean`, `MathlibExt/CellularAlgebra.lean` and four linked files). On main 7abd37c7ec the cited-result audit reports these claims as proved. The theorems use only the axioms propext, Classical.choice and Quot.sound.
