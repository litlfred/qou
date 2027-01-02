**The complement of the Borromean rings**

*The link.* Let $L \subset S^3$ be the closure of the braid $(\sigma_0\sigma_1^{-1})^3$, drawn as three closed polygons.

*The two octahedra.* Let $O$ and $O'$ be octahedra, each with the vertices $\pm e_0, \pm e_1, \pm e_2$, where $e_j$ and $-e_j$ are opposite. A choice of three signs $\varepsilon = (\varepsilon_0, \varepsilon_1, \varepsilon_2)$ gives a face of each. Read the indices modulo $3$. For each of the eight choices, glue the face $\varepsilon$ of $O$ to the face $\varepsilon$ of $O'$ by the affine map that takes
$$
  \varepsilon_j e_j \text{ of } O \quad\text{to}\quad \varepsilon_{j+1} e_{j+1} \text{ of } O' \qquad (j = 0, 1, 2).
$$
Let $X$ be the glued space without the vertices.

1. *(the rings) A homeomorphism of $\mathbb{R}^3$ carries $L$ to the three rhombi*
$$
  R_i = \{\, x_i = 0,\; 4|x_{i+1}| + |x_{i+2}| = 2 \,\}, \qquad i = 0, 1, 2 .
$$
2. *(two octahedra) $S^3 \setminus L$ is homeomorphic to $X$.*
3. *(the hyperbolic structure) $X$ has a complete hyperbolic structure of finite volume in which $O$ and $O'$ are regular ideal octahedra. Cut along an axis, each is four ideal tetrahedra of the shape $i$. The volumes add up to*
$$
  8\,D(i) = 8G = 7.3277\ldots,
$$
*where $G$ is Catalan's constant.*
4. *(the group) Let $\Gamma \subset \mathrm{SL}(2, \mathbb{Z}[i])$ be the image of the Borromean group under [its faithful representation](#meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume). There is a quotient map $\mathbb{H}^3 \to S^3 \setminus L$ whose fibres are the orbits of $\Gamma$. The volume of $\mathbb{H}^3/\Gamma$ is $8G$.*

The two octahedra are due to Thurston \cite[§3.4]{thurston1978}. In the paper $\mathrm{Vol}(\mathcal{B}_3)$ is the volume in items 3 and 4.
