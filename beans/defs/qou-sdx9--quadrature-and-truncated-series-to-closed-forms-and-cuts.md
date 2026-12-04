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
