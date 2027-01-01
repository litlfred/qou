*Volume 1 core:* The ring-theoretic and geometric statement below is proved in full particle-free generality in [the nearest-neighbor cleared skew-Cayley $\mathrm{SU}(3)$ theorem](#meqou-geometry-and-mass:thm:nearest-neighbor-skew-cayley-su3); this block records its Standard Model specialisation.

Let $R$ be a strict linearly ordered commutative ring, and let $R[i] = R \times R$ carry formal Gaussian addition, multiplication $(x_1, y_1)(x_2, y_2) = (x_1 x_2 - y_1 y_2, x_1 y_2 + y_1 x_2)$, conjugation $\overline{(x, y)} = (x, -y)$, and squared norm $|z|^2 = x^2 + y^2 \in R$. For $z_{12}, z_{23}, z_{13} \in R[i]$, define the trace-free $3 \times 3$ skew-Hermitian generator
$$
  K(z_{12}, z_{23}, z_{13})
  = \begin{pmatrix}
      0 & -z_{12} & -z_{13} \\
      \bar{z}_{12} & 0 & -z_{23} \\
      \bar{z}_{13} & \bar{z}_{23} & 0
    \end{pmatrix}
  \qquad (K^\dagger = -K).
$$

1. (Triangle-loop imaginary determinant leak versus nearest-neighbor real determinant identity.) *For arbitrary $z_{12}, z_{23}, z_{13} \in R[i]$, the $3 \times 3$ determinant $\det(I_3 + K(z_{12}, z_{23}, z_{13}))$ has imaginary part*
   $$
     \operatorname{Im}\det\bigl(I_3 + K(z_{12}, z_{23}, z_{13})\bigr)
     = 2\operatorname{Im}(z_{12} z_{23} \bar{z}_{13}),
   $$
   *whereas whenever direct $1 \leftrightarrow 3$ hopping vanishes ($z_{13} = 0$), $\operatorname{Im}\det\bigl(I_3 + K(z_{12}, z_{23}, 0)\bigr) = 0$, $\operatorname{Re}\det\bigl(I_3 + K(z_{12}, z_{23}, 0)\bigr) = 1 + |z_{12}|^2 + |z_{23}|^2$, and $\det\bigl(I_3 - K(z_{12}, z_{23}, 0)\bigr) = \det\bigl(I_3 + K(z_{12}, z_{23}, 0)\bigr)$ identically for all complex phases of $(z_{12}, z_{23})$.*

2. (Adjugate-cleared nearest-neighbor $\mathrm{SU}(3)$ unitarity and unit determinant.) *Set $D(z_{12}, z_{23}) = 1 + |z_{12}|^2 + |z_{23}|^2 \in R$ and define the adjugate-cleared skew-Cayley polynomial matrix over $R[i]$ by*
   $$
     N(z_{12}, z_{23})
     = \begin{pmatrix}
         1 - |z_{12}|^2 + |z_{23}|^2 & 2 z_{12} & 2 z_{12} z_{23} \\
         -2\bar{z}_{12} & 1 - |z_{12}|^2 - |z_{23}|^2 & 2 z_{23} \\
         2\bar{z}_{12}\bar{z}_{23} & -2\bar{z}_{23} & 1 + |z_{12}|^2 - |z_{23}|^2
       \end{pmatrix}.
   $$
   *Then $N(z_{12}, z_{23})^\dagger N(z_{12}, z_{23}) = D(z_{12}, z_{23})^2 I_3$, $N(z_{12}, z_{23}) N(z_{12}, z_{23})^\dagger = D(z_{12}, z_{23})^2 I_3$, and $\det N(z_{12}, z_{23}) = \bigl(D(z_{12}, z_{23})^3, 0\bigr)$.*

3. (Strictly real positive bi-unitary quark-mass determinant and elimination of $\theta = \pi$.) *For arbitrary complex nearest-neighbor chiral step pairs $(w_{12}^L, w_{23}^L, w_{12}^R, w_{23}^R, z_{12}^L, z_{23}^L, z_{12}^R, z_{23}^R) \in R[i]^8$ and strictly positive self-adjoint eigenvalues $m_u, m_c, m_t, m_d, m_s, m_b > 0$ in $R$, the cleared bi-unitary mass matrices $M_u^{\mathrm{cl}} = N(w_{12}^L, w_{23}^L)\operatorname{diag}(m_u, m_c, m_t) N(w_{12}^R, w_{23}^R)^\dagger$ and $M_d^{\mathrm{cl}} = N(z_{12}^L, z_{23}^L)\operatorname{diag}(m_d, m_s, m_b) N(z_{12}^R, z_{23}^R)^\dagger$ satisfy [@vafa-witten1984; @ellis-gaillard1979]*
   $$
     \operatorname{Im}\det(M_u^{\mathrm{cl}} M_d^{\mathrm{cl}}) = 0
     \qquad\text{and}\qquad
     \operatorname{Re}\det(M_u^{\mathrm{cl}} M_d^{\mathrm{cl}}) > 0.
   $$

4. (Simultaneous non-zero CKM CP-phase factorization alongside unit $\mathrm{SU}(3)$ determinant.) *For the cleared weak-mixing product $V^{\mathrm{cl}} = N(w_{12}, w_{23})^\dagger N(z_{12}, z_{23})$ evaluated at orthogonal imaginary $1 \leftrightarrow 2$ phase $w_{12} = (0, a_u)$ and real $(w_{23}, z_{12}, z_{23}) = \bigl((c_u, 0), (a_d, 0), (c_d, 0)\bigr)$ with $(a_u, a_d, c_u, c_d) \in R^4$, one has $\det V^{\mathrm{cl}} = \bigl(D(w_{12}, w_{23})^3 D(z_{12}, z_{23})^3, 0\bigr)$ and [@kobayashi-maskawa1973; @jarlskog1985]*
   $$
     \operatorname{Im}\bigl(V_{12}^{\mathrm{cl}}\,\overline{V_{13}^{\mathrm{cl}}}\bigr)
     = 4 a_u a_d (1 - a_u^2 + c_u^2)(c_d - c_u)(1 + a_d^2 + c_d^2).
   $$
