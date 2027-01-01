---
# qou-lgej
$schema: bean/1.0.0
title: Refresh docs/audits/2026-12-22-lean-external-inputs.md from the current inventory script
status: completed
type: task
created_at: 2026-12-28T18:54:20Z
updated_at: 2026-12-28T20:55:30Z
parent: qou-5vkl
---

About twenty results that the table lists as open are now concluded by theorems on main. The script parse fix from qou-w2k8 (PR 21332) also moves several more. Rerun scripts/lean-external-input-inventory.py on main and regenerate the table. This is a docs chore, so it needs no owner card.

## 2026-12-28 18:54Z claimed
Claimed by 'Clear stalled milestone items, part 1' (session_01Qmmkt7PMZNBmBucEeLrTrE).

Audit refreshed on 3a75027f21 in PR 21380 (issue 21379): 46 linked hypotheses, 44 concluded, the other two proved in corrected or expanded form; 23 of 47 assumed unlinked candidates still open for the script. Complete when the PR is merged.

PR 21380 merged 2026-12-28: table of external inputs re-measured on main (46 linked, 44 concluded; 65 unlinked candidates). https://claude.ai/code/session_01Qmmkt7PMZNBmBucEeLrTrE
