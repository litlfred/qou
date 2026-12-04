---
# qou-im0j
title: 'Issue #10237: Prove the cited results in Lean (cited-result escalation)'
status: todo
type: task
priority: normal
tags:
    - github-issue
    - issue-mirror-2026-12-04
created_at: 2026-12-04T15:51:31Z
updated_at: 2026-12-04T15:51:31Z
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
