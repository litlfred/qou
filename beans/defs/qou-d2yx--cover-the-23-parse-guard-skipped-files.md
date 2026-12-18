---
# qou-d2yx
$schema: bean/1.0.0
title: Cover the 23 parse-guard-skipped files
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-10-04T15:10:20Z
updated_at: 2026-12-15T14:03:35Z
parent: qou-9nnz
---

Extracted 2026-10-04 from the prose of session log `qou-psjm` (work had no bean).

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8328, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.



## 2026-12-15 — tool fixed in PR (milestone drain qou-sfms, round 2, batch compute-binding)
Dry run of scripts/drain-reference-literals.py --scope all on main 088284e8f4 skipped 7 files (was 23). Cause: the import was anchored to the first line of a parenthesised import. PR https://github.com/litlfred/qou/pull/14696 (issue #14695) places it by AST and stops rewriting literals inside comments. After the fix: 0 skipped, 18 literals in 12 files, all compile. Complete when the PR merges; running the drain on the producers is a separate change.



## 2026-12-15 — PR merged (milestone drain qou-sfms, round 2)
https://github.com/litlfred/qou/pull/14696 merged: the drain tool skips 0 files (was 7). Running the drain on producers is separate work.
