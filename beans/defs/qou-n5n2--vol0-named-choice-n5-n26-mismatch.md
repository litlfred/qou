---
# qou-n5n2
$schema: bean/1.0.0
title: 'Vol 0 intro: named choice N5 vs N26 bookkeeping mismatch (for the author)'
status: completed
type: task
priority: normal
tags:
    - source-slip
created_at: 2026-12-11T20:35:00Z
updated_at: 2026-12-24T00:41:25Z
related: [qou-sz0i, qou-4jgs]
parent: qou-q4oa
---

The Vol 0 translation refresh (qou PR #13638) found that the introduction labels one ladder with two named choices. The owner chose to file this for the author rather than repoint every mention (decision card, 2026-12-11 20:33Z).

- intro-sm-26-parameters.md:29 says "odd three-braid closure ladder (N5)".
- intro-named-choices.md says N5 was "Merged into the lepton ladder", and also that the even ladder in N26 replaced it ("former N5").
- intro-eightfold-status.md:10 calls the even ladder "named choice N5".

Decide which named choice each mention should cite, then fix the three files. The translations follow the source and need only a re-extract once fixed. Report: translations/qa/vol0-refresh-2026-12-11.md.

## 2026-12-19 — bean hygiene (qou-w3yy)

Had no parent (orphan). Parent set to `qou-q4oa` by the owner-approved 2026-11-22 rule (orphans get a topical epic): owner-gated source slip; epic "Statement-correctness reports (owner-gated content changes)". Old parent: none.

## 2026-12-20 claimed
Fix on branch claude/n5-ladder-citation-1797763881 (SM row 9 and N39 row cite N5 for the even ladder); waiting on owner card before PR.

2026-12-24: re-measured on main 6dec31ca1a8. The fix is on main (commit 1fe60c12b84 is in its history): intro-sm-26-parameters.md row 9, intro-eightfold-status.md and the N39 row of intro-named-choices.md all cite N5 for the even ladder T(2,2g), and "odd three-braid closure ladder" no longer occurs. Closed.
