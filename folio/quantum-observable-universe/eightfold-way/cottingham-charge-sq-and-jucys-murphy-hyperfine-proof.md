Two independent mechanisms are at work. For the nucleons, replacing one up quark by a down quark lowers both the sum of squared charges and the sum of pairwise products by the same amount. Any combination of the two with non-negative weights, not both zero, therefore pushes the neutron below the proton, and a heavier neutron needs a strong shift that overcomes this (items 1 and 2). For the braid, the relation $T_1 T_2 T_1 = T_2 T_1 T_2$ alone makes $J_2$ and $J_3$ commute. Their product $J_2 J_3 = (T_1 T_2 T_1)^2$ is the full twist, which the braid relation already makes central; the quadratic relation makes the sum $J_2 + J_3$ central as well. On each of the three representations only scalars commute with both generators, so the sum and product act as scalars, and these are read off by direct evaluation (item 3). Item 4 orders those scalars for $q > 1$ and uses only that a factor common to two equations cancels.

*Item 1.* Expanding $(q_1 + q_2 + q_3)^2 = q_1^2 + q_2^2 + q_3^2 + 2(q_1 q_2 + q_1 q_3 + q_2 q_3)$ over $R$ proves the polarization identity. Substituting $(2, 2, -1)$ gives $S_1 = 4 + 4 + 1 = 9$ and $S_2 = 4 - 2 - 2 = 0$; substituting $(2, -1, -1)$ gives $S_1 = 4 + 1 + 1 = 6$ and $S_2 = -2 - 2 + 1 = -3$. Hence $k_1(6 - 9) + k_2(-3 - 0) = -3(k_1 + k_2) < 0$ whenever $k_1 + k_2 > 0$.

*Item 2.* For $q > 1$ with $q\,q^{-1} = 1$, $q^{-1} < 1 < q$ gives $q - q^{-1} > 0$, so its product with any $\chi > 0$ is positive. Moreover, $\Delta m_{\mathfrak{n}\mathfrak{p}} > 0$ with $\Delta E_{\mathrm{EM}} < 0$ implies $\Delta_{\mathrm{strong}} = \Delta m_{\mathfrak{n}\mathfrak{p}} - \Delta E_{\mathrm{EM}} > \Delta m_{\mathfrak{n}\mathfrak{p}} > 0$. Subtracting $(S^2 - 1)(m_u + m_d) - 4 Q_{\mathrm{KM}}^2(m_d - m_u) = 0$ rearranges identically in $R$ to $(4 Q_{\mathrm{KM}}^2 + S^2 - 1)m_u = (4 Q_{\mathrm{KM}}^2 - S^2 + 1)m_d$.

*Item 3.* Using only monoid associativity and $T_1 T_2 T_1 = T_2 T_1 T_2$,

$$
  J_2 J_3
  \;=\;
  T_1(T_1 T_2 T_1)T_1 T_2
  \;=\;
  T_1(T_2 T_1 T_2)T_1 T_2
  \;=\;
  T_1 T_2 T_1(T_2 T_1 T_2)
  \;=\;
  (T_2 T_1 T_2)(T_1 T_2 T_1)
  \;=\;
  T_2 T_1(T_2 T_1 T_2)T_1
  \;=\;
  T_2 T_1(T_1 T_2 T_1)T_1
  \;=\;
  T_2 T_1^2(T_2 T_1^2)
  \;=\;
  J_3 J_2.
$$

In $H_3(R, q)$, expanding $T_1^2 = 1 + h T_1$ and $T_2(1 + h T_1)T_2 = T_2^2 + h T_2 T_1 T_2 = 1 + h T_2 + h T_1 T_2 T_1$ gives the basis coordinates of $J_2$ and $J_3$; multiplying against $T_1$ and $T_2$ verifies $(J_2 + J_3)x = x(J_2 + J_3)$ and $(J_2 J_3)x = x(J_2 J_3)$ for every $x \in H_3(R, q)$. Under the three algebra homomorphisms $\rho_{(3)}(T_i) = q$, $\rho_{(1,1,1)}(T_i) = -q^{-1}$, and $\rho_{(2,1)}$ on $R^2$, direct evaluation using $q\,q^{-1} = 1$ yields $(q^2, q^4)$ on $(3)$, $(q^{-2}, q^{-4})$ on $(1, 1, 1)$, and on $(2, 1)$ the operators $J_2 \mapsto \begin{pmatrix} q^2 & 0 \\ h & q^{-2} \end{pmatrix}$ and $J_3 \mapsto \begin{pmatrix} q^{-2} & 0 \\ -h & q^2 \end{pmatrix}$, whose off-diagonal entries cancel in the sum. They have sum $(q^2 + q^{-2})I_2$, product $I_2$, and eigenvectors $v_+ = (q + q^{-1}, 1)$, $v_- = (0, 1)$.

*Item 4.* When $q > 1$, both $q - q^{-1} > 0$ and $q + q^{-1} > 0$, so $q^2 - q^{-2} = (q - q^{-1})(q + q^{-1}) > 0$; similarly $0 < q^{-4} < q^{-2} < 1 < q^2 < q^4$ yields $q^{-2} + q^{-4} < q^2 + q^{-2} < q^2 + q^4$. Multiplying $m_{Q_1} m_{\bar{q}_1}\Delta M_1 = \kappa w_1(q^2 - q^{-2})$ by $w_2$ and $m_{Q_2} m_{\bar{q}_2}\Delta M_2 = \kappa w_2(q^2 - q^{-2})$ by $w_1$ equates both sides to $\kappa w_1 w_2(q^2 - q^{-2})$.
