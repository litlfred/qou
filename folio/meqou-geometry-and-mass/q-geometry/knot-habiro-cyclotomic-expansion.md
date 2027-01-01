Let $K$ be the closure of a braid $\beta$ on $n + 1$ strands whose strand permutation is a single cycle (so $K$ is a knot). Write $J_N \in \mathbb{Z}[u^{\pm 1}]$ for the $N$-dimensional irreducible-representation Jones polynomial of $K$ normalised by $J_N(\text{unknot}) = 1$, and set $q = u^4$ \cite{habiro2008}.

1. **Universal cyclotomic coefficients.** There exist unique Laurent polynomials $a_0, a_1, a_2, \dots \in \mathbb{Z}[q^{\pm 1}]$, independent of $N$, such that for every $N \ge 1$,

$$
  J_N \;=\; \sum_{i=0}^{N-1} a_i \prod_{j=1}^{i} \bigl(q^N + q^{-N} - q^j - q^{-j}\bigr).
$$

In particular, $J_N \in \mathbb{Z}[q^{\pm 1}]$ for all $N \ge 1$.

2. **Habiro-ring element.** There is an element $\Phi_K$ in the :refterm[Habiro ring]{#habiro-ring} $\widehat{\mathbb{Z}[q]} = \varprojlim_N \mathbb{Z}[q]/\bigl((q; q)_N\bigr)$ whose evaluation at $q = r^4$ equals $J_N|_{u = r}$ for every unit $r$ of a commutative ring satisfying $r^{4N} = 1$.

3. **Kashaev agreement.** Whenever $N$ is invertible in the ground ring and $r$ is a root of the cyclotomic polynomial $\Phi_{4N}$, this evaluation equals Kashaev's $N$-dimensional $R$-matrix invariant of $K$ at $r$.
