Use Goncharov's convention $\mathrm{Li}_{1,1}(x, y) = \sum_{0 < m < n} x^m y^n / (mn)$, and let $\mathrm{Li}_2$ be the principal branch of the dilogarithm on $\mathbb{C} \setminus [1, \infty)$ \cite{goncharov1995,gangl2016-weight4,suslin1991}.

1. **Analytic identity and total differential.** For $x, y \in \mathbb{C}$ with $|y| < 1$ and $|xy| < 1$,

$$
  \mathrm{Li}_{1,1}(x, y) \;=\; \mathrm{Li}_2\!\left(\frac{y(x-1)}{1-y}\right) - \mathrm{Li}_2\!\left(\frac{y}{y-1}\right) - \mathrm{Li}_2(xy),
$$

with partial derivatives $\partial_y \mathrm{Li}_{1,1}(x, y) = -\log(1 - xy)/(1 - y)$ and (for $x \neq 0, 1$) $\partial_x \mathrm{Li}_{1,1}(x, y) = \log(1 - xy)\bigl(x^{-1} + (1 - x)^{-1}\bigr) - \log(1 - y)/(1 - x)$.

2. **Formal power-series identity.** The same identity holds in the formal power-series ring $A[[y]]$ over any commutative $\mathbb{Q}$-algebra $A$ and any $x \in A$, with $(1 - y)^{-1} = \sum_{n \ge 0} y^n$.

3. **Dehn--Suslin exterior-square symbol over any commutative ring.** For any commutative ring $R$ in which $x, y, 1 - x, 1 - y, 1 - xy \in R^\times$, writing $\delta[u] = u \wedge (1 - u) \in R^\times \wedge_{\mathbb{Z}} R^\times$ and $S(x, y) = (1 - y) \wedge (1 - x) + (1 - xy) \wedge x - (1 - xy) \wedge (1 - x) + (1 - xy) \wedge (1 - y)$,

$$
  \delta\!\left[\frac{y(x-1)}{1-y}\right] - \delta\!\left[\frac{y}{y-1}\right] - \delta[xy]
  \;=\; S(x, y) + (-1) \wedge (1 - xy),
$$

with $2 \cdot \bigl((-1) \wedge (1 - xy)\bigr) = 0$ (exact in $R^\times \wedge_{\mathbb{Z}} R^\times \otimes \mathbb{Q}$).

The convention matters: with the arguments of $\mathrm{Li}_{1,1}$ in the other order the formula is false. Where the first two arguments lie outside the unit disc the series of $\mathrm{Li}_2$ diverges, so the principal branch is required. Item 3 is the ring-level symbol identity: it needs no field, no division beyond the given units, and no analysis.
