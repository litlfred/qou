Let $R$ be a commutative ring.

1. *(Tetrahedral drift cancellation and unimodular uniaxial cometric.)* Let $e_1 = (1, 1, 1)$, $e_2 = (1, -1, -1)$, $e_3 = (-1, 1, -1)$, and $e_4 = (-1, -1, 1)$ be the four bond vectors of a regular tetrahedron inscribed in a cube, with standard pairing $\langle\cdot, \cdot\rangle$ on $R^3$. For all $w, w' \in R^3$,
$$
  \sum_{k=1}^{4} \langle w, e_k \rangle = 0,
  \qquad
  \sum_{k=1}^{4} \langle w, e_k \rangle \langle w', e_k \rangle = 4 \langle w, w' \rangle.
$$
For any $t, t_{\mathrm{Inv}} \in R$ with $t\,t_{\mathrm{Inv}} = 1$, the uniaxial diagonal cometric $\mathrm{diag}(t^{-2}, t^{-2}, t^4)$ has determinant $t_{\mathrm{Inv}}^2\,t_{\mathrm{Inv}}^2\,t^4 = 1$ with exponent sum $-2 - 2 + 4 = 0$.
2. *(Sweedler geometric mean uniqueness.)* Let $S$ be a strictly linearly ordered commutative ring, and let $M_0, s > 0$ in $S$ with $M_1 = M_0 s^{14}$. Then $(M_0 s^7)^2 = M_0 M_1$, and $M_0 s^7$ is the unique positive $x \in S$ satisfying $x^2 = M_0 M_1$.
3. *(Euler derivation on $R[q, q^{-1}]$.)* Let $\mathcal{E}_q$ be the $R$-linear map on the Laurent polynomial ring $R[q, q^{-1}]$ defined on monomials by $\mathcal{E}_q(q^n) = n\,q^n$ ($n \in \mathbb{Z}$). Then $\mathcal{E}_q$ obeys the Leibniz rule $\mathcal{E}_q(f g) = \mathcal{E}_q(f)\,g + f\,\mathcal{E}_q(g)$ for all $f, g \in R[q, q^{-1}]$. Putting $Q_{\mathrm{bulk}} := 2 - (q + q^{-1})$, $h_q := q - q^{-1}$, $d_q := q + q^{-1}$, $\hbar_q := 1 - q^{-1}$, and $\overline{\hbar_q} := 1 - q$, the following identities hold in $R[q, q^{-1}]$:
$$
  \hbar_q \overline{\hbar_q} = Q_{\mathrm{bulk}} = -q\,\hbar_q^2,
  \qquad
  \mathcal{E}_q(-Q_{\mathrm{bulk}}) = h_q,
  \qquad
  \mathcal{E}_q(h_q) = d_q,
  \qquad
  \mathcal{E}_q(\hbar_q) = q^{-1},
  \qquad
  -Q_{\mathrm{bulk}}\,q^{-2} = (q - 1)^2 q^{-3}.
$$

> **Scope.** The vanishing off-diagonal second moment is a property of the chosen tetrahedral bond vectors, and the drift and pressure readings are names attached to these ring identities rather than further consequences of them.
