---
# qou-jhfp
$schema: bean/1.0.0
title: Add the general seminormal representation over Module.End
status: completed
type: task
priority: normal
tags:
    - github-issue
    - filed-2026-12-22
created_at: 2026-12-22T11:22:15Z
updated_at: 2026-12-22T11:48:57Z
parent: qou-rtxm
---

Mirrors GitHub issue https://github.com/litlfred/qou/issues/16746 (#16746). Filed 2026-12-22 when the owner chose "File all of them" for open research with no bean. Read the issue for its current state before working; if it is already done, close both with quoted evidence.

## Closed 2026-12-22 (Bragg/FCC thread)

Already landed: commit 10dca951e4 (PR #16827, merged 2026-12-21), "Add seminormalRepEndOf: the general seminormal representation over Module.End"; `SeminormalBridge.lean` proves `seminormalRepEndOf_eq_conj`. Issue #16746 tracked exactly that first step and is closed. Migrating importers is separate.


## Importer migration decision, 2026-12-22 (drum thread)

Batches 1-4 (PRs #16843, #16868, #16880, #16933) moved every trace-form statement to seminormalRepEnd, and PR #17154 added the End forms of representation equivalence (EndRepEquiv, seminormalRepEnd_not_equiv_of_ne) and the Murphy eigenvectors (seminormalRepEnd_qJM_single). The 21 files that still use the matrix-form seminormalRepOf are left as they are: 5 are in mass theory (another lane), 3 define it, and the rest work with matrix entries, Wedderburn matrix-algebra products or ring forms. They hold about 200 of the repo's ~29,700 matrix uses, and SeminormalBridge (seminormalRepEndOf_eq_conj) already gives the End reading. Decided by the coordinator on the thread's recommendation (no content change; can be revisited).
