---
# qou-40n1
$schema: bean/1.0.0
title: Define Hoefsmit tableau depth (the ordinal birthday grading of the Jones polynomial) in Lean
status: completed
type: task
priority: normal
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-rtxm
---

The owner card of 2026-12-11 on conjectures with empty Lean (docs/coordination/owner-rulings.md): `JonesBirthday` (in lean/QOU/Observations/Conjectures.lean) took the graded refinement as free data, so any arbitrary splitting satisfied it; it is now in fsh-guts at `retired-lean/empty-conjecture-lean-2026-12-11/partial-sources/`. The conjecture `conj:jones-birthday` stays.

Missing object: the birthday (ordinal depth) attached to each Hoefsmit seminormal tableau contribution to the Jones polynomial, so that the refinement J~(K, alpha) is defined from the Hoefsmit construction rather than supplied.

Done when: the refinement is a definition and the three clauses of conj:jones-birthday are a named Prop about it.

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)".
### Result, 2026-12-22 (branch claude/tableau-birthday-grading)
The grading is now a definition (`QOU/Observations/TableauBirthdayGrading.lean`: `tableauBirthday`, `birthdayPart`). Every n-box tableau has birthday n - 1, so the refinement is the Jones polynomial placed in degree n - 1: it is the pair (Jones polynomial, strand number) and changes under stabilisation. Clause 2 of conj:jones-birthday is then empty and clause 3 reduces to two knots with the same Jones polynomial and different braid index. Proposed: replace the conjecture by `tableau-birthday-grading.md`. Needs an owner card.

2026-12-24 00:40Z: owner card "Replace all three": replace conj:jones-birthday by the proved theorem, old block to the Recycle Bin. Handed to thread "Work the backlog, lane 1 of 3 (evening)".

## 2026-12-24 01:55Z PR 18614 (lane 1 thread)
Owner tap "Replace all three". PR https://github.com/litlfred/qou/pull/18614 (issue 18613), branch claude/chirality-birthday-replace, head 1dd99547dad, handed to the merge steward. All gates pass. Close when it merges.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PR #18614 (`9cbab5bf055`, closes #18613): per owner ruling ('Replace all three'), `QOU/Observations/TableauBirthdayGrading.lean` (97 lines, 0 sorry) and `appendix-surreals/tableau-birthday-grading.{ts,md}` are on `origin/main` and `conj:jones-birthday` is retired.
