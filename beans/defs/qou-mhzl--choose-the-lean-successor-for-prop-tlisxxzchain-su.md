---
# qou-mhzl
$schema: bean/1.0.0
title: Choose the Lean successor for prop TLIsXXZChain (substrate-massive-regime)
status: completed
type: task
priority: normal
tags:
    - lean
created_at: 2026-11-22T09:20:30Z
updated_at: 2026-12-07T18:35:52Z
parent: qou-uwyf
---

braids-and-knots/substrate-massive-regime.ts refs QOU.OneDim.TLIsXXZChain, a module name. The module declares xxzAnisotropy_eq, tlLoop_add_heckeH, one_lt_anisotropy and others; none is obviously the block's statement. Read the block, pick or write the theorem.

Record: docs/audits/2026-11-22-lean-audit-snapshot-gaps.md (§3). Epic qou-uwyf.

## 2026-11-22 finding (thread "Pick Lean refs for TLIsXXZChain and remark")

The block states: q ∈ ℝ, q > 0, q ≠ 1 ⇒ Δ(q) = (q + q⁻¹)/2 > 1. `QOU.OneDim.one_lt_anisotropy {q : ℝ} (hpos : 0 < q) (hne : q ≠ 1) : 1 < xxzAnisotropy q` (TLIsXXZChain.lean:126) is that statement with the same hypotheses; `xxzAnisotropy_eq` unfolds the definition. The contrapositive the prose mentions is `eq_one_of_anisotropy_le`, the scalar identities are `twoMul_eq` / `twoInv_eq`. Proposed ref: `qou:QOU.OneDim.one_lt_anisotropy`. No Lean change. Awaiting owner pick.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-07 — triage (thread "Build the Lean and Mathlib foundations", milestone qou-rtxm)
Owner card 'Apply all three' (17:10Z). PR https://github.com/litlfred/qou/pull/13003 (issue #13001). Complete when it merges.


## Closed 2026-12-07
Done by PR #13003, merged by the owner 2026-12-07.
