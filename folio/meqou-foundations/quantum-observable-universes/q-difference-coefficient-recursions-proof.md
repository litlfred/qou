**Item 1.** The coefficient of $\xi^k$ in $F(q\xi)$ is $q^k c_k$, and in $p(\xi)F(\xi)$ it is $p_0 c_k + \sum_{j \ge 1} p_j c_{k-j}$. The shift $\xi \mapsto q\xi$ is what puts $q^k$ on the left, so the factor in front of $c_k$ changes with $k$.

**Item 2.** Item 1 with $p = 1 - \xi$ reads $(1 - q^k)\,c_k = c_{k-1}$. Choose $c_0 = -(1-q)(1-q^2)$; then $c_2 = -1$ and every $c_k$ is a unit. Going back $j$ steps from $k + 1$ gives
$$
c_{k+1-j} \;=\; c_{k+1}\,\prod_{i=0}^{j-1}\bigl(1 - q^{-i}x\bigr), \qquad x = q^{k+1}.
$$
Suppose that a recursion with constants $a_1, \dots, a_d$ holds for all large $k$. Divide it by the unit $c_{k+1}$. It says that the polynomial
$$
P(x) \;=\; 1 - \sum_{j=1}^{d} a_j \prod_{i=0}^{j-1}\bigl(1 - q^{-i}x\bigr)
$$
vanishes at $x = q^{k+1}$ for all large $k$. Its degree is at most $d$, and the difference of any two of these points is a power of $q$ times $\pm(1 - q^m)$ with $m \ge 1$, a unit. A polynomial of degree at most $d$ that vanishes at $d + 1$ points with unit differences is $0$, because the product of the corresponding linear factors divides it. But $P(1) = 1$, since every product contains the factor $1 - x$. This is a contradiction.

**Item 3.** Clearing the factors $n_k$ step by step gives $n_1 \cdots n_k\,e_\lambda(k) = r_\lambda^k$, so $N_k = \sum_\lambda d_\lambda r_\lambda^k$. Each $r_\lambda$ is a root of
$$
\prod_{\mu \in \Lambda}(X - r_\mu) \;=\; X^d - e_1 X^{d-1} + e_2 X^{d-2} - \cdots .
$$
Hence $r_\lambda^{k+1} = \sum_{j=1}^d (-1)^{j-1} e_j\, r_\lambda^{k+1-j}$ for $k + 1 \ge d$. The coefficients are the same for all $\lambda$. Multiplying by $d_\lambda$ and adding gives the recursion for $N_k$. In $c_k$ itself the factor $n_1 \cdots n_k$ changes from term to term, which is why the recursion does not pass to the $c_k$. $\square$
