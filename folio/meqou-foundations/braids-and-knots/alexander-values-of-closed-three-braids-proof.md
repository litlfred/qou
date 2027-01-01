The idea is that at $t = i$ the braids on three strands act, up to scalars, through the group $S_4$ of permutations of four things. A knot needs a braid that permutes its strands in a cycle, and such braids become elements of order three in $S_4$.

Let $b$ be a braid on three strands whose closure is the knot $K$, and let $e$ be its exponent sum. The permutation of $b$ is a cycle of length three, which is even, so $e$ is even. Let $s^2 = t$ with $t^2 = -1$, so $s^4 = -1$.

*Step 1: two formulas.* For every braid on three strands the [Jones polynomial](#prop:jones-polynomial-of-a-knot-near-one) and the [Conway polynomial](#prop:positive-braid-genus) $\nabla$ at $z = s - s^{-1}$ of the closure satisfy
$$
\begin{aligned}
  t^{-e}\, V &= (s^2 + s^{-2})(-s)^{-e} + s^e \operatorname{tr} \psi(b), \\
  t^{-e}\, V &= s^e + (t + 1 + t^{-1})\bigl((-s)^{-e} - \nabla\bigr) .
\end{aligned}
$$
Here $\psi$ is the reduced Burau representation with $2 \times 2$ matrices, in which $\sigma_1$ and $\sigma_2$ have the eigenvalues $1$ and $x = -t^{-1}$. Both sides of each formula obey the same crossing rule and do not change under conjugation. With these two properties every braid is reduced to the braids $1$, $\sigma_1$, $\sigma_2$ and $\sigma_1\sigma_2$. There the formulas are checked directly, with the traces $2$, $1 + x$, $1 + x$ and $x$ of $\psi$.

*Step 2: the group.* At $t^2 = -1$ we have $x^2 = -1$. The matrix $\psi(\sigma_1\sigma_2)^3$ is a scalar, and $\psi(\sigma_1)^4 = 1$. So modulo scalars the images of $a = \sigma_1$ and $b' = \sigma_2$ satisfy $ab'a = b'ab'$, $(ab')^3 = 1$ and $a^4 = 1$. With $y = ab'a$ and $z = ab'$ these relations say $y^2 = z^3 = (z^{-1}y)^4 = 1$, which is a presentation of $S_4$. So $\psi$ modulo scalars factors through $S_4$. The map to the permutations of the three strands satisfies the same relations, so it factors through $S_4$ as well. It is the map $S_4 \to S_3$ whose kernel has the four elements $1$ and the double exchanges.

The map from $S_4$ to matrices modulo scalars is injective. Every normal subgroup of $S_4$ other than $1$ contains the double exchanges, and $a^2$ is one of them, but $\psi(\sigma_1)^2$ has the eigenvalues $1$ and $-1$ and is not a scalar.

*Step 3: the trace.* The image of $b$ in $S_3$ is a cycle of length three, so its image in $S_4$ has order three. Hence $M = \psi(b)$ is not a scalar, but $M^3$ is. The eigenvalues of $M$ are $\lambda$ and $\lambda\zeta$ with $\zeta$ a primitive third root of unity, and since $1 + 2\zeta + \zeta^2 = \zeta$,
$$
  (\operatorname{tr} M)^2 = \lambda^2(1 + \zeta)^2 = \lambda^2\zeta = \det M = x^e .
$$

*Step 4: the values.* At $t^2 = -1$ we have $s^2 + s^{-2} = 0$, so the first formula gives $V = t^e s^e \operatorname{tr} M$. Since $e$ is even, $V^2 = s^{6e}\,x^e = s^{6e}\,s^{-2e} = s^{4e} = (-1)^e = 1$. So $V = \pm 1$.

Put $u = s^e$. As $e$ is even, $u^4 = 1$ and $(-s)^{-e} = u^{-1}$. Also $t + 1 + t^{-1} = 1$ and $t^{-e} = u^{-2}$. The second formula gives
$$
  \nabla = u + u^{-1} - u^{-2}\, V .
$$
If $u = \pm 1$, this is $\pm 2 - V$, which is one of $\pm1$, $\pm3$. If $u^2 = -1$, it is $V = \pm 1$. For a knot, $\nabla$ at $z = s - s^{-1}$ is $\Delta_K(t)$. $\square$
