---
# qou-ur83
$schema: bean/1.0.0
title: Each content block gets its own page at its IRI, as a backup when the paper page fails to load
status: completed
type: task
priority: normal
tags:
    - platform
    - site
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-05T10:22:29Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "loading..." and "Shuold have a back up way to see source ifload failes.. each content block has an IRI and should have its own visdualiser/page". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

At the core pin bebd361 the paper page fills blocks lazily ("Loading…" placeholder) and, when a chunk fails, replaces itself with index.hydrated.html (the whole document on one page; scripts/build-document-site.ts lines ~1006, ~1129). So a failed load has one fallback already. What is missing: a page per block at its IRI (with the block's source link), so a link to one block works without the 22 MB hydrated page.
Platform work in folio-assistant-core. Not started.

2026-12-03 (session_0151ZZJy). Built in folio-assistant-core PR https://github.com/litlfred/folio-assistant-core/pull/931 (issue #930), branch claude/block-page-fallback-2026-12-03. (1) Each block's page at its IRI (v0/papers/<doc>/blocks/<id>/) now shows the block's text, with math, and a Source link to the file on GitHub; before, it showed only metadata. (2) When a block fails to load, the paper page no longer jumps to the 22 MB whole-document page. The block shows a note with links to its own page and to the whole-document page. Tests: 5 new, pass; 16 build-document-site tests fail the same before and after (environment: init-folio prefix binding). Screenshots: /mnt/project-files/ui-milestone/ui2/{before,after}-block-{stale,fail,iri-page}.png. Loader images come from the published page with the loader swapped in, not from a rebuild. Open until merged, qou is re-pinned, and the site is rebuilt.



## 2026-12-05 — closed (UI milestone thread, session_0151ZZJx)

The fix PR is merged and qou main's index.lock.json pins a commit that carries it (GitHub compare: pinned sha is ahead of the merge commit). gh-pages was rebuilt 2026-12-05 10:03Z. Closed under bean qou-ufju.
