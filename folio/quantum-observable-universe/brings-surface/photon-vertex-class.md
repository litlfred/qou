*Let $G$ be a group with elements $s_0, s_1$ that satisfy $s_0s_1s_0 = s_1s_0s_1$, for instance $B_3$ or the units of $H_3(R, q)$.*

1. *The five words*
$$
  s_0s_1^{-1}, \quad s_0^{-1}s_1, \quad s_1^{-1}s_0, \quad s_1s_0^{-1}, \quad s_1^{-1}s_0s_1s_0^{-1}
$$
*are pairwise conjugate in $G$.*

2. *Let $R$ be a commutative ring and $q \in R^\times$. In the two-dimensional representation*
$$
  \sigma_0 \mapsto \begin{pmatrix} q & 1 \\ 0 & -q^{-1} \end{pmatrix}, \qquad
  \sigma_1 \mapsto \begin{pmatrix} -q^{-1} & 0 \\ 1 & q \end{pmatrix}
$$
*of $H_3(R, q)$, the standard representative of the [photon](#def:photon) and the element obtained by writing the mirror vertex $\sigma_1\sigma_0^{-1}$ in place of $\sigma_0\sigma_1^{-1}$ satisfy*
$$
  \det \gamma(\varphi) - \det\bigl(\mathbf{1} + \varphi_0\sigma_0 + \varphi_1\sigma_1 + \varphi_{01}\,\sigma_1\sigma_0^{-1}\bigr) = \varphi_{01}(\varphi_0 - \varphi_1)(q^3 - q^{-3}).
$$
*So when $\varphi_{01}(\varphi_0 - \varphi_1)(q^3 - q^{-3}) \neq 0$ the two elements are not conjugate, although every cyclic trace takes the same value on them ([gauge-blind readout](#prop:photon-gauge-blind-readout)).*

The vertex of a photon may therefore be written as any of the five words when only traces are read, but the written vertex is part of the photon. Conjugating the whole photon moves its vertex together with its two crossings: the half twist sends $\gamma(\varphi_0, \varphi_1, \varphi_{01})$ to $\mathbf{1} + \varphi_0\sigma_1 + \varphi_1\sigma_0 + \varphi_{01}\sigma_1\sigma_0^{-1}$, which is the same photon. Changing the vertex alone, with the crossings kept in place, changes the photon whenever the condition of item 2 holds.
