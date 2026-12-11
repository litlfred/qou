---
# qou-kwn0
$schema: bean/1.0.0
title: 'Front page: abstract full width; Contents card beside author, languages and PDF (owner choice of layout)'
status: completed
type: task
priority: normal
tags:
    - platform
    - site
    - needs-owner
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-07T13:50:00Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "put abstract as full width.. put TOC cards with paper author, language PDF intro jun". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

Still so on the published page (before-paper-top.png): the abstract runs in a column to the left of the Contents card (.fa-front-grid in folio-assistant-core scripts/build-document-site.ts).

Recommended layout (judgement): a header grid with title block on the left (author, date/commit, language badges, PDF/Word links) and the Contents card on the right; the abstract below, full width. Cost: a layout change in build-document-site.ts (front-matter HTML + CSS), one core PR, a re-pin. Risk: the card grows long when opened and pushes the abstract down; keep it closed by default? That is the owner's call.
"intro jun" is unclear (perhaps "intro" too); ask.

## 2026-12-07 — UI milestone thread (session_01Qmmkt8jubMAbobwUnGD4eY)

Claimed. Building the owner's layout (abstract full width below; Contents card beside the author, language and PDF block) in folio-assistant-core build-document-site.ts, with before/after screenshots. The owner's words already ask for this layout; only details (card open or shut) are a judgement, stated in the PR.

Correction, same day: already built. folio-assistant-core `titleWithContents` (scripts/build-document-site.ts) puts the title, download line (PDF, Word, all formats), language badges, author and date in `.fa-front-main`, the Contents card in `.fa-front-side` beside them, and the abstract after the grid at full width. The qou pin carries it, and gh-pages (built 2026-12-07 12:40Z from e38f299) has the abstract after the grid. Screenshots of the published page rendered offline (math engine blocked in that render, so TeX shows raw): /mnt/project-files/ui-milestone-2026-12-07/now-top-1400.png and now-top-700.png. Closed; no PR needed.
