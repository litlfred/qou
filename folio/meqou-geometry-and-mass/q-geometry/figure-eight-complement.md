**The complement of the figure-eight knot**

*The knot.* Let $K \subset S^3$ be the figure-eight knot, drawn from its standard diagram: the alternating diagram with four crossings and the planar-diagram code
$$
  X[4,2,5,1]\;\, X[8,6,1,5]\;\, X[6,3,7,4]\;\, X[2,7,3,8] .
$$
"Drawn" means that $K$ runs along the diagram and that two strands make a half twist at each crossing.

*The two tetrahedra.* Let $T_0$ and $T_1$ be tetrahedra with the vertices $0, 1, 2, 3$. Glue the four faces of $T_0$ to those of $T_1$ by the affine maps that take the vertices in the given order:

| face of $T_0$ | is glued to the face of $T_1$ |
|---|---|
| $(1, 2, 3)$ | $(3, 1, 0)$ |
| $(0, 2, 3)$ | $(1, 2, 3)$ |
| $(0, 1, 3)$ | $(1, 2, 0)$ |
| $(0, 1, 2)$ | $(0, 3, 2)$ |

Let $X$ be the glued space without the vertices.

1. *(two tetrahedra) $S^3 \setminus K$ is homeomorphic to $X$.*
2. *(the hyperbolic structure) $X$ has a complete hyperbolic structure of finite volume in which $T_0$ and $T_1$ are regular ideal tetrahedra: all their dihedral angles are $\pi/3$. Their volumes add up to*
$$
  2\,v_3 = 2\,\mathrm{Cl}_2(\pi/3) = 2.0298\ldots
$$
3. *(Riley's group) Let $\Gamma \subset \mathrm{SL}(2, \mathbb{C})$ be the image of [Riley's representation](#prop:ideal-gluing-presentation) of the figure-eight knot group. There is a quotient map $\mathbb{H}^3 \to S^3 \setminus K$ whose fibres are the orbits of $\Gamma$. The volume of $\mathbb{H}^3/\Gamma$ is $2\,\mathrm{Cl}_2(\pi/3)$.*

The parabolic representation is due to Riley \cite{riley1972} and its discreteness, hence the hyperbolic structure, to Riley \cite{riley1975}, and the two tetrahedra to Thurston \cite{thurston1978}. In the paper $\mathrm{Vol}(4_1)$ is the volume in items 2 and 3.
