*Let $R$ be a commutative ring with an element $h$ such that $2h = 1$, let $A$ be an $R$-algebra, and let $c \in R$. Let $x_0, x_1, x_2, p_0, p_1, p_2 \in A$ satisfy*
$$
  [x_a, x_b] = 0, \qquad [p_a, p_b] = 0, \qquad [p_a, x_b] = c\,\delta_{ab},
$$
*where $[y, z] = yz - zy$. Fix $\mathbf{B} = (B_0, B_1, B_2) \in R^3$, and set*
$$
  \nabla_a = p_a - h\,(\mathbf{B} \times \mathbf{x})_a, \qquad \mathbf{L} = \mathbf{x} \times \mathbf{p}.
$$
*Let $\gamma_0, \gamma_1, \gamma_2 \in A$ satisfy $\gamma_a^2 = 1$, $\gamma_a\gamma_b = -\gamma_b\gamma_a$ for $a \ne b$, and commute with every $x_b$ and $p_b$. Set $\mathbf{S} = c\,h\,(\gamma_1\gamma_2,\ \gamma_2\gamma_0,\ \gamma_0\gamma_1)$ and $\mathfrak{D} = \sum_a \gamma_a \nabla_a$. Then:*

1. ***One normalisation.*** *$\mathbf{L}$ and $\mathbf{S}$ satisfy the same relations,*
$$
  [J_0, J_1] = -c\,J_2, \qquad [J_1, J_2] = -c\,J_0, \qquad [J_2, J_0] = -c\,J_1 \qquad (J = L \text{ or } S).
$$
2. ***One square.*** 
$$
  \mathfrak{D}^2 \;=\; \sum_a p_a^2 \;-\; \mathbf{B}\cdot\mathbf{L} \;-\; 2\,\mathbf{B}\cdot\mathbf{S} \;+\; h^2 \sum_a (\mathbf{B}\times\mathbf{x})_a^2 .
$$

