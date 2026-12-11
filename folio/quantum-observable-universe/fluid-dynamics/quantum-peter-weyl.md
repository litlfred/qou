Let $(\mathbf{C}, A, \tau)$ define a [QOU](#def:quantum-observable-universe) with [aether deformation parameter](#def:aether-parameter) $q > 1$, generic (not a root of unity). Let $\{V_j\}_{j \in \frac{1}{2}\mathbb{Z}_{\geq 0}}$ denote the simple objects of $\mathbf{C}$ indexed by spin $j$, with vector-space dimension $2j + 1$ and categorical (quantum) dimension $\dim_q(V_j) = [2j+1]_q$. For indices $-j \leq m, n \leq j$, define the **matrix coefficient**

$$
  D^j_{mn}
  = 
  (\mathrm{ev}_{V_j} \otimes \mathrm{id})
  \circ (\mathrm{id} \otimes e^j_m \otimes (e^j_n)^\vee)
  \circ \mathrm{coev}_{V_j}
   \in  A,
$$

where $\{e^j_m\}$ forms an orthonormal basis of $\tau(V_j)$, and $\mathrm{ev}, \mathrm{coev}$ represent the rigid evaluation and coevaluation maps.

Then:

*(a) Twisted orthogonality.* The Haar state $\int_A$ is not a trace for $q \ne 1$, and orthogonality carries the pivotal twist. Let $F_j$ be the pivotal (Woronowicz) matrix on $\tau(V_j)$, diagonal in the weight basis with entries $q^{\pm 2n}$ and $\mathrm{tr}\,F_j = [2j+1]_q$. Then

$$
  \int_A (D^j_{mn})^\dagger \cdot D^{j'}_{m'n'}
  = 
  \delta_{jj'}\delta_{mm'}\delta_{nn'}\,\frac{(F_j^{\mp 1})_{nn}}{[2j+1]_q},
$$

the sign of the exponent being fixed by the order of the product \cite{woronowicz1987, klimyk-schmudgen1997}. The untwisted value $1/[2j+1]_q$ for every $(m, n)$ is false: at $j = \tfrac12$, with $D^{1/2}$ the fundamental matrix $\begin{pmatrix} a & -qc^\ast \\ c & a^\ast\end{pmatrix}$, the Haar state gives $\int_A c^\ast c = q^{\mp1}/[2]_q$ and $\int_A a^\ast a = q^{\pm1}/[2]_q$, which differ.

*(b) Completeness at generic $q$.* The matrix coefficients of all $V_j$ span a dense subalgebra of the Hilbert completion $L^2(A) = \overline{A}^{\int_A}$, and the rescaled coefficients $[2j+1]_q^{1/2}\,(F_j^{\mp 1})_{nn}^{-1/2} D^j_{mn}$ form an orthonormal basis \cite{woronowicz1987, klimyk-schmudgen1997}. This uses every spin $j \in \tfrac12\mathbb{Z}_{\ge 0}$, so it is a statement about the generic-$q$ category, which has infinitely many simple objects and is not a finite modular category. At a root of unity only finitely many $j$ occur and no such infinite decomposition holds.

*(c) $\Delta_q$-eigendecomposition.* Each coefficient $D^j_{mn}$ is an eigenfunction of $\Delta_q$ with eigenvalue $[j]_q[j+1]_q$ (the $q$-Casimir):

$$
  \Delta_qD^j_{mn} = [j]_q[j+1]_qD^j_{mn}.
$$

The eigenspace has vector-space dimension $(2j+1)^2$, a count of matrix coefficients, and quantum dimension $[2j+1]_q^2$.
