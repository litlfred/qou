Glue two ideal tetrahedra with shapes $z_0, z_1$ as in the [figure-eight complement](#thm:figure-eight-complement). In Thurston's labelling \cite{thurston1978}, the edge equation is $z_0 z_1 (1 - z_0)(1 - z_1) = 1$, and a meridian of the knot acts on the cusp as a similarity with the factor $z_0 (1 - z_1)$, its *holonomy*. The complete hyperbolic structure is the one where this factor is $1$. Now let it be a number $q > 0$:

$$
  z_0 z_1 (1 - z_0)(1 - z_1) = 1, \qquad z_0 (1 - z_1) = q .
$$

1. *(the pair) If $q^2 - 3q + 1 < 0$, there is exactly one solution with $\operatorname{Im} z_1 > 0$. For it, $\operatorname{Im} z_0 > 0$ too, and*
$$
  |z_0|^2 = q, \qquad |z_1|^2 = q^{-1} .
$$
*The dihedral angles around each of the two edges add up to $2\pi$.*
2. *(the regular point) For $q = 1$ every solution has $z_0 = z_1$ and $z_1^2 - z_1 + 1 = 0$: both tetrahedra are regular.*
3. *(the flat point) If $q^2 - 3q + 1 = 0$, every solution is real: both tetrahedra are flat.*

**The range of $q$.** The roots of $q^2 - 3q + 1$ are $\varphi^{2}$ and $\varphi^{-2}$, where $\varphi = (1 + \sqrt 5)/2$. So the family starts at the regular pair for $q = 1$, one tetrahedron is stretched while the other shrinks, and both become flat at $q = \varphi^2$. In between, the two tetrahedra [fit together to a hyperbolic structure](#prop:gluing-criterion), which is complete only at $q = 1$.

**The letter $q$.** This is a known deformation of the figure-eight complement. Thurston describes it by the holonomy of the meridian and the longitude, and Murakami \cite{murakami-h2010} by $u = \log\bigl(z_0(1 - z_1)\bigr)$, which he relates to the growth of the colored Jones polynomial at parameters near a root of unity; the general theory is that of Neumann and Zagier \cite{neumann-zagier1985}. Here $u = \log q$ is real. That the scaling factor is called $q$ is a choice of parameter. It is not derived that this $q$ is the $q$ of the braid algebra.

**Compared with the ideal $q$-tetrahedron.** The shape $z_1$ has the same absolute value as the shape of the [ideal $q$-tetrahedron](#def:ideal-q-tetrahedron), and $z_0$ the same as that of its mirror image. The arguments are different for $q \neq 1$, as they must be, because [two ideal $q$-tetrahedra do not fit](#thm:ideal-q-tetrahedron-figure-eight).
