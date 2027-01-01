*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the division-free Bernoulli integer recursion](#meqou-geometry-and-mass:prop:bernoulli-integer-recursion); this annex entry preserves the original cross-reference target and annex context.

*Let $B'_n$ be the Bernoulli numbers with $B'_1 = \tfrac12$, that is $B'_n = (-1)^n B_n$. Define integers $d_n$ by $d_0 = 0$ and*
$$
  d_{n+1} = [n = 0] + \sum_{i=0}^{n} \binom{n+1}{i} (-2)^{n-i}\, d_i \qquad (n \ge 0) .
$$
*Then for all $n \ge 0$*
$$
  2^n (2^n - 1)\, B'_n = d_n .
$$
*So $2^n(2^n-1)B'_n$ is an integer, and $B'_n = \dfrac{d_n}{2^n(2^n - 1)}$ for $n \ge 1$.*

The first values are $0, 1, 2, 0, -8, 0, 96, 0, -2176$. The integrality is classical. One has $d_1 = 1$ and $d_n = 0$ for odd $n \ge 3$, and for $k \ge 1$ the integer $d_{2k}$ is $(-1)^{k-1}\,2k$ times the $k$-th tangent number, the coefficient of $\frac{x^{2k-1}}{(2k-1)!}$ in $\tan x$. The recursion uses no division. It computes in $\mathbb{Z}$ the numerators of the $B'_n$ over the denominators $2^n(2^n-1)$, and one division at the end gives $B'_n$. So the denominators of the coefficients in [the Todd expansion of the $q$-Pochhammer product](#prop:q-pochhammer-todd-expansion) divide $n!\,2^n(2^n-1)$ for $n \ge 1$, apart from the factor $m^{n-2}$.

**Historical note.** Seki Takakazu found the Bernoulli numbers independently, probably at the same time as Jacob Bernoulli or earlier \cite{arakawa-ibukiyama-kaneko2014}. Both accounts were printed after their authors' deaths, in 1712 and 1713. Note G, published by Ada Lovelace in 1843, sets out a program for these numbers on Babbage's Analytical Engine \cite{lovelace1843}.
