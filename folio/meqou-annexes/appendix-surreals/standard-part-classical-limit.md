**The Jackson derivative.** Let $f$ be a polynomial with real coefficients. At $q = 1 + \varepsilon$, with an infinitesimal $\varepsilon \neq 0$, and at a real number $x \neq 0$, the Jackson derivative

$$
  d_q f(x) = \frac{f(qx) - f(x)}{(q - 1) x}
$$

is a finite surreal number, and its standard part is the classical derivative:

$$
  \mathrm{st}\!\bigl(d_{1 + \varepsilon} f(x)\bigr) = f'(x) .
$$

More generally $(f(x + h) - f(x))/h$ is finite with standard part $f'(x)$, for every real $x$ and every infinitesimal $h \neq 0$. The Jackson derivative is the case $h = \varepsilon x$. The proof is by induction on the degree. Write $D(f)$ for the quotient. It is additive in $f$, and for the polynomial $x f$ it is $(x + h) D(f) + f(x)$. The :refterm[standard-part map]{#meqou-foundations:standard-part-functor} is a ring homomorphism on the finite surreal numbers, so $\mathrm{st}\, D(xf) = x\, \mathrm{st}\, D(f) + f(x)$, which is the rule for the derivative.

The number $d_{1 + \varepsilon} f(x)$ need not be born by day $\omega$. For $f(x) = x^2$, $x = 2$ and $\varepsilon = 1/\omega$ it is $4 + 2\varepsilon$, which is born later ([proof](#rem:birthday-grading-remark)).

This suggests a replacement for the [classical limit functor](#meqou-foundations:def:classical-limit-functor), which carries an obstruction: instead of taking $q \to 1$ as a topological limit in $\mathbb{R}$, evaluate at a specific surreal number infinitely close to $1$ and take the standard part. For polynomials and rational functions this uses algebra only.

**Significance for QOU.** The outputs of the main paper's mass formula are rational functions $F(q)$, evaluated at a real aether value $q_0$. Let $F = f/g$ with real polynomials $f, g$ and $g(q_0) \neq 0$. For every infinitesimal $h$ the number $F(q_0 + h)$ is finite, and
$$
  \mathrm{st}\, F(q_0 + h) = F(q_0) .
$$
So the standard part recovers the paper's real numbers from a surreal shift of the parameter at $q_0$, and the infinitesimal part $F(q_0 + h) - F(q_0)$ records the change of $F$. If $g(1) \neq 0$, then at $q = 1 + \varepsilon$ the standard part is the classical value $F(1)$, not $F(q_0)$.
