---
# qou-rm91
$schema: bean/1.0.0
title: 'Ram 1991: Theorems 3.8 and 4.14 (Frobenius formula for Hecke characters)'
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

Cited results: ram1991-frobenius-formula#theorem:3.8 and #theorem:4.14. 4.14 is `frobenius_formula_blocks` (link added). 3.8 is new: `trace_diag_eq` in `BraidKnotOctonion/HeckeTensorFrobenius.lean`.

## Closed
Merged in PR #18515 on 2026-12-23 at 21:22Z (merge commit 2fbe4deda1). Evidence: `BraidKnotOctonion/HeckeTensorFrobenius.lean` and `HeckeFrobeniusFormula.lean` (Ram 1991, Theorems 3.8 and 4.14); the theorem carries its claim id, compiles without `sorry`, and uses only propext, Classical.choice and Quot.sound.
