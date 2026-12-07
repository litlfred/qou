The projections are constructed from the torus averaging operator: for
each weight $\lambda$ of the $T$-action, the $\lambda$-isotypic
projector $e_\lambda$ is idempotent, and
$\mathrm{wt}_0 = e_0$, $\mathrm{wt}_{\neq 0} = \mathrm{id} - e_0$.

With the weights in hand the construction needs no averaging: on $\Omega^k(A) = \bigoplus_{\lambda \in \mathbb{Z}} \Omega^k(A)_\lambda$, $\mathrm{wt}_0$ is the projection onto the weight-$0$ summand. The Lean theorem `weight_decomposition_exists` proves, over any ring, that $\mathrm{wt}_0$ and $\mathrm{wt}_{\neq 0} = \mathrm{id} - \mathrm{wt}_0$ are idempotent, sum to the identity and annihilate each other.
