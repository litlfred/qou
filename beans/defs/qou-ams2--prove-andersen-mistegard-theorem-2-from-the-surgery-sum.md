---
# qou-ams2
$schema: bean/1.0.0
title: 'Prove Andersen-Mistegard Theorem 2 (asymptotics and Borel transform for Seifert homology spheres) from the explicit surgery sum'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-22T22:12:00Z
updated_at: 2026-12-23T01:15:00Z
parent: qou-a30t
---

`AndersenMistegardThm2 X` (AndersenMistegardBorel/KappaSq.lean) is stated relative to data X whose invariant `wrt` and Chern-Simons set `csStar` are free, so it cannot be proved as it stands. Plan: define both by their explicit formulas (the Lawrence-Rozansky surgery sum; the values -m^2/(4P) with at most n-3 of the p_j dividing m) and prove the theorem for that data.

Claimed by thread "Prove cited information and knot results in Lean".

2026-12-22: Proved for every Seifert homology sphere (andersenMistegardThm2), 86 modules, standard axioms. Clause 3 is read modulo 2 pi i Z; the printed version is refuted (pole_set_ne_literal). Waits for the owner's card.

2026-12-22 23:45Z: proved in full, on branch claude/project-thread-g0novz (c996d334bf). Waits for the owner card posted 23:4xZ.

2026-12-23T01:15:00Z: on main, PR 17803 (merge 3ce8150fb8).
