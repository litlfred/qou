---
# qou-btk8
$schema: bean/1.0.0
title: 'opt1-KEYSTONE: H4 Hoefsmit/seminormal reps rho_lambda + Markov weights ⇒ tr_M = sum w_lambda chi_lambda'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-19T17:37:14Z
updated_at: 2026-12-22T16:18:15Z
parent: qou-rtxm
---


## 2026-11-16 — `H₄(q)` 5-Partition Hoefsmit/Wedderburn Trace Keystone in Lean (PR #8162)
- Formalized `Partition4`, `h4IrrepDim`, `h4_wedderburn_burnside_and_catalan` (`1² + 3² + 2² + 3² + 1² = 24 = 4!`, `SU(2)` row-capped `1² + 3² + 2² = 14 = C₄`, radical `3² + 1² = 10`), `evalH4WedderburnTrace`, and `h4_trace_cyclic_of_wedderburn_bridge` in `folio/quantum-observable-universe/lean/QOU/Foundations/WenzlTemperleyLiebH4Keystone.lean` (wired into `QOU.lean`, 0 `sorry`, generic `CommRingOps R` per §7c).
- PR: https://github.com/litlfred/qou/pull/8162 (commit `f3dcbfe5fb51a67f3233319674c13a3791ba91d2`). Status kept `in-progress`.

## 2026-11-20 — claim released (W4 batch-PR triage, owner instruction)

Status `in-progress` → `todo`. The claim came from batch PR(s) #8162, closed on the owner's instruction as vacuous or superseded (`docs/coordination/2026-11-20-batch-pr-triage.md`, PR #8531). `todo` is the status this bean had before that claim. Before the reset, nothing showed this bean completed: it is not completed or scrapped, no open PR outside those batches cites it, and no main commit since the claim names it with a closing word.


- 2026-12-22: claimed by the drum thread (session_01Qmmkt5LeXbk4ouGh7HoCAR), self-serve pool. Verifying on main first.


- 2026-12-22 drum thread: closed with evidence. On main (0db4d45d673), BraidKnotOctonion/MarkovTraceInstance.lean has `ocneanuMarkovTrace` (the Ocneanu-weighted seminormal trace wtrace is a MarkovTraceFamily at z_D = q³/(q²+1)) and `eq_wtrace_of_markov`: every Markov trace at z_D equals Σ_λ w_λ χ_λ over the seminormal (Hoefsmit) representations, for every n, over a field with q ≠ 0, q not a root of unity, q²+1 ≠ 0. `markov_trace_unique_wenzl` bundles the two. That is this keystone at general n, not just H_4.



2026-12-22 16:18Z (T3 braid thread, via the drain manager): done on main at every n. MarkovTraceInstance.lean has wtraceOf (the Ocneanu-weighted seminormal character sum) with cyclic, one, markov and incl, and eq_wtrace_of_markov shows every Markov trace family at z_D equals it. The file has no sorry. Close with this evidence.
