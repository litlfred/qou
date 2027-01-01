**Scope.** This proof covers the italic claim: the shapes $z_0 = -1$ and $z_1 = 2$ satisfy both edge equations of the two-tetrahedron triangulation, both shapes are real, the total volume is $0$, and the glued space is not hyperbolic. The gluing equations here are the edge equations, as defined at the start of the statement. The table of other torus knots is a separate computation and is not covered by this proof.

The idea is that the edge equations use only the multiplicative structure of the shape parameters. A real shape $z \notin \{0,1\}$ has well-defined edge parameters
$$
z' = \frac{1}{1-z}, \qquad z'' = 1 - \frac{1}{z},
$$
so nothing prevents the equations from being satisfied by real numbers. Volume, on the other hand, is a sum of Lobachevsky functions of the arguments of these parameters, and real numbers have argument $0$ or $\pi$. So a real solution is a genuine solution of the equations and has volume zero at the same time.

**The edges.** The edge $01$ of $T_0$ leaves through the face $013$ to the edge $01$ of $T_1$, and from there through the face paired with $023$ to the edge $02$ of $T_0$. Going on in this way, the ten edges other than $23$ of $T_0$ and $13$ of $T_1$ form one class, and
$23$ and $13$ form the other. Let $z$ stand at the edges $01$, $23$, let $z'$ stand at $02$, $13$, and let $z''$ stand at $03$, $12$. Then the exponents of $(z_0, z_0', z_0''; z_1, z_1', z_1'')$ are $(1,2,2;\,2,1,2)$ at the first class, edge $0$, and $(1,0,0;\,0,1,0)$ at the second, edge $1$.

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

**The glued space is not hyperbolic.** Suppose that $q \colon H^3 \to X$ is a covering whose fibres are the orbits of the isometries over $X$. An ideal tetrahedron is a simplex without its vertices, so it is convex, and $T_0$, $T_1$ lift to maps $s_0, s_1$ into $H^3$. The lift $s_1$ can be chosen so that it agrees with $s_0$
at one point of the first pairing. For each pairing there is one isometry over $X$ that takes $s_0$ to $s_1$ on the whole face, because two lifts of a connected set that agree at one point are equal.

- *These four isometries generate the group $\Gamma$ of all isometries over $X$.* Let $\Gamma'$ be the group they generate. Taking $s_0$ and $s_1$ modulo $\Gamma'$ gives a continuous map $\sigma \colon X \to H^3/\Gamma'$. The map $\sigma \circ q$ lifts to a map $g \colon H^3 \to H^3$ over $X$ that fixes a point, so $g$ is the identity and
  $\sigma \circ q$ is the projection $H^3 \to H^3/\Gamma'$. If $f$ is an isometry over $X$, then $q \circ f = q$, so $f(y)$ and $y$ have the same image in $H^3/\Gamma'$. So $f$ agrees with an element of $\Gamma'$ at $y$, and is equal to it.
- *The relations.* The first isometry is $1$ by the choice of $s_1$. So $s_0(23) = s_1(13)$, $s_0(13) = s_1(23)$ and $s_0(12) = s_1(12)$, where $s_i(ab)$ is the image of the midpoint of the edge $ab$. The second pairing takes $s_0(23)$ to $s_1(13) = s_0(23)$, so its isometry has a fixed point and is $1$ as well. This gives $s_0(02) = s_1(01)$ and $s_0(03) = s_1(03)$. Let $a$ and $b$ belong to the pairings
  $013 \to 012$ and $012 \to 320$, and let $u = s_0(01)$. Then $a u = s_0(02)$, $b a u = s_0(03)$ and $a b a u = s_1(02)$, while $b u = s_0(13)$, $a b u = s_0(12)$ and $b a b u = s_1(02)$. So $a b a$ and $b a b$ agree at $u$, and $a b a = b a b$.

Let $\Delta = a b a$. Then $\Delta a = b \Delta$ and $\Delta b = a \Delta$, so $\Delta^2$ is in the centre of $\Gamma$. If $\Delta^2 \neq 1$, then $X$ has no complete hyperbolic structure of finite volume, by [the statement on groups with a centre](#prop:torus-links-not-hyperbolic) for $E = H^3$. Suppose that $\Delta^2 = 1$. By Steps 2 and 3 of the proof of that statement, an
element of $\Gamma$ whose square is $1$ is $1$, and if $\gamma$ has finite order, then $\gamma^2$ is neither a translation nor a dilation and has a fixed point, so $\gamma^2 = 1$. So $\Gamma$ has no elements of finite order except $1$. So $\Delta = 1$. From $\Delta a = b \Delta$ follows $a = b$, then $a^3 = 1$ and $a = 1$. So $\Gamma$ is trivial and $q$ is injective. A set that covers $X$ is then all of $H^3$, whose volume is infinite.

**Conclusion.** The space $X$ is not hyperbolic, yet it carries an exact, rational solution of its edge equations. So solvability of the edge equations cannot imply hyperbolicity. The condition that fails is positivity. A geometric solution needs $\operatorname{Im} z_i > 0$, so that the arguments of $z, z', z''$ are the three dihedral angles of a genuine ideal tetrahedron, summing to $\pi$. Here they are $\pi, 0, 0$ for $z_0$ and $0, \pi, 0$ for $z_1$. ∎
