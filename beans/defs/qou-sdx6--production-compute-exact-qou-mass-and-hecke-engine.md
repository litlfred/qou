---
# qou-sdx6
title: 'Production compute exact: qou-mass and hecke-engine over Q(q), evaluate only at the end'
status: in-progress
type: task
priority: high
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-07T13:50:00Z
parent: qou-sdx0
---

Production code first. Baseline (scripts/nonexact-compute-audit.py): qou-mass/src 59 hits (mp.dps 37, typed-in literals 15, quadrature 6, root finder 1 in y_lambda_su_n); crates/hecke-engine 1316 (f64 1080, literals 213). Target: Hecke/Markov/Ocneanu quantities as exact elements of Q(q) or Z[q^±1] (rational functions, cyclotomic integers), with a single closed-form cut at the pinned q₀ at the end. Empirical inputs move to a labelled input table.

## 2026-12-07 — claimed

Claimed by thread "Make all compute exact", branch `claude/exact-compute-sdx6-2026-12-07`. First slice: the typed AME binding literals in qou-mass (`mass_at_3A_proper.py`, `canonical_tower.py` CLI tables) read from `ame_binding_mev`, the CODATA ratio literals in `mass_endomorphism.py` computed from the CODATA validation module, then the `mp.dps` sites in qou-mass that evaluate an algebraic quantity.
