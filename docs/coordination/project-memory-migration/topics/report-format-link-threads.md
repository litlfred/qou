---
name: report-format-link-threads
description: Merge/status tables to the user must include a column linking each PR's thread
metadata:
  type: feedback
  modified: 2026-12-03T16:05:21.440Z
---
In merge/status tables, add a Thread column linking each PR's owning thread as `[thread title](#cmsg_…)` next to the PR link.

**Why:** user, 2026-12-03 16:02Z: "make sure threads are linked in table... hard to see which thread to which PR".

**How to apply:** find the thread id in the PR body's attribution line (`thread=cmsg_…`). Columns: PR | Thread | Status | Reason. Related: [[merge-authority-2026-12-03]].
