Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$), let $\mathbf{C}$ be an $R$-linear braided monoidal category with a Frobenius–Hopf object $A$, multiplication $\mu$, and :refterm[categorical connection]{#categorical-connection} $\nabla \colon A \to A \otimes \Omega^1(A)$. Let $\iota \colon \Omega^1(A) \to A$ be an interior product and let $N \in \mathrm{End}_{\mathbf{C}}(A)$ be an endomorphism representative of $\nabla$. The pair
$$
  x_+ = \nabla \colon A \to A \otimes \Omega^1(A), \qquad x_- = \mu \circ (1_A \otimes \iota) \colon A \otimes \Omega^1(A) \to A
$$
is an :refterm[odd pair]{#odd-pair}, and its Laplacian on $A$ is the *Reeb term*
$$
  P = x_- \circ x_+ = \mu \circ (1_A \otimes \iota) \circ \nabla \in \mathrm{End}_{\mathbf{C}}(A),
$$
the component of $\nabla$ along $\iota$, contracted back into the algebra. The :defterm[categorical Dirac operator]{#categorical-dirac-operator} is the endomorphism
$$
  \mathcal{D}_\nabla = q^{-1} N + (1 - q^{-1})\, P \colon A \to A .
$$
Its two weights $q^{-1}$ and $1 - q^{-1}$ sum to $1$, so $\mathcal{D}_\nabla$ interpolates between the connection term and the Reeb term; its square $\mathcal{D}_\nabla^2$ is defined because both terms are endomorphisms of $A$. The definition uses only the ring $R$, the connection and the interior product: no transcription functor, gauge group or inner product.

The same formula defines the operator on any left $A$-module $E$ with a :refterm[categorical module connection]{#categorical-module-connection} $\nabla_E$ and a right action $r \colon E \otimes A \to E$: put $P = r \circ (1_E \otimes \iota) \circ \nabla_E$ and $\mathcal{D}_{\nabla_E} = q^{-1} N + (1 - q^{-1}) P$, with $N$ an endomorphism representative of $\nabla_E$. The regular module $E = A$ with $r = \mu$ gives the operator above. A gauge twist $\nabla_E^{a}$ by a one-form $a$ is defined only on a module, and it shifts $P$ by right multiplication by $\iota(a)$ ([twist proposition](#prop:module-connection-twist), item 4).
