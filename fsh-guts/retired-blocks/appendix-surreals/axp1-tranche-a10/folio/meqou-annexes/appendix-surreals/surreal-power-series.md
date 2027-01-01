*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the surreal formal power-series proposition](#meqou-geometry-and-mass:prop:surreal-infinitesimal-power-series); this annex entry preserves the original cross-reference target and annex context.

Let $\varepsilon = 1/\omega \in \mathbf{No}$ and let $a_0, a_1, a_2, \dots$ be any sequence of real numbers. Say that a surreal number $x$ *has the expansion* $\sum_k a_k \varepsilon^k$ if for every $N \in \mathbb{N}$ the number
$$
\frac{x - \sum_{k \le N} a_k \varepsilon^k}{\varepsilon^N}
$$
is infinitesimal.

1. *There is a surreal number with the expansion $\sum_k a_k\varepsilon^k$. One of these numbers is born before all the others.*
2. *A surreal number $x$ has this expansion exactly when*
$$
\sum_{k \le N} a_k \varepsilon^k - \varepsilon^N \;<\; x \;<\; \sum_{k \le N} a_k\varepsilon^k + \varepsilon^N \qquad \text{for every } N \in \mathbb{N}.
$$
3. *The expansion does not determine the number. There are numbers $y > 0$ with $y < \varepsilon^N$ for every $N$. If $x$ has the expansion and $|y| < \varepsilon^N$ for every $N$, then $x + y$ has it too.*

No convergence is assumed: the series $\sum_k k!\,\varepsilon^k$ is the expansion of a surreal number. This is the case of integer exponents of the [Conway normal form](#rem:conway-normal-form), and the oldest number in part 1 is the one that Conway denotes by $\sum_k a_k\,\omega^{-k}$ \cite{conway1976, gonshor1986, ehrlich2012}. An example of $y$ in part 3 is $\omega^{-\omega}$.

So a formal power series in $q - 1$, such as the expansion of a [mass](#meqou-geometry-and-mass:def:mass-identity) at $q = 1$, always has a value at $q = 1 + \varepsilon$. By part 3 the coefficients alone do not single out a value. The choice of the oldest number is a convention, and a function of $q$ with the same expansion can take a different value.
