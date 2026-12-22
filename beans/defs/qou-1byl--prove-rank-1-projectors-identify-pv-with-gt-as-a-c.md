---
# qou-1byl
$schema: bean/1.0.0
title: Prove rank-1 projectors identify P(V) with G/T as a closed coadjoint orbit (fai-projector-coadjoint-orbit)
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-08T00:26:56Z
updated_at: 2026-12-22T13:09:53Z
parent: qou-u3jb
---

Conjecture conj:fai-projector-coadjoint-orbit-conjecture (split from lem:fai-projector-coadjoint-orbit). Would be proved by Lean extending fai_projector_coadjoint_orbit_orbit: σ is a bijection from Hermitian trace-1 idempotents on C² onto the set of traceless Hermitian X with X² = ¼, that set is a single SU(2)-conjugation orbit (surjectivity, not only containment), SU(2) acts transitively on lines with stabiliser the diagonal torus T so the projectors are G/T as G-spaces, and the orbit is closed in the traceless matrices.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Claimed. Plan: Lean proof, then restate the conjecture as a proved result; math PR goes to an owner card first.

## 2026-12-22T10:20Z thread "Drain the exposition backlog lane"

Proved in Lean and restated as a result in PR #17149 (issue #17141, owner card 2026-12-22 'Open one PR with all seven', DR-1162). Close when it merges.

## 2026-12-22T13:09Z thread "Drain the exposition backlog lane"

Settled on main: PR #17149 merged 2026-12-22 (b1a81f4928) with the owner's OK. The conjecture is now a proved result with statement, narrative proof, Lean (compiled, no sorry, standard axioms) and an independent agreement review. Issue #17141, decision record DR-1172.
