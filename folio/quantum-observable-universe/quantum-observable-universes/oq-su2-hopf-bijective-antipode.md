*Let $R$ be a commutative ring and $q \in R^\times$. On $A = \mathcal{O}_q(\mathrm{SU}(2))$, with the relations of [the PBW basis](#prop:oq-su2-pbw-basis), the algebra maps $\Delta \colon A \to A \otimes_R A$ and $\varepsilon \colon A \to R$ with*

$$
  \Delta\begin{pmatrix} \alpha & \beta \\ \gamma & \delta \end{pmatrix} = \begin{pmatrix} \alpha\otimes\alpha + \beta\otimes\gamma & \alpha\otimes\beta + \beta\otimes\delta \\ \gamma\otimes\alpha + \delta\otimes\gamma & \gamma\otimes\beta + \delta\otimes\delta \end{pmatrix}, \qquad \varepsilon\begin{pmatrix} \alpha & \beta \\ \gamma & \delta \end{pmatrix} = \begin{pmatrix} 1 & 0 \\ 0 & 1 \end{pmatrix},
$$

*make $A$ a bialgebra: $\Delta$ is coassociative and $\varepsilon$ is a two-sided counit. The anti-multiplicative map $S$ with $S(\alpha, \beta, \gamma, \delta) = (\delta, -q^{-1}\beta, -q\gamma, \alpha)$ is an antipode, $m(S \otimes \mathrm{id})\Delta = \varepsilon(\cdot)1 = m(\mathrm{id} \otimes S)\Delta$, so $A$ is a Hopf algebra. The anti-multiplicative map $T$ with $T(\alpha, \beta, \gamma, \delta) = (\delta, -q\beta, -q^{-1}\gamma, \alpha)$ is a two-sided inverse of $S$, and it is the antipode for the opposite coproduct: $\sum T(a_{(2)})a_{(1)} = \varepsilon(a) = \sum a_{(2)}T(a_{(1)})$.*

These are Woronowicz's structure maps of $\mathrm{SU}_q(2)$ [@woronowicz1987-twisted-su2; @woronowicz1987], whose Hopf algebra structure over a field is in Klimyk–Schmüdgen [@klimyk-schmudgen1997, §4.1]. Here they hold over any commutative ring and for every unit $q$, roots of unity included, so the [quantum gauge group](#def:quantum-gauge-group) is a Hopf algebra with bijective antipode over every aether algebra.
