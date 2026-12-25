# Preregistration: the W carrier as a braid resolvent (bean qou-7kxf)

Written 2026-12-13, before any run. Exact arithmetic over Z[q, q^-1], no floats,
no measured value except as a labelled comparison column.

## Question

PR 14168 found no W carrier (propagator) operator. Route under test: take the
propagator of a carrier slot word w_k = sigma^(2k) (W: k = 2, Z: k = 3, H: k = 4)
to be the resolvent R_k(x) = (1 - x w_k)^(-1) in the Hecke algebra H_2, and read
the range from its poles. Braid relations only.

## Claims, fixed before running

R1. sigma^(2k) acts by q^(2k) on the symmetric idempotent and by q^(-2k) on the
    antisymmetric one, so R_k has simple poles at x = q^(-2k) and x = q^(2k).
R2. The pole positions are exponential in k, so the "range" log|x_pole| = 2k ln q
    is linear in the crossing number 2k. The W to Z step in range is the fixed
    factor q^2 per step, the same for every step.
R3. Prediction (stated before running): this route gives only within-block
    ratios. It does not supply the missing link between the W slot and the
    pion scale, and it reproduces PR 14168's exponential slot law, which needs
    about 34 steps where the block has 1.

## What would change the plan

If any pole of R_k depends on something other than q^(2k), for example through
the trace normalisation or the multi-strand embedding in B_6, R3 is wrong and
the route is worth a full probe.
