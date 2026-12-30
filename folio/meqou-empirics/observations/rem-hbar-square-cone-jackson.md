The [muon relation](#conj:muon-lepton-relation) carries the factor $1/\hbar_q^{2}$, with $\hbar_q = 1 - q^{-1}$. This remark shows that the factor is what one gets by summing the squared angular momentum of the $\hbar_q$ chart over the quadrant $\mathbb{N}^2$, applied to a volume function. The quadrant is a cone that the monodromy of the electron–muon connector preserves. It also says which step is proved and which is not.

**Angular momentum in the $\hbar_q$ chart.** Write $p = q^{-1}$ and let $\Delta_p F(x) = F(x) - F(px)$ be the $q$-difference of step $\hbar_q$ ([aether deformation parameter](#meqou-foundations:def:aether-parameter)). The Jackson rotation generator $\theta_p = \Delta_p/\hbar_q$ is the $\hbar_q$-chart version of $x\,d/dx$. On a monomial it acts by the Jackson integer,

$$
  \theta_p\, x^{m} = [m]_p\, x^{m}, \qquad [m]_p = 1 + p + \cdots + p^{m-1},
$$

because $1 - p^{m} = \hbar_q [m]_p$. For $q > 1$, so $0 < p < 1$, the values $[m]_p$ increase with $m$, stay strictly below $1/\hbar_q$, and tend to it. Moreover $1/\hbar_q = 1 + c_q$, where $c_q = 1/(q-1)$ is the light speed. So in this chart the angular momentum has a ceiling, and the ceiling is the $q$-velocity.

**The cone.** The connector's mapping torus is the $4_1$ bundle with fibre the punctured torus ([connector remark](#meqou-standard-model:rem:vol41-from-connector)). Its monodromy is the cat map $RL = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}$, of trace $3$ and determinant $1$. Its entries are non-negative, so it maps the quadrant $\mathbb{N}^{2} \subset H_1(\text{fibre}) = \mathbb{Z}^{2}$ into itself. The sums below run over this quadrant. They use it only as an index set: the monodromy plays no part in the identity or in the limit, and the summand is not invariant under $RL$. The differences telescope: by [the cone-sum proposition](#meqou-standard-model:prop:cone-sum-figure-eight-volume),

$$
  \sum_{a,b<N} \bigl(\Delta_p^{2} F\bigr)\bigl(p^{a+b}\bigr) = F(1) - 2F\bigl(p^{N}\bigr) + F\bigl(p^{2N}\bigr)
$$

for any function $F$ and any $N$, over any commutative ring. Now take $F : \mathbb{R} \to \mathbb{R}$ continuous at $0$ with $F(0) = 0$. Then $F(p^{N}) \to 0$, and dividing by $\hbar_q^{2}$, the sums over the squares $[0,N)^{2}$ of the cone converge:

$$
  \lim_{N \to \infty} \sum_{a,b<N} \bigl(\theta_p^{2} F\bigr)\bigl(p^{a+b}\bigr) = \frac{F(1)}{\hbar_q^{2}} .
$$

Each $1/\hbar_q$ is one Jackson integration along one edge direction of the cone, that is, one factor of the $q$-velocity $1 + c_q$.

**The geometric volume.** Take $F(x) = 2D(\zeta_6 x)$, with $D$ the Bloch–Wigner function; for $x > 0$ it is the hyperbolic volume of two ideal tetrahedra of shape $\zeta_6 x$. By [the cone-sum proposition](#meqou-standard-model:prop:cone-sum-figure-eight-volume), $F$ is continuous, $F(0) = 0$, and $F(1)$ is the volume of the quotient of $\mathbb{H}^3$ by Riley's figure-eight group. This quotient is [the figure-eight complement](#meqou-geometry-and-mass:thm:figure-eight-complement), so $F(1) = \mathrm{Vol}(4_1)$. So $\mathrm{Vol}(4_1)/\hbar_q^{2}$ is the limit of the cone sums of the squared $\hbar_q$-chart angular momentum of the geometric volume. The function summed is the classical volume function, not a quantum partition function.

**What is proved and what is not.** Every step above is proved except one topological identification: that the connector's bundle is the figure-eight complement ([connector remark](#meqou-standard-model:rem:vol41-from-connector)). The finite identity holds over any commutative ring; the ordering, the ceiling of $[m]_p$ and the limit are proved over $\mathbb{R}$. The identity is the $q$-analogue of the fundamental theorem of calculus applied twice, so it holds for every $F$; the figure-eight enters only through $F(1)$. That the mass ratio of the transition equals this cone sum is not derived; it is the remaining step of the relation. The [proton calibration](#meqou-standard-model:conj:proton-borromean-assembly) contains the same $\mathrm{Vol}(4_1)/\hbar_q^{2}$, so the reading applies to it as well, while its factors $2$, $q^{-3}$ and $12$ are untouched.
