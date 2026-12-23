**Scope.** This proof checks the italic claim for the trefoil: the shapes $z_0 = -1$ and $z_1 = 2$ satisfy both edge equations of the two-tetrahedron triangulation, both shapes are real, and the total volume is $0$. Two facts are cited rather than proved. The first is that this triangulation, with the edge-exponent rows below, triangulates the trefoil complement. The second is that the trefoil complement is Seifert fibred and so carries no hyperbolic structure \cite{thurston1978}. The gluing equations here are the edge equations, as defined at the start of the statement. The table of other torus knots is a separate computation and is not covered by this proof.

The idea is that the edge equations use only the multiplicative structure of the shape parameters. A real shape $z \notin \{0,1\}$ has well-defined edge parameters
$$
z' = \frac{1}{1-z}, \qquad z'' = 1 - \frac{1}{z},
$$
so nothing prevents the equations from being satisfied by real numbers. Volume, on the other hand, is a sum of Lobachevsky functions of the arguments of these parameters, and real numbers have argument $0$ or $\pi$. So a real solution is a genuine solution of the equations and has volume zero at the same time.

**The edge parameters.** For $z_0 = -1$, the edge parameters are $z_0' = \tfrac12$ and $z_0'' = 2$. For $z_1 = 2$, they are $z_1' = -1$ and $z_1'' = \tfrac12$. Neither shape is $0$ or $1$, so all six values are defined. In each tetrahedron the product $z z' z''$ is $-1$, as it must be for any shape.

**Edge equation 1.** Its exponent row is $(1,0,0;\,0,1,0)$, so the equation is
$$
z_0\, z_1' = (-1)(-1) = 1 .
$$

**Edge equation 0.** Its exponent row is $(1,2,2;\,2,1,2)$, so the equation is
$$
z_0\,(z_0')^2(z_0'')^2\cdot z_1^2\, z_1'\,(z_1'')^2 = (-1)\cdot\tfrac14\cdot 4\cdot 4\cdot(-1)\cdot\tfrac14 = 1 .
$$
This second check is not independent of the first. Adding the two exponent rows gives $(2,2,2;\,2,2,2)$, because each of the $6$ edges of each tetrahedron is identified to exactly one edge class. So the product of the two left-hand sides is $(z_0z_0'z_0'')^2(z_1z_1'z_1'')^2 = (-1)^2(-1)^2 = 1$ for any shapes at all. Once edge equation 1 holds, edge equation 0 follows. With two tetrahedra and two edges, this is the usual redundancy of the edge equations: their product is always $1$ \cite{neumann-zagier1985}.

**Flatness and volume.** Both shapes are real, so both tetrahedra are flat. By [the vanishing theorem for flat tetrahedra](#thm:flat-tetrahedron-zero-volume), each contributes $D(z_i) = 0$. That theorem holds for every real shape, and this matters here because $-1$ and $2$ both lie outside $(0,1)$. Volume is additive over the tetrahedra, so the total is $D(-1) + D(2) = 0$.

**Conclusion.** The trefoil complement is not hyperbolic, yet it carries an exact, rational solution of its edge equations. So solvability of the edge equations cannot imply hyperbolicity. The condition that fails is positivity. A geometric solution needs $\operatorname{Im} z_i > 0$, so that the arguments of $z, z', z''$ are the three dihedral angles of a genuine ideal tetrahedron, summing to $\pi$. Here they are $\pi, 0, 0$ for $z_0$ and $0, \pi, 0$ for $z_1$. ∎
