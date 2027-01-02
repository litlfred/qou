---
# qou-h9l4
$schema: bean/1.0.0
title: 'Hain 1994 locator (section/theorem) for prop:dilogarithm-heisenberg-simplex-integral'
status: completed
type: task
priority: normal
created_at: 2026-12-31T23:29:35Z
updated_at: 2026-12-31T23:29:35Z
parent: qou-8p6w
---
prop:dilogarithm-heisenberg-simplex-integral (PR #22300, owner-approved 2026-12-31 "A Approve (Recommended)") cites hain1994 (Classical Polylogarithms) with provedIn: { cite: "hain1994" } and no locator. Neither the paper nor arXiv was reachable from the drafting session. Task: obtain Hain 1994 (ingest it into library/ if allowed), find the section/theorem that gives the Heisenberg (depth-two unipotent) description of the dilogarithm, and add the locator to the block's provedIn and narrative. Done when the locator is in the block and the block is checked against the source.

## 2027-01-01T14:10Z: locator found (mass-tower worker, session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X)
Read arXiv:alg-geom/9202022v2 (export.arxiv.org). Locator: Sec. 6 (flat section s(x) of the Heisenberg quotient H_Z\H_C over C-{0,1}, built from log(1-x), ln_2 x, log x) and Theorem 11.2 (polylog local system = polylog quotient of unipotent pi_1(C-{0,1}) at tangent vector d/dz at 0). Draft PR litlfred/qou#22456 (head 8425b32544). Numbering is the arXiv version's; the published PSPM 55 volume was not reachable. Status stays todo until the PR merges.

## 2027-01-02T00:50Z: landed on main
The locator (Sec. 6, Theorem 11.2) landed via Merge Train #22717 (salvage of #22456). Verified on main. Mechanical locator task done.
