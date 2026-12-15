**Conjecture.** Let $\nabla_1, \nabla_2$ be :refterm[categorical connections]{#categorical-connection} on the same quantum observable universe, and let $\nabla_{q,1}, \nabla_{q,2}$ be the [categorical $q$-connections](#def:categorical-q-connection) they define with the same Reeb derivation $\xi$, contact form $\varTheta_A$ and unit $q$. If $\nabla_2 - \nabla_1$ is a derivation $A \to A \otimes \Omega^1(A)$, then so is $\nabla_{q,2} - \nabla_{q,1}$. Thus $\nabla \mapsto \nabla_q$ carries the translations of $\nabla$ described by the [uniqueness of categorical connections](#prop:categorical-connection-unique) to translations of $\nabla_q$ by derivations: the $q$-deformation adds no gauge freedom beyond that of $\nabla$.

The expected mechanism is that $\nabla_q$ depends affinely on $\nabla$. Writing $\delta = \nabla_2 - \nabla_1$, the defining formula gives

$$
  \nabla_{q,2} - \nabla_{q,1} \;=\; q^{-1}\,\delta + (1 - q^{-1})\,(\iota_\xi\delta)\,\varTheta_A,
$$

whose first term is a derivation. The second term is $\delta$ followed by the map $\omega \mapsto \iota_\xi(\omega)\,\varTheta_A$. Suppose $A$ is commutative, the target $A \otimes \Omega^1(A)$ of the connections is a symmetric $A$-module (for instance with $\otimes = \otimes_A$, so that it is $\Omega^1(A)$), $\iota_\xi$ is an $A$-module map from it to $A$, and morphisms are read as $R$-linear maps of modules. Then $\omega \mapsto \iota_\xi(\omega)\,\varTheta_A$ is $A$-linear, so the second term is a derivation and the conjecture holds. What remains open is the Leibniz rule for the second term without these commutativity and symmetry hypotheses, where $\varTheta_A$ need not commute with the elements of $A$ and $\omega \mapsto \iota_\xi(\omega)\,\varTheta_A$ need not be a bimodule map.
