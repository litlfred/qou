---
# qou-im0j
title: 'Issue #10237: Prove the cited results in Lean (cited-result escalation)'
status: in-progress
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-23T17:15:00Z
parent: qou-5vkl
---

Mirror of GitHub issue https://github.com/litlfred/qou/issues/10237 (no bean was named in it).
Merged PRs that reference it: #10238.

Next step: read the merged PRs against the issue. If they settle it, mark this bean
completed and close the issue. Otherwise record what is still open here.

## Issue text (copied 2026-12-04)

Owner rule (2026-11-28): a cited result is not left as a citation. Each one is stated in Lean, never with `sorry` or `axiom`, and is proved where possible. The declaration carries `Cited result: <id>` in its doc comment.

Scope: the 50 results extracted by `folio-assistant-sci/scripts/cited-result-audit.py`. They split as follows:
- proved now
- can be proved directly
- the citation points at the wrong node and needs repointing
- need topology infrastructure (coordinated with PR #10156)
- need new foundations, which the owner has chosen to build

No empirical values are used in any proof.

Work branch: `claude/cited-results-lean-2026-11-28`.
Session: https://claude.ai/code/session_01Qmmkt4iE3CahLg8FmbeuUL

2026-12-05 triage (thread "Triage the 41 untracked qou issues"): Kept open. #10238 proved Bring, Masbaum, Mathas, Garoufalidis-Wheeler, Kirillov. Open: Halverson-Ram Thm 2.4 (r=1), Garoufalidis-Gu-Marino Thm 9, Nguyen-Tran Lemma 2.1, repoint 10 wrong-node citations, foundations for 20 blocked results; the audit misses theorem:I ids.

## 2026-12-15 — re-checked against merged PRs (milestone drain, batch D)
The issue was already checked against its merged PRs in the 2026-12-05 triage (comment on the issue), and its open items still stand. No PR merged since then settles them. Stays todo; the issue stays open.


## 2026-12-15 round-3 re-measure (milestone drain slice 03, session https://claude.ai/code/session_01Qmmkt79rT34hnuXQKJKy76)

Category: math/content. Verdict: open; math or content, owned elsewhere or too large for this round; no card. Checked against origin/main 13a638a0c2. Ledger: /mnt/project-files/milestone-drain-2026-12-15/r3-slice-03-work/reconcile-new57.tsv.



## 2026-12-23 claim (lane 3, session https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed 17:15Z for the stabilization drain (owner: "Try all that you can").
