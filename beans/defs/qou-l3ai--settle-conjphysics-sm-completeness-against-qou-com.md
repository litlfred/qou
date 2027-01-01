---
# qou-l3ai
$schema: bean/1.0.0
title: 'Settle conj:physics-sm-completeness-against-qou: Completeness of the Standard Model against the exhausted operator algebra'
status: in-progress
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:27Z
updated_at: 2026-12-22T11:24:27Z
parent: qou-0uga
targets:
    - 'conj:physics-sm-completeness-against-qou'
---

Tracking bean for the conjecture block conj:physics-sm-completeness-against-qou in the appendix-standard-model chapter of the QOU paper (block status on main 2026-12-22: verified). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

## 2027-01-01 claim
Claimed by the thread "Settle the bond share conjectures" (https://claude.ai/code/session_01VQDpPbuJHwREowuM1JUNfh), coordinator ask 18:00Z. Branch `claude/sm-annex-conjectures-2027-01-01`.

**2027-01-01 20:15Z.** PR #22606 restates the question as one conjecture: no balanced-writhe neutral state on n >= 4 strands (Lean `NeutralStateHigherStrands`). It follows from injectivity of B_n -> H_n(q), open for n >= 5. This bean stays open for that question.

**2027-01-01 21:56Z.** PR #22606 merged. Stays open for the restated question.
