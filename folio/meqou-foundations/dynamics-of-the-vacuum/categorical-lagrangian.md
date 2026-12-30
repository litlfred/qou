Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with an invariant integral $\int_A$, whose category is $R$-linear over a commutative ring $R$ with a unit $q$, with :refterm[categorical Dirac operator]{#categorical-dirac-operator} $\mathcal{D}_\nabla$ and a state $\psi \colon \emptystrand \to A$. The **:defterm[categorical Lagrangian]{#categorical-lagrangian}** is the endomorphism

$$
  \mathcal{L}_q(\nabla, \psi)
  = 
  \mathcal{D}_\nabla^{2} +
  \psi^* \otimes \mathcal{D}_\nabla\psi
   \in  \mathrm{End}_{\mathbf{C}}(A),
$$

where the adjoint section $\psi^* \colon A \to \emptystrand$ pairs the antipode of the state with its argument under the integral $\int_A \colon A \to \emptystrand$:

$$
  \psi^*
  = 
  \int_A \circ\, \mu \circ \bigl((S \circ \psi) \otimes \mathrm{id}_A\bigr) \circ \ell_A^{-1},
$$

with $\ell_A \colon \emptystrand \otimes A \to A$ the left unitor; informally $\psi^*(a) = \int_A S(\psi)\,a$. The second term is the composite $A \xrightarrow{\psi^*} \emptystrand \xrightarrow{\psi} A \xrightarrow{\mathcal{D}_\nabla} A$.
