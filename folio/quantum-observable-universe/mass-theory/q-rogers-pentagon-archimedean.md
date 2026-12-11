*Let $q > 0$ be real, with symmetric $q$-integers $[n]_q = (q^n - q^{-n})/(q - q^{-1})$ ($[n]_1 = n$), and put*

$$
  \mathrm{Li}_2^q(z) = \sum_{n \geq 1} \frac{z^n}{n\,[n]_q}, \qquad
  \log_q(x) = \sum_{n \geq 1} \frac{(-1)^{n+1}(x - 1)^n}{[n]_q}.
$$

*For $0 < u, v < 1$ set $\alpha = u(1-v)/(1-uv)$ and $\beta = v(1-u)/(1-uv)$, and write $q = e^{h}$. Let $0 \le r < 1$, and suppose that the five arguments $u, v, uv, \alpha, \beta$ lie in $(0, r]$ and that the two logarithm arguments $A = (1-u)/(1-uv)$ and $B = (1-v)/(1-uv)$ satisfy $|A - 1|, |B - 1| \le r$. Then, for $|h| \le 1$,*

$$
  \Bigl|\,\mathrm{Li}_2^q(u) + \mathrm{Li}_2^q(v) - \mathrm{Li}_2^q(uv) - \mathrm{Li}_2^q(\alpha) - \mathrm{Li}_2^q(\beta) - \log_q A \cdot \log_q B\,\Bigr|
  \;\le\; \Bigl(\frac{5r}{1-r} + 3S(r)^2\Bigr)\,h^2,
  \qquad S(r) = \sum_{n \ge 1} n\,r^n .
$$

*For $q \in [\tfrac12, 2]$ one has $|h| \le 1$ and $h^2 \le 4(q-1)^2$, so the deviation is $O\bigl((q-1)^2\bigr)$ as $q \to 1$, uniformly for $(u, v)$ in compact subsets of $(0,1)^2$. The input at $q = 1$ is the classical Rogers–Abel five-term identity \cite{rogers1907, abel1826, lewin1981}, which is cited.*

The pre-$\tau$ bare pentagon of the [$q$-dilogarithm](#def:q-dilogarithm) carries no log-squared term; under the :refterm[archimedean realization functor]{#archimedean-realization-functor} the five-term relation acquires the $\log_q^2$ correction above, and the first deviation from it is of second order in $q - 1$.
