Put $J_m = I_{m,0}$ and $N = \max(A,B)$, and let $u_m = (-1)^A q^{A+m}$, a unit. The two relations at $\ell = 0$ give
$$
  \sum_{k=0}^{B} \binom{B}{k} (-1)^k J_{m+k} = u_m\, J_{m+A} \qquad \text{for all } m \in \mathbb{Z} . \tag{1}
$$

*Going up.* We show that $J_{m+N}$ is a combination of $J_m, \dots, J_{m+N-1}$. If $A < B = N$, the term $k = B$ in (1) is $(-1)^B J_{m+N}$, and all other terms have an index from $m$ to $m+N-1$. If $B < A = N$, multiply (1) by $u_m^{-1}$; the left side has indices from $m$ to $m+B \le m+N-1$.

*Going down.* We show that $J_m$ is a combination of $J_{m+1}, \dots, J_{m+N}$. The term $k = 0$ in (1) is $J_m$ with the coefficient $1$. All other terms have an index from $m+1$ to $m+N$, since $A \ge 1$.

Let $W$ be the span of $J_0, \dots, J_{N-1}$. Going up and induction give $J_m \in W$ for all $m \ge N$. Going down and induction give $J_m \in W$ for $m = -1, -2, \dots$. This proves the first statement.

*The rows $\ell > 0$.* By the second relation $I_{m,\ell+1}$ is a unit times $I_{m+A,\ell}$. By induction on $\ell$, each $I_{m,\ell}$ with $\ell \ge 0$ is a unit times $I_{m+\ell A,\,0} = J_{m + \ell A}$, which is in $W$. $\square$
