*Let $K$ be an archimedean ordered field, and let $p, t \in K$ with $0 < p < 1$ and $0 < t \le 1$. Put $Q = p^2$. For $w \in K$ and $i \ge 0$ let*
$$
  e_i(w) = \frac{(-1)^i\,Q^{i(i-1)/2}\,w^i}{(1-Q)(1-Q^2)\cdots(1-Q^i)} .
$$
*For $n \ge 0$ let $E_n = \sum_{i<n} e_i(Q)$, and for $k \in \mathbb{Z}$*
$$
  G_n(k) = t^k \sum_{i<n}\,\sum_{j<n} Q^{ij}\,e_i(Qt^2)\,e_j(Q^{k+1}), \qquad H_n(r, k) = p^{r+k}\,G_n(r+k) \quad (r \in \mathbb{Z}).
$$

*Let $r, s \in \mathbb{Z}$. For every $\varepsilon > 0$ in $K$ there is $M_0$ such that for every $M \ge M_0$ there is $n_0$ such that for every $n \ge n_0$*
$$
  \Bigl|\;\sum_{k=-M}^{M-1} H_n(r, k)\,H_n(k, s) \;-\; \delta_{rs}\,E_n^2\;\Bigr| \le \varepsilon .
$$

For $K = \mathbb{R}$ all the sums converge as $n \to \infty$. The limit of $E_n$ is the product $(Q;Q)_\infty = \prod_{i \ge 1}(1 - Q^i)$, and with the limits $G$ and $H$ the proposition says
$$
  \sum_{k \in \mathbb{Z}} H(r, k)\,H(k, s) = \delta_{rs}\,(Q;Q)_\infty^2 .
$$
Write $t = p^\nu$, $\nu \ge 0$. Then $G(k) = (Q;Q)_\infty\,J_\nu(p^k; Q)$, where $J_\nu(x; Q)$ is the Hahn–Exton $q$-Bessel function
$$
  J_\nu(x;Q) = \frac{(Q^{\nu+1};Q)_\infty}{(Q;Q)_\infty}\,x^\nu\,{}_1\varphi_1(0;\, Q^{\nu+1};\, Q,\, Qx^2) .
$$
So the functions $k \mapsto p^{r+k}J_\nu(p^{r+k};Q)$, $r \in \mathbb{Z}$, are orthonormal in $\ell^2(\mathbb{Z})$. This is known [@koornwinderswarttouw1992]. The proposition gives it in a finite form, with numbers of $K$ only.
