---
# qou-lcr2
$schema: bean/1.0.0
title: "lean-cache-restore.sh reports 'not found on origin' for any fetch failure"
status: in-progress
type: task
priority: normal
tags:
    - platform
created_at: 2026-12-03T14:33:07Z
updated_at: 2026-12-07T13:50:00Z
parent: qou-ufju
---

## 2026-12-03 — issue and PR opened
Root cause: git fetch ... 2>/dev/null; any failure (lock from a concurrent fetch in the shared shallow checkout, network, disk) was printed as 'not found on origin'. Fix: ls-remote --exit-code existence check, git's error printed on lookup/fetch failure (exit 2), private ref instead of FETCH_HEAD, one retry, new --check. Issue litlfred/qou#10987, PR #10989. Same defect remains in folio-assistant-sci scripts/lake-cache.sh (no access this session).

## 2026-12-07 — UI milestone thread (session_01Qmmkt8jubMAbobwUnGD4eY)

qou PR #10989 merged (qou side done). The same defect is still in folio-assistant-sci scripts/lake-cache.sh (`git fetch ... 2>/dev/null` then "not found on origin" at line ~530 of the pinned copy); porting the fix there now.
