---
# qou-mu73
$schema: bean/1.0.0
title: 'Radial trace-log: formalise the log-series exchange for the K-normalised log-determinant on M(lambda)'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T21:06:18Z
updated_at: 2026-12-22T22:27:00Z
parent: qou-rtxm
---

Block prop:mtower-radial-trace-log (mass-theory). On 2026-12-11 items 1-4 were formalised in the Lean sibling (QOU.MTowerF10.RadialTraceLog.mtower_radial_trace_log): functional equation, continuity, uniqueness, forced formal coefficients, node weight, Verma trace, coefficient algebra on the geometric weight sums (verma_power_sum, verma_normalised_coeff), bar selection of lambda = -1, framing selection a = -1, b = -2. Remaining: prove that the n-th Taylor coefficient of Tr_{M(lambda)} ln(1 + xK) / Tr K equals the normalised power sum, i.e. exchange the logarithm series with the weight sum (absolute convergence for |x| < q^(-lambda)), so item 4 is about the log-determinant itself rather than its geometric ingredients.

## 2026-12-22T16:00:34Z (thread "Work the backlog, lane 3 of 3 (evening)", https://claude.ai/code/session_01Qmmkt8HDzHDC9BvCbvJ2tW)

Claimed. Proved locally: `QOU.MTowerF10.hasSum_traceLog` (absolute convergence, sum of the series for |x| t < 1, power series at 0) and `verma_log_det_hasSum` in the sibling (item 4 for Tr ln(1+xK)/Tr K, |x| < q^(-lambda)). Waits for the owner's card before a PR.

- 2026-12-22: on the grouped owner card in thread "Work the backlog, lane 3 of 3 (evening)" (with dm62, tx5g, n0wz). Strangler diff and paper preflight pass on the local branch; no PR until the owner taps.
- 2026-12-22: independent review found that item 4 of the statement had lost the sign (-1)^(n+1) and the domain |x| q^lambda < 1; corrected on the branch, second review passed.

- 2026-12-22 (lane 3): in PR #17443 (owner card "Open the PR", DR-1894). Close after the merge.

- 2026-12-22T22:19:36Z: merged in PR #17443 (38b616907a). Closed by thread "Work the backlog, lane 3 of 3 (evening)".
