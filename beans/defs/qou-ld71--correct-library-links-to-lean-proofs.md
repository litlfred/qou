---
# qou-ld71
$schema: bean/1.0.0
title: 'Check every library candidates.json entry marked proved against its Lean declaration'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
    - library
parent: qou-pcit
created_at: 2026-12-22T22:30:00Z
updated_at: 2026-12-23T00:30:00Z
---

71 entries of library/*/candidates.json are marked `proved-here` or `formalized`. Many link to an unrelated theorem of a file that merely cites the paper. Read each cited statement against the Lean statement, repair or withdraw the link, and set the status to what is proved.

## Done when

Every such entry on main links to an existing declaration that proves the cited statement, or no longer claims a proof.

Claimed 2026-12-22 by thread "Prove cited descent and Bring results in Lean", session https://claude.ai/code/session_01Qmmkt5SFscHwDpFEuB2awc

2026-12-22: PR #17736 (issue #17723). 7 proved, 25 partial or stated, 39 without proof; the list is in the PR. Close when it merges.

2026-12-23: closed. PR #17736 merged (d5c44bdc4d): every entry marked proved now links to a declaration that proves it, or no longer claims a proof.
