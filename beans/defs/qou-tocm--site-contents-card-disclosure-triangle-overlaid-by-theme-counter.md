---
# qou-tocm
title: 'Site contents card: disclosure triangle drawn over the theme''s list counter (platform CSS, folio-assistant-core)'
status: todo
type: bug
priority: normal
tags:
    - platform
    - site
    - needs-platform-pr
created_at: 2026-11-30T23:55:00Z
updated_at: 2026-11-30T23:55:00Z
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
