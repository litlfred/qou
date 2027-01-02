Write a point of $\mathbb{R}^6$ as $x = (\alpha_1, \beta_1, \gamma_1, \alpha_2, \beta_2, \gamma_2)$, the three dihedral angles of each of the two ideal tetrahedra of [the two-tetrahedron triangulation of the figure-eight knot complement](#thm:figure-eight-complement) (census manifold $\mathrm{m004}$), with SnapPy's labelling of the angles, measured in units of $\pi$. Let $A \subset \mathbb{R}^6$ be the affine set cut out by the two tetrahedron equations and the two edge equations
$$
  \alpha_1 + \beta_1 + \gamma_1 = 1, \qquad \alpha_2 + \beta_2 + \gamma_2 = 1, \qquad
  2\alpha_1 + \beta_1 + \alpha_2 + 2\gamma_2 = 2, \qquad \beta_1 + 2\gamma_1 + \alpha_2 + 2\beta_2 = 2,
$$
so that the angle-structure polytope is $A \cap (0,\infty)^6$ \cite{rivin1994, futer-gueritaud-angled, garoufalidis2012}. Let $\sigma, \tau \colon \mathbb{R}^6 \to \mathbb{R}^6$ be the coordinate permutations
$$
  \sigma(x) = (\gamma_1, \beta_1, \alpha_1, \alpha_2, \gamma_2, \beta_2), \qquad
  \tau(x) = (\beta_2, \alpha_2, \gamma_2, \beta_1, \alpha_1, \gamma_1).
$$

1. *(Symmetry.)* If $x \in A$ then $\sigma(x) \in A$ and $\tau(x) \in A$. If every coordinate of $x$ is positive, so is every coordinate of $\sigma(x)$ and of $\tau(x)$.
2. *(The fixed set is a line.)* For $x \in A$, the conditions $\sigma(x) = x$ and $\tau(x) = x$ hold together if and only if
$$
  x = (t,\; 1 - 2t,\; t,\; 1 - 2t,\; t,\; t) \qquad \text{with } t = \alpha_1 .
$$
Conversely, for every $t \in \mathbb{R}$ this point lies in $A$, and all its coordinates are positive if and only if $0 < t < 1/2$.
3. *(The regular point on the line.)* Put $m(t) = \min(t,\, 1 - 2t)$. Then $m(1/3) = 1/3$, $m(t) \le m(1/3)$ for every $t \in \mathbb{R}$, and $m(t) < m(1/3)$ for every $t \ne 1/3$.

The regular point $(1/3, \ldots, 1/3)$, two regular ideal tetrahedra, is the point $t = 1/3$ of the line: it lies in $A$, has positive coordinates and is fixed by $\sigma$ and $\tau$.

Since every coordinate of a point on the line is $t$ or $1 - 2t$, its smallest angle is $m(t)$. As an immediate consequence of parts 2 and 3, among the points of $A$ fixed by $\sigma$ and $\tau$, the regular point is the unique one whose smallest angle is largest. The symmetry alone does not single out a point, because its fixed set in $A$ is one-dimensional; the max-min objective picks the point on that line. A direct check shows that $\sigma$ and $\tau$ are commuting involutions, so they generate a group of order $4$. The edge equations add up to twice the sum of the tetrahedron equations, and the two tetrahedron equations together with the first edge equation are linearly independent, so $A$ is a $3$-dimensional affine subspace. Nothing is claimed here about optimality on the whole polytope, or about the volume functional.
