---
# qou-sz0i
$schema: bean/1.0.0
title: 'Vol I source slips that need the author (found by the translators)'
status: in-progress
type: task
priority: normal
tags:
    - source-slip
created_at: 2026-12-11T19:55:00Z
updated_at: 2026-12-27T04:15:46Z
related: [qou-4jgs]
parent: qou-q4oa
targets:
    - 'ex:quantum-universe-su2'
    - 'def:direct-limit-algebra'
    - 'prop:vacuum-state'
    - 'def:frobenius-hopf-aether'
---

The Vol I translation refresh (qou PR #13579) found these slips. The translators could not tell what was meant, so each needs the author. Segment ids follow translations/qa/vol1-refresh-2026-12-11.md. The list is also in project files: vol1-translation-refresh-2026-12-11/source-fixes-math.md, group C.

Math:
1. descent-involution-su2.md:3 says End_C(A_1) "has 6 dimensions (3 base + 3 fibre)". A_1 is a free module over the infinite-dimensional O(SU(2)), so it is unclear what 6 counts.
2. jet-stratified-reduction.md:1 writes A_{n+1} = A_n ⊗ Ω¹(A_n), but prolongation-categorical.md and jet-prolongation-su2.md use a direct sum, J¹(A) = A ⊕ Ω¹.
3. frobenius-hopf-substrate.md:22 has a "Frobenius relation" that names λ, but its formula has no λ and its two sides have different types.
4. q-jacobiator neighbourhood (quantum-observable-universes#1259): the "inside-unit-circle convention" sets q := λ_+, which lies outside the unit circle.
5. quantum-observable-universes#1109 vs #1084: the categorical Lagrangian is written two ways.
6. τ is overloaded as proper time (tau-notation.md) and as the forgetful functor (emergence-to-quantum-flat-proof, su2-emergence-example), while the project term is transcription functor. Decide whether to rename.

Not math:
7. quantum-universe-su2-table1-data.ts uses the raw label "Table 1 from ex:quantum-universe-su2" as its title.
8. su2-emergence.md:5 writes \mathbb{1} where the rest of the text writes \mathbf{1}.
9. q-dilogarithm-pentagon-associator.md:21 attributes the semiclassical anchor to "Teschner and Vartanov" but cites terashima-yamazaki2013.
10. categorical-archimedean-bridge.md:1 states its setup twice. categorical-archimedean-bridge-proof.md:9 fuses a Lean remark with the next proof.
11. lichnerowicz-wkb-corollary.md:1: the second sentence has no main clause.

## Done when

Each item is fixed or ruled as intended, with the catalogues updated to match.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-q4oa` by the owner-approved 2026-11-22 rule (orphans get a topical epic): source slips needing the author. Old parent: none.

## 2026-12-21, backlog lane 2 (evening)

Branch `claude/project-thread-7qhxct` (commit dc1222fe44), pull request waiting for the owner's card. Fixed: 2 (jet tower is Sym of Omega^1, also in jet-tower-convergence), 3 (Frobenius relation), 7 (table title). Items 9 and 11 read as fixed on main. Open, need the author: 1, 4, 5, 6, 8, 10.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: the owner tapped "Open it, bin the old file" (DR-1161). PR #17002 (issue #17001), head 2ef658befa, is with the merge steward.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: PR #17002 is merged into main at 2ac0bf9141. Items 2, 3, 7 are on main. Items 1, 4, 5, 6, 8, 10 need the author.

2026-12-24: item 10 reads as fixed on main. Item 5: every page now writes the categorical Lagrangian the same way. Item 6: tau-notation.md names both readings, so it stays. Items 1, 4 and 8 are on two owner cards; item 1 also affects descent-lemma-su2 and descent-eigenspaces-su2 (the endomorphism space is infinite-dimensional, not 6-dimensional).

2026-12-24: wording items approved (issue #18623, DR-2582); three SU(2) descent examples rewritten with the tangent group (DR-2583), waiting for an independent reading. A card asks about three neighbouring pages: recursive-brane-tower-su2, direct-limit-algebra-su2, mass-energy-equivalence-proof.

2026-12-24 01:40Z: independent reading of the three rewritten SU(2) examples done (no wrong formula; weight normalisation now named). topological-mass-su2 relied on the old weight claim; card open (bin recommended). No derivation or predicted value uses that page. SU(2) PR held until both cards are answered.

2026-12-24 01:58Z: cards 01:39Z (three neighbouring pages) and 01:40Z (topological-mass-su2 to the bin) answered yes and done on a local branch (issue #18647, DR-2583 to DR-2585; bundle in lane-R5-N4-pending). All pages read independently. Two cards open: mass-identity-su2 (value should be 0), and no unit in def:direct-limit-algebra and prop:vacuum-state.

2026-12-24 02:10Z: remaining SU(2) pages and the pages that rely on them are corrected in a draft (bundle su2b in lane-R5-N4-pending); one card open, cmsg_01H9cBvdoT3vcjHkS7QAyTqgAk2c34uoupzdL7Jp8QGX8k, replaces the earlier ones.

2026-12-24 07:35Z: wording items are in PR 18778. SU(2) corrections: all cards answered yes (last 07:16Z, DR-2586); PR follows after 18778 and the citation keys (branch bundle lane-R5-N4-pending/su2b.bundle, issue 18647).

2026-12-26 16:25Z: wording items merged in PR 18778. SU(2) corrections rebased on 5eab06f5c2 (the owner ruling is now DR-2587, because DR-2586 was taken on main); PR follows after PR 20035 (citation keys), issue 18647.

2026-12-27T00:33Z: the SU(2) corrections are up to date with main 602bf34abb and open as PR #20307 (issue #18647), labelled ready-to-merge. KG check, preflight, deletion guard, result-completeness, decision records and the 16 strangler ratchets pass. Close when it merges.

PR #20307 is at eb1154a3c1 on main 5097262c3c. Independent reading finished 2026-12-27: three passages (Lusztig basis, vacuum vector, categorical trace) corrected and re-read, no objection left. Five older mistakes on main are on an owner card posted 2026-12-27: (1) prop:vacuum-state uniqueness assumes End(A0) spanned by id, which with eps0 eta0 = 1 forces A0 = unit object; restate as unique given the level 0 part, text and Lean; (2) GNS remark closing claim; (3) U_q(su2) called SU_q(2) in the Lusztig remark; (4) left against right Frobenius relation in def:frobenius-hopf-aether; (5) four Lean docstrings. Do not edit them before the owner answers.

Owner answered 2026-12-27 02:15Z "Yes, correct all five" (DR-3017). Commit 3ac59316fd on local/vac, stacked on PR #20307, is written, read independently (no objection left) and passes the KG check, preflight and the 16 ratchets. It opens as its own PR once #20307 is on main (merge train 457). Copy: /mnt/project-files/milestone-drain-2026-12-22/lane-R5-N4-pending/vac.bundle and vac.md.

PR #20307 merged 2026-12-27 03:13Z (11bf02e982). The five approved corrections are PR #20397, head e3d616a581, all checks pass, ready to merge. Close this bean when #20397 is merged.

PR #20397 merged 2026-12-27 04:09Z (1a0939d386). All 11 items and the five older mistakes are fixed or ruled on main. Left before closing: the "Done when" asks for the translation catalogues to match, and the .po/.pot files still carry the old text of items 4 and 7 and of prop:vacuum-state (6 files each); they need the next catalogue refresh.
