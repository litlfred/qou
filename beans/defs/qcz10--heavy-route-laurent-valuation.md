---
# qcz10
$schema: bean/1.0.0
title: 'HEAVY ROUTE: concrete Z[q^pm1] model + [2]_q-adic valuation (convergence attack)'
status: completed
type: epic
priority: medium
parent: qcz6
created_at: 2026-07-24T21:52:00Z
updated_at: 2026-12-27T18:05:00Z
---

The only real forward path on reaches_cycle (qcz7). Big investment, uncertain
payoff — constructing a globally-descending mu IS equivalent to proving the
conjecture (open). Split into an ACHIEVABLE grounding chip (qcz11), genuine
INFRASTRUCTURE (qcz12), and the HARD attempt (qcz13) which likely walls.
Anti-fabrication: do NOT fake mu; if qcz13 walls, document honestly.

Mathlib API: LaurentPolynomial Z = Z[T;T^-1] (Mathlib.Algebra.Polynomial.Laurent).
Generator T:Z -> R[T;T^-1], T 0 = 1 (T_zero), T(m+n)=T m * T n (T_add). So T 1 is
a UNIT with inverse T(-1): T 1 * T(-1) = T 0 = 1. Constants via C:Z ->+* R[T;T^-1].

ROUTE EXHAUSTED (honestly): qcz11 grounding DONE, qcz12 valuation infra DONE, qcz13 descent = documented WALL. Achievable parts landed sorry-free; the hard core (global mu / period>=2 exclusion) stays open = q-analogs of open classical Collatz. No fabrication.

## 2026-12-27 — 13a sweep (qou-7sin)

Stays completed: route exhausted; the open core is the q-Collatz analogue, adjacent to this bean. Ledger: docs/audits/2026-12-27-13a-completed-bean-sweep.md.
