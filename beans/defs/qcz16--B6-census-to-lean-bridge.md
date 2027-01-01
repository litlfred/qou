---
# qcz16
$schema: bean/1.0.0
title: 'B6: census -> Lean bridge — "no positive cycle <= period N" as a Lean theorem'
status: completed
type: task
priority: low
tags:
    - reorg-2026-10-04
created_at: 2026-07-25T03:30:00Z
updated_at: 2026-12-27T08:21:40Z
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

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: complexity programme (P vs NP, #P, GCT) (card G3, park).



## 2026-12-27 07:55Z reconcile suggestion (so(N) thread, on main 636d864766)
qcz14 reports B3 to B7 done and every cycle classified; suggests closing this bean. Not closed yet: confirm against qcz14 first.



## 2026-12-27 08:22Z closed
Contained in laurent_cycle_classification (QOU/Observations/collatz_cycle_classification.lean on main). It covers every period K ≥ 1 with no positivity assumption, so it contains the B6 statement. Statement read on main by the so(N) thread; not recompiled today.
