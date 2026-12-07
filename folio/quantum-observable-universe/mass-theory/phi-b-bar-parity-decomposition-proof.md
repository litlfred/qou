**Scope.** The proof below shows the displayed identity and the two parity properties for every commutative ring $R$ and every ring involution $\sigma$. The uniqueness of the decomposition is proved under the extra hypothesis that $2$ is not a zero divisor in $R$, for example when $R$ contains $\tfrac12$ or is torsion-free. Without that hypothesis uniqueness can fail, as the end of the proof shows.

The idea is that a map with $\sigma^2 = \mathrm{id}$ has only the eigenvalues $\pm 1$. Adding $f$ to its image gives something $\sigma$ cannot move, and subtracting gives something $\sigma$ can only flip. The doubled element $2f$ is what is left once the $\sigma f$ terms cancel. This is the special case $V = R$ of [the parity decomposition for an involution](#lem:bar-involution-parity-decomposition), since a ring involution is in particular additive with $\sigma^2 = \mathrm{id}$. For $\sigma$ the bar $q \mapsto q^{-1}$, it is the split of a function of $q$ into its $\cosh$-like and $\sinh$-like parts.

**The identity.** $(f + \sigma f) + (f - \sigma f) = 2f$, because the two $\sigma f$ terms cancel. This uses only the additive group of $R$.

**Even part.** Since $\sigma$ is additive and $\sigma(\sigma f) = f$,
$$
\sigma(f + \sigma f) = \sigma f + \sigma^2 f = \sigma f + f .
$$
**Odd part.** In the same way, $\sigma(f - \sigma f) = \sigma f - f = -(f - \sigma f)$.

**Uniqueness.** Suppose $2f = e + o$ with $\sigma e = e$ and $\sigma o = -o$. Applying $\sigma$ gives $2\sigma f = e - o$. Adding and subtracting the two equations gives
$$
2e = 2(f + \sigma f), \qquad 2o = 2(f - \sigma f).
$$
When $2$ is not a zero divisor, we can cancel the factor $2$ and get $e = f + \sigma f$ and $o = f - \sigma f$. So the decomposition is unique.

Without that hypothesis it is not unique. Take $R = \mathbb{F}_2$, $\sigma = \mathrm{id}$ and $f = 0$. Then $e = o = 1$ satisfies $e + o = 0 = 2f$, $\sigma e = e$ and $\sigma o = 1 = -o$. But $f + \sigma f = 0 \neq 1$. In characteristic $2$, being fixed and being negated are the same condition, so the two parts cannot be told apart. ∎
