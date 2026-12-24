---
# qou-kl89
$schema: bean/1.0.0
title: 'Kirillov, Dilogarithm identities: prove Lemmas 8 and 9'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T19:00:00Z
updated_at: 2026-12-23T20:42:00Z
parent: qou-5vkl
---

Rows `arxiv-hep-th-9408113v2#lemma:8` and `#lemma:9` of cited-120-unstated.tsv. Lemma 9 over any commutative ring where every 1 - q^n is a unit; Lemma 8 over a Q-algebra, because its logarithm series has coefficients 1/n.

Claimed by lane R5-N1, session https://claude.ai/code/session_01Qmmkt7GhxfXaiusooQkKNJ (branch claude/project-thread-ulzdgk).

## Done when
- [x] Both lemmas are theorems with no sorry, tagged, and the audit reports them as proved.

## Closed 2026-12-23

PR #18500 merged into main as 4002648c82 at 20:31 UTC. hep-th/9408113: Lemmas 8 and 9 (`MathlibExt/QuantumDilogLemmas.lean`). On main 7abd37c7ec the cited-result audit reports these claims as proved. The theorems use only the axioms propext, Classical.choice and Quot.sound.
