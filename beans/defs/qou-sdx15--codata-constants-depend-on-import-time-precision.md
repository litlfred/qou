---
# qou-sdx15
$schema: bean/1.0.0
title: 'CODATA constants depend on the precision active at import'
status: completed
type: bug
priority: low
tags:
    - nonexact-compute
created_at: 2026-12-11T20:30:00Z
updated_at: 2026-12-12T11:00:00Z
parent: qou-sdx0
---

Found in qou-sdx10 (PR #13593). `codata_2022_source._load_mpf`, `codata_constants._load_mpf`, `_mpf50` and `_ame_binding_mev` parse their decimals at `max(50, mp.dps)` at IMPORT time. So `M_E_MEV`, the validation masses and the AME bindings carry different binary values, about 1e-51 relative apart, depending on which module set `mp.dps` first.

Example: the deuteron ledger's 50-digit error fields moved in their last digits when its own `mp.dps = 60` line was removed.

PR #13593 records each constant's published decimal (`codata_2022_source.SOURCE_DECIMALS`), and `certified_cut.src(x)` reads it; the ball paths use that. The mpf consumers are still order-dependent.

Fix options:
- Parse at a fixed width that is independent of the ambient precision.
- Or move consumers to `src(x)`.

Either one changes some witnesses' last digits, so check them under the P1 rule of docs/audits/2026-12-07-sdx10-interval-cut-design.md.

2026-12-12: PR 13790 merged; marked completed by the handoff-bean thread at the coordinator's request (the exact-forms thread's push to the beans branch failed in its container).
