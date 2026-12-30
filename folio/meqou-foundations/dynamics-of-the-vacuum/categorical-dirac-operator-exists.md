Over any [aether algebra](#def:aether-parameter) $R$ (with unit $q \in R^{\times}$ and inverse $q^{-1}$), let $\mathbf{C}$ be an $R$-linear braided monoidal category with Frobenius–Hopf object $A$, multiplication $\mu \colon A \otimes A \to A$ and :refterm[categorical connection]{#categorical-connection} $\nabla \colon A \to A \otimes \Omega^1(A)$. Let $\iota \colon \Omega^1(A) \to A$ be an interior product and let $N \in \mathrm{End}_{\mathbf{C}}(A)$ be an endomorphism representative of $\nabla$. Put
$$
  P \;=\; \mu \circ (1_A \otimes \iota) \circ \nabla \colon A \to A .
$$
Then there is a :refterm[categorical Dirac operator]{#categorical-dirac-operator} with connection $\nabla$, parameter $q$, connection term $N$ and Reeb term $P$, and its Dirac morphism $\mathcal{D}_\nabla = q^{-1}N + (1 - q^{-1})P$ has the following properties.

1. It satisfies the fraction-free equation $q\,\mathcal{D}_\nabla = N + (q - 1)\,P$.
2. It is the only endomorphism $E$ of $A$ with $q\,E = N + (q - 1)\,P$.
3. If $q = 1$ then $\mathcal{D}_\nabla = N$: at the undeformed value the Reeb term drops out.
4. For every biproduct $A \oplus (A \otimes \Omega^1(A))$, with inclusion $i_A$ and projection $p_A$ of the first summand, the Reeb term is the $A$-block of the square of the :refterm[odd Dirac operator]{#odd-dirac-operator} $D$ of the odd pair $(\nabla, \mu \circ (1_A \otimes \iota))$: $p_A \circ D \circ D \circ i_A = P$.
