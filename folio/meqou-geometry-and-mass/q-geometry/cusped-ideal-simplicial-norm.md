This is the counterpart of [the theorem of Gromov and Thurston](#thm:gromov-thurston-volume) for hyperbolic 3-manifolds with cusps, such as complements of hyperbolic links. The simplices are ideal tetrahedra with vertices at the cusps, so each chain is a finite combinatorial object. Ideal simplices are used in the same way, for manifolds with boundary, in \cite{frigerio-moraschini2021}.

**The manifold.** Let a group $\Gamma$ act on $\mathbb{H}^3$, each element acting as some element of $\mathrm{SL}_2(\mathbb{C})$. Suppose that the action is free and that for each $r$ only finitely many elements move a base point by at most $r$. Let $S$ be a set of *cusps* on which $\Gamma$ acts. Each cusp $c$ has an ideal point $p_c \in \mathbb{C} \cup \{\infty\}$ and an open horoball $H_c$ centred at $p_c$. Suppose that

- $\gamma H_c = H_{\gamma c}$ for $\gamma \in \Gamma$, and $H_c \cap H_{c'} = \emptyset$ for $c \ne c'$,
- there is a compact set $A \subset \mathbb{H}^3$ such that each point outside all horoballs is moved into $A$ by an element of $\Gamma$.

By the thick–thin decomposition \cite{thurston1978}, every complete orientable hyperbolic 3-manifold $\Gamma \backslash \mathbb{H}^3$ of finite volume is of this form.

**The norm.** Let $C_n$ be the real vector space with the $(n+1)$-tuples of cusps as a basis, and $\partial \colon C_n \to C_{n-1}$ the alternating sum of the tuples with one entry left out. Let $R_n \subseteq C_n$ be the span of the tuples with a repeated entry, of the differences $\gamma s - s$ for $\gamma \in \Gamma$, and of the differences $s \circ \pi - \operatorname{sgn}(\pi)\, s$ for permutations $\pi$. A *cycle* is a chain $z \in C_3$ with $\partial z \in R_2$, and its norm is
$$
\lVert z \rVert \;=\; \inf \Bigl\{ \sum_s \lvert a_s \rvert \;:\; \sum_s a_s s \,\in\, z + R_3 + \partial C_4 \Bigr\} .
$$

**The volume.** For a 4-tuple $s$ of cusps let $\operatorname{vol}(s)$ be the signed volume of the ideal tetrahedron with vertices $p_{s_0}, \dots, p_{s_3}$, positive if the vertices are positively oriented and zero if two of them coincide. Extend $\operatorname{vol}$ linearly to $C_3$.

Then every cycle $z$ satisfies
$$
\lVert z \rVert \;=\; \frac{\lvert \operatorname{vol}(z) \rvert}{v_3} , \qquad v_3 = \operatorname{Cl}_2(\pi/3) ,
$$
where $v_3$ is the volume of the regular ideal tetrahedron.

In particular, let $M = \Gamma \backslash \mathbb{H}^3$ have an ideal triangulation: finitely many positively oriented ideal tetrahedra with vertices at cusps that overlap only in sets of measure zero, whose union is a fundamental domain for $\Gamma$, and whose sum $z$ is a cycle. Then $\operatorname{Vol}(M) = v_3 \lVert z \rVert$.
