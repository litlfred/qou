---
# qou-pap5
$schema: bean/1.0.0
title: 'Papi: reduced words of the longest element and convex orders'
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

Cited result: arxiv-1606.01978v2#theorem:2.5 (Papi 1994). Plan: a bijection for every finite reduced crystallographic root pairing of Mathlib with a base, over a commutative domain of characteristic zero.

## Closed
Merged in PR #18515 on 2026-12-23 at 21:22Z (merge commit 2fbe4deda1). Evidence: `MathlibExt/RootSystem/Papi.lean` (arxiv-1606.01978v2, theorem 2.5); the theorem carries its claim id, compiles without `sorry`, and uses only propext, Classical.choice and Quot.sound.
