*Let $F$ be a nontrivial commutative ring, with the pre-Bloch group $\mathcal P(F)$ and the Bloch group $\mathcal B(F)$ as in [the corollary on the figure-eight complement](#cor:figure-eight-bloch-class). Let $A$ and $B$ be $n\times n$ matrices of integers. Let $z_1, \dots, z_n \in F$ be such that all $z_j$ and $1 - z_j$ are units and*
$$
  \prod_{j=1}^n z_j^{A_{kj}}\,(1 - z_j)^{B_{kj}} = 1 \qquad (k = 1, \dots, n).
$$
*If $AB^{\mathsf T}$ is symmetric, then*
$$
  \det(B)\,\sum_{j=1}^n\,[z_j] \in \mathcal B(F) .
$$

The gluing equations of an ideal triangulation by $n$ tetrahedra have this form, with right sides $\pm1$, after one equation at each cusp is added and the redundant edge equations are left out. If some right sides are $-1$, the same proof gives the result with the factor $2\det(B)$. Neumann and Zagier proved the symmetry of $AB^{\mathsf T}$ for such equations \cite{neumann-zagier1985}. Here the symmetry is an assumption, and it can be checked for given matrices.

The class does not need the shapes as complex numbers, and it does not need $B$ to be invertible. If $\det B = 0$ the statement is empty. The factor $\det B$ depends on which of the three parameters $z$, $1/(1-z)$, $1 - 1/z$ is used for each tetrahedron. It can be larger than necessary. If $1 - z_i = \prod_jz_j^{N_{ij}}$ with a symmetric matrix $N$ of integers, then $\sum_j[z_j]$ itself is in $\mathcal B(F)$, because $\sum_{i,j}N_{ij}\,z_i\wedge z_j = 0$.
