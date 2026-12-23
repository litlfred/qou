---
# qou-qfb1
$schema: bean/1.0.0
title: 'GAP: QFactRatioBound and WedderburnWeightPerturbation are false for large k; prove the correct general bounds'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T22:08:00Z
updated_at: 2026-12-23T01:15:00Z
parent: qou-a30t
---

`HeckeTemperleyLieb/QHookBound.lean` carries two classes that no instance can supply for every k: `QFactRatioBound` (at fixed q > 1 the left side grows like q^(k^2/2), the right side like k^3) and `WedderburnWeightPerturbation` (cubic in h^2 k on the left, linear on the right).

Plan: prove `[m]_q / m <= 1 / (1 - h^2 (m^2 - 1) / 24)` by comparing recurrences, then the q-factorial bound for every k with h^2 k (k+1) (2k+1) <= 108, and the weight bound for h^2 k <= 4. The classes go; nothing outside the file uses them. No paper text changes.

Claimed by thread "Prove cited information and knot results in Lean".

Proved with standard axioms: `qFact_ratio_bound_of_small` (every k with h^2 k(k+1)(2k+1) <= 108) and `wedderburn_weight_perturbation` (h^2 k <= 4); both classes removed. Patch in round5/q-factorial-bound; goes on the next card.

2026-12-22 23:45Z: proved in full, on branch claude/project-thread-g0novz (c996d334bf). Waits for the owner card posted 23:4xZ.

2026-12-23T01:15:00Z: on main, PR 17803 (merge 3ce8150fb8).
