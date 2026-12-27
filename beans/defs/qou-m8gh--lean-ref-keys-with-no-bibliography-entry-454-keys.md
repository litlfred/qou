---
# qou-m8gh
title: 'Lean -- Ref: keys with no bibliography entry (454 keys, check-citation-keys.py)'
status: todo
type: task
priority: normal
created_at: 2026-12-27T17:52:04Z
updated_at: 2026-12-27T18:20:00Z
parent: qou-1qhv
---

check-citation-keys.py on origin/main bc5eac3444 (2026-12-27) reports 454 distinct lean-ref keys over 1423 sites that resolve to no folio/references entry; md and ts paths are clean. Most are in the Nuclear/ and StandardModel/ bridge modules, and most sites already carry author, journal, volume and page beside the key. Register entries a batch at a time, each verified against a publisher or index page.


## 2026-12-27 batch 1: PR https://github.com/litlfred/qou/pull/20913 (head beed3a756c)

Registered yukawa1935, wigner1934, ward1950, weinberg1979, weinberg-treiman1959, whitney1937 and witten1982, each checked on a publisher or index page (each entry's note says which); 454 -> 447 keys. ward1950's DOI follows the APS scheme and was not resolved separately. arXiv abs pages are reachable from these sessions; doi.org, crossref, openalex, inspirehep (curl) and the APS abstract pages are not. Scilit and Numdam via WebFetch worked. Left open: the other 447 keys.

## 2026-12-27T18:20Z — range claim, thread "Drain stability epic, fourth sibling"

Claimed: keys t through z (41 keys after batch 1's seven), working from the end of the alphabet. The exposition thread works from the start. Batches go on PR #20804's branch (claude/project-thread-ydiqqf), about ten keys per push, each entry verified on a publisher or index page and noted in the entry.
