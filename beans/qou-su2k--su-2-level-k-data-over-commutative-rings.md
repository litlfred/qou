---
# qou-su2k
$schema: bean/1.0.0
title: 'SU(2) level-k modular data over commutative rings instead of domains and fields'
status: completed
type: task
parent: qou-pddf
priority: normal
created_at: 2026-12-23T13:43:11Z
updated_at: 2026-12-23T16:51:42Z
---

Owner 2026-12-23: If a proof is over a field, reprove COMMRING r.

2026-12-23T13:43:11Z, lane R5-N7. Done in Lean and text on local branch tmp-kirby, head 5527eb0be7 (bundle round5/e-restricted/ring-forms.bundle; before/after in round5/e-restricted/su2-level-k-before-after.md). New: MathlibExt/RegularRootOfUnity (RegularRoot), TLVacuumRow.LevelRoot, nondegenerate_iff_regular, exists_simple_not_mvn_std. S, T, Verlinde, Gauss sum, surgery on chains and plumbing trees: any commutative ring with a regular root. Hopf links of Jones-Wenzl projectors: units [1..k+1]. Simple objects of the quotient: local ring (false with a nontrivial idempotent, proved). All gates pass. Card is up; no PR before the owner approves and 18279 has merged.

2026-12-23T13:57:33Z: owner approved the card ("Open it, merge when checks pass"). PR follows 18279.

Merged in PR 18401 (d6b81d92dc), 2026-12-23.
