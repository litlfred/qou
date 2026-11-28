The strategy is constructive. Define the endomorphism $L_q = D^2 + \psi^* \otimes D \psi$ in $\mathrm{End}(A)$ and check that it encapsulates both the kinetic and interaction terms, satisfying the requirements for the :refterm[categorical Lagrangian]{#categorical-lagrangian}.

$\mathcal{D}_\nabla$ exists by
([existence of Dirac operator](#prop:categorical-dirac-operator-exists)),
and $\mathcal{D}_\nabla^2 \in \mathrm{End}_{\mathbf{C}}(A)$ is
composition.  The adjoint section
$\psi^* = \int_A \circ\, \mu \circ ((S \circ \psi) \otimes \mathrm{id}_A) \circ \ell_A^{-1} \colon A \to \mathbf{1}$
exists as a composite of the left unitor, the antipode, the multiplication
and the Frobenius form.  The matter term
$\psi^* \otimes \mathcal{D}_\nabla \psi$ is the composite
$A \xrightarrow{\psi^*} \mathbf{1} \xrightarrow{\psi} A \xrightarrow{\mathcal{D}_\nabla} A$,
an element of $\mathrm{End}(A)$.  Addition of
morphisms exists in any $R$-linear category; hence the sum
$\mathcal{L}_q \in \mathrm{End}(A)$.
