---
# qou-ascv
$schema: bean/1.0.0
title: Re-pin cat-harness-tools 21fb2c8, folio-assistant-core bd9f4d3, folio-assistant-sci 2c9c322
status: completed
type: task
priority: normal
created_at: 2026-11-28T17:39:55Z
updated_at: 2026-12-03T13:30:00Z
parent: qou-n4r9
---

Branch `claude/repin-platform-20261128`. Re-pin qou to the platform main commits that carry the merged fixes:

- cat-harness-tools 21fb2c8ff8202d3c6bb694f7e8ea4128c1e35281 (#2526 QA refresh decide-job; #2528 exports/pandoc install, root prune, chapter split)
- folio-assistant-sci 2c9c322caff5583604e39f22d280ac2efabb4d9d (#228 re-pin; #230 lean publishedByBuild)
- folio-assistant-core bd9f4d3a2d73b95a0e8853489674b55d92adc4f9 (#879 re-pin to eda30ab; #880 bibliography base)

Written with `mount:remote --seed ... --consent-by litlfred` and `WORKFLOW_PINS_WRITE=1 mount:remote`. Merge after qou#10058 (site.build.keep papers), which the site thread owns.

Owner consent: decision card cmsg_01H9cBvdoT3vcjHkS7QAyTqgCxfQiH3DJi3orViuRAjWme ("Open qou PRs and merge all", 2026-11-28T17:33:28Z).



PR: litlfred/qou#10100 (draft).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-03 — closed: landed (Stability migration sweep)
Session: https://claude.ai/code/session_0151ZZJy1AVkFZ7kVUxgipSw
- PR #10100 merged on 2026-11-28T17:49:55Z. Commit ecb5a05a26e is an ancestor of main (GitHub compare API: status ahead, behind_by=0). It touches index.config.json, index.lock.json, compute-qa.yml and site-publish.yml.
- Since superseded: main's index.lock.json (pinnedAt 2026-12-02T10:59:05Z) pins cat-harness-tools 5908e5d0, folio-assistant-core bebd361f and folio-assistant-sci 5497739b, all newer than this bean's targets.
