The idea is to evaluate the field equation on the one direction that a field on $M^3$ cannot see, the null fibre generator $K$. The Lean proof does the linear algebra at one point, with the two derivative terms and $T^{0}$ collected in one tensor that vanishes on $(K, K)$; that vanishing, the positivity of the Einstein tensor on $(K, K)$, and the step from $F$ constant to vanishing derivatives are argued or cited here, and Lean takes the field equation itself as given.

*The field equation.* For fixed $F$, the Palatini identity and two integrations by parts give, up to a divergence,

$$
  \delta\bigl(F\,R(g)\sqrt{\lvert g\rvert}\bigr) \;=\; \bigl(F\,G - \nabla^2 F + (\Box F)\, g\bigr)_{ab}\, \delta g^{ab}\, \sqrt{\lvert g\rvert} .
$$

For constant $F$ this is the usual variation $F\,G$ of the scalar curvature. Because $F\,R(g)$ is subtracted from $\kappa^{-1}R(g)$, its variation stands on the source side with a plus sign.

*Every term except the Einstein tensor vanishes on $(K, K)$.* The metric terms vanish because $g_\theta(K, K) = 0$, and $T^{0}(K, K) = 0$ by assumption. For the Hessian, $K$ is a Killing field of constant length, so $\nabla_K K = -\tfrac12 \operatorname{grad} g_\theta(K, K) = 0$. Since $F$ is constant along the fibres, $K F = 0$, and hence $\nabla^2 F(K, K) = K(K F) - (\nabla_K K) F = 0$.

*The Einstein tensor does not.* Because $K$ is null, $G(K, K) = \mathrm{Ric}(K, K)$, and this is positive for every Fefferman metric \cite{graham1987,cap-gover2006}.

*Conclusion.* On $(K, K)$ the field equation is $\kappa^{-1} G(K, K) = F\, G(K, K)$. Dividing by the nonzero number $G(K, K)$ gives $F = \kappa^{-1}$ at each point, so $F$ is constant. Its derivatives then vanish and $F\,G$ cancels $\kappa^{-1} G$, which leaves $\Lambda\, g_\theta = T^{0}$. Conversely, if $F = \kappa^{-1}$ is constant and $\Lambda\, g_\theta = T^{0}$, both sides of the field equation agree term by term. $\square$
