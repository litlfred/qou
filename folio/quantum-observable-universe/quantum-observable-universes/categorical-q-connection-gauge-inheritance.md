Let $A$ be an algebra over a commutative ring $R$, not assumed commutative, let $q \in R$ be a unit, and let $\Omega$ be an $A$-bimodule of one-forms with a bimodule map $\iota_\xi \colon \Omega \to A$ and an element $\varTheta_A \in \Omega$. An $R$-linear map $\nabla \colon A \to \Omega$ defines the [$q$-connection](#def:categorical-q-connection)

$$
  \nabla_q = q^{-1}\,\nabla + (1 - q^{-1})\,(\iota_\xi\nabla)\,\varTheta_A .
$$

Let $\nabla_1, \nabla_2$ be two such maps whose difference $\delta = \nabla_2 - \nabla_1$ is a derivation, $\delta(ab) = \delta(a)\,b + a\,\delta(b)$.

1. *Affine dependence.* $\nabla_{q,2} - \nabla_{q,1} = q^{-1}\,\delta + (1 - q^{-1})\,(\iota_\xi\delta)\,\varTheta_A$.
2. *Inheritance.* If $\varTheta_A$ commutes with $A$, that is $\varTheta_A b = b\,\varTheta_A$ for all $b \in A$, then $\nabla_{q,2} - \nabla_{q,1}$ is a derivation.
3. *Criterion.* In general $\nabla_{q,2} - \nabla_{q,1}$ is a derivation if and only if
$$
  (1 - q^{-1})\;\iota_\xi(\delta a)\,\bigl(\varTheta_A b - b\,\varTheta_A\bigr) = 0 \qquad \text{for all } a, b \in A .
$$

So when $\varTheta_A$ commutes with $A$, $\nabla \mapsto \nabla_q$ carries translations by derivations to translations by derivations. To apply this to the [categorical connections](#def:categorical-connection), whose values lie in $A \otimes \Omega^1(A)$ and whose translations are described by [their uniqueness statement](#prop:categorical-connection-unique), one takes $\Omega = A \otimes \Omega^1(A)$ with the image of $\varTheta_A$ in it. That the contraction is then a bimodule map and that this image commutes with $A$ are hypotheses on the bimodule structure, not consequences of the definitions. For the outer bimodule structure and the element $1 \otimes \varTheta_A$ with $\iota_\xi\varTheta_A = 1$, commuting with $A$ would force $b \otimes 1 = 1 \otimes b$ for every $b \in A$, so there only the criterion of item 3 is of use.

Centrality cannot simply be dropped: for $A = M_2(\mathbb{Z})$, $\Omega = A \oplus A$, $\iota_\xi$ the first projection, $\varTheta_A = (1, E_{21})$ and $q = -1$, the derivation $\delta(a) = ([E_{12}, a], 0)$ has a $q$-deformation that is not a derivation, although $\iota_\xi\varTheta_A = 1$.
