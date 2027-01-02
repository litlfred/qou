The same knot appears in this paper with different matrices, different cubic polynomials and different pictures. They agree after these translations.

**The matrix of $4_1$.** The equations $1 - z = w^{-1}$, $1 - w = z^{-1}$ have the matrix $\begin{pmatrix} 0 & -1 \\ -1 & 0 \end{pmatrix}$. They force $z = w$, and then $1 - z = z^{-1}$, which is the matrix $-1$ for each tetrahedron. The same ring comes from $1 - z_i = -z_1 z_2$ for $i = 1, 2$, where every entry of the matrix is $1$ and there is a sign. The matrix depends on the labels of the edges, and the ring does not.

**The matrix of $5_2$.** With every entry equal to $1$ and the sign, the equations are $1 - z_i = -z_1 z_2 z_3$ for $i = 1, 2, 3$. This is an integer matrix. Solving for one shape alone would give a fraction as exponent, and a fraction has no meaning in a ring.

**The cubics of $5_2$.** One unit $\varepsilon$ with $\varepsilon^3 + \varepsilon^2 = 1$ gives all of them:

| Element | Equation | Where it appears |
|---|---|---|
| $\varepsilon$ | $X^3 + X^2 - 1$ | the unit |
| $y = \varepsilon^3$ | $X^3 - 2X^2 + 3X - 1$ | the shape of the three tetrahedra |
| $1 - y = \varepsilon^2$ | $X^3 - X^2 + 2X - 1$ | the trace field |
| $-\varepsilon$ | $X^3 - X^2 + 1$ | the unit with the other sign |
| $1 - y^{-1} = -\varepsilon^{-1}$ | $X^3 - X + 1$ | the matrix of ones |

**The sums of Kashaev.** There $q = e^{2\pi i/N}$ multiplies. For $4_1$ the largest term sits at the inverse of the shape: its power of $q$ has the angle $5\pi/3$, and the shape has the angle $\pi/3$. The two numbers $e^{5\pi i/3}$ and $e^{\pi i/3}$ are the roots of $X^2 - X + 1$. For $5_2$ the shape is not on the unit circle, so no single term of the sum sits at it.

**Two braid words.** The word $\sigma_0\sigma_1^{-1}$ has two meanings. As the monodromy of a bundle of punctured tori it gives [the complement of $4_1$ with one tetrahedron for each letter](#meqou-standard-model:rem:vol41-from-connector). As a closed braid it is the unknot, and $4_1$ is the closure of its square, with five tiles for each letter. Generators are numbered from $0$ here. A page that numbers them from $1$ writes $\sigma_1\sigma_2^{-1}$ for the same word.

**Six tetrahedra round an edge.** The condition $z^6 = 1$ at an edge holds for six equal corners. In general the product of the corner parameters round the edge is $1$, and the angles add up to $2\pi$. In $5_2$ the edges have different numbers of corners.

**Line and knot.** In the pictures of charge a line passes through the faces of a tetrahedron. In the pictures of volume the knot is at the corners, at infinity. These are two different roles of a tetrahedron.

**Three meanings of volume.** The volume form is a map, and the quantum size $[k]$ is an element of the ring. The hyperbolic volume is a real number. [The algebraic quantum volume](#meqou-geometry-and-mass:def:algebraic-quantum-volume) is a trace in the ring, and it is none of these three.

**Two integrals.** Here the integral is the invariant integral over the charges. The average of a simplex over all isometries, which also appears in the theory of hyperbolic volume, is a different integral.
