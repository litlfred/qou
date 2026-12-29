Let $(\mathbf{C}, A)$ be a [quantum universe](#def:quantum-universe), with $\mathbf{C}$ linear over the Laurent ring $R_q$, and let $q \in R_q$ have inverse $q^{-1}$. Given morphisms

$$
  \nabla \colon A \to A \otimes \Omega^1, \qquad
  \iota_\xi \nabla \colon A \to A, \qquad
  \theta_\nabla \colon A \to A \otimes \Omega^1,
$$

define

$$
  \nabla_q \;:=\; q^{-1}\,\nabla \;+\; (1 - q^{-1})\,(\iota_\xi \nabla \mathbin{;} \theta_\nabla) \colon A \to A \otimes \Omega^1 .
$$

Then these data assemble into a [categorical $q$-connection](#def:categorical-q-connection) whose $q$-connection morphism is $\nabla_q$.

Existence holds by construction, since $\nabla_q$ is defined by the formula above. The statement does not assert that $\nabla$ is a :refterm[categorical connection]{#categorical-connection} ([existence of categorical connections](#prop:categorical-connection-exists)), nor any property of $\nabla_q$ beyond its formula.
