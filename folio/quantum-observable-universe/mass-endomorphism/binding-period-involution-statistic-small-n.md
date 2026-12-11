*Let $R$ be a commutative ring and $q \in R^{\times}$ a unit, and write
$[k] = q^{k-1} + q^{k-3} + \cdots + q^{-(k-1)}$ for the balanced quantum
integer as a Laurent polynomial. For $n = 3, 4, 5$ and every partition
$\lambda \vdash n$, the Laurent polynomial $d_\lambda$ listed below satisfies
the hook-length relation*

$$
d_\lambda \cdot \prod_{c \in \lambda} [h(c)] \;=\; [1]\,[2] \cdots [n],
$$

*so $d_\lambda = \dim_q^{\mathrm{bal}}(\lambda)$, with
$d_{(n)} = d_{(1^n)} = 1$ and*

| $n$ | $\lambda$ | $d_\lambda$ |
|---|---|---|
| 3 | $(2,1)$ | $q + q^{-1}$ |
| 4 | $(3,1)$, $(2,1,1)$ | $q^2 + 1 + q^{-2}$ |
| 4 | $(2,2)$ | $q^2 + q^{-2}$ |
| 5 | $(4,1)$, $(2,1,1,1)$ | $q^3 + q + q^{-1} + q^{-3}$ |
| 5 | $(3,2)$, $(2,2,1)$ | $q^4 + q^2 + 1 + q^{-2} + q^{-4}$ |
| 5 | $(3,1,1)$ | $q^4 + q^2 + 2 + q^{-2} + q^{-4}$ |

*Their sums are*

$$
S^{\mathrm{bal}}(3; q) = 2 + (q + q^{-1}), \qquad
S^{\mathrm{bal}}(4; q) = 4 + 3(q^{2} + q^{-2}),
$$
$$
S^{\mathrm{bal}}(5; q) = 6 + 2(q + q^{-1}) + 3(q^{2} + q^{-2}) + 2(q^{3} + q^{-3}) + 3(q^{4} + q^{-4}),
$$

*and the identity of
[the involution-statistic proposition](#prop:binding-period-involution-statistic)
holds for these $n$ in $R$:
$S^{\mathrm{bal}}(n; q)\, q^{n(n-1)/2} = \sum_{w \in \mathrm{Inv}(S_n)} q^{2\,\mathrm{maj}(w) + \mathrm{content}(\lambda(w))}$,
where the right side has $I(3) = 4$, $I(4) = 10$ and $I(5) = 26$ terms with
exponent multisets $\{2, 3^2, 4\}$, $\{4^3, 6^4, 8^3\}$ and
$\{6^3, 7^2, 8^3, 9^2, 10^6, 11^2, 12^3, 13^2, 14^3\}$.*

**Proof.** Both sides are finite objects, and the proof computes each of them
exactly and compares. The statistic side is computed from its definition: the
$n!$ words of $S_n$ are listed, the involutions $w(w(i)) = i$ are kept, and for
each one the major index is read off the descents and the RSK shape is read off
the Schensted insertion tableau, whose content sum gives the second term of the
exponent. The kernel evaluates this pipeline and returns the three exponent
multisets above, hence also the term counts $4, 10, 26$.

The balanced side needs no division. Each hook-length relation is an identity
between Laurent polynomials in $q$, that is, between polynomials in $q$ and
$q^{-1}$ modulo the single relation $q^{-1} q = 1$; it is checked by exhibiting
the multiple of $q^{-1}q - 1$ by which the two sides differ (for some
shapes, such as $(n)$, $(1^n)$ and $(2,1)$, the two sides are already the
same product of balanced integers). Summing the $d_\lambda$ over the partitions gives the three sums.

Finally each sum is multiplied by $q^{n(n-1)/2}$: every $q^{-j}$ becomes
$q^{n(n-1)/2 - j}$ after one more use of $q^{-1}q = 1$, and the resulting
polynomial is the generating polynomial of the decided exponent multiset. For
$n = 3$, for example, $(2 + q + q^{-1})\,q^{3} = q^{2} + 2q^{3} + q^{4}$,
matching the exponents $\{2, 3, 3, 4\}$ of the involutions
$123, 213, 132, 321$. $\blacksquare$
