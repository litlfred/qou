*Let $B'_n = (-1)^n B_n$ denote the Bernoulli numbers with $B'_1 = \tfrac12$ \cite{arakawa-ibukiyama-kaneko2014,lovelace1843}. Define the integer sequence $(d_n)_{n \ge 0}$ recursively by $d_0 = 0$ and*
$$
  d_{n+1} \;=\; [n = 0] + \sum_{i=0}^{n} \binom{n+1}{i}(-2)^{n-i}\,d_i \qquad (n \ge 0).
$$
*Then for every $n \ge 0$,*
$$
  2^n(2^n - 1)\,B'_n \;=\; d_n,
$$
*and for every $n \ge 1$, $B'_n = d_n / \bigl(2^n(2^n - 1)\bigr)$ and $n!\,2^n(2^n - 1)\,(B'_n / n!) = d_n$. The initial values are $(d_0, \dots, d_8) = (0, 1, 2, 0, -8, 0, 96, 0, -2176)$. Moreover, letting $T \in \mathbb{Q}[[x]]$ be the unique formal power series satisfying $\cos(x)\,T(x) = \sin(x)$, one has $d_{2k+1} = 0$ and $d_{2k} = (-1)^{k-1}(2k)\,(2k - 1)!\,[x^{2k-1}]T(x)$ for every $k \ge 1$.*

The recursion uses no division: it computes in $\mathbb{Z}$ the numerators of the $B'_n$ over the denominators $2^n(2^n - 1)$, and a single division at the end recovers $B'_n$. Seki Takakazu found the Bernoulli numbers independently around the same time as Jacob Bernoulli \cite{arakawa-ibukiyama-kaneko2014}, and Ada Lovelace's Note G (1843) set out a program for them on the Analytical Engine \cite{lovelace1843}.
