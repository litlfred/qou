**Great-circle shadow jet.** Set $R = 1$ and $b = \alpha/2$, so $r = 1 + c\,b^2 + b\,P + b^2 E$ with $P(t) = 3t^2 - 1$, $c = -\tfrac{4}{5}$, and $E$ the second-order angular profile. On the great circle orthogonal to an axis $d$, write $\gamma = (u \cdot d)^2$ and $\sigma = 1 - \gamma$, so $u \cdot \nu = \sqrt{\sigma}\cos\theta$ and the normal derivative is $\psi = 6b(u \cdot \nu)(u \cdot d)$ with $\psi^2 = 36b^2\sigma\gamma\cos^2\theta$. Modulo $b^3$,
$$
  h^2 - h_\theta^2 \;=\; 1 + 2b\,P + b^2\bigl(2c + 2E + P^2 + 36\sigma\gamma C^2\bigr), \qquad C := \cos\theta,
$$
whose circle mean uses the moments $(1, \tfrac{1}{2}, \tfrac{3}{8})$ of $(1, C^2, C^4)$ ($8\,\mathrm{Mean}(a_0 + a_2 C^2 + a_4 C^4) = 8a_0 + 4a_2 + 3a_4$). At $c = -\tfrac{4}{5}$, forty times the $E = 0$ quadratic mean is $-3(195\gamma^2 - 190\gamma + 3)$, while $E = e \cdot 8P_4(u \cdot x)$ contributes $240e\,P_4(u \cdot d)$ via the Funk--Hecke factor $P_4(0) = \tfrac{3}{8}$.

**Six-axis summation and principal families.** For unnormalised $u = (x, y, z)$ with $n = x^2 + y^2 + z^2$ and $S = x^4 + y^4 + z^4$, the six quantities $w_d = 2n\gamma_d \in \{(x \pm y)^2, (x \pm z)^2, (y \pm z)^2\}$ satisfy $\sum_d w_d = 4n$, so $\sum_d (8n - 12w_d) = 0$ (the six axes form a spherical $2$-design, annihilating both the $\alpha^1$ term and $e_2 P_2$). The quadratic sums
$$
  \sum_d (-585 w_d^2 + 1140 n w_d - 36 n^2) = 834 n^2 + 1170 S,
  \qquad
  \sum_d (35 w_d^2 - 60 n w_d + 12 n^2) = -70\bigl(S - \tfrac{3}{5}n^2\bigr)
$$
yield $1920\,n^2\kappa = 834 n^2 + 1170 S + e(1260 n^2 - 2100 S)$; setting $n = 1$ and $e_4 = 2e$ proves item 1. Evaluating $(n, S) = (1, 1), (2, 2), (3, 3)$ at $e_4 = 0$ gives $1920\kappa = 2004, 1419, 1224$, i.e. $\tfrac{167}{160}, \tfrac{473}{640}, \tfrac{51}{80}$; the cleared Lebedev-26 weights $(240, 384, 216)$ average $\kappa$ to $\tfrac{4}{5}$ and annihilate the $K_4$ term, while $P_2^2 = \tfrac{18}{35}P_4 + \tfrac{2}{7}P_2 + \tfrac{1}{5}$ on the exact spheroid gives $e_4 = \tfrac{27}{35}$ and $\tfrac{39 - 27}{64} = \tfrac{3}{16}$, proving item 2.

**Wulff zonotope cusp.** Scaling the six axes by $\sqrt{2}$ to integer vectors $g_d$, $P(T_\alpha W, d) \propto \sum_{i < j} |\det(g_i, g_j, T_\alpha^{-1} g_d)|$ with $T_\alpha^{-1} g_d = g_d + \tfrac{\alpha}{2n} M g_d + O(\alpha^2)$ and $M v = n v - 3(u \cdot v)u$. Across the $6 \times 15 = 90$ generator triples, the $\alpha = 0$ determinants sum to $96$, the signed linear derivatives on the $48$ non-vanishing triples cancel to $0$ by Wulff stationarity, and the $42$ vanishing triples contribute $\sum |\det(g_i, g_j, M g_d)| = 72, 96, 144$ along $(n = 1, 2, 3)$; dividing by $2n \cdot 96$ yields $s = \tfrac{3}{8}, \tfrac{1}{4}, \tfrac{1}{4}$. $\square$
