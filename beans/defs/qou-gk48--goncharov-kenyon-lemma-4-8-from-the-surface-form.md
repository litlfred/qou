---
# qou-gk48
$schema: bean/1.0.0
title: 'Goncharov-Kenyon Lemma 4.8, with the pairings (32) derived from the ribbon graph'
status: completed
type: task
created_at: 2026-12-23T19:40:00Z
updated_at: 2026-12-23T21:45:00Z
tags:
    - cited-result
    - stabilization
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

Cited result: arxiv-1107.5588v2#lemma:4.8. `faceMutation_of_isMutX` takes the four pairings (32) as hypotheses; derive them from the intersection form of the conjugate surface, and prove the converse.

## Closed
Merged in PR #18515 on 2026-12-23 at 21:22Z (merge commit 2fbe4deda1). Evidence: `MathlibExt/Cluster/SpiderMoveSeed.lean` (Goncharov-Kenyon, Lemma 4.8); the theorem carries its claim id, compiles without `sorry`, and uses only propext, Classical.choice and Quot.sound.
