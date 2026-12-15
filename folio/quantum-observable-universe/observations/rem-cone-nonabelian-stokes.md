The [cone identity](#rem:hbar-square-cone-jackson) telescopes a mixed second difference over a square. This remark places it inside the discrete non-abelian Stokes theorem, so that what is special about it, the commutativity of its links, is visible.

**Lattice connections.** Let $G$ be a group. A lattice connection on $\mathbb{N}^{2}$ assigns a horizontal link $u_{a,b} \in G$ from $(a,b)$ to $(a+1,b)$ and a vertical link $v_{a,b} \in G$ from $(a,b)$ to $(a,b+1)$. The curvature of the plaquette at $(a,b)$ is the holonomy around it,

$$
  \kappa_{a,b} = u_{a,b}\, v_{a+1,b}\, u_{a,b+1}^{-1}\, v_{a,b}^{-1} .
$$

Write $B_b(a) = u_{0,b} \cdots u_{a-1,b}$ for the ordered holonomy along row $b$ and $C_a(b) = v_{a,0} \cdots v_{a,b-1}$ for the ordered holonomy up column $a$.

**Non-abelian Stokes on a square.** For every $N$ and $M$,

$$
  B_0(N)\, C_N(M) = K_{N,M}\; C_0(M)\, B_M(N),
$$

where $K_{N,M}$ is the ordered product of the plaquette curvatures, each transported to the base point: first along row $b$ by $B_b(a)$, then down the left edge by $C_0(b)$. The proof moves one plaquette at a time. The relation $u_{a,b} v_{a+1,b} = \kappa_{a,b}\, v_{a,b}\, u_{a,b+1}$ pushes the path across the plaquette, and the conjugation by the path already travelled is what makes the product ordered. Equivalently, $K_{N,M}$ is the holonomy around the boundary of the square. This is the discrete form of Yekutieli's non-abelian Stokes theorem in dimension two, for the crossed module $(G, G, \mathrm{Ad})$ \cite{yekutieli2015}.

**The abelian case and the correction.** If $G$ is commutative, every transport acts trivially and $K_{N,M} = \prod_{a<N,\, b<M} \kappa_{a,b}$. For a general $G$ the same equality holds in the abelianisation $G/[G,G]$. So the difference between the non-abelian holonomy and the plain product of curvatures always lies in the commutator subgroup, and it is trivial when the links commute.

**The cone identity is the scalar case.** Take $G$ an additive group and the connection $u_{a,b} = g(a,b) - g(a+1,b)$, $v_{a,b} = 0$. Its curvature is the mixed second difference $g(a,b) - g(a+1,b) - g(a,b+1) + g(a+1,b+1)$, and the abelian theorem gives

$$
  \sum_{b<K} \sum_{a<N} \bigl(g(a,b) - g(a+1,b) - g(a,b+1) + g(a+1,b+1)\bigr) = g(0,0) - g(N,0) - g(0,K) + g(N,K).
$$

With $g(a,b) = F(p^{a+b})$ and $K = N$ the summand is $(\Delta_p^{2} F)(p^{a+b})$, and the right side is $F(1) - 2F(p^{N}) + F(p^{2N})$: the finite cone identity. Its links are scalars, so its commutator correction is zero.
