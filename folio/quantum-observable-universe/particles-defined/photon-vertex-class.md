*Let $G$ be a group with elements $s_0, s_1$ that satisfy $s_0s_1s_0 = s_1s_0s_1$, for instance $B_3$ or the units of $H_3(R, q)$.*

1. *The five words*
$$
  s_0s_1^{-1}, \quad s_0^{-1}s_1, \quad s_1^{-1}s_0, \quad s_1s_0^{-1}, \quad s_1^{-1}s_0s_1s_0^{-1}
$$
*are pairwise conjugate in $G$.*

2. *Let $A$ be an algebra over a commutative ring $R$ with elements $\sigma_0, \sigma_1$ satisfying the relations of $H_3(R, q)$, and $h = q - q^{-1}$. Let $V = \sigma_0\sigma_1^{-1}$ and $V' = \sigma_1\sigma_0^{-1}$, let $\gamma = \gamma(\varphi)$ be the standard representative of the [photon](#def:photon), and let $\gamma' = \mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}V'$ have the mirror vertex in its place. For every $R$-linear $\tau : A \to R$ with $\tau(xy) = \tau(yx)$,*
$$
  \tau(\gamma^2) - \tau(\gamma'^2) = 2h\,\varphi_{01}(\varphi_0 - \varphi_1)\bigl(\tau(V) - \tau(\mathbf{1})\bigr).
$$
*So when the right side is nonzero for some such $\tau$, the elements $\gamma$ and $\gamma'$ are not conjugate, although $\tau(\gamma) = \tau(\gamma')$ for every such $\tau$ ([gauge-blind readout](#prop:photon-gauge-blind-readout)). For the character of the two-dimensional representation, $\tau(V) - \tau(\mathbf{1}) = -[3]_q$ and the right side is $-2\varphi_{01}(\varphi_0 - \varphi_1)(q^3 - q^{-3})$.*

The vertex of a photon may therefore be written as any of the five words when only traces are read, but the written vertex is part of the photon. Conjugating the whole photon moves its vertex together with its two crossings: the half twist sends $\gamma(\varphi_0, \varphi_1, \varphi_{01})$ to $\mathbf{1} + \varphi_0\sigma_1 + \varphi_1\sigma_0 + \varphi_{01}\sigma_1\sigma_0^{-1}$, which is the same photon. Changing the vertex alone, with the crossings kept in place, changes the photon whenever the condition of item 2 holds.
