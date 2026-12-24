---
# qou-hdm3
$schema: bean/1.0.0
title: 'Hadji-Morton 2009, Corollary 1.3: the idempotent of the single row'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T19:38:17Z
updated_at: 2026-12-23T21:45:00Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

Cited result: arxiv-math-0408078v2#corollary:1.3. `corollary_1_3` in `BraidKnotOctonion/HadjiMortonIdempotent.lean`. Theorems 3.1, 3.4, 3.5 of the same paper need the Homfly skein of the annulus, which Lean does not have yet; not claimed.

## Closed
Merged in PR #18515 on 2026-12-23 at 21:22Z (merge commit 2fbe4deda1). Evidence: `BraidKnotOctonion/HadjiMortonIdempotent.lean` (Hadji-Morton, Corollary 1.3); the theorem carries its claim id, compiles without `sorry`, and uses only propext, Classical.choice and Quot.sound.
