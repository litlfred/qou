The [muon relation](#conj:muon-lepton-relation) carries the factor $1/\hbar_q^{2}$, with $\hbar_q = 1 - q^{-1}$. This remark shows that the factor is what one gets by summing the squared angular momentum of the $\hbar_q$ chart over the invariant cone of the electron–muon connector, applied to a volume function. It also says which step is proved and which is not.

**Angular momentum in the $\hbar_q$ chart.** Write $p = q^{-1}$ and let $\Delta_p F(x) = F(x) - F(px)$ be the $q$-difference of step $\hbar_q$ ([aether parameter](#def:aether-parameter)). The Jackson rotation generator $\theta_p = \Delta_p/\hbar_q$ is the $\hbar_q$-chart version of $x\,d/dx$. On a monomial it acts by the Jackson integer,

$$
  \theta_p\, x^{m} = [m]_p\, x^{m}, \qquad [m]_p = 1 + p + \cdots + p^{m-1},
$$

because $1 - p^{m} = \hbar_q [m]_p$. For $q > 1$ the values $[m]_p$ increase with $m$ and approach $1/\hbar_q = 1 + c_q$, where $c_q = 1/(q-1)$ is the light speed. So in this chart the angular momentum has a ceiling, and the ceiling is the $q$-velocity.

**The cone.** The connector's mapping torus is the $4_1$ bundle with fibre the punctured torus ([connector remark](#rem:vol41-from-connector)). Its monodromy is the cat map $RL$, a positive matrix, so it maps the quadrant $\mathbb{N}^{2} \subset H_1(\text{fibre}) = \mathbb{Z}^{2}$ into itself. For any function $F$ and any $N$,

$$
  \sum_{a,b<N} \bigl(\Delta_p^{2} F\bigr)\bigl(p^{a+b}\bigr) = F(1) - 2F\bigl(p^{N}\bigr) + F\bigl(p^{2N}\bigr).
$$

The proof is two telescoping sums: summing over $b$ undoes one difference, and summing over $a$ undoes the other. It holds over any commutative ring. If $F(p^{N}) \to F(0) = 0$, dividing by $\hbar_q^{2}$ gives

$$
  \sum_{\gamma \in \mathbb{N}^{2}} \bigl(\theta_p^{2} F\bigr)\bigl(q^{-|\gamma|_1}\bigr) = \frac{F(1)}{\hbar_q^{2}} .
$$

Each $1/\hbar_q$ is one Jackson integration along one edge direction of the cone, that is, one factor of the $q$-velocity $1 + c_q$.

**The geometric volume.** Take $F(x) = 2D(\zeta_6 x)$, the hyperbolic volume of two ideal tetrahedra of shape $\zeta_6 x$, with $D$ the Bloch–Wigner function. It vanishes at $x = 0$, where the tetrahedra are flat, and $F(1) = \mathrm{Vol}(4_1)$ at the regular shape. Hence $\mathrm{Vol}(4_1)/\hbar_q^{2}$ is exactly the cone sum of the squared $\hbar_q$-chart angular momentum of the geometric volume. No one-loop term appears, because the classical volume function is summed, not a quantum partition function.

**What is proved and what is not.** The finite identity is proved over any ring. The limit $N \to \infty$ is an archimedean step and is not formalised. The identity is the $q$-analogue of the fundamental theorem of calculus applied twice, so it holds for every $F$; the figure-eight enters only through $F(1)$. That the mass ratio of the transition equals this cone sum is not derived; it is the remaining step of the relation. The [proton calibration](#conj:proton-borromean-assembly) contains the same $\mathrm{Vol}(4_1)/\hbar_q^{2}$, so the reading applies to it as well, while its factors $2$, $q^{-3}$ and $12$ are untouched.
