# Edge share versus triangles through the edge, from the Stokes walk (2026-12-05)

Issue 12112, PR 12113. Preregistration (and addendum, committed before the output was read): `computations/probes/tetra_stokes_edge_t/PREREGISTRATION.md`.
Exact rational arithmetic at the proton-pin rational q, no float64 (floats only in printed output). Implementation note: the run used gmpy2.mpq instead of fractions.Fraction and a sparse version of the relation checks (same checks, faster); a first Fraction-based attempt did not finish in 30 min.
Validation asserted: sum f y = 1, tr_M(sigma_i) = z_D, Hecke, braid and far-commutation relations on all 7 two-row shapes of n=12 (shapes with >= 3 rows have weight 0 at z_D).

## Definition and function
s(t) = tr_M(word with edge 12) / tr_M(word without), at z_D, four Borromean cells on strands 1-12, other edges as declared, t = number of triangles through edge 12 (0: no other edges; 1: edges 13, 23; 2: edges 13, 23, 14, 24).

| letters | edge position | s(0) | s(1) | s(2) | s(2)/s(1) |
|---|---|---|---|---|---|
| sigma | last | 0.6126880371 | 0.6085335406 | 0.6122163152 | 1.00605 |
| sigma | first | 0.6126880371 | 0.6063817056 | 0.6119719853 | 1.00922 |
| sigma^-1 | last | 0.4036277384 | 0.3940550219 | 0.4051255143 | 1.02809 |
| sigma^-1 | first | 0.4036277384 | 0.3890968024 | 0.4059012922 | 1.04319 |

s(0) = z_D = 0.6126880371 exactly (Markov property, scope b), and z_D - (q - 1/q) for the inverse letter.

## Predictions
* P1 held: all four ratios s(2)/s(1) lie in (0.8, 1.2); none is near 1/2. The 1/t rule is not supported by the walk.
* P2 held: the walk is closer to min(1, 2/t) (ratio 1 at t = 2) than to 1/t.
* P3 held: the share depends on where the edge letter sits in the ordered product (0.6085 versus 0.6064 at t = 1). So the trace ratio is convention-dependent at the 0.3 to 1.5% level and cannot by itself select a binding rule.
* P4 held: no variant reproduces the paired-test targets (0.98, 0.90, 0.61). The walk gives s(0) = 0.6127, not 0.98, and s(t) stays within about 1% of z_D for the positive letter. The cycle dip at t = 1 (0.6%-1.0%) is followed by a recovery at t = 2.

## Scope and limits
Scope (a): a trace ratio of one declared letter family at one q. It is not a binding share, uses no Coulomb column, and says nothing about 4He. t = 4 was not run (needs 18 strands, two-row dimension up to 4862, not exact-feasible here). The walk gives no mechanism for the light-nucleus 0.98.
