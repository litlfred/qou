Let $R$ be a commutative ring and write $R \times R$ for its complex-pair ring with conjugation $\overline{(x, y)} = (x, -y)$ and squared norm $|z|^2 = x^2 + y^2$. For $z_{12}, z_{23} \in R \times R$, define the nearest-neighbour **cleared skew-Cayley numerator** and denominator
$$
  N(z_{12}, z_{23}) :=
  \begin{pmatrix}
    1 - |z_{12}|^2 + |z_{23}|^2 & 2 z_{12} & 2 z_{12} z_{23} \\
    -2 \bar z_{12} & 1 - |z_{12}|^2 - |z_{23}|^2 & 2 z_{23} \\
    2 \bar z_{12} \bar z_{23} & -2 \bar z_{23} & 1 + |z_{12}|^2 - |z_{23}|^2
  \end{pmatrix},
  \qquad
  D(z_{12}, z_{23}) := 1 + |z_{12}|^2 + |z_{23}|^2.
$$

*For arbitrary pairs $w_{12}, w_{23}, z_{12}, z_{23} \in R \times R$, set $N_1 = N(w_{12}, w_{23})$, $N_2 = N(z_{12}, z_{23})$, $D_1 = D(w_{12}, w_{23})$, and $D_2 = D(z_{12}, z_{23})$. Then the two-sector cleared skew-Cayley unitary $V_c := N_1^{\dagger} N_2$ satisfies*
$$
  V_c^{\dagger} V_c = (D_1^2 D_2^2)\,I_3,
  \qquad
  V_c V_c^{\dagger} = (D_1^2 D_2^2)\,I_3,
  \qquad
  \operatorname{Re}\det V_c = D_1^3 D_2^3,
  \qquad
  \operatorname{Im}\det V_c = 0.
$$
*Moreover, specializing to $w_{12} = (0, a_1)$, $w_{23} = (c_1 c_\varphi, -c_1 s_\varphi)$, $z_{12} = (a_2, 0)$, and $z_{23} = (c_2, 0)$ yields for the $(0, 2)$ entry $v_{02} := (V_c)_{0,2}$:*
$$
  \begin{aligned}
    \operatorname{Re} v_{02} &= 2 a_2 c_2 \bigl(1 - a_1^2 + c_1^2(c_\varphi^2 + s_\varphi^2)\bigr) + 2 a_1 c_1 s_\varphi (1 + a_2^2 - c_2^2), \\
    \operatorname{Im} v_{02} &= -4 a_1 c_2 + 2 a_1 c_1 c_\varphi (1 + a_2^2 - c_2^2).
  \end{aligned}
$$
*At orthogonal holonomy $(c_\varphi, s_\varphi) = (0, 1)$, this simplifies to $\operatorname{Re} v_{02} = 2 a_2 c_2(1 - a_1^2 + c_1^2) + 2 a_1 c_1(1 + a_2^2 - c_2^2)$ and $\operatorname{Im} v_{02} = -4 a_1 c_2$; under the pentagon relation $4 c_\varphi^2 + 2 c_\varphi - 1 = 0$ and $c_\varphi^2 + s_\varphi^2 = 1$ (see \cite{edge1978}), one has $4 s_\varphi^2 = 3 + 2 c_\varphi$ and $\operatorname{Re} v_{02} = 2 a_2 c_2(1 - a_1^2 + c_1^2) + 2 a_1 c_1 s_\varphi (1 + a_2^2 - c_2^2)$.*

The vanishing $\operatorname{Im}\det V_c = 0$ is the statement read as $\bar{\theta}_{\mathrm{tree}} = 0$, and the pentagon relation $4 c_\varphi^2 + 2 c_\varphi - 1 = 0$ is the cosine relation read as a Bring $\mathbb{Z}_5$ holonomy \cite{edge1978}; both readings are interpretations of the polynomial identities, not part of what is proved.
