---
# qou-dsvy
$schema: bean/1.0.0
title: Rewrite def:q-logarithm and dependants as the inverse series of exp_q
status: todo
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:50Z
updated_at: 2026-11-29T16:33:50Z
parent: qou-uisz
---

prop:q-logarithm-exists now defines log_q as the compositional inverse of exp_q(x) = sum x^n/[n]_q! in R[[x]] (proved). def:q-logarithm still defines it as 'the unique primitive with log_q o exp_q = id', which is not meaningful for a primitive and a grouplike of H_q; prop:q-logarithm-unique and prop:q-dilogarithm-exists inherit that reading. Align the definition (power series, or log of a grouplike in a completed algebra) and the two dependants; replace the degenerate Lean witness QLogarithm.exists_in_shuffle_hopf.

From the narrative-proof owner-items pass, 2026-11-29.
