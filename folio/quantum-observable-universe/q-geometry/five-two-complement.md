**The complement of the knot $5_2$**

*The knot.* Let $K \subset S^3$ be the knot $5_2$, drawn from its standard diagram: the alternating diagram with five crossings and the planar-diagram code
$$
  X[1,4,2,5]\;\, X[3,8,4,9]\;\, X[5,10,6,1]\;\, X[9,6,10,7]\;\, X[7,2,8,3] .
$$
"Drawn" means that $K$ runs along the diagram and that two strands make a half twist at each crossing. The choice between $5_2$ and its mirror image does not matter here, since their complements are homeomorphic.

*The three tetrahedra.* Let $T_0$, $T_1$ and $T_2$ be tetrahedra with the vertices $0, 1, 2, 3$. Glue their twelve faces in pairs by the affine maps that take the vertices in the given order:

| face | is glued to the face |
|---|---|
| $(1, 2, 3)$ of $T_0$ | $(2, 1, 3)$ of $T_1$ |
| $(0, 2, 3)$ of $T_0$ | $(2, 0, 3)$ of $T_1$ |
| $(0, 1, 3)$ of $T_0$ | $(1, 0, 3)$ of $T_2$ |
| $(0, 1, 2)$ of $T_0$ | $(0, 2, 1)$ of $T_2$ |
| $(0, 1, 3)$ of $T_1$ | $(1, 3, 2)$ of $T_2$ |
| $(0, 1, 2)$ of $T_1$ | $(0, 3, 2)$ of $T_2$ |

Let $X$ be the glued space without the vertices, and let $y$ be the root of $X^3 - 2X^2 + 3X - 1$ with $\operatorname{Im} y > 0$.

1. *(three tetrahedra) $S^3 \setminus K$ is homeomorphic to $X$.*
2. *(the hyperbolic structure) $X$ has a complete hyperbolic structure of finite volume in which $T_0$, $T_1$ and $T_2$ are ideal tetrahedra of the shape $y$. Their volumes add up to the [volume constant](#prop:five-two-volume-constant)*
$$
  \mathrm{V}_{5_2} = 3\,D(y) = 2.8281\ldots
$$
3. *(Riley's group) Let $\Gamma \subset \mathrm{SL}(2, \mathbb{C})$ be the image of [Riley's representation](#prop:ideal-gluing-presentation) of the $5_2$ knot group. There is a quotient map $\mathbb{H}^3 \to S^3 \setminus K$ whose fibres are the orbits of $\Gamma$. The volume of $\mathbb{H}^3/\Gamma$ is $\mathrm{V}_{5_2}$.*

The representation is due to Riley \cite{riley1972}, and the method of gluing ideal tetrahedra to Thurston \cite{thurston1978}. The gluing is that of the manifold `m015` in the census of SnapPy \cite{culler2024}. Here $\mathrm{Vol}(5_2)$ is the volume in items 2 and 3.
