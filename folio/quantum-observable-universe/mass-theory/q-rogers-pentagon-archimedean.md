*Let $q > 0$ be real, with symmetric $q$-integers $[n]_q = (q^n - q^{-n})/(q - q^{-1})$ ($[n]_1 = n$), and put*

$$
  \mathrm{Li}_2^q(z) = \sum_{n \geq 1} \frac{z^n}{n\,[n]_q}, \qquad
  \log_q(x) = \sum_{n \geq 1} \frac{(-1)^{n+1}(x - 1)^n}{[n]_q}.
$$

*For $0 < u, v < 1$ set $\alpha = u(1-v)/(1-uv)$ and $\beta = v(1-u)/(1-uv)$. Then*

$$
  \mathrm{Li}_2^q(u) + \mathrm{Li}_2^q(v) - \mathrm{Li}_2^q(uv) - \mathrm{Li}_2^q(\alpha) - \mathrm{Li}_2^q(\beta) = \log_q\!\!\left(\frac{1-u}{1-uv}\right) \cdot \log_q\!\!\left(\frac{1-v}{1-uv}\right) + O\bigl((q-1)^2\bigr),
$$

*as $q \to 1$, uniformly for $(u, v)$ in compact subsets of $(0,1)^2$. More precisely, for each compact $K \subset (0,1)^2$ one constant $C_K$ bounds the remainder by $C_K\,(q-1)^2$ for all $q \geq 1/2$ and all $(u, v) \in K$.*

The pre-$\tau$ bare pentagon of the [$q$-dilogarithm](#def:q-dilogarithm) carries no log-squared term; under the :refterm[archimedean realization functor]{#archimedean-realization-functor} the five-term relation acquires the $\log_q^2$ correction above, and the first deviation from it is of second order in $q - 1$.
