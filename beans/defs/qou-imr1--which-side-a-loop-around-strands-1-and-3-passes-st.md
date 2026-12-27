---
# qou-imr1
$schema: bean/1.0.0
title: 'Which side a loop around strands 1 and 3 passes strand 2: show that no side is needed'
status: in-progress
type: task
priority: high
tags:
    - implicit-rules
created_at: 2026-12-27T04:35:00Z
updated_at: 2026-12-27T04:35:00Z
parent: qou-imr0
---

Issue #20421. Worked by thread "Track and derive the implicit rules" (cmsg_01H9cBvdoT3vcjHkS7QAyTqgLphkEoqbgTZvG3bLfVSsbY).

**Result.** With equal weights for all pairs, the word-independent sum of pair terms is unique up to scale, K = d(a + b) - (ab + ba), which is the sum of the positive lifts of the three transpositions. No side enters the total. What is left is a definition: σ₁σ₂σ₁ is not a conjugate of a crossing, and a bond carried past strand 2 by conjugation needs both sides equally with weight 2/(d² - 2) (checked with the n-body thread, 2026-12-27). Lean `QOU.QuantumGroup.PairSumWordIndependent` (`commutes_iff`, `pairSum_lift`), no `sorry`. For n strands it is the sum of the Jucys-Murphy elements (known, by hand here; exact check for n = 2 to 5).

Uses the ruling of 2026-12-13 19:14Z that no physical quantity depends on the word.

**Open.** Pair weights that depend on distance (qou-imr5): then the sum is not central.

2026-12-27: merged in PR #20451, so the Lean file is on main. Still open: weights that depend on distance, and the definition of the pair term.

## Done when

The Lean file is on main, and the distance-weighted case is settled or shown to need a named choice.

Index of all rules: `docs/audits/2026-12-27-implicit-rules-ledger.md` on branch claude/project-thread-bivb08.
