The idea is that a single Hecke generator lives in a two-dimensional algebra. The quadratic relation lets every polynomial in $\sigma$ be reduced to the form $a\sigma + b$, whose trace is $az + b$, so every moment of $\tilde\sigma = \sigma - z$ is a polynomial in $h$ and $z$. Substituting the Jones–Markov value of $z$ then turns these polynomials into explicit rational functions of $q$ whose signs can be read off, and the positive variance alone violates Blitvić's Condition 2(1).

Write $X$ for a polynomial variable and $p(X) = X^{2} - hX - 1$. The quadratic relation $\sigma^{2} = h\sigma + 1$ says $p(\sigma) = 0$, so any polynomial in $\sigma$ can be reduced modulo $p$ before the trace is taken. By linearity, $\mathrm{tr}(aX + b)|_{X=\sigma} = a z + b$.

**Variance.** In $K[X]$,
$$
  (X - z)^{2} = p(X) + (h - 2z)\,X + (1 + z^{2}),
$$
so $\mathrm{tr}(\tilde\sigma^{2}) = (h - 2z)z + 1 + z^{2} = hz + 1 - z^{2}$.

**Third moment.** In $K[X]$,
$$
  (X - z)^{3} = (X + h - 3z)\,p(X) + \bigl(h^{2} + 1 - 3hz + 3z^{2}\bigr)X + \bigl(h - 3z - z^{3}\bigr),
$$
so
$$
  \mathrm{tr}(\tilde\sigma^{3}) = (h^{2} + 1 - 3hz + 3z^{2})\,z + h - 3z - z^{3}
  = (h^{2}+1)z + h - 3hz^{2} - 3z + 2z^{3}.
$$

**A Markov trace restricts to such a map.** For a Markov trace family on the Hecke tower, $\mathrm{tr}_1$ is $K$-linear with $\mathrm{tr}_1(1) = 1$, and the Markov property at $x = 1$ gives $\mathrm{tr}_1(\sigma_0) = z$. The quadratic relation holds in $H_1(q)$ with $h = q - q^{-1}$ because $q\,q^{-1} = 1$. The Markov property $\mathrm{tr}(x\sigma_n) = z\,\mathrm{tr}(x)$ holds only for $x \in H_n(q)$, and it is used here only at $x = 1$.

**The values at the Jones–Markov parameter.** No division is needed: we multiply through by the denominators and use only $q\,q^{-1} = 1$ and $z(q^{2}+1) = q^{3}$. For the variance, $(q^{2}+1)hz = q^{2}(q^{2}-1)$ after using $q\,q^{-1} = 1$, and
$$
  (q^{2}+1)^{2}(hz + 1 - z^{2}) = q^{2}(q^{2}-1)(q^{2}+1) + (q^{2}+1)^{2} - q^{6} = q^{4}+q^{2}+1 .
$$
For the third moment, multiplying the formula by $q(q^{2}+1)^{3}$ and eliminating $z$ and $q^{-1}$ by the two relations leaves $-(q^{4}+1)(q^{4}+q^{2}+1)$; this is a polynomial identity checked in the formal proof by exhibiting the multipliers of the two relations. In an ordered ring, $q > 0$ makes $(q^{2}+1)^{2}$, $q(q^{2}+1)^{3}$, $q^{4}+q^{2}+1$ and $(q^{4}+1)(q^{4}+q^{2}+1)$ positive. A positive multiple of $\mathrm{tr}(\tilde\sigma^{2})$ is positive, so $\mathrm{tr}(\tilde\sigma^{2}) > 0$; a positive multiple of $\mathrm{tr}(\tilde\sigma^{3})$ is negative, so $\mathrm{tr}(\tilde\sigma^{3}) < 0$, for otherwise the product would be nonnegative. At $q = 2$ the second identity reads $2 \cdot 125 \cdot \mathrm{tr}(\tilde\sigma^{3}) = -17 \cdot 21$, that is, $\mathrm{tr}(\tilde\sigma^{3}) = -357/250$.

**Condition 2(1) fails.** Condition 2(1) of \cite{blitvic2012-clt} requires $\varphi(b_i b_i) = 0$. For $b_i = \tilde\sigma_i$ and $\varphi = \mathrm{tr}$ the variance computation gives $\mathrm{tr}(\tilde\sigma_i\tilde\sigma_i) > 0$, so the condition fails and Theorem 2 does not apply. $\square$
