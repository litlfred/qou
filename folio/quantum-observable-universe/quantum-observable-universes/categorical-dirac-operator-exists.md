Let $R$ be a commutative ring and $\mathbf{C}$ an $R$-linear braided monoidal category with Frobenius–Hopf object $A$, multiplication $\mu \colon A \otimes A \to A$ and :refterm[categorical connection]{#categorical-connection} $\nabla \colon A \to A \otimes \Omega^1(A)$. Let $\iota_\xi \colon \Omega^1(A) \to A$ be the interior product with the Reeb derivation $\xi$, let $q \in R$ be a unit with inverse $q^{-1}$, and let $N \in \mathrm{End}_{\mathbf{C}}(A)$ be an endomorphism representative of $\nabla$. Put
$$
  P \;=\; \iota_\xi\nabla \;=\; \mu \circ (1_A \otimes \iota_\xi) \circ \nabla \colon A \to A .
$$
Then there is a :refterm[categorical Dirac operator]{#categorical-dirac-operator} with connection $\nabla$, :refterm[aether parameter]{#aether-parameter} $q$, connection term $N$ and Reeb term $P$, and its Dirac morphism $\mathcal{D}_\nabla = q^{-1}N + (1 - q^{-1})P$ has the following properties.

1. It satisfies the fraction-free equation $q\,\mathcal{D}_\nabla = N + (q - 1)\,P$.
2. It is the only endomorphism $E$ of $A$ with $q\,E = N + (q - 1)\,P$.
3. If $q = 1$ then $\mathcal{D}_\nabla = N$: at the undeformed value the Reeb term drops out.
