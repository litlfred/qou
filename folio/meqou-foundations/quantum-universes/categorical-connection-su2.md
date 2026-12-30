The [categorical connection](#def:categorical-connection) is instantiated here on [SU(2)](#ex:quantum-universe-su2).

**Classical setup.** A connection on a Lie group $G$ is a $\mathfrak{g}$-valued 1-form on $G$. The canonical choice is the **Maurer--Cartan form** $\varTheta = g^{-1}  dg$, a left-invariant $\mathfrak{su}(2)$-valued 1-form.

**Explicit matrix form.** For $g \in \mathrm{SU}(2)$ written as

$$
g = \begin{pmatrix} \alpha & -\bar{\beta} \\ \beta & \bar{\alpha} \end{pmatrix}, \qquad |\alpha|^2 + |\beta|^2 = 1,
$$

the inverse is $g^{-1} = g^\dagger = \bigl(\begin{smallmatrix} \bar{\alpha} & \bar{\beta} \\ -\beta & \alpha \end{smallmatrix}\bigr)$. The Maurer--Cartan form evaluates to:

$$
\varTheta = g^{-1} dg
= \begin{pmatrix}
\bar{\alpha}  d\alpha + \bar{\beta}  d\beta &
\bar{\alpha}  d(-\bar{\beta}) + \bar{\beta}  d\bar{\alpha} \\
-\beta  d\alpha + \alpha  d\beta &
-\beta  d(-\bar{\beta}) + \alpha  d\bar{\alpha}
\end{pmatrix}.
$$

Using the constraint $\alpha  d\bar{\alpha} + \bar{\alpha}  d\alpha + \beta  d\bar{\beta} + \bar{\beta}  d\beta = 0$, one verifies that $\varTheta$ is traceless and skew-Hermitian: $\varTheta \in \Omega^1(G; \mathfrak{su}(2))$.

**Flatness.** The curvature of the Maurer--Cartan form is $F = d\varTheta + \varTheta \wedge \varTheta$. The **Maurer--Cartan equation** states that $F = 0$ identically. This follows from $d(g^{-1}) = -g^{-1} (dg)  g^{-1}$:

$$
d\varTheta = d(g^{-1} dg) = d(g^{-1}) \wedge dg
= -g^{-1} dg \wedge g^{-1} dg = -\varTheta \wedge \varTheta,
$$

so $F = d\varTheta + \varTheta \wedge \varTheta = 0$. The Maurer--Cartan form is a **flat** connection.

**Parallel transport.** A section $s$ of the trivial bundle with fibre $\mathbb{C}^2$ along a path $g(t)$ is parallel when $s' + g^{-1} g'\, s = 0$. Multiplying by $g$ turns this into $(g s)' = 0$. So $s$ is parallel exactly when $g s$ is constant, and the columns of $g^{-1}$ form a parallel frame on the whole group. The transport along a path from $x$ to $y$ is therefore multiplication by $y^{-1} x$. It depends only on the end points, and it is trivial around every loop.

**Categorical interpretation.** The maps $\rho_V(y^{-1} x)$, for all representations $V$ of $\mathrm{SU}(2)$, form a monoidal natural automorphism of the forgetful functor. It is the element $y^{-1} x$ of the [Tannaka dual](#ex:tannaka-dual-su2), and it is the identity only for $x = y$.

The form $\varTheta$, its trace, its left invariance and the equation $F = 0$ are algebraic: they hold for the coordinate algebra of $\mathrm{SL}_2$ over every commutative ring. So does the statement on parallel sections, with a derivation in place of $d/dt$. The form is skew-Hermitian for the involution $g^* = g^{-1}$.
