> *General Volume 1 foundation:* The $\mathrm{SL}(2, \mathbb{Z}[i])$ two-octahedron tiling of the Borromean complement and volume $8G$ are proved in Volume 1 ([Borromean two-octahedron tiling](#meqou-geometry-and-mass:prop:borromean-ideal-octahedra-volume)).

The Borromean rings are the closure of the braid $\beta = (\sigma_0\sigma_1^{-1})^3$. By Artin's theorem, which is proved in Lean as `nonempty_fundamentalGroup_equiv_borromean`, the group of their complement has one generator $x_j$ for each strand and the relations $\beta(x_j) = x_j$, where $\beta$ acts on the free group on $x_0, x_1, x_2$ by [Artin's automorphisms](#meqou-foundations:prop:artin-faithful-action).

*Let*

$$
A = \begin{pmatrix} 2 & -i \\ -i & 0 \end{pmatrix}, \qquad
B = \begin{pmatrix} 1-i & i \\ -i & 1+i \end{pmatrix}, \qquad
C = \begin{pmatrix} 1 & -2 \\ 0 & 1 \end{pmatrix}
$$

*in $\mathrm{SL}(2, \mathbb{Z}[i])$. Then:*

1. *the braid $\beta$ fixes the triple $(A, B, C)$, so $x_0 \mapsto A$, $x_1 \mapsto B$, $x_2 \mapsto C$ is a representation of the Borromean group in $\mathrm{SL}(2, \mathbb{C})$, and it is injective; let $\Gamma$ be its image;*
2. *the ideal octahedron with vertices $\infty, 0, 1, 1+i, i, \tfrac{1+i}{2}$ and its translate by $-1$ together form a fundamental domain of $\Gamma$ in $\mathbb{H}^3$, up to a set of volume zero. Cut along the axis from $\infty$, each is four ideal tetrahedra of shape $i$;*
3. *the hyperbolic volume of $\mathbb{H}^3/\Gamma$ is*

$$
\mathrm{Vol}(\mathbb{H}^3/\Gamma) \;=\; 8\,D(i) \;=\; 8\,\mathrm{Cl}_2(\pi/2) \;=\; 8G ,
$$

*where $D$ is the Bloch--Wigner function and $G$ is Catalan's constant.*

The decomposition of the complement into two regular ideal octahedra is Thurston's \cite[§3.4]{thurston1978}. Since the representation is injective, $\Gamma$ is the Borromean group itself and not a proper quotient of it. The quotient $\mathbb{H}^3/\Gamma$ is [homeomorphic to the complement of the rings](#thm:borromean-complement); items 1 to 3 do not use this.
