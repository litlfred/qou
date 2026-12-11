---
# qou-ugjg
$schema: bean/1.0.0
title: 'Navbar shut: only the pin [>] in the icon tray (cat-harness)'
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

Owner, 2026-12-01, verbatim: "when navbar is closed i only want [>] not the other icons, so only one icon in lowe left  (on LTR langagues)". Source: docs/coordination/owner-rulings.md, row 2026-12-01 "Site and paper presentation feedback (screenshots)".

Before: shut, the strip's foot shows five icons (pin, QR, light/dark, folio, harnesses).
Fix: cat-harness site-chrome/assets/css/navbar-row.css hides every tray slot but .fa-nav-pin in both shut states; they return when the bar opens.
- Issue litlfred/cat-harness#1450; PR litlfred/cat-harness#1451 (branch claude/project-thread-k2pl0g, 366a942). Not merged.
- Screenshots: before-navbar-collapsed.png / after-navbar-collapsed.png.
Not verified: RTL and narrow rail screenshots.
Done when: merged and qou re-pinned.



## 2026-12-05 — closed (UI milestone thread, session_0151ZZJx)

The fix PR is merged and qou main's index.lock.json pins a commit that carries it (GitHub compare: pinned sha is ahead of the merge commit). gh-pages was rebuilt 2026-12-05 10:03Z. Closed under bean qou-ufju.