So, in the square of one Dirac operator with one connection, the field couples to orbital motion with coefficient $1$ and to spin with coefficient $2$, and $\mathbf{L}$ and $\mathbf{S}$ are measured in the same units, since they obey the same relations. The factor $c\,h$ in $\mathbf{S}$ is not a choice: scaling $\mathbf{S}$ by $\lambda$ scales the left side of item 1 by $\lambda^2$ and the right side by $\lambda$, so the rescaled $\mathbf{S}$ keeps the relations of $\mathbf{L}$ only if $\lambda(\lambda - 1)\,c\,S_k = 0$; over any integral domain $R$ with torsion-free $A$, $c \ne 0$, and $\mathbf{S} \ne 0$, this forces $\lambda \in \{0, 1\}$, so $\lambda = 1$ for any nonzero rescaling. In that sense the ratio $2$ of the two couplings is fixed by the algebra rather than put in. Reading $c$ as $-i\hbar$, including the charge and dividing by $2m$ turns the two coefficients into the moment $\mathbf{L} + 2\mathbf{S}$, that is $g_\ell = 1$ and $g_s = 2$, the values that [the Landé factor](#prop:zeeman-lande-spin-half) uses and that Dirac found \cite{dirac1928}. That reading is not part of the statement.

**Proof.** *Curvature.* The connection $\nabla$ is curved, and its curvature is the field. Expanding $[\nabla_a, \nabla_b]$, the term $[p_a, p_b]$ vanishes, and so does $h^2[(\mathbf{B}\times\mathbf{x})_a, (\mathbf{B}\times\mathbf{x})_b]$, because the positions commute. What is left is $-h\bigl([p_a, (\mathbf{B}\times\mathbf{x})_b] - [p_b, (\mathbf{B}\times\mathbf{x})_a]\bigr)$, and each bracket of $p$ with a position gives $c$ times a component of $\mathbf{B}$. For $(a, b) = (0, 1)$ the two brackets give $cB_2$ and $-cB_2$, so $[\nabla_0, \nabla_1] = -h \cdot 2cB_2 = -cB_2$, using $2h = 1$. In the same way $[\nabla_0, \nabla_2] = cB_1$ and $[\nabla_1, \nabla_2] = -cB_0$.

*The spin term.* Expand $\mathfrak{D}^2 = \sum_{a,b} \gamma_a\nabla_a\gamma_b\nabla_b$. Each $\nabla_b$ is built from $x$ and $p$, so it commutes with every $\gamma_a$, and the $(a, b)$ term is $\gamma_a\gamma_b\,\nabla_a\nabla_b$. The diagonal terms give $\sum_a \nabla_a^2$, since $\gamma_a^2 = 1$. The $(a, b)$ and $(b, a)$ terms pair up, and anticommutation turns their sum into $\gamma_a\gamma_b[\nabla_a, \nabla_b]$: this is where the curvature enters, and it would cancel if the $\gamma$'s commuted. Inserting the curvature, the three pairs give
$$
  -c\,\bigl(B_0\,\gamma_1\gamma_2 - B_1\,\gamma_0\gamma_2 + B_2\,\gamma_0\gamma_1\bigr) = -c\,\bigl(B_0\,\gamma_1\gamma_2 + B_1\,\gamma_2\gamma_0 + B_2\,\gamma_0\gamma_1\bigr) = -2\,\mathbf{B}\cdot\mathbf{S},
$$
because $\mathbf{S}$ carries the factor $h$ and $2h = 1$. So $\mathfrak{D}^2 = \sum_a \nabla_a^2 - 2\,\mathbf{B}\cdot\mathbf{S}$.

*The orbital term.* Squaring $\nabla_a = p_a - h(\mathbf{B}\times\mathbf{x})_a$ gives $p_a^2$, the cross term $-h\bigl(p_a(\mathbf{B}\times\mathbf{x})_a + (\mathbf{B}\times\mathbf{x})_a p_a\bigr)$, and $h^2(\mathbf{B}\times\mathbf{x})_a^2$. The component $(\mathbf{B}\times\mathbf{x})_a$ involves only the positions $x_b$ with $b \ne a$, which commute with $p_a$, so the cross term is $-2h\,(\mathbf{B}\times\mathbf{x})_a p_a$. Summed over $a$, $(\mathbf{B}\times\mathbf{x})\cdot\mathbf{p} = \mathbf{B}\cdot(\mathbf{x}\times\mathbf{p}) = \mathbf{B}\cdot\mathbf{L}$, which is the scalar triple product with the positions kept to the left of the momenta. With $2h = 1$ the cross terms add to $-\mathbf{B}\cdot\mathbf{L}$. Together with the spin term this is item 2.

*The relations.* For $\mathbf{L}$, expand $[x_1p_2 - x_2p_1,\ x_2p_0 - x_0p_2]$ by the Leibniz rule $[y, zw] = [y, z]w + z[y, w]$. Every bracket vanishes except two: $[p_2, x_2] = c$, from $[x_1p_2, x_2p_0]$, and $[x_2, p_2] = -c$, from $[x_2p_1, x_0p_2]$. They give $c\,x_1p_0 - c\,x_0p_1 = -c\,L_2$; the other two relations are the cyclic relabelling. For $\mathbf{S}$, the Clifford relations give, for distinct $a, b, d$, $[\gamma_a\gamma_b, \gamma_b\gamma_d] = 2\,\gamma_a\gamma_d$, since $\gamma_a\gamma_b\gamma_b\gamma_d = \gamma_a\gamma_d$ and $\gamma_b\gamma_d\gamma_a\gamma_b = -\gamma_a\gamma_d$. Hence $[S_0, S_1] = (ch)^2[\gamma_1\gamma_2, \gamma_2\gamma_0] = 2(ch)^2\gamma_1\gamma_0 = -c\cdot ch\,\gamma_0\gamma_1 = -c\,S_2$, again by $2h = 1$, and cyclically. $\square$
