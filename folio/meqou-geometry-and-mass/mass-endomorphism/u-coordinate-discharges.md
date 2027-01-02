**The Macdonald coordinate $u = q^2$ for the scalar invariants of $H_3$ and $V_{(2,1)}$.**

Many scalar invariants in the Hecke and Wenzl-bridge algebras are rational in the Macdonald coordinate $u = q^2$, even when their defining formulas involve square roots in $q$. The substitution removes the square roots.

**Identities**

See [Table](#tbl:u-coordinate-discharges-table-data).

Because the substitution removes square roots, each identity reduces to an equality of rational functions in $u$, verified by clearing denominators, with no further input.

**Why the coordinate helps**

A check that only records that a residual evaluates to $0$ says nothing about why it vanishes. In the coordinate $u$ each scalar is a rational function of one variable, so each equality is an identity of rational functions that can be checked by hand.

For example, the Hecke quadratic relation for every generator of $H_3(q)$ requires a residual to vanish. The reason it vanishes is the relation $q \cdot (q - q^{-1}) = u - 1$.

**Downstream dependencies**

These $u$-coordinate identities act as the computational backing for several downstream blocks:

- [$H_3(q)$ Hecke idempotents](#meqou-foundations:rem:h3-hecke-idempotents) reduces its computation of $\dim_q(V_{(2,1)})^2$ to a rational function of $u$.
