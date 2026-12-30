*Let $R$ be an ordered commutative ring in which $2$ is a unit, for example $\mathbb{R}$, let $q \in R$ be a unit with $q > 0$, and let $h := q - q^{-1}$. The per-component selection rule*

$$
  \mathrm{lw}(c)(q) \;:=\; \frac{1}{c+1} \sum_{\lambda \vdash (c+1)} \dim_q V_\lambda
$$

*satisfies the two exact identities:*

$$
  \mathrm{lw}(1)(q) \;=\; 1 \qquad (\text{exactly, } \forall q > 0),
$$

$$
  \mathrm{lw}(3)(q) \;=\; \frac{3q^2 + 4 + 3q^{-2}}{4} \;=\; \frac{5}{2} + \frac{3}{4} h^2.
$$

*These form the single-component knot ($c=1$, for instance the figure-eight knot $4_1$) and three-component Borromean link ($c=3$) anchors of the per-component selection rule.*

**Significance**

The zero-parameter selection rule reads $\mathrm{lw}(L) = \frac{1}{c+1}\sum_{\lambda\vdash(c+1)} \dim_q V_\lambda$, where $c$ is the number of link components. The $c=1$ case equals $1$ for all $q$ (single-component knots such as the figure-eight knot $4_1$, whereas the three-strand closures $2^2_1, 4^2_1, 5^2_1$ are two-component links at $c=2$), and the $c=3$ case equals the Family-A formula $\frac{5}{2} + \frac{3}{4}h^2$ (the three-component Borromean link). The particle readings of these links are in [Particles](#meqou-standard-model:chap:particles-defined). This proposition derives both identities directly from the hook-length formula: the sums run over the partitions of $2$ and $4$, and each $\dim_q V_\lambda$ is $[n]_q!$ divided by the product of the hook $q$-integers of $\lambda$.

**Proof structure**

The proof consists of two purely algebraic identities at the symbolic level:

1. **c=1 anchor**:
   $\frac{1}{2}\bigl( \dim_q V_{(2)} + \dim_q V_{(1,1)} \bigr) = 1$.
   Both q-dimensions equal $1$ (each partition of 2 has a hook product equal to the q-factorial), so the average is exactly 1.
2. **c=3 anchor**:
   $\frac{1}{4} \bigl( \dim_q V_{(4)} + \dim_q V_{(3,1)} + \dim_q V_{(2,2)} + \dim_q V_{(2,1,1)} + \dim_q V_{(1,1,1,1)} \bigr) = (3q^2 + 4 + 3q^{-2})/4$.

   Using the explicit q-hook formula:
   - $\dim_q V_{(4)} = \dim_q V_{(1,1,1,1)} = 1$
   - $\dim_q V_{(3,1)} = \dim_q V_{(2,1,1)} = [3]_q = q^2 + 1 + q^{-2}$
   - $\dim_q V_{(2,2)} = [4]_q / [2]_q = q^2 + q^{-2}$

   Their sum is $1 + (q^2{+}1{+}q^{-2}) + (q^2{+}q^{-2}) + (q^2{+}1{+}q^{-2}) + 1 = 4 + 3q^2 + 3q^{-2}$. Dividing by 4 yields the stated form. The $h^2$ form follows from $q^2 + q^{-2} = h^2 + 2$.

   Both steps operate as pure polynomial identities in $\mathbb{Z}[q, q^{-1}]$. They need only that $q$ is a unit.

**Range of $q$**

This holds for every positive unit $q$ of the ring, in particular over real $q > 0$ (the aether-anchor regime). Both identities are q-rational, fibre-level constructs. The $c=1$ case holds for all $q > 0$, not only at a single point.

**Cross-references**

- [Coulomb charge of a knot composite](#meqou-standard-model:def:coulomb-charge) — introduces the $h = q - q^{-1}$ structure at the per-crossing level.
- [Coulomb/strong ratio $\tanh(\ln q)$ is the q-rational $(q^2-1)/(q^2+1)$](#meqou-standard-model:prop:coulomb-strong-ratio-q-rational) — companion identity proving $\tanh(\ln q) = (q^2-1)/(q^2+1)$ over real $q > 0$.
