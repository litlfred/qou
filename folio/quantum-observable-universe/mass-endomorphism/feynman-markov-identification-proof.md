The amplitude is defined as a weighted sum of block traces, so the claim is that this particular weighting reproduces the Markov trace. That follows from uniqueness: the Ocneanu-weighted sum is itself a Markov trace at this $z$, and there is only one. The vanishing of the three-row weights is then read off the Ocneanu formula.

Every Markov trace at $z = q^3/(q^2+1)$ equals the Ocneanu-weighted sum of the seminormal block traces,

$$
  \mathrm{tr}_M(x) = \sum_{\lambda \vdash n} w_\lambda \cdot \mathrm{tr}_{S_\lambda}(x),
$$

for every $n$ and every $x \in H_n(R, q)$. This is the uniqueness of the Markov trace on the Hecke tower, established on the seminormal representations. The right side is the eigenbasis amplitude by definition, so the amplitude equals $\mathrm{tr}_M(x)$.

A partition with three or more rows contains the cell $(2, 0)$, whose factor in the numerator of the Ocneanu weight vanishes at this $z$. Hence $w_\lambda = 0$ for $\ell(\lambda) \geq 3$, and the sum runs over $\ell(\lambda) \leq 2$ alone. $\square$
