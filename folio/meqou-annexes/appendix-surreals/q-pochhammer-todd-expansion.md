*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the formal Bernoulli--Todd $q$-Pochhammer expansion](#meqou-geometry-and-mass:prop:q-pochhammer-todd-series); this annex entry preserves the original cross-reference target and annex context.

*Let $A$ be a commutative $\mathbb{Q}$-algebra and let $B'_n$ be the Bernoulli numbers with $B'_1 = \tfrac12$, that is $B'_n = (-1)^n B_n$. For every integer $m \ge 1$ there is exactly one power series $F_m \in A[[\hbar]]$ with*
$$
  F_m \cdot \bigl(1 - e^{-m\hbar}\bigr) = \frac{\hbar}{m} .
$$
*Its coefficients are $\frac{B'_n}{n!}\, m^{n-2}$. So, with the formal polylogarithm $\mathrm{Li}_s(x) = \sum_{m \ge 1} m^{-s} x^m$ for integers $s$,*
$$
  \sum_{m \ge 1} F_m\, x^m = \sum_{n \ge 0} \frac{B'_n}{n!}\,\hbar^n\,\mathrm{Li}_{2-n}(x) \qquad \text{in } A[[\hbar]][[x]] .
$$

Coefficient by coefficient in $x$, the left side is the expansion at $\hbar = 0$ of $-\hbar \log (x; q)_\infty$ with $q = e^{-\hbar}$. Indeed, for $|q| < 1$ and $|x| < 1$, expanding the logarithms in $(x;q)_\infty = \prod_{k \ge 0}(1 - xq^k)$ and summing over $k$ gives $\log (x;q)_\infty = -\sum_{m \ge 1} \frac{x^m}{m(1 - q^m)}$. The first terms are
$$
  -\hbar \log (x; e^{-\hbar})_\infty = \mathrm{Li}_2(x) - \frac{\hbar}{2}\log(1-x) + \frac{\hbar^2}{12}\,\frac{x}{1-x} + \cdots .
$$
So the dilogarithm is the leading term as $q \to 1$, and the corrections have the coefficients $B'_n/n!$ of the Todd series $\frac{t}{1 - e^{-t}} = \sum_n B'_n \frac{t^n}{n!}$. For fixed $x$ this is the classical asymptotic expansion as $\hbar \to 0^+$ (Chapter II, §1.D of [@zagier-dilogarithm]). The proposition itself is only the formal identity.
