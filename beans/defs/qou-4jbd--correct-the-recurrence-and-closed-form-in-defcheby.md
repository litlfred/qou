---
# qou-4jbd
$schema: bean/1.0.0
title: Correct the recurrence and closed form in def:chebyshev-torus-coefficients
status: completed
type: bug
priority: normal
created_at: 2026-12-28T21:36:35Z
updated_at: 2027-01-02T16:42:02Z
parent: qou-x2v3
---

Exact sympy check, 2026-12-28. With h = q - 1/q and T(1,0) = [[h,1],[1,0]], the powers satisfy c_(n+1) = h c_n + d_n, d_(n+1) = c_n. On the page: the displayed recurrence has an extra + c_n and fails from n = 2; c_n = U_(n-1)(h/2) fails from n = 3 (the sign in the recurrence is plus, so the argument needs i); the boxed d_n fails at n = 1. The U_(n-1) error was noted in docs/audits/2026-12-11-vibrational-ladder.md:33. Twelve files cite the label: check each use. Owner card before the page changes.


2026-12-28: owner tap "Correct page, Lean and table". Done in PR #21410 (commit 73904fe80d): page, both Lean copies, table; crossing_pow, sigma_pow and cCoeff_eq_chebyshev proved. The pages that cite the label use only the pair (c, d), not the false formulas. Close when the PR merges.


2026-12-28: crossing_pow became crossingStep_iterate (no matrix), commit 7384e03801.

2027-01-02: checked on main (2026-12-29 wave, #22713): recurrence, closed form with the factor i and d_n are correct on the page. Closed.
