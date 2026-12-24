---
# qou-4jgs
$schema: bean/1.0.0
title: 'Vol I source slips that touch a core definition or q0 (owner tap needed)'
status: completed
type: task
priority: normal
tags:
    - source-slip
    - owner-tap
created_at: 2026-12-11T19:55:00Z
updated_at: 2026-12-22T12:10:00Z
related: [qou-h0v1]
parent: qou-q4oa
---

The Vol I UN-language translation refresh (qou PR #13579) found these slips. The clear math slips were fixed in qou PR #13603, by Carl's tap on 2026-12-11 19:42Z, "Fix the 10 clear slips now". The items below change a core definition, a master parameter or an axiom count, so each one needs Carl's own tap. The list with proposed fixes is in project files: vol1-translation-refresh-2026-12-11/source-fixes-math.md, group B.

1. quantum-universe.md:3 (definition of quantum universe) requires "an involutive braided anti-automorphic antipode". #342 says the antipode need not be an involution, and O_q(SU(2)) (q ≠ ±1), the main example, is not involutive. Proposed: drop "involutive".
2. tannaka-krein-overview.md:8 says q's value is fixed by "the weak-sector lepton-to-electron mass ratio". The introduction and the Nov 28 pin say m_p/m_e. Proposed: "proton-to-electron mass ratio".
3. quantum-universe-su2.md:11 says "all four axioms". The definition has three. Proposed: "three".
4. emergence-intro.md:1 says "the four axioms" of a QOU, but qou-axioms-physical-reading.md says five conditions. Make the counts agree.

## Done when

Carl has tapped on each item, and the chosen fixes are merged with the catalogues (translations/<loc>/*.po) updated to match.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-q4oa` by the owner-approved 2026-11-22 rule (orphans get a topical epic): owner-gated source slip. Old parent: none.

## 2026-12-21T22:13Z (thread "Work the backlog, lane 1 of 3 (evening)")
Re-checked on main a2f8728695: items 2, 3 and 4 no longer appear in the text. Item 1 (the word "involutive" in def:quantum-universe) remains; the owner dropped the axiom S∘S = id on 2026-12-05 and the Lean has no such field. Owner card posted (drop the word and state the condition in ex:involutive-structure-example).

## 2026-12-21, backlog lane 2 (evening)

Branch `claude/project-thread-7qhxct` (commit dc1222fe44), pull request waiting for the owner's card. Antipode no longer "involutive"; "four axioms" in the definition; axiom-independence says "first three". Items 2 and 4 were already fixed on main.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: the owner tapped "Open it, bin the old file" (DR-1161). PR #17002 (issue #17001), head 2ef658befa, is with the merge steward. The involutive-structure example is left to lane 1 (issue #16996): its S o S = id wording is under question by the owner.

## 2026-12-21, backlog lane 2 (evening)

2026-12-22: PR #17002 is merged into main at 2ac0bf9141. All four items are fixed on main. The involutive-structure example stays with lane 1 (issue #16996).

## 2026-12-22T10:15Z (thread "Work the backlog, lane 1 of 3 (evening)")
"Involutive" left the definition with #17002. PR #17133 (issue #16996) rewrites the example with the ribbon twist, S∘S = θ_A (owner tap 2026-12-22 02:04Z). Close when it merges.

## 2026-12-22: closed
PR #17133 merged 11:21Z (ae726d323e), with the owner's OK on a card; content checked on main.
