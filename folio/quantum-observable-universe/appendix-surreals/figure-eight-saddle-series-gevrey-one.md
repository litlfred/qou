*Work in $\mathbb{Q}(\sqrt{3})$, writing its elements as $a + b\sqrt{3}$ with $a, b \in \mathbb{Q}$, and put*

$$
\nu(a + b\sqrt{3}) \;=\; |a| + 2|b| .
$$

*Define the formal saddle series of the figure-eight Kashaev sum from rational data alone, as follows.*

- *$T(v) = \sum_n T_n v^n$ is the tan series, determined by $T(0) = 0$ and $T' = 1 + T^2$.*
- *$G(v) = \sum_j G_j v^j$ is the power series with $G(0) = 0$ and $G' = -2(\sqrt{3} + T)/(1 - \sqrt{3}\,T)$, and $G^{(s)}$ is its $s$-th derivative.*
- *$b_n = B_n / n!$ are the coefficients of the Todd series $x/(e^x - 1)$.*
- *For $m \ge 1$, $p_m(y)$ is the polynomial*
$$
  p_m(y) \;=\; \frac{G_{m+1}}{m+2}\, y^{m+2} \;+\; \frac{1}{2}\, G_m\, y^m \;+\; \sum_{\substack{r \ge 1 \\ 4r \le m+2}} b_{2r}\, \bigl(G^{(2r-1)}\bigr)_{m-4r+2}\; y^{m-4r+2},
$$
- *$e_0 = 1$ and $e_n = \frac{1}{n} \sum_{m=1}^{n} m\, p_m\, e_{n-m}$ for $n \ge 1$, so that $\sum_n e_n \varepsilon^n = \exp\bigl(\sum_{m \ge 1} p_m \varepsilon^m\bigr)$; each $e_n$ is a polynomial in $y$, $e_n(y) = \sum_d e_{n,d}\, y^d$.*
- *The Gaussian moments are $\langle y^d \rangle = (d-1)!!\,/\,(2\sqrt{3})^{d/2}$ for even $d$ and $\langle y^d \rangle = 0$ for odd $d$, extended linearly to polynomials.*
- *$Z_k = \langle e_{2k} \rangle$ and $D_k = Z_k\,(\sqrt{3}/2)^k$.*

*Then:*

1. *(Gevrey-1 bound.) For every $k \ge 0$,*
$$
  \nu(Z_k) \;\le\; 6\cdot k!\cdot 52^{2k}
  \qquad\text{and}\qquad
  \nu(D_k) \;\le\; 6\cdot k!\cdot 2704^{k} .
$$
2. *(Rational part.) If $D_k = a_k + b_k\sqrt{3}$, then $|a_k| \le 6\cdot k!\cdot 2704^k$.*
3. *(Agreement with the known coefficients.) $D_1, \ldots, D_6$ have zero $\sqrt{3}$-part and*
$$
  (D_1, \ldots, D_6) \;=\; \Bigl( \tfrac{11}{72},\; \tfrac{697}{10368},\; \tfrac{724351}{11197440},\; \tfrac{278392949}{3224862720},\; \tfrac{244284791741}{1625330810880},\; \tfrac{1140363907117019}{3510714551500800} \Bigr),
$$
   *that is (a finite arithmetic check, not part of the Lean statement) $D_k = A_k / (B_k\, k!\, 72^k)$ with the Garoufalidis numerators $A_k$ and denominators $B_k$ of [the torsion-denominator theorem](#thm:garoufalidis-zagier-torsion-denominators) \cite{garoufalidis2018}.*

Two immediate consequences. Since $\sqrt{3} < 2$, the real number $D_k$ satisfies $|D_k| \le \nu(D_k)$, so $|D_k| \le 6\cdot k!\cdot 2704^k$. Hence the Borel transform $\sum_{k \ge 0} D_{k+1}\, \zeta^k / k!$ converges for $|\zeta| < 1/2704$: the series $\sum_k D_k x^k$ is Gevrey-1, and its Borel transform has radius of convergence at least $r_0 = 1/2704$.

Here $x = 2\pi/(\sqrt{3}\,N)$, and $D_k x^k = Z_k (\pi/N)^k$. The construction is designed to reproduce the asymptotic expansion of the figure-eight Kashaev invariant at its geometric saddle, the point $5/6$ of the summation range, normalised by its leading term \cite{garoufalidis-zagier-2024,garoufalidis-zagier2023}; the proof sketches where each ingredient comes from. Agreement with the published coefficients is proved only for $k \le 6$ (part 3). That $\sum_k D_k x^k$ is that expansion to all orders is not claimed: the proposition is about the series as defined. The radius $1/2704$ is not sharp, and nothing is claimed about the large-order behaviour of the $D_k$. The saddle is where it is for an algebraic reason: over any commutative ring, for $x$ with inverse $x^{-1}$, the critical equation $(1 - x)(1 - x^{-1}) = 1$ of the figure-eight potential is equivalent to $x^2 - x + 1 = 0$, every root of which satisfies $x^3 = -1$, so $x^6 = 1$; the root $e^{2\pi i \cdot 5/6}$ corresponds to the point $5/6$.
