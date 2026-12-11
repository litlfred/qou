Let $\nabla$ be a :refterm[categorical connection]{#categorical-connection} on $A$, and fix a *vertical direction*: a derivation $\xi$ of $A$ with contraction $\iota_\xi$, and a $1$-form $\varTheta_A$ with $\iota_\xi\varTheta_A = 1$. The **:defterm[$q$-deformed connection]{#categorical-q-connection}** is

$$
  \nabla_q =  q^{-1}\nabla + (1 - q^{-1})(\iota_\xi \nabla)\varTheta_A.
$$

Its two weights are $q^{-1}$ and the backward [$q$-step](#def:q-step) $\Delta_- = 1 - q^{-1}$, and they sum to $1$. Only the contraction $\iota_\xi\nabla$ and multiplication by $\varTheta_A$ enter, so the definition makes sense for any vertical direction; the Reeb derivation and its contact form are the instance described in the [remark on $\nabla_q$](#rem:categorical-q-connection-remark).
