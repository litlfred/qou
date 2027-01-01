Let $R$ be a commutative ring.

1. *Tetrahedral drift cancellation.* Let $e_1 = (1, 1, 1)$, $e_2 = (1, -1, -1)$, $e_3 = (-1, 1, -1)$, $e_4 = (-1, -1, 1)$ be the four bond vectors from the centre of a regular tetrahedron inscribed in a cube, and $\langle\cdot, \cdot\rangle$ the standard pairing on $R^3$. For all $w, w' \in R^3$,
$$
  \sum_{k=1}^{4} \langle w, e_k\rangle \;=\; 0,
  \qquad
  \sum_{k=1}^{4} \langle w, e_k\rangle\,\langle w', e_k\rangle \;=\; 4\,\langle w, w'\rangle :
$$
every linear drift averages to zero over the tetrahedral bonds, while the second moment is isotropic. For $t \in R$ with inverse $t_{\mathrm{Inv}}$, the uniaxial cometric $\mathrm{diag}(t^{-2}, t^{-2}, t^4)$ has determinant $t_{\mathrm{Inv}}^2\,t_{\mathrm{Inv}}^2\,t^4 = 1$, its exponents summing to $-2 - 2 + 4 = 0$.

2. *Sweedler geometric mean.* Let $R$ be in addition linearly and strictly ordered, and let $M_Z, s > 0$ and $M_R = M_Z s^{14}$. Then $(M_Z s^7)^2 = M_Z M_R$, and $M_Z s^7$ is the only positive $x \in R$ with $x^2 = M_Z M_R$.

3. *The Euler derivation.* On the Laurent polynomial ring $R[q, q^{-1}]$ let $\mathcal{E}_q$ be the $R$-linear map with $\mathcal{E}_q(q^n) = n\,q^n$ for $n \in \mathbb{Z}$ (the operator $q\,\partial_q$). Then $\mathcal{E}_q(f g) = \mathcal{E}_q(f)\,g + f\,\mathcal{E}_q(g)$ for all $f, g$. With $Q_{\mathrm{bulk}} := 2 - (q + q^{-1})$ ([discrete quantum pressure](#meqou-geometry-and-mass:prop:discrete-quantum-pressure)), $h_q := q - q^{-1}$, $d_q := q + q^{-1}$, $\hbar_q := 1 - q^{-1}$ and $\overline{\hbar_q} := 1 - q$, the following hold in $R[q, q^{-1}]$:
$$
  \hbar_q\,\overline{\hbar_q} = Q_{\mathrm{bulk}} = -q\,\hbar_q^2,\qquad
  \mathcal{E}_q(-Q_{\mathrm{bulk}}) = h_q,\qquad
  \mathcal{E}_q(h_q) = d_q,\qquad
  \mathcal{E}_q(\hbar_q) = q^{-1},\qquad
  -Q_{\mathrm{bulk}}\,q^{-2} = (q - 1)^2 q^{-3}.
$$

*Volume 0 core:* Standard Model specialization of Volume 0 [tetrahedral drift cancellation, Sweedler geometric mean, and the Euler derivation](#meqou-foundations:prop:tetrahedral-drift-sweedler-euler) (identifying $M_0, M_1$ with $M_Z, M_R$ and $Q_{\mathrm{bulk}}$ with discrete quantum pressure).
