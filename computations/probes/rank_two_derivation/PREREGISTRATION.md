# Preregistration: can the weak doublet rank (Lambda^2 V = 1, rank 2) be derived?

Date 2026-12-06. Scope (a). Nothing wired, nothing Derived. No measured value enters any check.
Committed before the probe is run.

Question (owner): "Can we prove rank so not axiom?" Chip away; narrow the unknown surface; list untried vectors.

Unknowns, each with one concrete test and the outcome that would count as a result:

| id | unknown | test | prediction |
|---|---|---|---|
| U1 | does the Hecke quadratic plus the braid relation force the loop value of a self-dual V? | T10: TL_3 left regular rep, symbolic: braid relation for sigma = a + b e with Hecke eigenvalues q, -1/q | forces delta^2 = (q + 1/q)^2 (rank two in the categorical sense), with no free rank |
| U2 | does a non-self-dual Hecke fundamental of rank N have a free loop value? | T11: z_N = q^N/[N] and d = [N] for N = 2,3,4 at q0 (mpmath 50 dps) | yes, N free; N = 3 is the colour W |
| U3 | does axiom 5 (Lambda^2 V = 1, antisymmetric channel of rank 1) force fibre dimension n = 2? | T12: explicit n = 3 fibre: E = E2(s) + [1], coev, ev, e, sigma = q + e; check snake, Hecke, braid relation, rank of antisymmetric channel | prediction: all axioms hold with n = 3, rank 1 antisymmetric channel, so n = 2 does NOT follow without the classical formula rank(Lambda^2 V) = C(n,2) |
| U4 | what extra condition restores n = 2? | T13: flat limit. trace of sigma at q = 1 must equal trace of the flip (n) | n^2 - 2 r = n with r = 1 gives n = 2; the n = 3 model fails (tr sigma = 7 not 3) |
| U5 | what does a rank-3 weak world change? | T14: z_3 versus z_D at q0, and y_(1^3) at z_3 | z_3 != z_D; y_(1^3) != 0 at z_3, so the two-row truncation (D7) is lost |

Honest-negative clause: if T12 fails the braid relation or the snake identity, U3 reverts to "n = 2 follows" and I report that. If T13 does not discriminate, I say so.
Arithmetic: mpmath, 50 dps, for every number; sympy exact for the symbolic identity. No float64.
