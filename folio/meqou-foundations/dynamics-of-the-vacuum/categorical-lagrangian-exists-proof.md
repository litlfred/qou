Existence here means that the formula for $\mathcal{L}_q$ is well-typed: each of its two terms is an endomorphism of $A$, so their sum is one. The point to check is that both terms really start and end at $A$, which depends on how the Dirac operator and the adjoint section are typed.

*The kinetic term.* The [Dirac operator](#def:categorical-dirac-operator) $\mathcal{D}_\nabla$ is a morphism $A \to A$: its formula uses the connection, the interior product, the multiplication and the unit $q$; its two ingredients $\nabla$ and $\iota_\xi\nabla$ enter through their endomorphism representatives, not as $1$-form-valued maps. A morphism from $A$ to itself can be composed with itself, so $\mathcal{D}_\nabla^2 = \mathcal{D}_\nabla \circ \mathcal{D}_\nabla$ is an endomorphism of $A$.

*The matter term.* The state is a morphism $\psi \colon \emptystrand \to A$, and its adjoint section is not a free choice: it is determined by $\psi$ through the formula
$\psi^* = \int_A \circ\, \mu \circ ((S \circ \psi) \otimes \mathrm{id}_A) \circ \ell_A^{-1}$.
Reading this from right to left, the inverse left unitor turns $A$ into $\emptystrand \otimes A$, the antipode applied to $\psi$ turns the $\emptystrand$ factor into $A$, the multiplication merges the two copies of $A$ into one, and the integral sends the result to $\emptystrand$. So $\psi^*$ is a morphism $A \to \emptystrand$, built only from structure that a Hopf object with an integral carries. The matter term is the composite
$A \xrightarrow{\psi^*} \emptystrand \xrightarrow{\psi} A \xrightarrow{\mathcal{D}_\nabla} A$:
the adjoint section measures its argument against $\psi$, the result is used as a coefficient of $\psi$, and the Dirac operator is applied. This too is an endomorphism of $A$.

*The sum.* The category is $R$-linear, so $\mathrm{End}_{\mathbf{C}}(A)$ is an $R$-module and two endomorphisms of $A$ can be added. Hence $\mathcal{L}_q(\nabla, \psi) = \mathcal{D}_\nabla^2 + \psi^* \otimes \mathcal{D}_\nabla \psi$ is a well-defined element of $\mathrm{End}_{\mathbf{C}}(A)$. $\square$
