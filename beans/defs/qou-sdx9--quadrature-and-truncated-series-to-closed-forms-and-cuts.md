---
# qou-sdx9
title: 'Quadrature and truncated series to closed forms or closed-form cuts'
status: todo
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-04T19:20:00Z
parent: qou-sdx0
---

316 numeric quadrature calls (151 files), 474 truncation sites (90 files, rust 45). An integral becomes its closed form (dilog / Clausen / Bloch value) or an exact rational bound; a truncated series gets a closed-form remainder so the output is a cut, not a float. Related: divided-power strangler, Habiro/adic cuts.

## 2026-12-07 — new machinery that may unlock this (bean scan)

Thread "Scan beans for newly tractable compute wins", 2026-12-07. A match, not a result: nothing below was run.

Two families of truncation sites now have exact remainders: Hasse-type series via the exact rate C/(N+1) on located cuts (Hasse branch, `HasseConvergence`), and mass-tower slot sums via `slot_renewal` / `observation_renewal` (PR #12649). Euler q-exponential and its q-difference equation on cuts over Q (PR #12683, `Core/QExpEulerStep.lean`) covers q-exponential tails. `li_2_q` already stops on a proved bound. Coordinate with the thread draining non-exact compute (qou-sdx10).
