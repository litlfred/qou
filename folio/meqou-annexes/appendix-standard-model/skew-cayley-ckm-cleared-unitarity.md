Let $R$ be a commutative ring, and let $N$ be [the nearest-neighbor complex skew-Cayley numerator](#thm:nearest-neighbor-complex-cayley-su3). *Over the complex-pair ring $R \times R$, for arbitrary nearest-neighbor skew-Cayley numerators $N_u = N(w_{12}, w_{23})$ and $N_d = N(z_{12}, z_{23})$ with $D_u = 1 + |w_{12}|^2 + |w_{23}|^2$ and $D_d = 1 + |z_{12}|^2 + |z_{23}|^2$, the cleared CKM operator $V_c = N_u^\dagger N_d$ satisfies $V_c^\dagger V_c = (D_u^2 D_d^2) I_3$, $V_c V_c^\dagger = (D_u^2 D_d^2) I_3$, $\operatorname{Re}\det V_c = D_u^3 D_d^3$, and $\operatorname{Im}\det V_c = 0$. Specializing to $w_{12} = (0, a_u)$, $w_{23} = (c_u c_\varphi, -c_u s_\varphi)$, $z_{12} = (a_d, 0)$, and $z_{23} = (c_d, 0)$ yields for $V_{ub,c} = (V_c)_{0,2}$:*
$$
  \begin{aligned}
    \operatorname{Re} V_{ub,c} &= 2 a_d c_d \bigl(1 - a_u^2 + c_u^2(c_\varphi^2 + s_\varphi^2)\bigr) + 2 a_u c_u s_\varphi (1 + a_d^2 - c_d^2), \\
    \operatorname{Im} V_{ub,c} &= -4 a_u c_d + 2 a_u c_u c_\varphi (1 + a_d^2 - c_d^2),
  \end{aligned}
$$
*evaluating at orthogonal $2$--$3$ holonomy $(c_\varphi, s_\varphi) = (0, 1)$ to $\operatorname{Im} V_{ub,c} = -4 a_u c_d$, and under the pentagon relation ($4 c_\varphi^2 + 2 c_\varphi - 1 = 0$ and $c_\varphi^2 + s_\varphi^2 = 1$) to $4 s_\varphi^2 = 3 + 2 c_\varphi$ with $\operatorname{Re} V_{ub,c} = 2 a_d c_d (1 - a_u^2 + c_u^2) + 2 a_u c_u s_\varphi (1 + a_d^2 - c_d^2)$.*


The vanishing $\operatorname{Im}\det V_c = 0$ is the statement read as $\bar{\theta}_{\mathrm{tree}} = 0$, and the pentagon relation $4 c_\varphi^2 + 2 c_\varphi - 1 = 0$ is the cosine relation read as a Bring $\mathbb{Z}_5$ holonomy [@edge1978]; both readings are interpretations of the polynomial identities, not part of what is proved.

*Volume 0 core:* Standard Model specialization of Volume 0 [cleared two-sector skew-Cayley unitary](#meqou-foundations:prop:cleared-skew-cayley-unitarity) (reading sectors $1, 2$ as up- and down-type quark sectors and $v_{02}$ as $V_{ub,c}$).
