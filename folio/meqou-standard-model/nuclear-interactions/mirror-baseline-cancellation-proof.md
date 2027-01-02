Exchanging $Z$ and $N$ keeps the mass number $A = Z + N$ fixed. So any statistic that depends on $(Z, N)$ only through $A$ takes the same value on both members of a mirror pair, and subtracting the two members removes it. The proof applies this observation twice: first to the crossing statistics of the [atomic braid](#def:atomic-braid), and then to the binding deviation.

**The crossing statistics.** The two bar-even statistics are $\sigma + \sigma^{-1} = 10A - 2$ and $\mathrm{avg} = 2A + 1$. Both are functions of $A$ alone, and $A$ is symmetric in $Z$ and $N$, so

$$
  (\sigma + \sigma^{-1})(Z, N) = 10A - 2 = (\sigma + \sigma^{-1})(N, Z),
  \qquad
  \mathrm{avg}(Z, N) = 2A + 1 = \mathrm{avg}(N, Z).
$$

The writhe $w = \sigma - \sigma^{-1} = 4Z$ depends on $Z$ itself. Exchanging the roles gives $w(N, Z) = 4N$, so $w(Z, N) - w(N, Z) = 4(Z - N)$. Of the three statistics, the writhe is therefore the one that sees the difference between the two members of the pair, and it sees it through $Z - N$. This is the reason the binding deviation is split into a part depending on $A$ and a part depending on $Z - N$.

**The cancellation.** Suppose $f(Z, N) = \beta(A) + \zeta(Z - N)$. Then $f(N, Z) = \beta(N + Z) + \zeta(N - Z)$, and since $N + Z = Z + N = A$,

$$
  f(Z, N) - f(N, Z) = \beta(A) - \beta(A) + \zeta(Z - N) - \zeta(N - Z) = \zeta(Z - N) - \zeta(N - Z).
$$

The baseline cancels identically, whatever function $\beta$ is. The mirror difference measures the interface-imbalance functional alone, evaluated at $\pm(Z - N)$. The identity uses only addition, so it holds with values in any abelian group. The additive form of $f$ is the hypothesis of the statement; the argument shows what it buys, and the bar-even statistics above are what motivate it.
