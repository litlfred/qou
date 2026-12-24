---
# qou-3f2n
$schema: bean/1.0.0
title: 'Settle conj:mass-coefficient-shadow-price: prove, refute, or narrow'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - mass-theory
created_at: 2026-12-07T23:39:37Z
updated_at: 2026-12-22T23:35:00Z
parent: b9cj
---

Tracking bean for the conjecture `conj:mass-coefficient-shadow-price` (folio/quantum-observable-universe/mass-theory/mass-coefficient-shadow-price.ts), required by the result-completeness rule (case b: a conjecture names its tracking work). Created by thread "Drain mass-theory proofs, blocks i–p" (epic qou-hitc).

## Done when
The conjecture is proved (narrative proof plus consistent Lean), refuted, or restated on an owner card; or the owner decides to keep it open with this bean as its tracker.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: mass, binding and molecule conjectures (card G2).

## 2026-12-15 — round 3 re-check (milestone drain, slice 00; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Re-measured on main 13a638a0c2: still todo, no merged PR since round 2 names it. Its remaining work is mathematics or content, so it is grouped on the owner's slice-00 card in thread "Derive the binding slope across the α step" rather than done as a chore.

## 2026-12-15 — not a finite check (owner card "Both of those"; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Read for the "finite ones first" pass and found it is not finite as it stands: the statement rests on objects with no derivation on main (the coefficients are extracted or interpreted, not defined from the trace), so there is nothing exact to compute until those are defined. Left todo; no narrowing made without the owner.

## 2026-12-22: claimed by thread "Complete the mass theory results, I–P" (https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p)
The partition-indexed program in the block's Evidence paragraph is explicit, so its optimal duals can be computed exactly for every finite index set and every nonnegative weight. Formalising that in Lean over an ordered commutative ring; it decides whether the duals can carry a nuclear datum (Z, N, A). An owner card follows before any PR.

## 2026-12-22: refuted for the program on record, owner card open
`QOU/MassTheory/Backing/PartitionShadowPrice.lean` (branch claude/project-thread-e5cdx0, 5e78dd9c02, no PR yet; sorry-free, standard axioms, no strangler finding) finds every optimal dual of the partition-indexed program, for any index set and weights >= 0. With x >= 0 the optimal set is u0 = min g, g u <= g - min g, so prices are not unique and zero is always optimal. With x free, g u = g - u0, unique where g is nonzero. The box constraint x >= -M is taken as inactive. In both forms a price on a nonzero-weight block is <= 1, while 2[2][7], 2[4]^2, 3[2][7], [3][7] exceed 1 at every q > 0. The program contains no (Z, N, A). A block of zero weight has a free price, so nothing is claimed there; the Coulomb coefficient is not covered. The committed 3-strand duals (1, 1, unidentified) agree. Owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqgBu8g5vjLTfgvUTijndjf7S. If the block is replaced, 14 citing blocks need review.

## 2026-12-22: approved by the owner, draft PR 17515
The owner chose "Add proofs, replace both conjectures" (DR-1843). The conjecture is in `fsh-guts/retired-blocks/mass-theory-2026-12-22/` and its citations are re-pointed in https://github.com/litlfred/qou/pull/17515 (issue 17514). Remaining: the strangler gate, an independent agreement reading, and the owner's merge tap. Close when the PR merges.

## 2026-12-22: done
PR #17515 merged 2026-12-22 23:13Z (merge 57fd6de561). The disproved conjecture is replaced by a proved block; the old block is in fsh-guts (owner card 2026-12-22 17:51Z, merge card 20:15Z, DR-1961). https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p
