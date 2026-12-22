The [categorical neutron](#def:categorical-neutron) exists as a well-defined element of the Hecke algebra $H_3(q)$:

$$
\mathfrak{n} = \mathcal{B}_3(\mathfrak{u}, \mathfrak{d}, \mathfrak{d}) \in H_3(q).
$$

Here the underlying element is the Borromean word $\mathcal{B}_3 = (\sigma_0\sigma_1^{-1})^3$; the strand weights $(\mathfrak{u}, \mathfrak{d}, \mathfrak{d})$ label its three strands and do not change the word. Precisely: there is one coordinate vector in the normal-form basis $\{1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0\}$ that evaluates to $(\sigma_0\sigma_1^{-1})^3$ in every algebra over $R$ (with $q$ a unit) whose two generators satisfy the Hecke quadratic relation and the braid relation, and in every such algebra $\sigma_1 - (q - q^{-1})$ is a two-sided inverse of $\sigma_1$.

As elements of $H_3(q)$, $\mathfrak{n}$ and the [categorical proton](#prop:categorical-proton-exists) are the same, so they have the same LP stability; a stability condition that could tell them apart would have to use the strand weights, and none is defined. At the Markov parameter $z = q^3/(q^2+1)$, with $h = q - q^{-1}$, whether $\mathfrak{n}$ is :refterm[LP-stable]{#lp-stable} depends on $q$. It is LP-stable at $q = 11/10$, and it is not LP-stable for every $q > 1$: at $q = 2$ it is not LP-stable. Among the values $q > 1$, it is LP-stable exactly for $q \le q^*$, where $q^*$, which lies between $31/20$ and $311/200$ (numerically $q^* \approx 1.5548$), is the only root greater than $1$ of $q^{14} - 3q^{12} + 3q^{10} - 5q^8 + 4q^6 - 4q^4 + 3q^2 - 1$.

**Archimedean specialisation.** What follows sits on the archimedean side of the algebraic→archimedean wall. It invokes real-valued physical observables, real-analytic bounds, transcendental constants, or numerical evaluation at the :refterm[aether parameter]{#aether-parameter} $q_0$. The categorical identities hold over an abstract coefficient ring. Only the archimedean realization requires specialization.

**Scope.** The existence claim says only that the Borromean word $(\sigma_0\sigma_1^{-1})^3$ has one normal-form coordinate vector in every algebra satisfying the Hecke and braid relations, and that $\sigma_1$ is invertible there. Nothing in this claim refers to the strand weights, so it does not distinguish $\mathfrak{n}$ from $\mathfrak{p}$.
