*Reduction to the real numbers.* An archimedean ordered field is, with its order, a subfield of $\mathbb{R}$. All terms of the statement lie in $K$, and $\varepsilon$ is also a positive real number. So it is enough to prove the statement for $K = \mathbb{R}$. There one shows that the limits $E = \lim E_n$, $G(k) = \lim G_n(k)$ and $H(r,k) = p^{r+k}G(r+k)$ exist and that $\sum_{k \in \mathbb{Z}} H(r,k)H(k,s) = \delta_{rs}E^2$ converges. Then the statement follows: choose $M_0$ such that for $M \ge M_0$ the sum over $-M \le k < M$ differs from its limit by at most $\varepsilon/2$, and for this $M$ choose $n_0$ such that the finite expression for $n \ge n_0$ differs from its limit by at most $\varepsilon/2$.

*Step 1: the functions $e$ and $\Phi$.* The quotient $|e_{i+1}(w)/e_i(w)| = Q^i|w|/(1 - Q^{i+1})$ tends to zero for $w \ne 0$, so $\sum_i |e_i(w)|$ converges. Let $e(w) = \sum_i e_i(w)$ and $E = e(Q)$. Since $0 < Q < 1$, the double series
$$
  \Phi(b, z) = \sum_{i, j \ge 0} Q^{ij}\,e_i(b)\,e_j(z)
$$
converges absolutely, and $\Phi(b, z) = \Phi(z, b) = \sum_i e_i(b)\,e(Q^iz)$, because $Q^{ij}e_j(z) = e_j(Q^iz)$. Hence $G(k) = t^k\,\Phi(Qt^2, Q^{k+1})$ exists. With $A = \sum_i |e_i(1)|$ one has $|e(w)| \le A$ and $|\Phi(b,z)| \le A^2$ if $|w|, |b|, |z| \le 1$.

From $(1 - Q^i)\,e_i(w) = -w\,Q^{i-1}e_{i-1}(w)$ one gets $e_i(w) - e_i(Qw) = -w\,e_{i-1}(Qw)$, so
$$
  e(w) = (1 - w)\,e(Qw) .
$$
Hence $e(1) = 0$, and by induction $e(Q^{-l}) = 0$ for all $l \ge 0$. Put $w = bQ^j$ in $e(Qw) - e(w) = w\,e(Qw)$, multiply by $e_j(z)$ and sum over $j$:
$$
  \Phi(bQ, z) - \Phi(b, z) = b\,\Phi(bQ, Qz), \qquad\text{and by symmetry}\qquad \Phi(b, Qz) - \Phi(b, z) = z\,\Phi(bQ, Qz) . \tag{1}
$$

*Step 2: two first-order relations.* Write $G_t$ for $G$ with the parameter $t$, and $G' = G_{pt}$, so $G'(k) = p^kt^k\,\Phi(Q^2t^2, Q^{k+1})$. The second equation of (1) with $b = Qt^2$, $z = Q^k$, multiplied by $t^k$, and the first with $b = Qt^2$, $z = Q^{k+1}$, multiplied by $t^k$, are
$$
  G(k) - t\,G(k-1) = p^k\,G'(k), \qquad p^k\,G(k) = G'(k) - p\,t\,G'(k+1) . \tag{2}
$$
Now use the first equation of (2) at $k+1$, multiplied by $t$, and at $k$, and then the second one:
$$
  t\,G(k+1) + t\,G(k-1) - (1 + t^2)\,G(k) = t\,p^{k+1}G'(k+1) - p^k\,G'(k) = -p^{2k}\,G(k) .
$$
So $G$ satisfies the equation of [the window identity](#prop:lattice-jacobi-window-identity) with $Q = p^2$.

*Step 3: the two ends of the lattice.* For $k \ge 0$ one has $|G(k)| \le t^kA^2$. For $k \to +\infty$ the factor $\Phi(Qt^2, Q^{k+1})$ tends to $\Phi(Qt^2, 0)$, because $\Phi$ is continuous in $z$. So $G(k)$ converges, to $0$ if $t < 1$. For $k = -j-1$ with $j \ge 0$ one uses $e(Q^{i-j}) = 0$ for $i \le j$:
$$
  G(-j-1) = t^{-j-1}\sum_{i \ge 0} e_i(Qt^2)\,e(Q^{i-j}) = t^{-j-1}\sum_{i > j} e_i(Qt^2)\,e(Q^{i-j}) .
$$
Here $|e(Q^{i-j})| \le A$ and $|e_i(Qt^2)| \le Q^{i(i+1)/2}\,t^{2i}/(Q;Q)_\infty$. For $i > j$ one has $t^{2i} \le t^{2(j+1)}$. So with a constant $B$ that depends only on $Q$
$$
  |G(-j-1)| \le B\,t^{\,j+1}\,Q^{(j+1)(j+2)/2} \qquad (j \ge 0) . \tag{3}
$$
The bounds hold also for $G'$, with $pt$ for $t$. By them $N(t) = \sum_{k \in \mathbb{Z}} Q^kG_t(k)^2$ converges, and so does $\sum_k Q^kG(k+r)G(k+s)$ for all $r, s$.

*Step 4: orthogonality.* Let $r \ne s$. Apply the window identity to $G$ with $m = r$, $n = s$ on $-M \le k < M$. As $M \to \infty$, the term $D(M-1)$ tends to zero because $G(k)$ converges for $k \to +\infty$, and $D(-M-1)$ tends to zero by (3). Since $Q^r \ne Q^s$, it follows that $\sum_{k \in \mathbb{Z}} Q^k\,G(k+r)\,G(k+s) = 0$.

*Step 5: normalisation.* Multiply the first equation of (2) by $p^kG'(k)$ and the second by $p^kG(k)$, and subtract:
$$
  Q^k\,G'(k)^2 - Q^k\,G(k)^2 = t\,\bigl(u(k+1) - u(k)\bigr), \qquad u(k) = p^k\,G'(k)\,G(k-1) .
$$
By Step 3, $u(k) \to 0$ for $k \to \pm\infty$. The sum over $k \in \mathbb{Z}$ gives $N(pt) = N(t)$, hence $N(t) = N(p^mt)$ for all $m \ge 0$. Put $\tau = p^mt$ and let $m \to \infty$. By the bounds of Step 3 the terms with $k \ge 1$ contribute at most $\sum_{k \ge 1} Q^k\tau^{2k}A^4$ to $N(\tau)$, and the terms with $k = -j-1$ at most $\sum_{j \ge 0} Q^{-j-1}B^2\tau^{2(j+1)}Q^{(j+1)(j+2)}$. Both are at most a constant times $\tau^2$ and tend to zero. The term $k = 0$ is $\Phi(Q\tau^2, Q)^2$. It tends to $\Phi(0, Q)^2 = e(Q)^2 = E^2$. So $N(t) = E^2$.

*Conclusion.* One has $H(r,k)H(k,s) = p^{r+s}\,Q^k\,G(k+r)\,G(k+s)$. For $r \ne s$ the sum over $k$ is zero by Step 4. For $r = s$ it is $\sum_k Q^{k+r}G(k+r)^2 = N(t) = E^2$. $\square$
