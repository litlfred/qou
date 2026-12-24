---
# qou-1p1l
$schema: bean/1.0.0
title: 'Settle conj:phi-q-categorical-truncation: prove, refute, or narrow'
status: completed
type: task
priority: normal
tags:
    - conjecture
    - mass-theory
created_at: 2026-12-07T23:39:39Z
updated_at: 2026-12-22T23:35:00Z
parent: b9cj
---

Tracking bean for the conjecture `conj:phi-q-categorical-truncation` (folio/quantum-observable-universe/mass-theory/phi-q-categorical-truncation.ts), required by the result-completeness rule (case b: a conjecture names its tracking work). Created by thread "Drain mass-theory proofs, blocks i–p" (epic qou-hitc).

## Done when
The conjecture is proved (narrative proof plus consistent Lean), refuted, or restated on an owner card; or the owner decides to keep it open with this bean as its tracker.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: structural carriers and constructions (card G2).

## 2026-12-22: claimed by thread "Complete the mass theory results, I–P"
(https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p) Re-measured on main 9bb6519967. The conjecture says two things. The centre-projection half is `prop:cell-depth-truncation` items 1-3. The level-wise Phi_q equality together with stabilisation is false (item 5, Lean `no_stable_phi_tower`). So the block has nothing left to settle: a card will ask the owner to retire it to fsh-guts. Alongside, this thread is formalising items 1-4 of `prop:cell-depth-truncation` on the real Hecke algebra, since its Lean covers only abstract weighted strata.

## 2026-12-22: Lean done, owner card open
Items 1-4 of `prop:cell-depth-truncation` are proved on H_n(q) itself in `QOU/MassTheory/Backing/CellDepthTruncationHecke.lean` (branch claude/project-thread-e5cdx0, commit b40d1c4cac, no PR yet). It is sorry-free with standard axioms, uses no Kazhdan-Lusztig theory, and adds no strangler finding. Owner card cmsg_01H9cBvdoT3vcjHkS7QAyTqgSD43cghUTvNrbNS5Qx3F7E asks whether to retire this conjecture to fsh-guts (recommended), also retire conj:mass-formula-regime-switching, add the proof only, or change nothing.

2026-12-22: the earlier card was replaced by cmsg_01H9cBvdoT3vcjHkS7QAyTqgBu8g5vjLTfgvUTijndjf7S, which also covers qou-3f2n. The edited proposition needs a fresh agreement verdict before its PR.

## 2026-12-22: approved by the owner, draft PR 17515
The owner chose "Add proofs, replace both conjectures" (DR-1843). The conjecture is in `fsh-guts/retired-blocks/mass-theory-2026-12-22/` and its citations are re-pointed in https://github.com/litlfred/qou/pull/17515 (issue 17514). Remaining: the strangler gate, an independent agreement reading, and the owner's merge tap. Close when the PR merges.

## 2026-12-22: done
PR #17515 merged 2026-12-22 23:13Z (merge 57fd6de561). The disproved conjecture is replaced by a proved block; the old block is in fsh-guts (owner card 2026-12-22 17:51Z, merge card 20:15Z, DR-1961). https://claude.ai/code/session_01Qmmkt4y4ks9fy9jda4aR4p
