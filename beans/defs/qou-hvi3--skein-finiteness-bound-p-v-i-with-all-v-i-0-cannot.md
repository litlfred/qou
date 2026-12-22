---
# qou-hvi3
$schema: bean/1.0.0
title: 'skein-finiteness-bound: P = ∏ V̂_i with all V̂_i > 0 cannot change sign'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:51Z
updated_at: 2026-12-22T09:45:32Z
parent: qou-uisz
---

prop:skein-finiteness-bound defines P = ∏_i V̂_i, states each V̂_i > 0 for q > 1, and then says P flips sign at A = 6 through Yang–Baxter cross-terms (Table 2, P = −0.0053). A product of positive factors is positive, and the Lean proves exactly that. Decide which object changes sign (the trace of the full normal form, not the product) and restate the statement and Table 2 accordingly; also derive, or keep as heuristic, the boxed q-factorial bound (now stated as a heuristic q-analogue).

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. prop:skein-finiteness-bound no longer says the product changes sign: "Positivity of every V_i is sufficient for P > 0 ... Separately from P, the trace of the full nuclear normal form, a sum over reduced words, can change sign through Yang–Baxter cross-terms." The boxed q-factorial inequality is labelled a heuristic comparison, "not derived from the Markov trace". lean.ref is `skein_finiteness_bound_statement`.
