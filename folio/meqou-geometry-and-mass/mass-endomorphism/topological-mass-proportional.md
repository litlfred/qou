*Let $f_0, f_1, \ldots, f_N$ be $R$-linear functions of the cycle $\varrho$ with values in a commutative ring $R$: $f_0(\varrho) = \mathrm{tr}_{\mathrm{desc}}(\varrho)$ is the descended trace, and $f_i(\varrho) = \mathrm{tr}_{\mathrm{trans}}(\varrho, p_i)$ is the transient trace at the centre $p_i$. Let $|\cdot|$ be an absolute value on $R$: it takes values in an ordered abelian group, vanishes only at $0$, is even, and satisfies the triangle inequality. Suppose that*
$$
  \Bigl| \sum_{i=0}^{N} f_i(\varrho) \Bigr| = \sum_{i=0}^{N} \bigl| f_i(\varrho) \bigr|
$$
*holds for every combination $a\,\varrho + b\,\varrho'$ of two cycles, with $a, b \in R$. Then:*

1. *$f_i(\varrho)\,f_j(\varrho') = f_j(\varrho)\,f_i(\varrho')$ for all $i, j$: the pieces are proportional.*
2. *If $f_i(\varrho)$ is not a zero divisor and $f_j(\varrho) = 0$, then $f_j(\varrho') = 0$.*

So the absolute values can add for every cycle only if each transient trace is a fixed multiple of the descended trace. In particular, if some purely descended cycle has a trace that is not a zero divisor, every transient trace is zero.

The equality is therefore not a property of idempotent splittings in general. In the two-strand Hecke algebra, with $T^2 = (q - q^{-1})\,T + 1$, take the trace of left multiplication, and as descent the Markov conditional expectation onto the scalars, $T \mapsto q^3/(q^2+1)$. The cycle $T + T^{-1}$ has trace $0$, while its descended part is $(q^4+1)/(q\,(q^2+1))$, which is not zero for real $q > 0$. There the inequality is strict.
