---
# qou-bfrr
$schema: bean/1.0.0
title: 'Navbar shut: chapters leave an empty band — condense the shut rail (owner choice)'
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

Owner, 2026-12-01, verbatim: "lHS navbar collasped has invsibible chatpers.    need to condense  inset". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

Measured on the published page: shut, the "On this page" rows keep their height and show only a 1-character "·" each, so a band of near-invisible marks sits between § and the Pages icon (before-navbar-collapsed.png). qou-ys57 removes the dots on folding rows, which leaves the band empty (after-navbar-collapsed.png).

Options for the owner:
1. (recommended) Shut, the document index collapses to its § icon alone; opening the bar shows the rows. Cost: one CSS rule in cat-harness navbar-row.css. Risk: the reader cannot see their place in the paper while the bar is shut.
2. Shut, each Vol keeps a short mark (0, I, II …) so the column shows the volumes. Cost: data change in cat-harness-tools (icons) plus CSS. Risk: more marks, which the owner has asked to reduce.
Default if no answer: the empty band stays.

2026-12-03 (session_0151ZZJy). Option 1 built as cat-harness PR https://github.com/litlfred/cat-harness/pull/1453 (issue #1452). It is stacked on #1451 (qou-ugjg). With the rail shut, the document index shows only its § icon. The PR body says the owner's choice is still pending. Screenshots: /mnt/project-files/ui-milestone/ui2/{before,after}-navbar-shut-index-{1400,900}.png and after-navbar-shut-index-open.png. They come from the published page with the CSS swapped in, not from a rebuild. At 900 px there is no visible change, because the rail is a hamburger box there. Still needs the owner: pick 1 (this PR) or 2. If nobody decides, the PR stays unmerged and the band stays.

## 2026-12-07 — UI milestone thread (session_01Qmmkt8jubMAbobwUnGD4eY)

Option 1 (shut rail shows only the § icon) is cat-harness PR #1453; the owner merged it himself on 2026-12-03 14:55Z, which is his choice of option 1. qou's cat-harness pin b323c0dc is ahead of the merge commit (GitHub compare), so the published site carries it. Closed.
