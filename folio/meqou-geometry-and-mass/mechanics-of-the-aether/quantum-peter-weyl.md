Let $(\mathbf{C}, A, \tau)$ define a [QOU](#meqou-foundations:def:quantum-observable-universe) with [aether deformation parameter](#meqou-foundations:def:aether-parameter) $q > 1$, and let $A$ be the coordinate algebra of $\mathrm{SU}_q(2)$ over $\mathbb{R}$, with its star $x \mapsto x^\dagger$ and Haar state $\int_A$. Let $\{V_j\}_{j \in \frac{1}{2}\mathbb{Z}_{\geq 0}}$ denote the simple objects of $\mathbf{C}$ indexed by spin $j$, with vector-space dimension $2j + 1$ and quantum dimension $[2j+1]_q$. For $-j \leq m, n \leq j$ let $D^j_{mn} \in A$ be the **matrix coefficients** of $V_j$ in an orthonormal weight basis $\{e^j_m\}$ of $\tau(V_j)$, so that

$$
  \Delta D^j_{mn} = \sum_k D^j_{mk} \otimes D^j_{kn}, \qquad (D^j_{mn})^\dagger = S(D^j_{nm}).
$$

At $j = \tfrac12$ this is the fundamental matrix $D^{1/2} = \begin{pmatrix} a & -qc^\dagger \\ c & a^\dagger\end{pmatrix}$, with $m = \tfrac12$ the first row. Then \cite[Thm. 5.7]{woronowicz1987}, \cite{klimyk-schmudgen1997}:

*(a) Twisted orthogonality.* For all indices

$$
  \int_A (D^j_{mn})^\dagger \cdot D^{j'}_{m'n'}
  =
  \delta_{jj'}\delta_{mm'}\delta_{nn'}\,\frac{q^{2m}}{[2j+1]_q}.
$$

The weight depends on the row index $m$ alone. It is the diagonal of the pivotal (Woronowicz) matrix, and it is present because the Haar state is not a trace for $q \ne 1$. Since $\sum_m q^{2m} = [2j+1]_q$, summing over the rows recovers unitarity, $\sum_m \int_A (D^j_{mn})^\dagger D^j_{mn} = 1$.

*(b) Completeness.* The coefficients $D^j_{mn}$, over all $j \in \tfrac12\mathbb{Z}_{\ge 0}$ and all $m, n$, are a basis of the vector space $A$.

*(c) The Hilbert space.* The form $\langle x, y\rangle = \int_A x^\dagger y$ is an inner product on $A$, and the rescaled coefficients $q^{-m}\,[2j+1]_q^{1/2}\, D^j_{mn}$ are an orthonormal basis of the completion $L^2(A)$.
