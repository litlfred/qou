A connection $A$ says which directions in $E$ are horizontal. What is left of a jet after the horizontal part is removed is linear, and what is left of a bracket is a derivative. The only thing to check is that these remainders are linear over functions.

**Jets.** A jet of a section at $x \in B$ with value $e$ is a linear map $\sigma \colon T_xB \to T_eE$ with $d\pi \circ \sigma = \mathrm{id}$. The horizontal lift is one such map, and two of them differ by a linear map $T_xB \to V_e$. The difference between $\sigma$ and the horizontal lift is $v \circ \sigma$. So $\sigma \mapsto v \circ \sigma$ is a bijection onto $T^*_xB \otimes V_e$, and it depends smoothly on $e$. This is part 1.

**The vertical connection.** For a vector field $X$ on $E$ and a vertical field $W$ put
$$
\nabla^V_X W = \nabla^F_{vX} W + v[X - vX, W] ,
$$
where $\nabla^F$ is the Levi-Civita connection of the fibres.

- *Leibniz rule.* The first term contributes $(vX)(a)\, W$ to $\nabla^V_X (aW)$, and the second contributes $(X - vX)(a)\, W$. Together they are $X(a)\, W$.
- *Linearity in $X$.* For a horizontal field $Y$ we have $[aY, W] = a[Y, W] - W(a)\, Y$. Since $vY = 0$, the projection removes the last term, and $v[aY, W] = a\, v[Y, W]$. For a field $Y$ that is not horizontal this fails, which is why the vertical part of $X$ is treated separately.

So $\nabla^V$ is a covariant derivative with the values asked for in part 2. It is the only one, because vertical fields and horizontal lifts of fields on $B$ together span all fields over the functions on $E$.

**The metric.** The vector fields $X$ along which $\nabla^V$ preserves $g_V$ are closed under sums and under products with functions, because both sides of $X\, g_V(W, W') = g_V(\nabla^V_X W, W') + g_V(W, \nabla^V_X W')$ are linear in $X$. So it is enough to test vertical fields and horizontal lifts.

- *Vertical fields.* The Levi-Civita connection of each fibre preserves its metric.
- *Horizontal lifts.* The flow of the lift $X$ of a field on $B$ is parallel transport for $A$. It maps fibres to fibres, and in the frames of $E$ given by $P$ it acts by elements of $G$, which are isometries of $g_F$. The derivative of $g_V$ along this flow is therefore $0$. Since the flow maps fibres to fibres, $[X, W]$ is vertical for vertical $W$. So this says $X\, g_V(W, W') = g_V([X, W], W') + g_V(W, [X, W'])$, which is the claim for $X$.

Since the horizontal lifts preserve $g_V$, this is the connection on the vertical bundle that Bismut uses for families of Dirac operators \cite{bismut1986}.

**The frames.** The Levi-Civita connection of $g_B$ preserves $g_B^{-1}$ on $T^*B$, and its pull-back to $E$ does the same. The tensor product of two connections that preserve metrics preserves the product metric, and a connection that preserves a metric is the same thing as a connection on the orthonormal frames \cite{kobayashi1963}. Both steps are carried out in [the proof for vector bundles](#prf:jet-prolongation-C). This is part 3.

**The fibre.** The orthonormal frames of a real bundle of rank $r$ have fibre $\mathrm{O}(r)$, of dimension $r(r-1)/2$. This is at most $1$ for $r \le 2$ and at least $3$ for $r \ge 3$. The projective line $\mathbb{P}^1(\mathbb{C})$ has real dimension $2$. ∎
