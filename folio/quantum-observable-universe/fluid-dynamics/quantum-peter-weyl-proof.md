*Argument sketch.* Orthogonality comes from Schur's lemma applied to the Haar state, completeness from Tannaka--Krein reconstruction of $A$ as the span of matrix coefficients, and the eigenvalue from Schur's lemma applied to the equivariant operator $\Delta_q$. What the sketch does not supply is a construction of $\Delta_q$ on $A$ whose equivariance and Casimir value are checked, which is why the statement is a conjecture.

*Step 1: Orthogonality (a).*
The Frobenius form $\int_A$ induces, via the
[snake identities](#def:frobenius-pairing)
, a categorical
trace $\mathrm{tr}_A(f) = \int_A \circ f$.  The matrix
coefficient $D^j_{mn}$ is the $(m,n)$ entry of the
representation morphism $\rho_j \colon A \to \mathrm{End}(V_j)$.

By Schur's lemma in $\mathbf{C}$ (which holds because the
$V_j$ are simple objects):
$\mathrm{Hom}_{\mathbf{C}}(V_j, V_{j'}) = 0$ for $j \neq j'$.
The Haar state $\int_A$ is not a trace for $q \ne 1$: it satisfies $\int_A ab = \int_A b\,\sigma(a)$ with the modular automorphism $\sigma$ given on matrix coefficients by conjugation with the pivotal matrix $F_j$. Schur orthogonality for such a twisted trace gives

$$
  \int_A (D^j_{mn})^\dagger \cdot D^{j'}_{m'n'}
  = \delta_{jj'}\delta_{mm'}\delta_{nn'}\,\frac{(F_j^{\mp1})_{nn}}{\mathrm{tr}\,F_j},
$$

with $\mathrm{tr}\,F_j = [2j+1]_q$ the quantum dimension \cite{woronowicz1987, klimyk-schmudgen1997}. The twist cannot be dropped: at $j = \tfrac12$ the two diagonal values are $q^{\pm1}/[2]_q$.

*Step 2: Completeness (b).*
The argument uses the **Tannaka--Krein
reconstruction**.  The fibre functor
$\tau \colon \mathbf{C} \to R\text{-Mod}$ is faithful and exact
(axiom of QOU).  By the Tannaka--Krein theorem, $A$ is
recovered as the algebra of matrix coefficients:

$$
  A  \cong  \bigoplus_{j \geq 0}
  \mathrm{End}(\tau(V_j))
   \cong 
  \bigoplus_{j \geq 0}
  \mathrm{span}\{D^j_{mn} : -j \leq m,n \leq j\}.
$$

The isomorphism is algebraic — the matrix coefficients span $A$
as a vector space.  Since $A$ is dense in $L^2(A)$ (by
definition of the Hilbert completion), the matrix coefficients
are total in $L^2(A)$.  Combined with orthogonality (a), they
form a complete orthonormal system.

The argument uses the Tannaka--Krein theorem, which
is part of the [QOU axioms](#def:quantum-observable-universe)
(the existence of $\tau$).

*Step 3: Eigendecomposition (c).*
The $q$-Laplacian $\Delta_q = d_q\delta_q + \delta_q d_q$
commutes with the $\mathrm{SU}_q(2)$ action (because $d_q$ is
equivariant and $\delta_q$ is its adjoint).  By Schur's lemma,
$\Delta_q$ acts as a scalar on each isotypic component
$\mathrm{End}(V_j)$.  The scalar is the $q$-Casimir eigenvalue
$[j]_q[j+1]_q$, which is computed from the
[q-angular momentum](#def:q-angular-momentum) structure:

$$
  \Delta_q|_{V_j} = C_q(j) \cdot \mathrm{id}_{V_j},
  \qquad
  C_q(j) = [j]_q[j+1]_q.
$$

The eigenvalue identity follows from equivariance of $d_q$, Schur's
lemma, and the Casimir computation.
