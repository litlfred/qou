Let $R$ be an integral domain and $q \in R$ with $q \ne 0$. A sequence $J(0), J(1), \dots$ in $R$ is *$q$-holonomic of order at most $d$*, where $d \ge 1$, if there are polynomials $a_0, \dots, a_d \in R[Q]$, not all zero, such that
$$
  \sum_{j=0}^{d} a_j(q^n)\, J(n + j) = 0 \qquad \text{for all } n \ge 0 .
$$

*(a) If $J_1$ and $J_2$ are $q$-holonomic, then the sequence $J_1(n) + J_2(n)$ is $q$-holonomic.*

*(b) If $J_1$ and $J_2$ are $q$-holonomic of order at most $d_1$ and $d_2$, then the sequence $J_1(n)\,J_2(n)$ is $q$-holonomic of order at most $d_1d_2$.*

This is part of Zeilberger's theory of holonomic sequences, which Garoufalidis and Lê use for [the coloured Jones function](#prop:coloured-jones-q-holonomic) \cite{garoufalidis-le-2005}. The proof of (a) gives the order $d_1 + d_2$.

*Roots of unity.* If $q^N = 1$ for some $N \ge 1$, then the one polynomial $Q^N - 1$ is zero at every $q^n$, so every sequence is $q$-holonomic. The statement says something only if $q$ is not a root of unity.

*Connected sums.* Let $J'_K(n) = J_K(n)/[n+1]$ be the coloured Jones polynomial of a knot $K$ with the value $1$ on the unknot. It is a sequence in $\mathbb{Z}[q^{\pm1}]$. If $\sum_j a_j(q^n)\,J_K(n + j) = 0$, then $\sum_j a_j(q^n)\,[n + j + 1]\,J'_K(n + j) = 0$. Multiplication by $(q - q^{-1})\,q^n$ turns each $[n + j + 1]$ into the non-zero polynomial $q^{j+1}Q^2 - q^{-j-1}$ at $Q = q^n$. So $J'_K$ is $q$-holonomic with the same bound on the order as $J_K$. Now $J'_{K_1 \# K_2} = J'_{K_1}\,J'_{K_2}$ by [the product formula for connected sums](#meqou-standard-model:thm:coloured-jones-connected-sum-volume), in dimension $n + 1$. So if $J_{K_1}$ and $J_{K_2}$ have order at most $d_1$ and $d_2$, then $J'_{K_1 \# K_2}$ has order at most $d_1d_2$.
