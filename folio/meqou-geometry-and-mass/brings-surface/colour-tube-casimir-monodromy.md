Let $\Delta \subset \mathbb{A}^1$ be the set of zeros of the discriminant of the [colour tube cubic](#def:color-tube-fibers), and let $U = \mathbb{A}^1(\mathbb{C}) \setminus \Delta$. For $z \in U$ the cubic has three distinct roots $\mathbf{r}_1(z), \mathbf{r}_2(z), \mathbf{r}_3(z)$, the three sheets of the colour tube over $z$.

Let $\mathfrak{h} \subset \mathfrak{sl}_3(\mathbb{C})$ be the standard Cartan subalgebra of trace-zero triples $t = (t_1, t_2, t_3)$, with roots $\alpha_{ij}(t) = t_i - t_j$, Weyl group $W = S_3$, and regular part $\mathfrak{h}_{\mathrm{reg}} = \{t : t_i \ne t_j \text{ for } i \ne j\}$. The **sheet map** is

$$
  \varphi \colon U \to \mathfrak{h}_{\mathrm{reg}}/W, \qquad
  z \mapsto \bigl[\,3\mathbf{r}_i(z) - (\mathbf{r}_1 + \mathbf{r}_2 + \mathbf{r}_3)(z)\,\bigr]_{i = 1,2,3}.
$$

It is well defined because the unordered triple of roots is, and it lands in the regular part because the roots are distinct on $U$. Two sheets meet exactly where a root $\alpha_{ij}$ vanishes, that is, over $\Delta$.

For a finite-dimensional $\mathfrak{sl}_3$-module $V$ and $h \in \mathbb{C}$, the **Casimir connection** on $\mathfrak{h}_{\mathrm{reg}} \times V$ is

$$
  \nabla_\kappa^h \;=\; d \;-\; h \sum_{\alpha > 0} \frac{d\alpha}{\alpha}\, \kappa_\alpha,
  \qquad
  \kappa_\alpha = \tfrac{\langle \alpha, \alpha \rangle}{2}\,(e_\alpha f_\alpha + f_\alpha e_\alpha),
$$

where $\kappa_\alpha$ is the Casimir operator of the $\mathfrak{sl}_2$ spanned by the root vectors $e_\alpha, f_\alpha$ and the coroot $h_\alpha$. It is flat and $W$-equivariant, so it descends to $\mathfrak{h}_{\mathrm{reg}}/W$ \cite{toledano-laredo2000}.

The **colour-tube connection** on $V$ is the pull-back $\varphi^*\nabla_\kappa^h$, with $V = (\mathbb{C}^3)^{\otimes 3}$ under the diagonal action. Its **:defterm[branch-point monodromy]{#colour-tube-casimir-monodromy}** at $p \in \Delta$ is the monodromy of $\varphi^*\nabla_\kappa^h$ along a small loop around $p$, joined to a base point $z_0 \in U$ by a path. Choosing another path conjugates the monodromy.

At a simple zero $p$ of the discriminant, two roots meet like $\pm\sqrt{z - p}$. Going once around $p$ exchanges them, so $\varphi$ sends the loop to a conjugate of a standard generator of the braid group $B_3 = \pi_1(\mathfrak{h}_{\mathrm{reg}}/W)$.
