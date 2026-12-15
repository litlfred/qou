---
# qou-mu73
$schema: bean/1.0.0
title: 'Radial trace-log: formalise the log-series exchange for the K-normalised log-determinant on M(lambda)'
status: todo
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T21:06:18Z
updated_at: 2026-12-14T23:39:25Z
parent: qou-rtxm
---

Block prop:mtower-radial-trace-log (mass-theory). On 2026-12-11 items 1-4 were formalised in the Lean sibling (QOU.MTowerF10.RadialTraceLog.mtower_radial_trace_log): functional equation, continuity, uniqueness, forced formal coefficients, node weight, Verma trace, coefficient algebra on the geometric weight sums (verma_power_sum, verma_normalised_coeff), bar selection of lambda = -1, framing selection a = -1, b = -2. Remaining: prove that the n-th Taylor coefficient of Tr_{M(lambda)} ln(1 + xK) / Tr K equals the normalised power sum, i.e. exchange the logarithm series with the weight sum (absolute convergence for |x| < q^(-lambda)), so item 4 is about the log-determinant itself rather than its geometric ingredients.
