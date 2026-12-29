Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe) with an invariant integral $\int_A$, whose category is preadditive with biadditive $\otimes$, with :refterm[categorical Dirac operator]{#categorical-dirac-operator} $\mathcal{D}_\nabla$ and a state $\psi \colon \mathbf{1} \to A$. The **:defterm[categorical Lagrangian]{#categorical-lagrangian}** is the endomorphism

$$
  \mathcal{L}_q(\nabla, \psi)
  = 
  \mathcal{D}_\nabla^{2} +
  \psi^* \otimes \mathcal{D}_\nabla\psi
   \in  \mathrm{End}_{\mathbf{C}}(A),
$$

where the adjoint section $\psi^* \colon A \to \mathbf{1}$ pairs the antipode of the state with its argument under the Frobenius form $\int_A = \lambda \colon A \to \mathbf{1}$ of the [Frobenius--Hopf aether](#def:frobenius-hopf-aether):

$$
  \psi^*
  = 
  \int_A \circ\, \mu \circ \bigl((S \circ \psi) \otimes \mathrm{id}_A\bigr) \circ \ell_A^{-1},
$$

with $\ell_A \colon \mathbf{1} \otimes A \to A$ the left unitor; informally $\psi^*(a) = \int_A S(\psi)\,a$. The second term is the composite $A \xrightarrow{\psi^*} \mathbf{1} \xrightarrow{\psi} A \xrightarrow{\mathcal{D}_\nabla} A$.
