> *General Volume 0 foundation:* The analytic, formal power-series, and Dehn--Suslin exterior-square forms of the weight-$2$ $\mathrm{Li}_{1,1}$ depth reduction are proved in Volume 0 ([weight-two $\mathrm{Li}_{1,1}$ depth reduction](#meqou-foundations:prop:weight-two-li11-depth-reduction)).

*Use Goncharov's convention $\mathrm{Li}_{1,1}(x, y) = \sum_{0 < m < n} x^m y^n/(mn)$, with the first argument on the smaller index, and let $\mathrm{Li}_2$ be the principal branch of the dilogarithm on $\mathbb{C} \setminus [1, \infty)$.*

1. *For complex $x$, $y$ with $|y| < 1$ and $|xy| < 1$, none of the three arguments below lies on the cut, and*
$$
  \mathrm{Li}_{1,1}(x, y) \;=\; \mathrm{Li}_2\Bigl(\frac{y(x-1)}{1-y}\Bigr) - \mathrm{Li}_2\Bigl(\frac{y}{y-1}\Bigr) - \mathrm{Li}_2(xy).
$$
*For $x \neq 0, 1$ the total differential of $\mathrm{Li}_{1,1}$ is*
$$
  d\,\mathrm{Li}_{1,1} = \log(1-y)\,d\log(1-x) + \log(1-xy)\bigl(d\log x - d\log(1-x)\bigr) + \log(1-xy)\,d\log(1-y).
$$
2. *The same identity holds for formal power series in $y$ over any commutative $\mathbb{Q}$-algebra $A$ and any $x \in A$, with $\frac{1}{1-y} = \sum_n y^n$.*
3. *Let $R$ be a commutative ring in which $x$, $y$, $1-x$, $1-y$ and $1-xy$ are units. Write $\delta[u] = u \wedge (1-u)$ for the Dehn–Suslin map into $R^\times \wedge_{\mathbb{Z}} R^\times$, and*
$$
  S(x,y) = (1-y)\wedge(1-x) + (1-xy)\wedge x - (1-xy)\wedge(1-x) + (1-xy)\wedge(1-y).
$$
*Then*
$$
  \delta\Bigl[\tfrac{y(x-1)}{1-y}\Bigr] - \delta\Bigl[\tfrac{y}{y-1}\Bigr] - \delta[xy]
  \;=\; S(x,y) + (-1)\wedge(1-xy),
$$
*and $2\cdot\bigl((-1)\wedge(1-xy)\bigr) = 0$, so the identity is exact in $R^\times \wedge R^\times \otimes \mathbb{Q}$.*

The first identity is the classical weight-$2$ depth reduction \cite[§1.1, §3.1]{gangl2016-weight4}: it expresses the depth-$2$ function through the classical dilogarithm. The convention matters: with the arguments of $\mathrm{Li}_{1,1}$ in the other order the formula is false. The first two arguments can lie outside the unit disc, where the series of $\mathrm{Li}_2$ diverges, so there the branch is needed.

Item 3 is the symbol of item 1. The four terms of $S(x, y)$ are the four terms of the total differential, each $\log a\, d\log b$ read as $a \wedge b$, so $S(x,y)$ is the alternating symbol of $\mathrm{Li}_{1,1}(x,y)$, as $\delta[u]$ is the alternating symbol of $\mathrm{Li}_2(u)$. The symbol identity is the part a ring can see. It needs no field, no division beyond the given units, and no analysis. It is the symbol-level form, for $\mathrm{Li}_{1,1}$, of the classical fact that multiple polylogarithms of weight $2$ are combinations of values of $\mathrm{Li}_2$ and products of logarithms. The space of the values of $\mathrm{Li}_2$ modulo products is described [in the section on depth two](#prop:depth-2-identification-bloch-suslin).
