# `conj:shell-closure-nf-term-count`: equality proved for every Z ≤ 20

Thread "Drain the open-conjectures milestones", 2027-01-02. This note is on a branch and changes no page.

## What was known

- The count is at most (⌈Z/2⌉ + 1)! over every commutative ring.
- Equality was computed for Z ≤ 14.
- For fixed Z, equality holds for all but finitely many powers of the crossing (`prop:quotient-atom-almost-every-power`).
- The conjecture asks that the power n = Z is never one of the exceptions.

## What this adds

- **The test.** The proof of that proposition reduces the count to one question: is every coefficient of T_w, for w ∈ S_{m+2}, non-zero in the reduced factor C_Z? Each coefficient is an integer Laurent polynomial in q. If it is non-zero modulo a prime at one value of q, then it is a non-zero polynomial.
- **The script.** `computations/quotient_atom_term_count_modp.py` evaluates C_Z at n = Z and a random q modulo P = 2147483629. It reports EQUAL when all (⌈Z/2⌉ + 1)! coefficients are non-zero.
- **The result.** For every Z from 1 to 20 the output is EQUAL. So the count is exactly (⌈Z/2⌉ + 1)! for Z ≤ 20. At Z = 19 and Z = 20 that is 11! = 39 916 800 terms.
- **Run time.** Z ≤ 18 takes 37 s. Z = 19 and 20 take 9 min and about 4 GB of memory.
- **Scope.** The check is exact, not numerical, and it is not in Lean.

## What is still open

- Equality for every Z. A proof would need a reason why f_w(s) ≠ 0 at s = (−q²)^Z, not only at s = 0.
- One route: compare the lowest q-order terms. Every monomial in the s-dependent part of f_w is shifted up by at least 2Z against a monomial of f_w(0). So equality follows wherever the lowest-order part of f_w(0) has no cancellation deeper than 2Z. Signs alternate with the uses of h = q − q^{-1}, so this needs a separate argument.
