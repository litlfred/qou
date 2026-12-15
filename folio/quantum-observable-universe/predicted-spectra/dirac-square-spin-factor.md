*Let $A$ be a ring.*

1. ***Spin factor.*** *Let $\gamma_0, \gamma_1, \gamma_2 \in A$ satisfy $\gamma_a^2 = 1$ and $\gamma_a\gamma_b = -\gamma_b\gamma_a$ for $a \ne b$, let $\nabla_0, \nabla_1, \nabla_2 \in A$ commute with every $\gamma_a$, and let $\Sigma_{ab} \in A$ be spin generators with $\gamma_a\gamma_b = 2\Sigma_{ab}$. For $\mathfrak{D} = \sum_a \gamma_a\nabla_a$ and the curvature $F_{ab} = \nabla_a\nabla_b - \nabla_b\nabla_a$,*
$$
  \mathfrak{D}^2 \;=\; \sum_a \nabla_a^2 \;+\; 2\,\bigl(\Sigma_{01}F_{01} + \Sigma_{02}F_{02} + \Sigma_{12}F_{12}\bigr).
$$
2. ***Orbital factor.*** *Let $x_a, p_a, B_c \in A$ with $p_a x_b = x_b p_a$ for $a \ne b$ and every $B_c$ central. For the doubled potential $\mathbf{A}' = \mathbf{B} \times \mathbf{x}$ and $\mathbf{L} = \mathbf{x} \times \mathbf{p}$,*
$$
  \sum_a \bigl(p_a A'_a + A'_a p_a\bigr) \;=\; 2\,\mathbf{B}\cdot\mathbf{L}.
$$

In the square of the Dirac operator, then, the curvature couples to spin with coefficient $2$. In the square of the kinetic momentum $\mathbf{p} - \tfrac12\mathbf{A}'$, whose cross term is $-\tfrac12\sum_a(p_aA'_a + A'_ap_a)$, the field couples to orbital angular momentum with coefficient $1$. Reading $F$ as the field and dividing by $2m$, the moment is $g_\ell\mathbf{L} + g_s\mathbf{S}$ with $g_\ell = 1$ and $g_s = 2$, the values that [the Landé factor](#prop:zeeman-lande-spin-half) needs and that Dirac found \cite{dirac1928}. The ratio $g_s/g_\ell = 2$ is the factor in $\gamma_a\gamma_b = 2\Sigma_{ab}$, and no value is put in.

**Proof.** *Spin factor.* Expand $\mathfrak{D}^2 = \sum_{a,b} \gamma_a\nabla_a\gamma_b\nabla_b$. Since $\nabla_a$ commutes with $\gamma_b$, each term is $\gamma_a\gamma_b\,\nabla_a\nabla_b$. The three diagonal terms have $\gamma_a^2 = 1$ and give $\sum_a \nabla_a^2$. The six off-diagonal terms pair up: the $(a,b)$ and $(b,a)$ terms are $\gamma_a\gamma_b\nabla_a\nabla_b + \gamma_b\gamma_a\nabla_b\nabla_a$, and anticommutation turns the second $\gamma_b\gamma_a$ into $-\gamma_a\gamma_b$, so the pair is $\gamma_a\gamma_b(\nabla_a\nabla_b - \nabla_b\nabla_a) = \gamma_a\gamma_b F_{ab}$. Substituting $\gamma_a\gamma_b = 2\Sigma_{ab}$ gives the coefficient $2$. The anticommutation is the whole reason the curvature survives: for commuting $\gamma$'s the pairs would sum to $\gamma_a\gamma_b(\nabla_a\nabla_b + \nabla_b\nabla_a)$, and no curvature would appear.

*Orbital factor.* Each component $A'_a$ involves only $x_b$ with $b \ne a$ and the central $B_c$, so $p_a$ commutes with $A'_a$ and $p_aA'_a + A'_ap_a = 2A'_ap_a$. Writing out $\sum_a A'_ap_a = (B_1x_2 - B_2x_1)p_0 + (B_2x_0 - B_0x_2)p_1 + (B_0x_1 - B_1x_0)p_2$ and collecting by $B_c$ gives $B_0(x_1p_2 - x_2p_1) + B_1(x_2p_0 - x_0p_2) + B_2(x_0p_1 - x_1p_0) = \mathbf{B}\cdot\mathbf{L}$. $\square$
