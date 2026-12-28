*For matrices $M, N_1, N_2, N_3$ of weights let $\Omega_M(N_1, N_2, N_3)$ be the determinant of the $4 \times 4$ matrix whose rows are $M, N_1, N_2, N_3$, each written as $(M_{00}, M_{10}, M_{01}, M_{11})$. Let $\operatorname{vol}$ be the area of [two outcomes](#prop:photon-steps).*

1. *The area of two outcomes is the same whether the crossing is written as $\sigma$ or as $\sigma^{-1}$: if $\sigma = \sigma^{-1} + h$, then $(a_0, a_1)$ becomes $(a_0 + ha_1, a_1)$, and $\operatorname{vol}$ does not change.*
2. *Let $A$ and $C$ be $2 \times 2$ matrices of determinant $1$, a change of outcomes at each meeting. Then $M \mapsto AMC^{\mathsf T}$, applied to all four arguments, changes neither $\det M$ nor $\Omega$. The change in item 1 is such a matrix, $\left(\begin{smallmatrix} 1 & h \\ 0 & 1 \end{smallmatrix}\right)$.*
3. *For $l, m_1, m_2, m_3 \in R$, $\det(lM)^2 = l^4\det(M)^2$ and*
$$
  \Omega_{lM}(lN_1 + m_1M,\; lN_2 + m_2M,\; lN_3 + m_3M) \;=\; l^4\,\Omega_M(N_1, N_2, N_3).
$$
*If $l$ and $\det M$ are units, then the quotient $\Omega_M(N_1, N_2, N_3)/\det(M)^2$ does not change when $M$ and the $N_i$ are replaced in this way.*
4. *On the [chart of the photon](#def:photon-chart), $\Omega$ is $d\varphi_0 \wedge d\varphi_1 \wedge d\varphi_{01}$, and $\det M_\varphi = \varphi_{01} - (\varphi_0 - h\varphi_{01})\varphi_1$.*

A tangent vector at the point of projective space given by $M$ is a matrix $N$, taken up to multiples of $M$ and rescaled together with $M$. So item 3 says that $\Omega/\det^2$ depends only on the point and on tangent vectors there: it is a volume form on the passages whose determinant is a unit. Over a field these are the passages that are not [single steps](#prop:photon-steps). By items 1 and 2 this form does not depend on whether a crossing is written as $\sigma$ or as $\sigma^{-1}$. On the chart it is

$$
  \frac{d\varphi_0 \wedge d\varphi_1 \wedge d\varphi_{01}}{\bigl(\varphi_{01} - (\varphi_0 - h\varphi_{01})\varphi_1\bigr)^2} .
$$

This is a form on passages. Whether it descends to photons, that is to classes under braid conjugation, is not settled here.
