---
# qou-lcr2
title: 'lean-cache-restore.sh reports 'not found on origin' for any fetch failure'
status: in-progress
type: task
priority: normal
tags:
    - platform
created_at: 2026-12-03T14:33:07Z
updated_at: 2026-12-03T14:33:07Z
parent: qou-ufju
---

## 2026-12-03 — issue and PR opened
Root cause: git fetch ... 2>/dev/null; any failure (lock from a concurrent fetch in the shared shallow checkout, network, disk) was printed as 'not found on origin'. Fix: ls-remote --exit-code existence check, git's error printed on lookup/fetch failure (exit 2), private ref instead of FETCH_HEAD, one retry, new --check. Issue litlfred/qou#10987, PR #10989. Same defect remains in folio-assistant-sci scripts/lake-cache.sh (no access this session).
