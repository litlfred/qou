---
# qou-ggm9
$schema: bean/1.0.0
title: Prove GGM Theorem 9 for all indices, and the q-exponential (GK 34, FG 51-54), in Lean
status: completed
type: task
priority: normal
tags:
    - lean
    - cited-results
created_at: 2026-12-22T23:02:30Z
updated_at: 2026-12-24T00:49:50Z
parent: qou-dk7p
---

Thread "Complete the universe chapter, blocks A–M", session_01Qmmkt4rWNKiWgFepCMM6CW. From round5/library-links/results-needing-proof.md. Branch `claude/ggm-theorem9-all-indices`, head 1901fc2a64.

- [x] `arxiv-2012.00062v3#theorem:9`: (49), (52), (54), (55) for all integers m, l over any commutative ring, at q and at q^-1 (`QCalculus.GGMFigureEightAllIndices`). (53) is misprinted in the source: `symmetry` is the corrected law, `symmetry_as_printed_false` refutes the printed one.
- [x] `arxiv-1107.5588v2#equation:34` and `arxiv-math-0311245v7#equation:51`, formal part (`QCalculus.QExponential`): product, (52), uniqueness up to a constant, (53), logarithm (sign error in the source, already noted in CitedClusterDilog).
- [x] (54), `QOU.Transcendental.QCalculus.QExponentialAsymptotics`.
- [x] 14 ratchets clean at 1901fc2a64; KG check passes; owner card posted 2026-12-22.
- [ ] PR; merge.
- [ ] After PR #17736 (library entries) and this one are merged: set the three claims to proved, linked to the theorems above.

2026-12-23: PR #17789 merged. Theorem 9 is now also proved for numerical q with |q| != 1 in any complete normed field (`QOU/Transcendental/QCalculus/GGMFigureEightNumeric/`, `fundamental_matrix`), reviewed. Library rows of the quantum dilogarithm: PR #17860. Branch `claude/library-three-published-theorems` carries Theorem 9, Goncharov-Kenyon 4.7 (`MathlibExt/DimerSpiderMove.lean`) and Dipper-James for compositions (`HeckeTemperleyLieb/CompositionDominance.lean`); it waits for a reading, the full ratchet run and litlfred's card.

2026-12-23: PR #17860 (library rows of the quantum dilogarithm) merged. The numerical-q extension waits for litlfred's card.



## 2026-12-24 00:50Z closed (read by 'Derive electric charge from braid writhe')
Every result is on main already: GGM Thm 9 and the q-exponential since PR 17789; Goncharov-Kenyon 4.7 in MathlibExt/Cluster/SpiderMovePartition.lean since PR 18242; Dipper-James for compositions in BraidKnotOctonion/CompositionDominanceBruhat.lean. Branch claude/library-three-published-theorems is superseded and is not to be merged, since it would add duplicate proofs and older library rows. Left over: a stale comment in CitedClusterDilog.lean says GK 4.7 uniqueness is not stated.
