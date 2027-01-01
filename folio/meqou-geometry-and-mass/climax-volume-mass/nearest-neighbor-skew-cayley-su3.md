*Let $R$ be a strictly linearly ordered commutative ring, and let $R[i] = R \times R$ be the formal Gaussian ring with multiplication $(x_1, y_1)(x_2, y_2) = (x_1 x_2 - y_1 y_2, x_1 y_2 + y_1 x_2)$, conjugation $\overline{(x, y)} = (x, -y)$, and squared modulus $|z|^2 = x^2 + y^2 \in R$. For $z_{12}, z_{23}, z_{13} \in R[i]$, define the trace-free $3 \times 3$ skew-Hermitian generator*
$$
  K(z_{12}, z_{23}, z_{13})
  \;=\; \begin{pmatrix}
      0 & -z_{12} & -z_{13} \\
      \bar z_{12} & 0 & -z_{23} \\
      \bar z_{13} & \bar z_{23} & 0
    \end{pmatrix}
  \qquad (K^\dagger = -K).
$$

1. **Triangle-loop imaginary determinant versus nearest-neighbor real determinant.** *For arbitrary $z_{12}, z_{23}, z_{13} \in R[i]$,*
   $$
     \operatorname{Im}\det\bigl(I_3 + K(z_{12}, z_{23}, z_{13})\bigr)
     \;=\; 2\operatorname{Im}(z_{12} z_{23} \bar z_{13}).
   $$
   *When $z_{13} = 0$, $\operatorname{Im}\det\bigl(I_3 + K(z_{12}, z_{23}, 0)\bigr) = 0$, $\operatorname{Re}\det\bigl(I_3 + K(z_{12}, z_{23}, 0)\bigr) = 1 + |z_{12}|^2 + |z_{23}|^2$, and $\det\bigl(I_3 - K(z_{12}, z_{23}, 0)\bigr) = \det\bigl(I_3 + K(z_{12}, z_{23}, 0)\bigr)$ identically.*
2. **Adjugate-cleared skew-Cayley $\mathrm{SU}(3)$ unitary.** *Put $D(z_{12}, z_{23}) = 1 + |z_{12}|^2 + |z_{23}|^2 \in R$ and define*
   $$
     N(z_{12}, z_{23})
     \;=\; \begin{pmatrix}
         1 - |z_{12}|^2 + |z_{23}|^2 & 2 z_{12} & 2 z_{12} z_{23} \\
         -2\bar z_{12} & 1 - |z_{12}|^2 - |z_{23}|^2 & 2 z_{23} \\
         2\bar z_{12}\bar z_{23} & -2\bar z_{23} & 1 + |z_{12}|^2 - |z_{23}|^2
       \end{pmatrix}.
   $$
   *Then $N(z_{12}, z_{23})^\dagger N(z_{12}, z_{23}) = D(z_{12}, z_{23})^2 I_3 = N(z_{12}, z_{23}) N(z_{12}, z_{23})^\dagger$, and $\det N(z_{12}, z_{23}) = \bigl(D(z_{12}, z_{23})^3, 0\bigr)$.*
3. **Strictly real positive bi-unitary product determinant.** *For arbitrary nearest-neighbor parameter pairs $(w_{12}^L, w_{23}^L, w_{12}^R, w_{23}^R, z_{12}^L, z_{23}^L, z_{12}^R, z_{23}^R) \in R[i]^8$ and strictly positive diagonal entries $x_1, x_2, x_3, y_1, y_2, y_3 > 0$ in $R$, the cleared bi-unitary matrices $M_A^{\mathrm{cl}} = N(w_{12}^L, w_{23}^L)\operatorname{diag}(x_1, x_2, x_3) N(w_{12}^R, w_{23}^R)^\dagger$ and $M_B^{\mathrm{cl}} = N(z_{12}^L, z_{23}^L)\operatorname{diag}(y_1, y_2, y_3) N(z_{12}^R, z_{23}^R)^\dagger$ satisfy*
   $$
     \operatorname{Im}\det(M_A^{\mathrm{cl}} M_B^{\mathrm{cl}}) = 0
     \qquad\text{and}\qquad
     \operatorname{Re}\det(M_A^{\mathrm{cl}} M_B^{\mathrm{cl}}) > 0.
   $$
4. **Coexistence of real cube determinant and nonzero off-diagonal imaginary product.** *For $V^{\mathrm{cl}} = N(w_{12}, w_{23})^\dagger N(z_{12}, z_{23})$ evaluated at $w_{12} = (0, a_1)$, $w_{23} = (c_1, 0)$, $z_{12} = (a_2, 0)$, $z_{23} = (c_2, 0)$ with $a_1, a_2, c_1, c_2 \in R$, one has $\det V^{\mathrm{cl}} = \bigl(D(w_{12}, w_{23})^3 D(z_{12}, z_{23})^3, 0\bigr)$ and*
   $$
     \operatorname{Im}\bigl(V_{12}^{\mathrm{cl}}\,\overline{V_{13}^{\mathrm{cl}}}\bigr)
     \;=\; 4 a_1 a_2 (1 - a_1^2 + c_1^2)(c_2 - c_1)(1 + a_2^2 + c_2^2).
   $$
