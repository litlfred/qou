---
# qou-ko23
$schema: bean/1.0.0
title: 'Kuniba-Okado 2012, Theorem 2.3: the 3D R is the unique intertwiner of A_q(SL3)'
status: completed
type: task
tags:
    - cited-result
    - stabilization
created_at: 2026-12-23T19:53:53Z
updated_at: 2026-12-23T21:45:00Z
parent: qou-5vkl
---

Claimed by R5-N1 (thread "Prove cited quantum-group results in Lean"), 2026-12-23.

Cited result: arxiv-1208.1586v4#theorem:2.3. `theorem_2_3` in `MathlibExt/Tetrahedron/QuantumRIntertwiner.lean`, with A_q(SL3) in `QuantumSL3.lean`. Existence over every commutative ring with a unit q; uniqueness when no q^n - 1 (n >= 1) is a zero divisor.

## Closed
Merged in PR #18515 on 2026-12-23 at 21:22Z (merge commit 2fbe4deda1). Evidence: `MathlibExt/Tetrahedron/QuantumRIntertwiner.lean` and `QuantumSL3.lean` (Kuniba-Okado, Theorem 2.3); the theorem carries its claim id, compiles without `sorry`, and uses only propext, Classical.choice and Quot.sound.
