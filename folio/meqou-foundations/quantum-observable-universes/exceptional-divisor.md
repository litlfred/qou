Let $R$ be a commutative ring and let $V$ be a free $R$-module of rank $2$. The **:defterm[exceptional divisor]{#exceptional-divisor}** attached to $V$ is the projective line

$$
  \mathcal{S}_V \;:=\; \mathbb{P}(V) \;=\; \operatorname{Proj}\mathrm{Sym}_R(V^\vee) \;\cong\; \mathbb{P}^1_R.
$$

When $I \subset R$ is a regular ideal of codimension $2$ whose conormal $R/I$-module satisfies $I/I^2 \cong (R/I) \otimes_R V^\vee$ (a free $R/I$-module of rank $2$), the base-changed exceptional divisor $\mathcal{S}_V \times_{\operatorname{Spec} R} \operatorname{Spec}(R/I) \cong \mathbb{P}^1_{R/I}$ coincides with the projectivized normal cone $\operatorname{Proj}\bigoplus_{d \ge 0} I^d / I^{d+1}$.

Three algebraic constructions are attached to $\mathcal{S}_V$ over a commutative ring $R$:

1. **Veronese and Killing null conic.** Over every commutative ring $R$, the degree-$2$ Veronese map $(u, v) \mapsto (u^2, uv, v^2)$ embeds $\mathcal{S}_V$ onto the quadratic conic $x_0 x_2 - x_1^2 = 0$, and the $2 \times 2$ matrix $N(u, v) = \bigl(\begin{smallmatrix} uv & u^2 \\ -v^2 & -uv \end{smallmatrix}\bigr)$ satisfies $\operatorname{tr} N = 0$, $\det N = 0$, and $N^2 = 0$. When $2 \in R^\times$, the linear change of coordinates $(h, e, f) = (2uv, u^2, -v^2)$ on $\mathrm{Ad}(V) = \mathfrak{sl}_{2,R}$ identifies this Veronese conic with the Killing null conic $h^2 + 4ef = 0$ (when $2 = 0$ in $R$, the coordinate $h = 2uv$ vanishes identically, so the Chevalley map is no longer an embedding).
2. **Segre quadric cone.** Over every commutative ring $R$, for two rank-$2$ fibres the Segre map $((u_1, v_1), (u_2, v_2)) \mapsto (u_1 u_2, u_1 v_2, v_1 u_2, v_1 v_2)$ embeds $\mathcal{S}_{V_1} \times_R \mathcal{S}_{V_2}$ onto the determinant-zero quadric cone $ad - bc = 0$.
3. **Quantum torus quotient ($q$-deformation).** For any unit $q \in R^\times$, the Podleś quantum projective line $\mathcal{O}_q(\mathbb{P}^1_R) := \mathcal{O}_q(\mathrm{SL}_{2,R})^{R^\times}$ is a $q$-deformation of the coordinate algebra of $\mathcal{S}_V$ (not isomorphic to the commutative classical realization when $q \neq 1$, and reducing to the classical commutative coordinate algebra of $\mathbb{P}^1_R$ at $q = 1$). Under the diagonal $R^\times$-action assigning weights $(u, u^{-1})$ to $(\alpha, \delta)$ and $(u, u^{-1})$ to $(\beta, \gamma)$, the weight-$0$ generators $x_- = \alpha\gamma$, $x_+ = \beta\delta$, $z_0 = \alpha\delta$, $z_1 = \beta\gamma$ and the quantum determinant $\det_q = \alpha\delta - q\beta\gamma = 1$ are strictly $R^\times$-invariant and satisfy $x_- z_1 = q^2 z_1 x_-$, $z_1 x_+ = q^2 x_+ z_1$, and $x_- x_+ = q^2 z_1(1 + q z_1)$.

**Archimedean specialization ($R = \mathbb{C}$).** At a :refterm[brane]{#meqou-annexes:brane} point $p \in M$ with outward normal $N$ and tangent frame $(T_1, T_2)$, the blow-up fibre specializes to the Riemann sphere $\mathcal{S}_p \cong \mathbb{P}^1(\mathbb{C}) \cong S^2$, parameterized by spherical angles $(\phi, \psi)$.
