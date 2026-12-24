---
# qou-kmnk
$schema: bean/1.0.0
title: 'Prove or refute conj:chirality-from-frobenius-self-pairing (chirality factor a_K = tau(beta beta*)/tau(1): chiral 1 + w h, amphichiral 1 - c_K h^2, Borromean product)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - conjecture
    - mass-endomorphism
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-24T11:41:00Z
parent: b9cj
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rule 1). prop:chirality-from-frobenius-self-pairing is now conj:chirality-from-frobenius-self-pairing. The block had no proof. Its Lean (QOU.BraidKnot.ChiralityFrobenius) proves only the Laurent identities 2 - [3]_q = -1 - h^2 and 1 - h^2 = 4 - [3]_q over a commutative ring with q a unit; it never evaluates the self-pairing of def:frobenius-self-pairing-chirality on a braid. Items 1 (chiral, writhe term) and 3 (Borromean product) have no derivation, and the figure-eight value a = 1 - h^2 rests on the Fricke character 2 - [3]_q, which is not computed.

## Done when

A Lean computation of tau(beta beta*)/tau(1) for the figure-eight braid in H_3 (and a precise meaning of O(h^2) for items 1-2), with proofs or counterexamples for items 1 and 3; then restore a proposition for what is proved.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)": exact values of the self-pairing on 3_1 and 4_1 under each reading of the definition.
### Result, 2026-12-22 (branch claude/chirality-self-pairing)
Lean `HeckeTemperleyLieb/ChiralitySelfPairingValues.lean` (any commutative ring, any Markov parameter z, standard axioms): inverse gives 1 for every braid; mirror gives 1 on s1^3 and another value on s1^3 s2 (same knot), so it is not a knot function (this answers qou-s8r4: 1 - h^2 does not follow from the mirror); reversal gives 1 + 3zh + ... on 3_1 and 1 + (1+zh-z^2)h^2(1+h^2)^2 >= 1 on 4_1. Draft proposition `chirality-self-pairing-values.md`. Replacing the two conjectures waits on an owner card.

2026-12-24 00:40Z: owner card "Replace all three": replace the conjectures by the proved theorem, old blocks to the Recycle Bin. Handed to thread "Work the backlog, lane 1 of 3 (evening)".

## 2026-12-24 01:55Z PR 18614 (lane 1 thread)
Owner tap "Replace all three". PR https://github.com/litlfred/qou/pull/18614 (issue 18613), branch claude/chirality-birthday-replace, head 1dd99547dad, handed to the merge steward. All gates pass. Close when it merges.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18614 (`9cbab5bf055`, closes #18613): per owner ruling ('Replace all three'), `HeckeTemperleyLieb/ChiralitySelfPairingValues.lean` (193 lines, 0 sorry) and `mass-endomorphism/chirality-self-pairing-values.{ts,md}` are on `origin/main`.
