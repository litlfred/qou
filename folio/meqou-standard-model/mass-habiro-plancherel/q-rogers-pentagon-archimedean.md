*Let $q > 0$ be real, with symmetric $q$-integers $[n]_q = (q^n - q^{-n})/(q - q^{-1})$ ($[n]_1 = n$), and put*

$$
  \mathrm{Li}_2^q(z) = \sum_{n \geq 1} \frac{z^n}{n\,[n]_q}, \qquad
  \log_q(x) = \sum_{n \geq 1} \frac{(-1)^{n+1}(x - 1)^n}{[n]_q}.
$$

*For $0 < u, v < 1$ set $\alpha = u(1-v)/(1-uv)$ and $\beta = v(1-u)/(1-uv)$. Then*

$$
  \mathrm{Li}_2^q(u) + \mathrm{Li}_2^q(v) - \mathrm{Li}_2^q(uv) - \mathrm{Li}_2^q(\alpha) - \mathrm{Li}_2^q(\beta) = \log_q\!\!\left(\frac{1-u}{1-uv}\right) \cdot \log_q\!\!\left(\frac{1-v}{1-uv}\right) + \mathrm{Rem},
$$

*and with $x = (q-1)^2/q$, $g(z) = \dfrac{z}{1-z} - \mathrm{Li}_2(z)$ and $e(y) = \dfrac{y}{(1-y)^2} + \log(1-y)$ the remainder satisfies, for every $q > 0$,*

$$
  -\frac{x}{6}\bigl(g(u) + g(v)\bigr) \;\le\; \mathrm{Rem} \;\le\; \frac{x}{6}\Bigl(g(uv) + g(\alpha) + g(\beta) - \log(1-\alpha)\,e(\beta) - \log(1-\beta)\,e(\alpha)\Bigr).
$$

*Both bounds are $x$ times a continuous function of $(u,v)$ that does not depend on $q$. So $\mathrm{Rem} = O((q-1)^2)$ as $q \to 1$, uniformly on compact subsets of $(0,1)^2$, and $\mathrm{Rem} = 0$ at $q = 1$.*

The pre-$\tau$ bare pentagon of the [$q$-dilogarithm](#meqou-foundations:def:q-dilogarithm) carries no log-squared term; under the :refterm[archimedean realization functor]{#archimedean-realization-functor} the five-term relation acquires the $\log_q^2$ correction above, and the first deviation from it is of second order in $q - 1$.
