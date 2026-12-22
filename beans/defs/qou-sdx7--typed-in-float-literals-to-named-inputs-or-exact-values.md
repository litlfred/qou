---
# qou-sdx7
$schema: bean/1.0.0
title: 'Typed-in float literals: named empirical inputs or exact values'
status: in-progress
type: task
priority: normal
tags:
    - nonexact-compute
    - strangler
created_at: 2026-12-04T19:20:00Z
updated_at: 2026-12-22T22:39:00Z
parent: qou-sdx0
---

1634 typed-in floats (4+ significant digits) in 340 python files, 243 in rust. Heaviest: computations/generate-appendix-table-v2.py (182), generate-appendix-table.py (92), all-elements-knot-table.py (90), witness_regen_classify.py (41), knot-particle-generation.py (40). Each is either an empirical input (CODATA/AME, goes to a labelled input table with its edition) or a derived value (compute it exactly instead of pasting it).

_2026-12-22T20:37:35Z_ — Claimed by Antigravity swarm (Worker 2 — Batch 1 typed-in float literals to named empirical inputs or exact values, branch antigravity/sdx7-literals-batch1-2026-12-22).

_2026-12-22T21:03:05Z_ — Batch 1 READY PR #17641 (Refs #17640, head `a5827d95e026`, 12 pure-`literal` Python scripts / 23 literal sites drained [10/12 files -> 0] via canonical CODATA/AME/registry imports and exact Bloch–Wigner/Fraction expressions, KG-UPDATE PASS). Rolling into Batch 2.

_2026-12-22T21:15:15Z_ — Batch 2 READY PR #17645 (Refs #17640, head `32f7fec3cbe3`, 13 pure-`literal` scripts / **51 literal sites drained** [12/13 -> 0, incl. all 27 AME2020 entries in `all-elements-knot-table.py`]; cumulative **25 scripts, 74 literal sites** drained across #17641 + #17645, KG-UPDATE PASS). Rolling into Batch 3.

_2026-12-22T21:27:52Z_ — Batch 3 READY PR #17661 (Refs #17640, head `7b2755c36be6`, 11 pure-`literal` scripts / **100 literal sites drained** [9/11 -> 0, incl. `generate-appendix-table-v2.py` 56->0 & `generate-appendix-table.py` 29->2]; cumulative **36 scripts, 174 literal sites** drained across #17641, #17645, #17661, KG-UPDATE PASS). Rolling into Batch 4.

_2026-12-22T21:41:00Z_ — Batch 4 READY PR #17673 (Refs #17640, head `d997677199c6`, 15 pure-`literal` scripts / **24 literal sites -> 0**; cumulative **51 scripts, 198 literal sites** drained across #17641, #17645, #17661, #17673, KG-UPDATE PASS). Rolling into Batch 5 (canonical CODATA/AME/sibling-witness/closed-form conversions).
- **2026-12-22 Batch 5 (`#17701`, head `9a381313e7f7`, Ready):** Drained 53 genuine `literal` sites (`53 -> 0`) across 13 scripts via live sibling-witness reads, exact closed forms, `sys.float_info.epsilon`, and `mp.catalan` (8 witnesses restamped; all QA gates + `KG-UPDATE: PASS`, 0 conflicts). Cumulative `qou-sdx7`: 64 scripts, 251 `literal` sites drained across 5 Ready PRs (`#17641`, `#17645`, `#17661`, `#17673`, `#17701`).
- **2026-12-22 Batch 6 (`#17732`, head `06ffa3d378f4`, Ready) + `#17661` clean rebase (`7c1c165646da`, `MERGEABLE`):** Drained 20 genuine `literal` sites (`24 -> 4`, 9/10 files -> 0; 8 witnesses restamped; all QA gates + `KG-UPDATE: PASS`, 0 conflicts), completing the fast (<45s) clean sweep of pure-`literal` Python files. Cumulative `qou-sdx7`: 74 scripts, 271 `literal` sites drained across 6 Ready PRs (`#17641`, `#17645`, `#17661`, `#17673`, `#17701`, `#17732`). Final slow clean sweep (6 remaining genuine candidates) dispatched as Batch 7.
