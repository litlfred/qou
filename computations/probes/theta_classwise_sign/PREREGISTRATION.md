# Preregistration: class-wise sign of theta_k(mu) = sum_{lambda |- k} (f^lambda)^2 chi^lambda(mu)

Bean `qou-r91v` (covariance-kernel epic `qou-x631`). Written 2026-12-19, before the
recorded probe run. Honest note: a throwaway exploratory scan (k <= 14) was run first
and suggested the outcome; this preregistration fixes the tests and the scope before the
committed probe re-measures with two independent dimension routes.

## Question

The kernel is `cov(k) = (k(k-1)(k-2)/3) * T_3(k)`, `T_3(k) = theta_k((3,1^{k-3})) <= 0`
(`docs/audits/2026-12-07-np-u1-unit-covariance.md`, verified k <= 44). A natural route to a
general-k proof is a CLASS-UNIFORM statement: `theta_k(mu) <= 0` for every non-identity
class mu (odd classes give 0 by conjugation symmetry, since f^{lambda'} = f^lambda and
chi^{lambda'} = sgn * chi^lambda). Such a statement would follow, for instance, from a
negative-type / "identity-peaked with non-positive tail" property of the class function
theta_k, whose Fourier coefficients f^2 are positive.

## Tests (exact integers, 3 <= k <= 16)

- C1 (route test). Does `theta_k(mu) <= 0` hold for all even non-identity mu? Outcome (a):
  the class-uniform route is eliminated (scope a: this route cannot deliver the sign; the
  kernel itself is untouched). Outcome (b): no counterexample in range.
- C2 (reproduction). `(k(k-1)(k-2)/3) * theta_k(3-cycle)` equals the Lean-checked
  kernelValue for k = 3..14 (`kernelValue_base_values*`).
- C3 (consistency). `theta_k(mu) = 0` for every odd mu.
- C4 (independence). f^lambda by Murnaghan-Nakayama equals f^lambda by hook length.

Report the sign pattern of every reduced class of size <= 8. No measured physical value
enters; this is pure S_k combinatorics. Nothing is wired.
