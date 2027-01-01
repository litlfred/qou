The volume form is a map and the size $[k]$ is an element of the ring. The hyperbolic volume of a knot complement is a third thing, and no single strand has one. It arises in four steps. The first and the third are algebra. The second is algebra at every level $N$, and only the growth with $N$ is a limit. The last is geometry.

**1. A row of exterior states is a product.** Leave out the scale and add up the sizes of $\Lambda^i Y$ with signs and a variable $t$. The result is
$$
  \sum_{i=0}^{k} (-t)^i \begin{bmatrix} k \\ i \end{bmatrix} = \prod_{j=0}^{k-1} \bigl(1 - t\, q^{\,k-1-2j}\bigr) .
$$
This is the $q$-binomial theorem. The series of the symmetric powers is the inverse of this product, as the [Koszul pair](#prop:koszul-dirac) predicts. For a fixed degree $k$ the product is finite, and no dilogarithm appears. If the degree grows, and the weights are taken to be $1, q, q^2, \dots$, the symmetric series becomes $\prod_{j \ge 0} (1 - q^{j} t)^{-1}$, which is the quantum dilogarithm. The classical dilogarithm $\sum_m t^m / m^2$ is what remains of its logarithm at $q = 1$, after multiplication by $1 - q$. This is a statement about the coefficients, and no limit is needed.

**2. Many colours.** A colour of a strand is an irreducible object built from its copies. For a strand of degree $k$ it has one number for each of the bound states $\Lambda^1 Y, \dots, \Lambda^{k-1} Y$. So a strand of degree two has one colour for each number of states $N$, the symmetric power $S^{N-1} Y$. Close the figure-eight knot with this colour. With $\{m\} = v^m - v^{-m}$ and $q = v^2$, the normalised value is
$$
  \sum_{n \ge 0}\, \prod_{j=1}^{n} \{N - j\}\{N + j\} .
$$
Each factor comes from the exterior states of $Y$ itself. When $Y$ is linked with the colour, its loop has the value $v^{N} + v^{-N}$, and the row of its exterior states is $\chi(x) = 1 - x\,(v^{N} + v^{-N}) + x^2$. Then
$$
  \chi(v^j)\, \chi(-v^j) = -v^{2j}\, \{N - j\}\{N + j\} .
$$
This product is forced. Since $\chi(x) = (1 - x\, v^{N})(1 - x\, v^{-N})$, the row at $x = v^j$ is zero on the colour with $j$ states, and the product over $j \le n$ is the only monic polynomial of degree $n$ in $v^{2N} + v^{-2N}$ that is zero on the colours with $1, \dots, n$ states, if the differences of these values are units.

[Every knot has a value of this form](#meqou-geometry-and-mass:thm:knot-habiro-cyclotomic-expansion), $\sum_n a_n \prod_{j \le n} \{N - j\}\{N + j\}$ with unique coefficients $a_n$. So the products belong to the strand, and the knot enters only through the $a_n$. For the figure-eight knot all $a_n$ are $1$. If $q$ is an $N$-th root of unity $\zeta$, the value of the figure-eight knot becomes Kashaev's sum $\sum_n \prod_{j \le n} (1 - \zeta^j)(1 - \zeta^{-j})$. Kashaev's conjecture says that for a hyperbolic knot the growth rate of these values is the hyperbolic volume. It is [a theorem for the figure-eight knot and the Borromean rings](#meqou-geometry-and-mass:thm:figure-eight-borromean-volume-conjecture), [for the knot $5_2$](#meqou-standard-model:thm:volume-conjecture-five-two) and for the Whitehead link \cite{vanderveen2008}, and [for torus knots the rate is zero](#meqou-geometry-and-mass:thm:torus-knot-kashaev-volume-zero). For hyperbolic knots in general it is open.

**3. The saddle.** Ask where two neighbouring terms of the sum agree to leading order. For the figure-eight knot [this is the equation $(1 - X)(1 - X^{-1}) = 1$](#prop:pre-archimedean-figure-eight-bloch-class), which is the same as $X^2 - X + 1 = 0$. A solution is a shape: a unit $X$ for which $1 - X$ is also a unit. This makes sense over any commutative ring. The equations of a gluing say that certain products of integer powers of the shapes $X$ and of $1 - X$ are $1$, so they are a homomorphism from the group of equations to the group of exponents, and no matrix has to be chosen. The shapes give a class in the Bloch group. For the figure-eight knot it is $2[X]$.

**4. Geometry.** Over the complex numbers, suppose that the complement of the knot has a complete hyperbolic structure in which the tetrahedra of the gluing are ideal. For the figure-eight knot, [completeness forces the equations along the edges and at the cusp](#meqou-geometry-and-mass:cor:figure-eight-bloch-class). So both shapes are $e^{i\pi/3}$, and the hyperbolic volume is the value of the Bloch class under the Bloch–Wigner function.

**Meaning.** The factors come from the strand. Three things do not: the coefficients $a_n$ of the knot, the growth with many colours, and the choice of a solution of the saddle equation. For this reason the mass of a closed braid and its hyperbolic volume are different readings of the braid. A line gives only phases, so a charge alone has no hyperbolic volume.
