---
# qou-bfrr
title: 'Navbar shut: chapters leave an empty band — condense the shut rail (owner choice)'
status: todo
type: task
priority: normal
tags:
    - platform
    - site
    - needs-owner
created_at: 2026-12-03T13:45:00Z
updated_at: 2026-12-03T13:45:00Z
parent: qou-ufju
---

Owner, 2026-12-01, verbatim: "lHS navbar collasped has invsibible chatpers.    need to condense  inset". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

Measured on the published page: shut, the "On this page" rows keep their height and show only a 1-character "·" each, so a band of near-invisible marks sits between § and the Pages icon (before-navbar-collapsed.png). qou-ys57 removes the dots on folding rows, which leaves the band empty (after-navbar-collapsed.png).

Options for the owner:
1. (recommended) Shut, the document index collapses to its § icon alone; opening the bar shows the rows. Cost: one CSS rule in cat-harness navbar-row.css. Risk: the reader cannot see their place in the paper while the bar is shut.
2. Shut, each Vol keeps a short mark (0, I, II …) so the column shows the volumes. Cost: data change in cat-harness-tools (icons) plus CSS. Risk: more marks, which the owner has asked to reduce.
Default if no answer: the empty band stays.
