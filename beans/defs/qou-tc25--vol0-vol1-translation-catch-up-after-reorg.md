---
# qou-tc25
$schema: bean/1.0.0
title: 'Vol 0 + Vol I translation catch-up (ar es fr ru zh), once the source settles'
status: todo
type: task
priority: normal
tags:
    - translation
created_at: 2026-12-25T14:20:00Z
updated_at: 2026-12-25T14:20:00Z
parent: qou-lpep
related: [qou-tr1n]
---

Vol I (qou #13579) and Vol 0 (qou #13638) were fully translated by Dec 19. Since then main has changed these chapters heavily and Vol I grew from 4 to 11 chapters (three-volume reorg). Measured 2026-12-25 on main: about 3,800 paragraphs per locale in the original nine catalogues are untranslated (English fallback), ~1.05M source characters per locale, before counting the seven new Vol I chapters. Coordinator pick 2026-12-25: wait for the source to settle, then do one pass. Subsumes qou-tr1n (stale introduction cells).

## Start signal ("settled")
Start when BOTH hold:
1. Commits on main touching the Vol 0 + Vol I chapter directories (folio/quantum-observable-universe/<chapter>/ for every chapter listed under Vol 0 and Vol I in meqou-volumes.ts, plus the Vol 0 annexes) stay at or below 30 per day for 3 consecutive days.
   Daily counts for reference: Dec 19: 130, Dec 20: 133, Dec 21: 40, Dec 22: 518, Dec 23: 574, Dec 24: 177, Dec 25 (to 14:00Z): 37.
2. The Vol 0 and Vol I `chapters` lists in meqou-volumes.ts are unchanged for those 3 days.

Count with: `git log --oneline --since=<day> --until=<day+1> origin/main -- <chapter dirs> | wc -l`.

## Method (proven Dec 11–19)
Memory note translation-refresh-un-languages. Re-extract every catalogue from the current source with cat-harness-tools pipeline/pot-extract.ts (extractor fixes from cat-harness-tools #2658), keep main's `msgctxt "title"` entries that come from outside the chapter directories, fill msgstr from main first then translation memory, give edited paragraphs `prev_src`/`prev_tr`, translate in chunks with the token gate, then a blind round trip (20+ segments per locale) and fix every major.

## Done when
Every active entry of the Vol 0 and Vol I catalogues is translated in all five locales, the token gate reports 0 problems, the round-trip QA report is committed under translations/qa/, and the PR is marked ready.
