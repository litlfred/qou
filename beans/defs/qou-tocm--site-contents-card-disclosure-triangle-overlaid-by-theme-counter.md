---
# qou-tocm
$schema: bean/1.0.0
title: 'Site contents card: disclosure triangle drawn over the theme''s list counter (platform CSS, folio-assistant-core)'
status: completed
type: bug
priority: normal
tags:
    - platform
    - site
    - needs-platform-pr
created_at: 2026-11-30T23:55:00Z
updated_at: 2026-12-05T10:22:28Z
parent: qou-ufju
---

Owner, 2026-11-30 (verbatim): "on the card table of contents it shows both the
opening closing triangles as well as a b and it's hard to see because they're
overlaid on top of each other so it looks weird."

Reproduced (Playwright, live site en/quantum-observable-universe/index.html,
contents card): "1▼ Vol 0 Front matter", "a▼ Introduction", "b▼ Authors' Note".

Cause: the just-the-docs theme numbers every ordered-list item with
`.main-content ol > li::before { position: absolute; left: -1.6em;
content: counter(step-counter) }` (and lower-alpha for nested lists). The
contents card's expandable entries are `<li><details><summary>`, and the
summary's native disclosure marker is drawn at the same spot.

Fix (one rule, folio-assistant-core scripts/build-document-site.ts, the
contents-card CSS after `.fa-contents details.fa-contents-sub > summary`):

    .fa-contents li:has(> details)::before { content: none; display: none; }

Verified by injecting the rule into the live page: the triangles show alone,
and leaf entries keep their a/b/c counters. Not pushed, because
folio-assistant-core is outside the qou session's GitHub scope. Platform PR
needed, then a re-pin of core in qou.

Reported by the front-matter sibling of the M_tower lead
(session_01EucfRosd83tRSqn9uD9X2X); related qou PRs #10549 (introduction) and
#10544 (abstract).


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `(none)` -> `qou-5vkl`. It was an orphan; it is a platform CSS bug, under the platform tooling milestone `qou-5vkl`. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.


## 2026-12-03 — moved to the UI milestone; platform PR open (session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-5vkl` -> `qou-ufju` ("UI and site presentation"), the milestone the
owner asked for to collect UI items. Fix opened as
litlfred/folio-assistant-core#929 (issue #923): in `CONTENTS_CARD_STYLE`,
`.fa-contents ol > li::before { content: none; display: none; }` plus
`counter-increment: none`, scoped under `.fa-doc` so it outranks the
just-the-docs `step-counter` rule. Before/after screenshots in
`/mnt/project-files/ui-milestone/` (before/after-contents-card.png). After
merge qou needs a re-pin of folio-assistant-core; not done here.



## 2026-12-05 — closed (UI milestone thread, session_0151ZZJx)

The fix PR is merged and qou main's index.lock.json pins a commit that carries it (GitHub compare: pinned sha is ahead of the merge commit). gh-pages was rebuilt 2026-12-05 10:03Z. Closed under bean qou-ufju.
