Let $R$ be a commutative ring with divided powers $\gamma$ on an ideal $I$, and let $X$ be a formal coupling. Let $V$ be a finite set of sites and $S$ a finite set of one-fibre knot states. Give each state $s$ a traced weight $w_s = \mathrm{tr}_M(b_s) \in I$, as in [the quantum pressure](#def:quantum-pressure), and a charge $e_s \in R$. Let $G \colon V \times V \to R$ be a symmetric kernel, $G(x,y) = G(y,x)$, with values in $I$; in the network of [the field-sum pressure](#prop:field-sum-quantum-pressure) it is the Green's function of $-\Delta + m^2$.

A configuration of $N$ knots is a multiset $k$ of $N$ labels in $V \times S$, that is, an element of $\mathrm{Conf}_N(V) = (V \times S)^N$ up to permutation of the knots. Write $k(x,s)$ for the number of knots at $(x,s)$. The source of $k$ is $J_k(x) = \sum_s k(x,s)\, e_s$, and its pair energy is $E(k) = \sum_{x,y} J_k(x)\, G(x,y)\, J_k(y)$. The Boltzmann series of an energy $E \in I$ is the divided-power exponential
$$
  \mathcal{B}(E) = \exp_\gamma(-E X) = \sum_{n \ge 0} \gamma_n(-E)\, X^n .
$$
The **:defterm[interacting quantum partition function]{#interacting-quantum-partition-function}** is
$$
  Z_N(V) = \sum_{k \in \mathrm{Conf}_N(V)} \Bigl(\prod_{(x,s)} \gamma_{k(x,s)}(w_s)\Bigr)\, \mathcal{B}\bigl(E(k)\bigr) .
$$
No factorial is inverted. At the archimedean layer $X = \beta/2$, because the physical pair energy is $\tfrac12 J^{\top} G J$.

**Proposition.**

*(a)* If $E, E' \in I$, then $\mathcal{B}(E + E') = \mathcal{B}(E)\,\mathcal{B}(E')$. Hence the Boltzmann series of a configuration is the product, over ordered pairs of sites, of $\mathcal{B}(J_x\, G(x,y)\, J_y)$.

*(b)* If $G = 0$, then $Z_N(V) = \gamma_N\bigl(|V|\, z\bigr)$ with $z = \sum_s w_s$. This is the partition function of independent knots in [the quantum pressure](#def:quantum-pressure).

*(c)* Let $P_y = \sum_x G(y,x)\, J_x$ be the field-sum pressure of a source $J$. Adding a charge $a$ at the site $y$ changes the pair energy by $2a P_y + a^2 G(y,y)$. If $\sum_z L(y,z)\, X_z = J_y$ for every $y$ and $\sum_y G(x,y)\, L(y,z) = \delta_{xz}$, then the pair energy of $J$ is $J \cdot X$.

*(d)* Add one site $v$ to a region whose block $A$ is an additive operator on sources that commutes with scalars, is self-adjoint for the dot product ($u \cdot A v = A u \cdot v$) and has a left inverse. Let $b$ be the coupling of $v$ to the region, $d$ its diagonal entry and $J_v$ its charge. Let $A\varphi = J$ and $A w = b$, and let $s = d - b \cdot w$ be the Schur pivot. Let $(X, x_v)$ be the field-sum pressure of the enlarged network, so that $A X + x_v b = J$ and $b \cdot X + d\, x_v = J_v$. Then
$$
  s\, x_v = J_v - b \cdot \varphi, \qquad J \cdot X + J_v\, x_v = J \cdot \varphi + s\, x_v^2 .
$$
If moreover $J \cdot \varphi \in I$ and $s \in I$, the Boltzmann series of the enlarged source is $\mathcal{B}(J\cdot\varphi)\,\mathcal{B}(s\, x_v^2)$. Hence $Z_N(V \cup \{v\})$ is the sum, over configurations $k$ of the enlarged region, of $\prod \gamma_{k(x,s)}(w_s)\cdot \mathcal{B}(J_k \cdot \varphi_k)\cdot \mathcal{B}(s\, x_v(k)^2)$.

**Proof.** (a): $\gamma_n(a + b) = \sum_{i+j=n} \gamma_i(a)\gamma_j(b)$ is the coefficient of $X^n$ in $\mathcal{B}$, and the pair energy is the sum over ordered pairs of $J_x\, G(x,y)\, J_y$. Each term lies in $I$ because $G(x,y)$ does. (b): $\mathcal{B}(0) = 1$, and $\gamma_N\bigl(\sum_{(x,s)} w_s\bigr)$ is the sum over multisets $k$ of size $N$ of $\prod \gamma_{k(x,s)}(w_s)$. Finally $\sum_{(x,s)} w_s = |V| z$. (c): expand the pair energy of $J + a\delta_y$; the two cross terms are equal because $G$ is symmetric. For the second claim, $P_x = \sum_y G(x,y) \sum_z L(y,z) X_z = \sum_z \delta_{xz} X_z = X_x$, so the pair energy $\sum_x J_x P_x$ is $J \cdot X$; no symmetry is needed here. (d): multiplying $A X = J - x_v b$ by the left inverse gives $X = \varphi - x_v w$. The last row then reads $b\cdot\varphi + (d - b\cdot w)\, x_v = J_v$. By self-adjointness $J \cdot w = (A\varphi)\cdot w = \varphi \cdot (A w) = b \cdot \varphi$. So $J \cdot X + J_v x_v = J\cdot\varphi + x_v\,(J_v - b\cdot\varphi) = J\cdot\varphi + s\,x_v^2$. Apply (a). The statement about $Z_N$ follows term by term. $\square$

Part (d) is the link between the thermodynamic pressure and the field-sum pressure. It is exact, and no Gaussian integral enters. Adding one site multiplies the weight of every configuration by $\mathcal{B}(s\, x_v^2)$, where $x_v$ is the field-sum pressure that the configuration produces at the new site. At the archimedean layer, the pressure of one added site is therefore $T$ times the logarithm of an ensemble average of a function of $x_v$ alone. This is the test-particle insertion formula of \cite{widom1963}, with the Schur complement of the Kron reduction \cite{dorfler-bullo2013} supplying the interaction energy of the inserted site. When $v$ is empty, $s\, x_v = -\,b\cdot\varphi$, and the increment $s\, x_v^2 = (b\cdot\varphi)^2/s$ is the quadratic increment of part (f) of [the field-sum pressure](#prop:field-sum-quantum-pressure). The vacuum term $\tfrac{T}{2}\ln(2\pi/s)$ found there comes only from the Gaussian hypothesis. It is absent here, because $Z_N$ sums over knot configurations, not over fields.

Part (b) says that the interaction is a deformation of the independent-knot partition function: at $G = 0$ it gives back $\gamma_N(|U| z)$ and hence $PV = NT$. The logarithm and the derivative in the site count are archimedean, as for independent knots.
