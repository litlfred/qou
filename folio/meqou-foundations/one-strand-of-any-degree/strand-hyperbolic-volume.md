The volume form is a map and the size $[k]$ is an element of the ring. The hyperbolic volume of a knot complement is a third thing, and no single strand has one. It arises in four steps. The first and the third are algebra, the second is a limit, and the last is geometry.

**1. A row of exterior states is a product.** Leave out the scale and add up the sizes of $\Lambda^i Y$ with signs and a variable $t$. The result is
$$
  \sum_{i=0}^{k} (-t)^i \begin{bmatrix} k \\ i \end{bmatrix} = \prod_{j=0}^{k-1} \bigl(1 - t\, q^{\,k-1-2j}\bigr) .
$$
This is the $q$-binomial theorem. The series of the symmetric powers is the inverse of this product, as the [Koszul pair](#prop:koszul-dirac) predicts. As a series in $t$ and $q$, and after a shift of $t$, the product is a quotient of two infinite products $\prod_{j \ge 0} (1 - x\, q^{2j})$. Each of these is a quantum dilogarithm.

**2. Many colours.** Take a strand with two states, replace it by its symmetric power $S^{N-1} Y$, which has $N$ states, and close the knot with that. At an $N$-th root of unity $\zeta$ the normalised value of the figure-eight knot is a sum of products of the same kind, $\sum_m \prod_{j \le m} (1 - \zeta^j)(1 - \zeta^{-j})$. Kashaev's conjecture says that for a hyperbolic knot the growth rate of these values is the hyperbolic volume. It is [a theorem for the figure-eight knot and the Borromean rings](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture), and [for torus knots the rate is zero](#meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero). In general it is open.

**3. The saddle.** Ask where two neighbouring terms of the sum agree to leading order. For the figure-eight knot [this is the equation $(1 - X)(1 - X^{-1}) = 1$](#prop:pre-archimedean-figure-eight-bloch-class), which is the same as $X^2 - X + 1 = 0$. A solution is a shape: a unit $X$ for which $1 - X$ is also a unit. This makes sense over any commutative ring. The equations of a gluing say that certain products of integer powers of the shapes $X$ and of $1 - X$ are $1$, so they are a homomorphism from the group of equations to the group of exponents, and no matrix has to be chosen. The shapes give a class in the Bloch group. For the figure-eight knot it is $2[X]$.

**4. Geometry.** Over the complex numbers, suppose that the complement of the knot has a complete hyperbolic structure in which the tetrahedra of the gluing are ideal. For the figure-eight knot, completeness forces the equations along the edges and at the cusp. So both shapes are $e^{i\pi/3}$, and the hyperbolic volume is the value of the Bloch class under the Bloch–Wigner function.

**Meaning.** The products come from the strand. Three things do not: the knot, the limit of many colours, and the choice of a solution of the saddle equation. For this reason the mass of a closed braid and its hyperbolic volume are different readings of the braid.
