---
# qou-baje
$schema: bean/1.0.0
title: 'unified-iterative-correction: split definition / minimality / comparisons; fix u* vs u_lambda'
status: completed
type: task
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:54Z
updated_at: 2026-12-22T09:45:32Z
parent: qou-uisz
---

Split prop:unified-iterative-correction into a definition of B_lambda (u_lambda, rho_lambda(s*), the trace-log factor), a proposition 'min_lambda w_lambda/d_lambda = 1/[k]_q!, attained exactly at (k),(1^k)' (already proved in the current proof's last paragraph), and a remark holding the AME/numerical comparisons and the 'no sign selection' discussion. The current proof treats u*_lambda = C_lambda S_lambda rather than the stated u_lambda and ignores rho_lambda(s*); reconcile or mark the definition as such.

From the narrative-proof owner-items pass, 2026-11-29.

## 2026-12-22T09:45Z thread "Drain the exposition backlog lane"

Re-measured on main 2ac0bf9141. The block is `rem:unified-iterative-correction`: "It is a definition, and its comparison with measured binding energies is recorded separately". It uses the stated u_lambda = w_lambda/d_lambda − 1/[k]_q! and rho_lambda(s_*) throughout, and the minimality of the subtrahend, attained exactly at (k) and (1^k), is argued in the text. The split into three blocks was replaced by one remark (2026-12-07 author note).
