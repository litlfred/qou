---
# qou-vk6f
$schema: bean/1.0.0
title: 'Triage the 305 gaps: write, cite, or reclassify'
status: completed
type: task
priority: high
tags:
    - narrative-proof
created_at: 2026-11-29T14:51:22Z
updated_at: 2026-12-15T01:21:34Z
parent: qou-uisz
---

For each row of gaps.tsv decide: (W) write a narrative proof; (C) cited result, proof by precise citation (theorem and page); (R) not a mathematical claim (comparison with measurement, numerical fit, or q0-pinned value), so reclassify as remark or conjecture. Record the class per row. Owner decides on R rows before any demotion.

Reconciled 2026-12-15 (milestone drain qou-sfms, batch C): done on main @ba19585. python3 scripts/result-completeness-ratchet.py --json classifies all 1,341 result blocks of the qou paper as (a) proved here with a narrative proof, resolving Lean and a current agreeing QA verdict (866), (b) a tracked conjecture (417), or (c) proved elsewhere by citation (58). None is left without a narrative proof: the 305 gaps of 2026-11-29 were written, reclassified as conjectures, or cited by the result-completeness drains of 2026-12-07 to 2026-12-12.
