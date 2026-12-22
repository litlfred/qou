---
# qou-4ads
$schema: bean/1.0.0
title: '[REST S-REST-3] Register or route the 248 unregistered library entries and dedupe codata'
status: todo
type: feature
priority: normal
tags:
    - migration
    - rest
created_at: 2026-10-04T16:35:58Z
updated_at: 2026-12-22T15:32:19Z
parent: qou-5lsb
---

From the REST migration analysis (2026-10-04), story S-REST-3. Full report: docs/audits/2026-10-04-workplan-and-migration/REST_report.md.

3. S-REST-3: Register or route the 248 unregistered library entries and dedupe codata. - Scope: 232 get `references.ts` entries (link-into-structure); 16 are owner-review; codata comes from sci. - Done when: zero unregistered entries; codata values are blob-equal to sci before the qou copy is dropped. - Size M. Depends on: S-REST-1.

Owner hard rule: no math or physics content is changed. Done-when must include the content-parity check.

## 2026-12-15 round-2 reconcile (milestone drain, thread "Drain the stability backlog chores")

Category: migration (owner-gated, cross-repo). Verdict: open; owner-gated platform-migration story, not started in qou. Checked against origin/main and the merged/closed state of every PR this bean names; no merged PR after this bean's last update settles it. Not re-measured beyond that. Ledger: /mnt/project-files/milestone-drain-2026-12-15/batch-stability-specz-gist-work/reconcile.tsv.

## 2026-12-22 — re-measured, derived sync PR opened (thread "Drain the stability backlog chores")

- PR #17347 (issue #17346): re-ran `sync-references-library.py --apply`, which fixes the 423 entries in folio/references whose derived `library` block had gone stale.
- Remaining scope, measured on main 25651c4f3: 276 of 1,076 library dirs are not linked from any `folio/references/<id>.json` library block. `library-propose-references.py` counts 164 with no entry: high 109 (arXiv id and a clean title), medium 13, low 11, and 31 already registered under another key.
- Blocker for the bulk registration: the arXiv API (export.arxiv.org) is refused by this sandbox's network policy, so the high band cannot be checked against arXiv here. The tool itself says its drafts are proposals, not registrations. The next agent with arXiv access should register the high band, one checked batch at a time.
