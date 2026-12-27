The idea is that a gluing equation $\prod_j z_j^{a_j}(z_j')^{b_j}(z_j'')^{c_j} = 1$ with integer exponents becomes a polynomial identity once denominators are cleared. If every shape is a polynomial in $\theta$, the equation is a statement about one polynomial in $\theta$, and it holds at every root $\theta$ of $P$ as soon as $P$ divides that polynomial. Divisibility in $\mathbb{Q}[x]$ is a finite exact computation, and it does not depend on which root of $P$ is $\theta$.

*Clearing denominators.* With $z' = 1/(1-z)$ and $z'' = (z-1)/z$, the equation becomes
$$
  \prod_j z_j^{a_j}(z_j - 1)^{c_j} = \prod_j (1 - z_j)^{b_j} z_j^{c_j},
$$
with negative exponents moved to the other side. This is equivalent to the original equation as long as no $z_j$ equals $0$ or $1$. That condition also holds exactly: for each shape, $z_j$ and $1 - z_j$ are units in $\mathbb{Q}[x]/(P)$, as one checks by finding $u, v \in \mathbb{Q}[x]$ with $u\,z_j + v\,P = 1$ (Bézout).

*Every root at once.* Write each shape as $z_j = f_j(\theta)$ with $f_j \in \mathbb{Q}[x]$, and let $G \in \mathbb{Q}[x]$ be the difference of the two sides above. If $P \mid G$, then $G$ vanishes at every root of $P$; this divisibility is what is checked, so no irreducibility of $P$ is needed. So the identities do not single out the geometric root. Choosing that root, the one with every $\operatorname{Im} z_j > 0$, is a separate numerical step, and the Bloch–Wigner volume $\sum_j D(z_j)$ confirms the choice.

*The data and what is cited.* For each knot the triangulation is a fixed ideal triangulation with integer edge and cusp exponent matrices, the standard census triangulation computed by SnapPy; these matrices are input data. One fact is cited: that a solution with all shapes in the upper half plane gives a complete hyperbolic structure (\cite{martelli2016}, Proposition 14.1.7). That the shape field is the invariant trace field is [the theorem of Neumann and Reid](#prop:shape-field-is-invariant-trace-field). Neither is used in the proof.

*The figure-eight, in full.* Here $z_0 = z_1 = \theta$ with $\theta^2 = \theta - 1$, so $\theta^3 = -1$ and $\theta = e^{i\pi/3}$ is the root in the upper half plane. The first edge equation reads $\theta^4 = (1-\theta)^2$. Squaring $\theta^2 = \theta - 1$ gives exactly this. The second edge equation, $z_0' (z_0'')^2 z_1' (z_1'')^2 = 1$, needs no separate check. Multiplied by the first, it gives $(z_0 z_0' z_0'')^2 (z_1 z_1' z_1'')^2$, which is $1$ because $z z' z'' = -1$ for every tetrahedron. So the second equation is the inverse of the first. The meridian equation $z_0 = z_1''$ reads $\theta = (\theta - 1)/\theta$, which is $\theta^2 = \theta - 1$ again. For the longitude $z_0 z_0' z_0''\, z_1 (z_1')^{-1} (z_1'')^{-3} = 1$, the first three factors give $-1$ and the rest give $\theta(1-\theta)\,\theta^3/(\theta - 1)^3 = -\theta^4/(\theta - 1)^2$. So the left side is $\theta^4/(\theta - 1)^2 = 1$, by the same identity.

*The other three knots.* The procedure for the edge equations is the same, with more of them: $3$ for $5_2$ and $4$ for each of $6_1$ and $7_2$. For each equation one exhibits the quotient $G/P$ in $\mathbb{Q}[x]$. For example, the third edge equation of $5_2$, $z_0 z_1 z_2 = (1 - z_0)(1 - z_2)$ with $z_0 = z_2 = \theta$ and $z_1 = \theta^2 - \theta + 2$, has $G = (\theta + 1)\,P(\theta)$. Every residual is zero. This completes the verification of the edge equations for the table.

*The cusp equations.* A cusp equation has negative exponents as well. Every $z_j$, $z_j'$ and $z_j''$ is non-zero, because $z_j \ne 0, 1$, so the factors with negative exponents can be moved to the other side; after that the denominators are cleared as before, and the same division decides the equation. For the first cusp equation of $5_2$, $z_0^{-1} z_1'' = 1$ becomes $z_1 - 1 = z_0 z_1$, and

$$
  (\theta^2 - \theta + 1) - \theta(\theta^2 - \theta + 2) \;=\; -(\theta^3 - 2\theta^2 + 3\theta - 1) \;=\; -P(\theta) \;=\; 0 .
$$

For the second one, $z_0^2 (z_0'')^{-3} z_1 (z_1'')^{-2} z_2'' = 1$ becomes $z_0^5 z_1^3 (z_2 - 1) = (z_0 - 1)^3 (z_1 - 1)^2 z_2$. The first equation gives $z_1 - 1 = \theta z_1$ and $z_2 = z_0 = \theta$, so after division by $\theta^3 z_1^2(\theta - 1) \neq 0$ this is $\theta^2 z_1 = (\theta-1)^2$, that is $\theta(z_1 - 1) = (\theta - 1)^2$, or $\theta^3 - \theta^2 + \theta = \theta^2 - 2\theta + 1$, which is $P(\theta) = 0$ again. The equations of $6_1$ and $7_2$ are settled by exhibiting the quotient $G/P$ in the same way; for the second cusp equation of $7_2$ it has degree $40$. ∎
