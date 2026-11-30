*Item 1.* The map $\varphi \mapsto (\varphi|_S, (\Delta\varphi)|_{V\setminus S})$ is linear from $K^V$ to a space of the same dimension. It is injective: if $\varphi = 0$ on $S$ and $\varphi$ is harmonic off $S$, then $\sum_x \varphi(x)(\Delta\varphi)(x) = 0$, which forces $\varphi$ to be constant along every edge, hence constant on the connected network, hence $0$. So it is bijective, which gives existence and uniqueness. The bounds follow from the minimum principle: at a minimum of $h_f$ off $S$, harmonicity makes every neighbour equal to the minimum, and connectedness carries this to $S$.

*Item 2.* Write $h_g = \sum_{b \in S} g(b)\,h_{\mathbf 1_b}$. Then $(\Delta h_g)(a) = \sum_b c_S(a,b)\,(g(a) - g(b))$, because the $h_{\mathbf 1_b}$ sum to the constant $1$, whose Laplacian is zero. Symmetry of $c_S$ is Green's identity applied to $h_{\mathbf 1_a}$ and $h_{\mathbf 1_b}$. Nonnegativity follows from item 1: $h_{\mathbf 1_b} \ge 0$ vanishes at $a$, so it is minimal there and $(\Delta h_{\mathbf 1_b})(a) \le 0$.

*Item 3.* If $\Delta\varphi = \mathbf 1_a - \mathbf 1_b$ with $a, b \in S$, then $\varphi$ is harmonic off $S$. So $\varphi = h_{\varphi|_S}$, and by item 2 $\Delta_S(\varphi|_S) = \mathbf 1_a - \mathbf 1_b$ on $S$; the same potential difference gives both resistances. The inequality $c_S \ge c$ comes from $h_{\mathbf 1_b} \ge 0$ off $S$.

*Item 4.* The harmonic extension from $S'$ in $c$, restricted to $S$, is harmonic off $S'$ for $c_S$ by item 2, so it is the harmonic extension in $c_S$. Connectedness of $c_S$ comes from Liouville $\Leftrightarrow$ connected.

*Item 5.* With one interior vertex, harmonicity at $u$ reads $h(u) = d_u^{-1}\sum_y c(u,y)\,h(y)$; substituting this into $(\Delta h)(a)$ gives the formula. When no two interior vertices are joined, each interior value is determined by $S$ alone, so the terms add independently.

*Item 6.* Push the unit current of $c$ forward along $\pi$. It is a flow on $W$ from $\pi a$ to $\pi b$, and on each pair of fibres the Cauchy–Schwarz inequality $(\sum_i \theta_i)^2/\sum_i c_i \le \sum_i \theta_i^2/c_i$ bounds its energy by that of the original current. Thomson's principle in $c'$ then gives the inequality.

The ring statements are identities between polynomial expressions: elimination commutes with ring homomorphisms. A power series is a unit when its constant term is. The two orders of elimination agree by the block-inverse (Banachiewicz) identities, read in both orders.
