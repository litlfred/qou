---
# qcz16
$schema: bean/1.0.0
title: 'B6: census -> Lean bridge — "no positive cycle <= period N" as a Lean theorem'
status: todo
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T03:30:00Z
updated_at: 2026-11-29T10:23:55Z
parent: b9cj
---

Lean-certify what the exact Python census (computations/qcollatz_cycle_census.py,
<= period 18) already established rigorously: no positive Skein-Collatz cycle up
to period N, for small concrete N. Route: encode the cycle-value formula
P0 = n_w/([2]_q^k - [3]_q^{k_odd}) per word and prove non-existence by
decide/native_decide over ℤ[q] for fixed small k, OR extend the per-word
period-2 linear_combination approach to period-3/4. LOW marginal value (census
is already rigorous); do only if a Lean stamp is wanted. Not blocking.

- **Round 55 update (in-progress):** De-vacuified in PR `litlfred/qou#8259` (HEAD `1be723e4c3e702d48db833cb3bedc75e89004822`), verified with Lean 4.24.0 (`0` `sorry`, `0` vacuity hits) and 80-dps `mpmath` witness.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.
