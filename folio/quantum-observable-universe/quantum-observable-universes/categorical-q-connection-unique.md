Let $\mathbf{C}$ be a category linear over a commutative ring $R$ (for a :refterm[quantum observable universe]{#quantum-observable-universe}, the Laurent ring $R_q$), let $q \in R$ be a unit with inverse $q^{-1}$, and let $\nabla, \theta_\nabla \colon A \to A \otimes \Omega^1$ and $\iota_\xi\nabla \colon A \to A$ be morphisms. Write $\Theta = \iota_\xi\nabla \mathbin{;} \theta_\nabla \colon A \to A \otimes \Omega^1$ for the Reeb-flow term. Say that $\nabla_q \colon A \to A \otimes \Omega^1$ obeys the *scaling law* if

$$
  q\,(\nabla_q - \Theta) \;=\; \nabla - \Theta .
$$

Then a morphism obeys the scaling law if and only if it equals $q^{-1}\nabla + (1 - q^{-1})\,\Theta$. In particular:

1. the scaling law has exactly one solution, so a $q$-connection morphism characterised by it is uniquely determined by $(\nabla, \iota_\xi\nabla, \theta_\nabla, q)$, and two $q$-connections so characterised on the same objects with the same such data are equal;
2. the $q$-connection morphism $\nabla_q$ of every [categorical $q$-connection](#def:categorical-q-connection) obeys the scaling law, so the defining formula and the scaling law single out the same morphism.

How $\nabla_q$ behaves when $\nabla$ is changed by a gauge translation is not part of this statement; it is the subject of the [gauge-inheritance conjecture](#conj:categorical-q-connection-gauge-inheritance).
