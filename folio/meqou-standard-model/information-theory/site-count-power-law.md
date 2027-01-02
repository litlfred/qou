*Let $R$ be a commutative ring and let $f \in R[U]$ be the one-particle sum of a gas of independent particles, as a polynomial in the number $U$ of sites. Suppose that*

$$
  U\, f'(U) = m\, f(U)
$$

*for some $m \in R$, which is the form taken by the law $P_q V_q = N T_q (1 + c)$ for every $U$, with $m = 1 + c$. Then:*

1. *the coefficient of $U^k$ in $U f'$ is $k$ times the coefficient of $U^k$ in $f$;*
2. *if $R$ has no zero divisors and $f$ has a nonzero coefficient at $U^k$, then $m = k$;*
3. *if $R$ is a domain of characteristic zero and $f \neq 0$, then $f = a\, U^d$ with $d = \deg f$ and $a$ its leading coefficient, and $1 + c = d$.*

*In particular the correction $c$ is an integer $\ge -1$. The free gas $f = z\,U$ has $c = 0$.*

For $N$ independent particles the partition function is $Z = f(U)^N / N!$, so $F = -T\,(N \ln f(U) - \ln N!)$ and $-U\,\partial F/\partial U = N T \cdot U f'(U)/f(U)$. A correction factor $1 + c$ that is the same for every $U$ is therefore the equation of the statement. A site count is a polynomial in $U$ whether its sites lie in the bulk or on the boundary. So no counting of sites, boundary sites included, produces the correction $c = \hbar_q^2 \langle \mathfrak{S}^{\mathrm{ex}}_q \rangle / [2]_q$ of the [quantum ideal gas law](#prop:quantum-ideal-gas-law) unless that value is an integer. A boundary of $U^{2/3}$ sites adds a correction that changes with $U$, not a constant one.
