At $q = 1$ the identity is exact: it is the Rogers–Abel five-term relation. So it is enough to follow how each $q$-deformed series moves away from its classical value. The coefficients move in one direction only and by an amount proportional to $x = (q-1)^2/q = q - 2 + q^{-1}$, which gives an explicit bound on each side.

*The classical relation.* With the Rogers dilogarithm $L(x) = \mathrm{Li}_2(x) + \tfrac12 \log x \log(1-x)$, Abel's relation \cite{rogers1907, abel1881-oeuvres} reads $L(u) + L(v) - L(uv) - L(\alpha) - L(\beta) = 0$ on $(0,1)^2$. Since $1 - \alpha = (1-u)/(1-uv)$ and $1 - \beta = (1-v)/(1-uv)$, each logarithm in the five half-products splits into $\log u$, $\log v$, $A = \log(1-u)$, $B = \log(1-v)$ and $C = \log(1-uv)$. The $\log u$ and $\log v$ terms cancel, and what remains is $(A - C)(B - C)$. This gives the $\mathrm{Li}_2$ form

$$
  \mathrm{Li}_2(u) + \mathrm{Li}_2(v) - \mathrm{Li}_2(uv) -
  \mathrm{Li}_2(\alpha) - \mathrm{Li}_2(\beta) =
  \log\!\!\left(\frac{1-u}{1-uv}\right) \cdot \log\!\!\left(\frac{1-v}{1-uv}\right)
$$

(Lewin \cite{lewin1981}, §1.6).

*Each coefficient, two-sided.* The symmetric $q$-integers satisfy $[0]_q = 0$, $[1]_q = 1$ and $[n+2]_q - 2[n+1]_q + [n]_q = x\,[n+1]_q$. Summing twice,

$$
  [n]_q = n + x\sum_{k<n}(n-k)\,[k]_q .
$$

Since $x \ge 0$, this gives $[n]_q \ge n$. The second difference is non-negative, so the sequence is convex and starts at $0$; hence $[k]_q/k$ increases with $k$, and $[k]_q \le (k/n)[n]_q$ for $k \le n$. With $\sum_{k<n}(n-k)k = n(n^2-1)/6$ the sum is at most $\tfrac16(n^2-1)[n]_q$. Dividing by $n[n]_q$,

$$
  0 \;\le\; \frac1n - \frac{1}{[n]_q} \;\le\; \frac{x}{6}\Bigl(n - \frac1n\Bigr) \qquad (n \ge 1,\ q > 0).
$$

*The two series.* Multiply by $z^n/n$ and sum over $n$, using $\sum z^n = z/(1-z)$; multiply by $y^n$ and sum, using $\sum n y^n = y/(1-y)^2$ and $\sum y^n/n = -\log(1-y)$. For $0 \le z, y < 1$,

$$
  0 \le \mathrm{Li}_2(z) - \mathrm{Li}_2^q(z) \le \frac{x}{6}\,g(z), \qquad
  0 \le \log_q(1-y) - \log(1-y) \le \frac{x}{6}\,e(y).
$$

The $q$-logarithm series at $1 - y$ is $-\sum y^n/[n]_q$, which is why its difference from the logarithm is non-negative.

*Assembly.* Write $\delta(z) = \mathrm{Li}_2(z) - \mathrm{Li}_2^q(z) \ge 0$, and let $a, b$ be the logarithms of $1-\alpha$ and $1-\beta$ and $a_q, b_q$ their $q$-versions, so $a \le a_q \le 0$ and $b \le b_q \le 0$. Subtracting the classical relation,

$$
  \mathrm{Rem} = -\delta(u) - \delta(v) + \delta(uv) + \delta(\alpha) + \delta(\beta) + (ab - a_qb_q).
$$

The last bracket is non-negative because both factors shrink in absolute value. It equals $-a(b_q - b) - b(a_q - a) - (a_q - a)(b_q - b)$, so it is at most $-a\cdot\tfrac{x}{6}e(\beta) - b\cdot\tfrac{x}{6}e(\alpha)$. Dropping the non-negative terms gives the lower bound, and dropping the two non-positive terms gives the upper bound. $\square$
