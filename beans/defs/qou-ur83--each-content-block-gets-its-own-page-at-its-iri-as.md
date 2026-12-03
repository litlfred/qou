---
# qou-ur83
title: 'Each content block gets its own page at its IRI, as a backup when the paper page fails to load'
status: todo
type: task
priority: normal
tags:
    - platform
    - site
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-03T13:45:00Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "loading..." and "Shuold have a back up way to see source ifload failes.. each content block has an IRI and should have its own visdualiser/page". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

At the core pin bebd361 the paper page fills blocks lazily ("Loading…" placeholder) and, when a chunk fails, replaces itself with index.hydrated.html (the whole document on one page; scripts/build-document-site.ts lines ~1006, ~1129). So a failed load has one fallback already. What is missing: a page per block at its IRI (with the block's source link), so a link to one block works without the 22 MB hydrated page.
Platform work in folio-assistant-core. Not started.
