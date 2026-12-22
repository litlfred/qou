# Result: the kernel's sign is not a class-uniform property of theta_k

Preregistration: `PREREGISTRATION.md` (commit fdecb27f6a). Probe:
`theta_classwise_sign_probe.py`. Witness: `theta-classwise-sign.witness.json`.
Exact integers, 3 <= k <= 16. Bean `qou-r91v`.

**Outcome (a), scope a.** `theta_k(mu) = sum_lambda (f^lambda)^2 chi^lambda(mu)` is not
non-positive on every even non-identity class. The first counterexample is the 5-cycle at
k = 5, `theta = 1 - 16 + 36 - 16 + 1 = 6 > 0`. By k = 16 there are 196 positive even
(k, mu) pairs. So no proof of the kernel can go through a statement that holds for every
non-identity class (for example, theta_k being identity-peaked with a non-positive tail).
A proof must use something specific to the 3-cycle. The kernel itself is untouched: it
holds at every k in range, and C2 reproduces the Lean-checked values exactly.

| reduced class | k range | sign of theta_k |
|---|---|---|
| (3) | 3..16 | always negative (the kernel) |
| (2,2), (3,3), (4,4), (2,2,2,2) | from first k to 16 | always negative |
| (4,2) | 6..16 | always **positive** |
| (5), (7), (3,2,2), (5,3), (6,2) | | change sign with k |
| odd classes | | 0, by conjugation symmetry (C3) |

Checks: C1 counterexample found; C2 `k(k-1)(k-2)/3 * theta_k(3-cycle)` equals
`kernelValue` for k = 3..14; C3 odd classes vanish; C4 Murnaghan-Nakayama dimensions equal
hook-length dimensions. All pass.

Still open: the kernel for general k. The classes that stay negative in range are all
of the shape (m,m) or (2,2,2,2), besides (3) itself. That is an observation over k <= 16,
not a conjecture this probe tests.
