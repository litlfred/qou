Let $R$ be a commutative ring with invertible :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q \in R^\times$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)), and let $W_4 := \{(x_1, \dots, x_5) \in R^5 : \sum_{i=1}^5 x_i = 0\}$ denote the four-dimensional $A_4$ zero-sum hyperplane carrying the permutation action of $\mathrm{Aut}(\Sigma_4) = S_5$ ([minimal-genus $\mathbb{Z}_5$-hyperelliptic classification](#thm:hyperelliptic-z5-classification)):

1. *Division-free $S_5$ Schur quadratic isotropy and parity cubic cancellation on $W_4$.* Over $R$, Newton's five-coordinate polarization identity $(\sum_{i=1}^5 x_i)^2 = \sum_{i=1}^5 x_i^2 + 2\sum_{1 \le i < j \le 5} x_i x_j$ forces $2\sum_{i < j} x_i x_j = -\sum_{i=1}^5 x_i^2$ on $W_4$. Consequently, every quadratic form $Q_c(x) = \sum_{i,j=1}^5 c_{ij} x_i x_j$ with $c_{ij} = c_{ji}$ that is unchanged by every transposition of the coordinates satisfies

$$
  Q_c(x) \;=\; (c_{00} - c_{01}) \sum_{i=1}^5 x_i^2 \qquad \text{for all } x \in W_4
$$

without dividing by $2$ \cite{humphreys1990, fulton-harris1991}. The symmetry $c_{ij} = c_{ji}$ is needed: with $c_{01} = 1$, $c_{10} = -1$ and all other coefficients $0$, the form is $0$, but $c_{00} - c_{01} = -1$. Global parity inversion $k \mapsto -k$ preserves $W_4$, leaves all even power sums invariant, and negates the cubic invariant $P_3(k) = \sum_{i=1}^5 k_i^3$ (forcing its dispersion coefficient to vanish over any strict linearly ordered ring), while summing over the ten positive $A_4$ roots $\Phi^+(A_4) = \{e_i - e_j : 1 \le i < j \le 5\}$ yields, by direct expansion,

$$
  \sum_{1 \le i < j \le 5} (k_i - k_j)^2 \;=\; 5 \sum_{i=1}^5 k_i^2,
  \qquad
  \sum_{1 \le i < j \le 5} (k_i - k_j)^4 \;=\; 5 \sum_{i=1}^5 k_i^4 + 3\Bigl(\sum_{i=1}^5 k_i^2\Bigr)^2.
$$

2. *Exact discrete Helmholtz Green's function pole and per-step correlation decay.* Set $m_{\mathrm{lat}}^2 := (q - 1)^2 q^{-1} = q + q^{-1} - 2 \in R$ ([lifting and descent to quantum observable universes](#meqou-foundations:thm:qu-to-qou)). In the discrete Helmholtz symbol $(2 - z - z^{-1}) + m_{\mathrm{lat}}^2$, the $+2$ and $-2$ constants cancel identically to all orders in $q - 1$, yielding the monic transfer factorization

$$
  (z - q)(z - q^{-1}) \;=\; z^2 - (2 + m_{\mathrm{lat}}^2)\,z + 1.
$$

On a zero-transverse-momentum slice correlator $\mathcal{G}(n_1, n_2, n_3, n_4) = G(n_1)$, the four-dimensional nearest-neighbour Laplacian reduces identically to $(-\Delta_{\mathrm{lat}} G)_n = 2 G_n - G_{n+1} - G_{n-1}$, and the mode $G_n := G_0\,(q^{-1})^{|n|}$ ($n \in \mathbb{Z}$) satisfies $(-\Delta_{\mathrm{lat}} G + m_{\mathrm{lat}}^2 G)_n = 0$ for every $n \neq 0$ together with the origin Wronskian jump $(-\Delta_{\mathrm{lat}} G + m_{\mathrm{lat}}^2 G)_0 = (q - q^{-1})\,G_0$. Over any strict linearly ordered commutative ring $R$ with $q > 1$ and $G_0 > 0$, one has $0 < G_{n+1} < G_n$ with exact per-step ratio $G_n = q\,G_{n+1}$ for every $n \in \mathbb{N}$, and every combination with the growing branch satisfies $|A q^n + B q^{-n}| \ge |A|\,(1 + n(q - 1)) - |B|$, so for $A \neq 0$ its absolute value grows at least linearly in $n$.
