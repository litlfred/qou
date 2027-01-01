*Let $A$ be a commutative $\mathbb{Q}$-algebra, and let $B'_n = (-1)^n B_n$ denote the Bernoulli numbers with $B'_1 = \tfrac12$. For every integer $m \ge 1$, there exists a unique formal power series $F_m \in A[[\hbar]]$ satisfying*
$$
  F_m \cdot \bigl(1 - e^{-m\hbar}\bigr) \;=\; \frac{\hbar}{m}.
$$
*Its $\hbar^n$-coefficient equals $\frac{B'_n}{n!}\,m^{n-2}$. Consequently, with the formal polylogarithm $\mathrm{Li}_s(x) = \sum_{m \ge 1} m^{-s} x^m$, one has the double-series identity in $A[[\hbar]][[x]]$ \cite[Ch.~II, §1.D]{zagier-dilogarithm}:*
$$
  \sum_{m \ge 1} F_m\,x^m \;=\; \sum_{n \ge 0} \frac{B'_n}{n!}\,\hbar^n\,\mathrm{Li}_{2-n}(x).
$$

Coefficient by coefficient in $x$, the left-hand side is the formal $\hbar \to 0$ expansion of $-\hbar \log (x; e^{-\hbar})_\infty = \mathrm{Li}_2(x) - \tfrac{\hbar}{2}\log(1 - x) + \tfrac{\hbar^2}{12}\frac{x}{1-x} + \cdots$, exhibiting the dilogarithm as the leading term and the Todd series coefficients $B'_n / n!$ at every higher order.

**Scope.** For fixed $x$ this is the classical asymptotic expansion as $\hbar \to 0^+$ (Chapter II, §1.D of \cite{zagier-dilogarithm}). The proposition itself is only the formal identity.
