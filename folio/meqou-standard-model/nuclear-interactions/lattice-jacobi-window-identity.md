*Let $R$ be a commutative ring, $Q \in R$ a unit and $t \in R$. Let $F : \mathbb{Z} \to R$ satisfy*
$$
  t\,\bigl(F(k+1) + F(k-1)\bigr) - (1 + t^2)\,F(k) = -Q^k F(k) \qquad \text{for all } k \in \mathbb{Z} .
$$
*For $m, n \in \mathbb{Z}$ put $D(k) = F(k+1+m)\,F(k+n) - F(k+m)\,F(k+1+n)$. Then for every $a \in \mathbb{Z}$ and $N \ge 0$*
$$
  (Q^n - Q^m) \sum_{k=a}^{a+N-1} Q^k\,F(k+m)\,F(k+n) = t\,\bigl(D(a+N-1) - D(a-1)\bigr) .
$$

The equation says that $F$ is an eigenvector of a symmetric three-term operator on the lattice with the weight $Q^k$. With the sign of the equation, a shift by $n$ gives an eigenvector for the eigenvalue $Q^n$. The identity is the discrete form of Green's identity: $Q^n - Q^m$ times the sum over a window depends only on the values of $F$ next to its two ends. If $R = \mathbb{R}$, $Q^m \ne Q^n$ and the boundary terms tend to zero at both ends, then the two shifted solutions are orthogonal for the weight $Q^k$.
