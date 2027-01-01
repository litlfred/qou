Let $R$ be a commutative ring with invertible half-step unit $q_{1/2} \in R^\times$ ($q := q_{1/2}^2$, $q\,q^{-1} = q_{1/2}\,q_{1/2}^{-1} = 1$, [aether deformation parameter](#meqou-foundations:def:aether-parameter)), balanced quantum integer $[2]_q := q + q^{-1}$, two-row Markov parameter $z_2 \in R$ satisfying $[2]_q z_2 = q^2$ (with bar partner $[2]_q \bar{z}_2 = q^{-2}$), and mirror inverse $g_{\mathrm{mirror}} \in R$ satisfying $[2]_q g_{\mathrm{mirror}} = 1$:

1. *Five dihedral link-closure classes and strict link-closure monotonicity.* Across the five tetrahedral-plus-octahedral edge-cell occupancy classes $k = t_e + o_e \in \{0, 1, 2, 3, 4\}$ of the close-packed lattice $D_3$ ([shared-cluster octupole $\alpha$-peel and spin-projected $\beta$ comparison](#thm:shared-cluster-octupole-alpha-and-spin-projected-beta)) \cite{hafstad-teller1938, ikeda-takigawa-horiuchi1968, cook-dallacasa1987}, define the half-twist edge-share sequence $s_k := z_2 q_{1/2}^{-k} \in R$. Over $R$, $(q^2 + 1) z_2 = q^3$, $[2]_q s_k = q_{1/2}^{4 - k}$ for $k \le 4$ (evaluating explicitly to $([2]_q s_0, [2]_q s_1, [2]_q s_2, [2]_q s_3, [2]_q s_4) = (q^2, q q_{1/2}, q, q_{1/2}, 1)$ with $([2]_q s_4)^2 = ([2]_q z_2)([2]_q \bar{z}_2) = 1$), $(q^2 + 1)s_k = (q_{1/2}^4 + 1)s_k = q_{1/2}^{6 - k}$ for $k \le 6$, and at $q_{1/2} = 1$ every class collapses to $2 s_k = 1$. Over any strict linearly ordered commutative ring $R$ with $q_{1/2} > 1$, $g_{\mathrm{mirror}} > 0$, and $(q_{1/2}^4 + 1)g_{\mathrm{mirror}} = q_{1/2}^2$, the shares $s_k = q_{1/2}^{4 - k} g_{\mathrm{mirror}}$ satisfy

$$
  s_4 \;<\; s_3 \;<\; s_2 \;<\; s_1 \;<\; s_0
  \qquad\text{and}\qquad
  2 s_4 \;<\; 1.
$$

2. *Five-class dihedral boundary-excess decomposition.* Partitioning the nearest-neighbour edges of any finite $D_3$ cluster by closed-cell count $k = t_e + o_e \in \{0, 1, 2, 3, 4\}$ with class pair-weight totals $W_0, W_1, W_2, W_3, W_4 \in R$ ($W_{\mathrm{tot}} := \sum_{k=0}^4 W_k$), the $[2]_q$-cleared edge energy decomposes into the bulk baseline $W_{\mathrm{tot}}$ plus a boundary framing excess supported purely on $0 \le k \le 3$ and vanishing identically on closed $k = 4$ interior edges:

$$
  [2]_q \sum_{k=0}^4 s_k W_k - W_{\mathrm{tot}}
  \;=\;
  (q_{1/2}^4 - 1)W_0 + (q_{1/2}^3 - 1)W_1 + (q_{1/2}^2 - 1)W_2 + (q_{1/2} - 1)W_3.
$$
