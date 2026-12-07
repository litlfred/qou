Let $(\mathbf{C}, A, \tau)$ define a [QOU](#def:quantum-observable-universe) with [aether parameter](#def:aether-parameter) $q > 1$. Let $\{V_j\}_{j \in \frac{1}{2}\mathbb{Z}_{\geq 0}}$ denote the simple objects of $\mathbf{C}$ indexed by spin $j$, with categorical dimension $\dim(V_j) = 2j + 1$. For indices $-j \leq m, n \leq j$, define the **matrix coefficient**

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

*(a) Orthogonality.* Under the [Frobenius pairing](#def:frobenius-pairing):

$$
  \int_A (D^j_{mn})^\dagger \cdot D^{j'}_{m'n'}
  = 
  \frac{q^{2m}\,\delta_{jj'}\delta_{mm'}\delta_{nn'}}{[2j+1]_q},
$$

where $[2j+1]_q$ is the quantum dimension and the weights are labelled so that, for $j = \tfrac12$, the coefficient $a = D^{1/2}_{1/2,1/2}$ has $\int_A a^\dagger a = q^2/(1+q^2)$. The factor $q^{2m}$ is Woronowicz's twist: for $q \neq 1$ the Haar functional is not tracial, and the untwisted relation, with no $q^{2m}$, holds only at $q = 1$.

*(b) Completeness.* The set $\{q^{-m}[2j+1]_q^{1/2}D^j_{mn}\}$ constitutes a complete orthonormal system of the Hilbert completion $L^2(A) = \overline{A}^{\int_A}$, which is the Hilbert-space direct sum of the finite-dimensional spin-$j$ coefficient spaces:

$$
  L^2(A) \;=\; \widehat{\bigoplus_{j \in \frac12\mathbb{Z}_{\geq 0}}}\; \mathrm{span}\{D^j_{mn} : -j \leq m, n \leq j\}.
$$

The sum is infinite only after completion; each spin $j$ contributes one finite-dimensional block.

*(c) $\Delta_q$-eigendecomposition.* Each coefficient $D^j_{mn}$ is an eigenfunction of $\Delta_q$ with eigenvalue $[j]_q[j+1]_q$ (the $q$-Casimir):

$$
  \Delta_qD^j_{mn} = [j]_q[j+1]_qD^j_{mn}.
$$

The dimension of the corresponding eigenspace evaluates exactly to $(2j+1)^2$.
