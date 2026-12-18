*Use Goncharov's convention $\mathrm{Li}_{1,1}(x, y) = \sum_{0 < m < n} x^m y^n/(mn)$, with the first argument on the smaller index. Let $R$ be a commutative ring in which $x$, $y$, $1-x$, $1-y$ and $1-xy$ are units. Write $\delta[u] = u \wedge (1-u)$ for the Dehn–Suslin map into $R^\times \wedge_{\mathbb{Z}} R^\times$, and*

$$
  S(x,y) = (1-y)\wedge(1-x) + (1-xy)\wedge x - (1-xy)\wedge(1-x) + (1-xy)\wedge(1-y).
$$

*Then*

$$
  \delta\Bigl[\tfrac{y(x-1)}{1-y}\Bigr] - \delta\Bigl[\tfrac{y}{y-1}\Bigr] - \delta[xy]
  \;=\; S(x,y) + (-1)\wedge(1-xy),
$$

*and $2\cdot\bigl((-1)\wedge(1-xy)\bigr) = 0$, so the identity is exact in $R^\times \wedge R^\times \otimes \mathbb{Q}$.*

$S(x,y)$ is the alternating symbol of $\mathrm{Li}_{1,1}(x,y)$, and $\delta[u]$ is the alternating symbol of $\mathrm{Li}_2(u)$. So the proposition is the symbol-level form of the classical weight-$2$ depth reduction

$$
  \mathrm{Li}_{1,1}(x, y) \;=\; \mathrm{Li}_2\Bigl(\frac{y(x-1)}{1-y}\Bigr) - \mathrm{Li}_2\Bigl(\frac{y}{y-1}\Bigr) - \mathrm{Li}_2(xy), \qquad |x|, |y| < 1,
$$

which expresses the depth-$2$ function through the classical dilogarithm \cite[§1.1, §3.1]{gangl2016-weight4}. The convention matters: with the arguments of $\mathrm{Li}_{1,1}$ in the other order the formula is false. The analytic identity is cited. The symbol identity is the part a ring can see. It needs no field, no division beyond the given units, and no analysis. It is the symbol-level form, for $\mathrm{Li}_{1,1}$, of the classical $q = 1$ counterpart of the generation step in [the depth-2 identification](#conj:depth-2-identification-bloch-suslin).
